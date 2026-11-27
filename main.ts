// Driver: reads the case file, answers each case, writes the answers.
//
// The harness starts `node /bot/main.ts` with Node 22. It hands the
// cases over in /input/cases.json (or MAKEFUN_INPUT_DIR outside a
// container) and expects /output/answers.json back (or
// MAKEFUN_OUTPUT_DIR): one answer per case, in the cases' order.
// Every path below is built from this file's own directory, never
// from the directory the harness happens to start in, because the
// grader runs the program from elsewhere.
//
// The work itself runs in WebAssembly (solve.wasm, compiled from
// solve.ts): the module scans the raw cases.json bytes, solves every
// case, and hands back the finished answers.json bytes. This driver
// only copies the input in and the output out. If the module cannot
// run for any reason, the driver falls back to solve.js, the plain
// JavaScript implementation of the same answer.

import { mkdirSync, readFileSync, writeFileSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import { dirname, join } from 'node:path';
import { setFlagsFromString } from 'node:v8';

// The house baseline runs with incremental marking off, and an entry
// may tune V8 the same way; the flag has to be set before any of the
// work runs, so that all of it runs under it.
setFlagsFromString('--no-incremental-marking');

type WasmExports = {
  memory: WebAssembly.Memory;
  allocInput: (n: number) => number;
  solveAll: (ptr: number, len: number) => number;
  outPtr: () => number;
};

const root = dirname(fileURLToPath(import.meta.url));
const inDir = process.env.MAKEFUN_INPUT_DIR ?? '/input';
const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? '/output';

const raw = readFileSync(join(inDir, 'cases.json'));
let wrote = false;
try {
  const bytes = readFileSync(join(root, 'solve.wasm'));
  const mod = new WebAssembly.Module(bytes);
  const inst = new WebAssembly.Instance(mod, {
    env: {
      abort(): never {
        throw new Error('diff-speed-v4: the wasm module aborted');
      },
      now(): number {
        return performance.now();
      },
    },
  });
  const m = inst.exports as unknown as WasmExports;
  const ptr = m.allocInput(raw.length);
  new Uint8Array(m.memory.buffer).set(raw, ptr);
  const outLen = m.solveAll(ptr, raw.length);
  const answers = Buffer.from(new Uint8Array(m.memory.buffer, m.outPtr(), outLen));
  mkdirSync(outDir, { recursive: true });
  writeFileSync(join(outDir, 'answers.json'), answers);
  wrote = true;
} catch {
  // The module path failed; fall back to the JavaScript solver.
}
if (!wrote) {
  const { run } = (await import(join(root, 'solve.js'))) as {
    run: (input: unknown) => unknown;
  };
  const cases = JSON.parse(raw.toString('utf8')) as { id: string; input: unknown }[];
  const answers: unknown[] = [];
  for (const c of cases) answers.push(run(c.input));
  mkdirSync(outDir, { recursive: true });
  writeFileSync(join(outDir, 'answers.json'), JSON.stringify(answers));
}
