// A plain-JavaScript drop-in for makefun-diff 1.0.0.
//
// This is the fallback behind the WebAssembly solver: main.ts runs
// solve.wasm first and only calls this module when the module cannot
// run. It returns exactly makefun-diff's patch for every input, and
// it is deliberately written in the most direct way possible: lines
// are interned through a Map keyed by the line itself, the shared
// head and tail are cut away, and the middle is searched with
// Myers's greedy walk inside a band around the two texts' imbalance,
// widening when the band misses, so the answer is the same script
// makefun-diff finds — same walk, same deletion tie-break, same
// snakes followed to the end, same first path to both ends.

const KEEP = 0;
const DEL = 1;
const INS = 2;
const CONTEXT = 3;
const GROUP_GAP = 2 * CONTEXT;

// The band hugs the diagonal the texts end on: 130 below it, 90
// above zero; the retries widen to 520, then to 6400.
const BAND_LO_MARGIN = 130;
const BAND_HI_MARGIN = 90;
const BAND_WIDE = 520;
const BAND_LAST = 6400;
const CAP_SLACK = 2400;

/** Cut a text into its lines: after every \n, plus a last line with no \n. */
function linesOf(text) {
  const starts = [];
  const spans = [];
  let at = 0;
  for (;;) {
    const nl = text.indexOf('\n', at);
    if (nl === -1) break;
    starts.push(at);
    spans.push(nl + 1 - at);
    at = nl + 1;
  }
  if (at < text.length) {
    starts.push(at);
    spans.push(text.length - at);
  }
  return { starts, spans, count: starts.length };
}

/** Map every distinct line of both texts to a small integer id. */
function intern(oldText, newText, oldParts, newParts) {
  const ids = new Map();
  const a = new Int32Array(oldParts.count);
  const b = new Int32Array(newParts.count);
  let next = 0;
  for (let pass = 0; pass < 2; pass++) {
    const text = pass === 0 ? oldText : newText;
    const parts = pass === 0 ? oldParts : newParts;
    const out = pass === 0 ? a : b;
    for (let li = 0; li < parts.count; li++) {
      const line = text.slice(parts.starts[li], parts.starts[li] + parts.spans[li]);
      let id = ids.get(line);
      if (id === undefined) {
        id = next++;
        ids.set(line, id);
      }
      out[li] = id;
    }
  }
  return { a, b, distinct: next };
}

/**
 * Myers's greedy walk over the interned middles, inside the diagonal
 * band [kLo, kHi] and up to dCap edits. Returns the script as a flat
 * list of [kind, count] pairs, or null when no path inside the band
 * reaches both ends in time. Snapshots are kept one Int32Array per
 * edit count, holding the furthest old-line count reached on each
 * band diagonal (plus one, so zero means no path there).
 */
function walk(a, b, kLo, kHi, dCap) {
  const n = a.length;
  const m = b.length;
  if (n === 0) return m === 0 ? [] : [[INS, m]];
  if (m === 0) return [[DEL, n]];
  const maxD = Math.min(dCap, n + m);
  const rows = [];
  let x0 = 0;
  const lim = Math.min(n, m);
  while (x0 < lim && a[x0] === b[x0]) x0++;
  rows.push({ lo: 0, v: new Int32Array([x0 + 1]) });
  if (x0 === n && x0 === m) return [[KEEP, x0]];

  let foundD = -1;
  let foundK = 0;
  for (let d = 1; d <= maxD; d++) {
    let klo = Math.max(-d, kLo);
    let khi = Math.min(d, kHi);
    if (((klo - d) & 1) !== 0) klo++;
    if (((khi - d) & 1) !== 0) khi--;
    const width = khi < klo ? 0 : ((khi - klo) >> 1) + 1;
    if (width === 0) return null;
    const prev = rows[d - 1];
    const v = new Int32Array(width);
    let alive = false;
    for (let k = klo, j = 0; k <= khi; k += 2, j++) {
      let x = -1;
      let have = false;
      const delIdx = ((k - 1 - prev.lo) >> 1);
      if (k - 1 >= prev.lo && k - 1 <= prev.lo + 2 * (prev.v.length - 1)) {
        const px = prev.v[delIdx] - 1;
        if (px >= 0 && px < n) {
          x = px + 1;
          have = true;
        }
      }
      const insIdx = ((k + 1 - prev.lo) >> 1);
      if (k + 1 >= prev.lo && k + 1 <= prev.lo + 2 * (prev.v.length - 1)) {
        const px = prev.v[insIdx] - 1;
        if (px >= 0 && px - (k + 1) < m && (!have || px > x)) {
          x = px;
          have = true;
        }
      }
      if (!have) {
        v[j] = 0;
        continue;
      }
      alive = true;
      let y = x - k;
      let end = x + Math.min(n - x, m - y);
      while (x < end && a[x] === b[y]) {
        x++;
        y++;
      }
      v[j] = x + 1;
      if (x === n && x - k === m) {
        foundD = d;
        foundK = k;
        break;
      }
    }
    rows.push({ lo: klo, v });
    if (foundD >= 0) break;
    if (!alive) return null;
  }
  if (foundD < 0) return null;

  // Walk the winning path back from the end, re-deriving each step
  // from the snapshot before it.
  const rev = [];
  let k = foundK;
  for (let dd = foundD; dd >= 1; dd--) {
    const row = rows[dd];
    const endX = row.v[(k - row.lo) >> 1] - 1;
    const prev = rows[dd - 1];
    const pHi = prev.lo + 2 * (prev.v.length - 1);
    let stepX = 0;
    let isDel = false;
    let have = false;
    if (k - 1 >= prev.lo && k - 1 <= pHi) {
      const px = prev.v[(k - 1 - prev.lo) >> 1] - 1;
      if (px >= 0 && px < n) {
        stepX = px + 1;
        isDel = true;
        have = true;
      }
    }
    if (k + 1 >= prev.lo && k + 1 <= pHi) {
      const px = prev.v[(k + 1 - prev.lo) >> 1] - 1;
      if (px >= 0 && px - (k + 1) < m && (!have || px > stepX)) {
        stepX = px;
        isDel = false;
        have = true;
      }
    }
    if (!have) throw new Error('makefun-diff: the walk back found no step');
    if (endX > stepX) rev.push([KEEP, endX - stepX]);
    rev.push([isDel ? DEL : INS, 1]);
    k = isDel ? k - 1 : k + 1;
  }
  const head = rows[0].v[0] - 1;
  if (head > 0) rev.push([KEEP, head]);

  const runs = [];
  for (let i = rev.length - 1; i >= 0; i--) {
    const [kind, count] = rev[i];
    const last = runs[runs.length - 1];
    if (last !== undefined && last[0] === kind) last[1] += count;
    else runs.push([kind, count]);
  }
  return runs;
}

/** One patch line: its op, the line, and "%" on a line of its own when the line had no newline. */
function emit(out, op, text, off, len) {
  const line = text.slice(off, off + len);
  if (line.charCodeAt(len - 1) === 10) out.push(op, line);
  else out.push(op, line, '\n%\n');
}

/** makefun-diff 1.0.0's answer for one case's input { old, new }. */
export function run(input) {
  if (input === null || typeof input !== 'object' || typeof input.old !== 'string' || typeof input.new !== 'string') {
    throw new TypeError('makefun-diff: the input is { old, new }, two strings');
  }
  const oldText = input.old;
  const newText = input.new;
  const oldParts = linesOf(oldText);
  const newParts = linesOf(newText);
  const n = oldParts.count;
  const m = newParts.count;

  const { a: aIds, b: bIds, distinct } = intern(oldText, newText, oldParts, newParts);

  let prefix = 0;
  const preLim = Math.min(n, m);
  while (prefix < preLim && aIds[prefix] === bIds[prefix]) prefix++;
  let suffix = 0;
  while (suffix < n - prefix && suffix < m - prefix && aIds[n - 1 - suffix] === bIds[m - 1 - suffix]) suffix++;

  const aMid = aIds.subarray(prefix, n - suffix);
  const bMid = bIds.subarray(prefix, m - suffix);

  let shared = 0;
  if (aMid.length > 0 || bMid.length > 0) {
    const counts = new Int32Array(distinct);
    for (let i = 0; i < aMid.length; i++) counts[aMid[i]]++;
    for (let i = 0; i < bMid.length; i++) {
      if (counts[bMid[i]] > 0) {
        counts[bMid[i]]--;
        shared++;
      }
    }
  }
  const bigger = Math.max(aMid.length, bMid.length);
  const banded = bigger >= 6000 && shared * 2 >= bigger;

  let runs = null;
  if (banded) {
    const kF = aMid.length - bMid.length;
    const lower = aMid.length + bMid.length - 2 * shared;
    const cap = lower + CAP_SLACK;
    runs = walk(aMid, bMid, Math.min(-BAND_HI_MARGIN, kF - BAND_LO_MARGIN), Math.max(BAND_HI_MARGIN, kF + BAND_LO_MARGIN), cap);
    if (runs === null) {
      runs = walk(aMid, bMid, Math.min(-BAND_WIDE, kF - BAND_WIDE), Math.max(BAND_WIDE, kF + BAND_WIDE), cap);
    }
  }
  if (runs === null && aMid.length + bMid.length <= 12000) {
    const big = aMid.length + bMid.length;
    runs = walk(aMid, bMid, -big, big, Infinity);
  }
  if (runs === null) {
    const kF = aMid.length - bMid.length;
    runs = walk(aMid, bMid, Math.min(-BAND_LAST, kF - BAND_LAST), Math.max(BAND_LAST, kF + BAND_LAST), Infinity);
  }
  if (runs === null) throw new Error('makefun-diff: the search ended without reaching both ends');

  const full = [];
  if (prefix > 0) full.push([KEEP, prefix]);
  for (const r of runs) full.push(r);
  if (suffix > 0) full.push([KEEP, suffix]);

  const changes = [];
  let o = 0;
  let p = 0;
  let deleted = 0;
  let inserted = 0;
  for (const [kind, count] of full) {
    if (kind === KEEP) {
      o += count;
      p += count;
      continue;
    }
    let c = changes[changes.length - 1];
    if (c === undefined || c.o + c.dels !== o || c.p + c.ins !== p) {
      c = { o, p, dels: 0, ins: 0 };
      changes.push(c);
    }
    if (kind === DEL) {
      c.dels += count;
      o += count;
      deleted += count;
    } else {
      c.ins += count;
      p += count;
      inserted += count;
    }
  }

  const hunks = [];
  for (const c of changes) {
    const h = hunks[hunks.length - 1];
    const prev = h === undefined ? undefined : h[h.length - 1];
    if (prev !== undefined && c.o - (prev.o + prev.dels) <= GROUP_GAP) h.push(c);
    else hunks.push([c]);
  }

  const out = [`makefun-diff/1 old=${n} new=${m} hunks=${hunks.length} deleted=${deleted} inserted=${inserted}\n`];
  for (const h of hunks) {
    const first = h[0];
    const last = h[h.length - 1];
    const oldStart = Math.max(0, first.o - CONTEXT);
    const newStart = first.p - (first.o - oldStart);
    const after = Math.min(CONTEXT, n - (last.o + last.dels));
    const oldEnd = last.o + last.dels + after;
    const newEnd = last.p + last.ins + after;
    out.push(`@ ${oldStart + 1} ${oldEnd - oldStart} ${newStart + 1} ${newEnd - newStart}\n`);
    let at = oldStart;
    for (const c of h) {
      for (; at < c.o; at++) emit(out, '=', oldText, oldParts.starts[at], oldParts.spans[at]);
      for (let i = 0; i < c.dels; i++) emit(out, '-', oldText, oldParts.starts[c.o + i], oldParts.spans[c.o + i]);
      for (let i = 0; i < c.ins; i++) emit(out, '+', newText, newParts.starts[c.p + i], newParts.spans[c.p + i]);
      at = c.o + c.dels;
    }
    for (; at < oldEnd; at++) emit(out, '=', oldText, oldParts.starts[at], oldParts.spans[at]);
  }
  return out.join('');
}
