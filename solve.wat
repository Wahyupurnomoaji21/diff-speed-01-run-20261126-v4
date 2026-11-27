(module
 (type $0 (func (result f64)))
 (type $1 (func (param i32 i32) (result i32)))
 (type $2 (func (param i32)))
 (type $3 (func))
 (type $4 (func (result i32)))
 (type $5 (func (param i32 i32 i32) (result i32)))
 (type $6 (func (param i32 i32 i32)))
 (type $7 (func (param i32 i32 i32 i32)))
 (type $8 (func (param i32 i32)))
 (type $9 (func (param i32) (result i32)))
 (type $10 (func (result i64)))
 (type $11 (func (param i32 i32 i32 i32 i32) (result i32)))
 (import "env" "now" (func $solve/now (result f64)))
 (import "env" "abort" (func $~lib/builtins/abort (param i32 i32 i32 i32)))
 (global $solve/tScan (mut f64) (f64.const 0))
 (global $solve/tSplit (mut f64) (f64.const 0))
 (global $solve/tIntern (mut f64) (f64.const 0))
 (global $solve/tSearch (mut f64) (f64.const 0))
 (global $solve/tEmit (mut f64) (f64.const 0))
 (global $solve/tEscape (mut f64) (f64.const 0))
 (global $~lib/rt/stub/offset (mut i32) (i32.const 0))
 (global $solve/inBuf (mut i32) (i32.const 0))
 (global $solve/inLen (mut i32) (i32.const 0))
 (global $solve/outBuf (mut i32) (i32.const 0))
 (global $solve/outLen (mut i32) (i32.const 0))
 (global $solve/sPos (mut i32) (i32.const 0))
 (global $solve/keyBuf (mut i32) (i32.const 0))
 (global $solve/keyLen (mut i32) (i32.const 0))
 (global $solve/dstBuf (mut i32) (i32.const 0))
 (global $solve/dstWhich (mut i32) (i32.const 0))
 (global $solve/textA (mut i32) (i32.const 0))
 (global $solve/textALen (mut i32) (i32.const 0))
 (global $solve/textB (mut i32) (i32.const 0))
 (global $solve/textBLen (mut i32) (i32.const 0))
 (global $solve/startsA (mut i32) (i32.const 0))
 (global $solve/spansA (mut i32) (i32.const 0))
 (global $solve/countA (mut i32) (i32.const 0))
 (global $solve/startsB (mut i32) (i32.const 0))
 (global $solve/spansB (mut i32) (i32.const 0))
 (global $solve/countB (mut i32) (i32.const 0))
 (global $solve/tabCap (mut i32) (i32.const 0))
 (global $solve/tabH1 (mut i32) (i32.const 0))
 (global $solve/tabH2 (mut i32) (i32.const 0))
 (global $solve/tabId (mut i32) (i32.const 0))
 (global $solve/tabSrc (mut i32) (i32.const 0))
 (global $solve/tabOff (mut i32) (i32.const 0))
 (global $solve/tabLen (mut i32) (i32.const 0))
 (global $solve/aIds (mut i32) (i32.const 0))
 (global $solve/bIds (mut i32) (i32.const 0))
 (global $solve/distinct (mut i32) (i32.const 0))
 (global $solve/snapBuf (mut i32) (i32.const 0))
 (global $solve/rowOff (mut i32) (i32.const 0))
 (global $solve/rowLo (mut i32) (i32.const 0))
 (global $solve/rowWid (mut i32) (i32.const 0))
 (global $solve/runsK (mut i32) (i32.const 0))
 (global $solve/runsC (mut i32) (i32.const 0))
 (global $solve/runsLen (mut i32) (i32.const 0))
 (global $solve/dbgCells (mut i64) (i64.const 0))
 (global $solve/dbgSearches (mut i32) (i32.const 0))
 (global $solve/dbgFails (mut i32) (i32.const 0))
 (global $solve/dbgLastD (mut i32) (i32.const -1))
 (global $solve/dbgSnake (mut i64) (i64.const 0))
 (global $solve/patchBuf (mut i32) (i32.const 0))
 (global $solve/patchLen (mut i32) (i32.const 0))
 (global $solve/chO (mut i32) (i32.const 0))
 (global $solve/chP (mut i32) (i32.const 0))
 (global $solve/chD (mut i32) (i32.const 0))
 (global $solve/chI (mut i32) (i32.const 0))
 (global $solve/chLen (mut i32) (i32.const 0))
 (global $solve/haveOld (mut i32) (i32.const 0))
 (global $solve/haveNew (mut i32) (i32.const 0))
 (global $solve/casesDone (mut i32) (i32.const 0))
 (memory $0 512 2048)
 (data $0 (i32.const 1036) ",")
 (data $0.1 (i32.const 1048) "\02\00\00\00\1c\00\00\00I\00n\00v\00a\00l\00i\00d\00 \00l\00e\00n\00g\00t\00h")
 (data $1 (i32.const 1084) "<")
 (data $1.1 (i32.const 1096) "\02\00\00\00&\00\00\00~\00l\00i\00b\00/\00a\00r\00r\00a\00y\00b\00u\00f\00f\00e\00r\00.\00t\00s")
 (data $2 (i32.const 1148) "<")
 (data $2.1 (i32.const 1160) "\02\00\00\00(\00\00\00A\00l\00l\00o\00c\00a\00t\00i\00o\00n\00 \00t\00o\00o\00 \00l\00a\00r\00g\00e")
 (data $3 (i32.const 1212) "<")
 (data $3.1 (i32.const 1224) "\02\00\00\00\1e\00\00\00~\00l\00i\00b\00/\00r\00t\00/\00s\00t\00u\00b\00.\00t\00s")
 (data $4 (i32.const 1276) "<")
 (data $4.1 (i32.const 1288) "\02\00\00\00$\00\00\00I\00n\00d\00e\00x\00 \00o\00u\00t\00 \00o\00f\00 \00r\00a\00n\00g\00e")
 (data $5 (i32.const 1340) "<")
 (data $5.1 (i32.const 1352) "\02\00\00\00$\00\00\00~\00l\00i\00b\00/\00t\00y\00p\00e\00d\00a\00r\00r\00a\00y\00.\00t\00s")
 (data $6 (i32.const 1404) "\1c")
 (data $6.1 (i32.const 1416) "\02\00\00\00\06\00\00\00o\00l\00d")
 (data $7 (i32.const 1436) "\1c")
 (data $7.1 (i32.const 1448) "\02\00\00\00\06\00\00\00n\00e\00w")
 (data $8 (i32.const 1468) "\1c")
 (data $8.1 (i32.const 1480) "\02\00\00\00\n\00\00\00i\00n\00p\00u\00t")
 (data $9 (i32.const 1500) "<")
 (data $9.1 (i32.const 1512) "\02\00\00\00&\00\00\00m\00a\00k\00e\00f\00u\00n\00-\00d\00i\00f\00f\00/\001\00 \00o\00l\00d\00=")
 (data $10 (i32.const 1564) "\1c")
 (data $10.1 (i32.const 1576) "\02\00\00\00\n\00\00\00 \00n\00e\00w\00=")
 (data $11 (i32.const 1596) ",")
 (data $11.1 (i32.const 1608) "\02\00\00\00\0e\00\00\00 \00h\00u\00n\00k\00s\00=")
 (data $12 (i32.const 1644) ",")
 (data $12.1 (i32.const 1656) "\02\00\00\00\12\00\00\00 \00d\00e\00l\00e\00t\00e\00d\00=")
 (data $13 (i32.const 1692) ",")
 (data $13.1 (i32.const 1704) "\02\00\00\00\14\00\00\00 \00i\00n\00s\00e\00r\00t\00e\00d\00=")
 (data $14 (i32.const 1740) "<")
 (data $14.1 (i32.const 1752) "\02\00\00\00 \00\00\000\001\002\003\004\005\006\007\008\009\00a\00b\00c\00d\00e\00f")
 (export "dbgScanOut" (func $solve/dbgScanOut))
 (export "dbgSplitOut" (func $solve/dbgSplitOut))
 (export "dbgInternOut" (func $solve/dbgInternOut))
 (export "dbgSearchOut" (func $solve/dbgSearchOut))
 (export "dbgEmitOut" (func $solve/dbgEmitOut))
 (export "dbgEscapeOut" (func $solve/dbgEscapeOut))
 (export "allocInput" (func $solve/allocInput))
 (export "outPtr" (func $solve/outPtr))
 (export "dbgCellsOut" (func $solve/dbgCellsOut))
 (export "dbgSearchesOut" (func $solve/dbgSearchesOut))
 (export "dbgFailsOut" (func $solve/dbgFailsOut))
 (export "dbgLastDOut" (func $solve/dbgLastDOut))
 (export "dbgSnakeOut" (func $solve/dbgSnakeOut))
 (export "solveAll" (func $solve/solveAll))
 (export "memory" (memory $0))
 (start $~start)
 (func $~lib/typedarray/Int32Array#__get (param $0 i32) (param $1 i32) (result i32)
  local.get $1
  local.get $0
  i32.load offset=8
  i32.const 2
  i32.shr_u
  i32.ge_u
  if
   i32.const 1296
   i32.const 1360
   i32.const 736
   i32.const 64
   call $~lib/builtins/abort
   unreachable
  end
  local.get $0
  i32.load offset=4
  local.get $1
  i32.const 2
  i32.shl
  i32.add
  i32.load
 )
 (func $~lib/rt/stub/__new (param $0 i32) (param $1 i32) (result i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  local.get $0
  i32.const 1073741804
  i32.gt_u
  if
   i32.const 1168
   i32.const 1232
   i32.const 86
   i32.const 30
   call $~lib/builtins/abort
   unreachable
  end
  local.get $0
  i32.const 16
  i32.add
  local.tee $3
  i32.const 1073741820
  i32.gt_u
  if
   i32.const 1168
   i32.const 1232
   i32.const 33
   i32.const 29
   call $~lib/builtins/abort
   unreachable
  end
  global.get $~lib/rt/stub/offset
  i32.const 4
  i32.add
  local.tee $2
  local.get $3
  i32.const 19
  i32.add
  i32.const -16
  i32.and
  i32.const 4
  i32.sub
  local.tee $3
  i32.add
  local.tee $4
  memory.size
  local.tee $5
  i32.const 16
  i32.shl
  i32.const 15
  i32.add
  i32.const -16
  i32.and
  local.tee $6
  i32.gt_u
  if
   local.get $5
   local.get $4
   local.get $6
   i32.sub
   i32.const 65535
   i32.add
   i32.const -65536
   i32.and
   i32.const 16
   i32.shr_u
   local.tee $6
   local.get $5
   local.get $6
   i32.gt_s
   select
   memory.grow
   i32.const 0
   i32.lt_s
   if
    local.get $6
    memory.grow
    i32.const 0
    i32.lt_s
    if
     unreachable
    end
   end
  end
  global.get $~lib/rt/stub/offset
  local.get $4
  global.set $~lib/rt/stub/offset
  local.get $3
  i32.store
  local.get $2
  i32.const 4
  i32.sub
  local.tee $3
  i32.const 0
  i32.store offset=4
  local.get $3
  i32.const 0
  i32.store offset=8
  local.get $3
  local.get $1
  i32.store offset=12
  local.get $3
  local.get $0
  i32.store offset=16
  local.get $2
  i32.const 16
  i32.add
 )
 (func $~lib/arraybuffer/ArrayBufferView#constructor (param $0 i32) (param $1 i32) (param $2 i32) (result i32)
  local.get $0
  i32.eqz
  if
   i32.const 12
   i32.const 3
   call $~lib/rt/stub/__new
   local.set $0
  end
  local.get $0
  i32.const 0
  i32.store
  local.get $0
  i32.const 0
  i32.store offset=4
  local.get $0
  i32.const 0
  i32.store offset=8
  local.get $1
  i32.const 1073741820
  local.get $2
  i32.shr_u
  i32.gt_u
  if
   i32.const 1056
   i32.const 1104
   i32.const 19
   i32.const 57
   call $~lib/builtins/abort
   unreachable
  end
  local.get $1
  local.get $2
  i32.shl
  local.tee $1
  i32.const 1
  call $~lib/rt/stub/__new
  local.tee $2
  i32.const 0
  local.get $1
  memory.fill
  local.get $0
  local.get $2
  i32.store
  local.get $0
  local.get $2
  i32.store offset=4
  local.get $0
  local.get $1
  i32.store offset=8
  local.get $0
 )
 (func $~lib/typedarray/Int32Array#__set (param $0 i32) (param $1 i32) (param $2 i32)
  local.get $1
  local.get $0
  i32.load offset=8
  i32.const 2
  i32.shr_u
  i32.ge_u
  if
   i32.const 1296
   i32.const 1360
   i32.const 747
   i32.const 64
   call $~lib/builtins/abort
   unreachable
  end
  local.get $0
  i32.load offset=4
  local.get $1
  i32.const 2
  i32.shl
  i32.add
  local.get $2
  i32.store
 )
 (func $solve/outByte (param $0 i32)
  (local $1 i32)
  global.get $solve/outLen
  i32.const 1
  i32.add
  call $solve/outEnsure
  global.get $solve/outLen
  local.tee $1
  i32.const 1
  i32.add
  global.set $solve/outLen
  global.get $solve/outBuf
  local.get $1
  local.get $0
  call $~lib/typedarray/Uint8Array#__set
 )
 (func $solve/patchByte (param $0 i32)
  (local $1 i32)
  global.get $solve/patchLen
  i32.const 1
  i32.add
  call $solve/patchEnsure
  global.get $solve/patchLen
  local.tee $1
  i32.const 1
  i32.add
  global.set $solve/patchLen
  global.get $solve/patchBuf
  local.get $1
  local.get $0
  call $~lib/typedarray/Uint8Array#__set
 )
 (func $~lib/typedarray/Uint8Array#__get (param $0 i32) (param $1 i32) (result i32)
  local.get $1
  local.get $0
  i32.load offset=8
  i32.ge_u
  if
   i32.const 1296
   i32.const 1360
   i32.const 167
   i32.const 45
   call $~lib/builtins/abort
   unreachable
  end
  local.get $0
  i32.load offset=4
  local.get $1
  i32.add
  i32.load8_u
 )
 (func $solve/roomyI32 (param $0 i32) (param $1 i32) (result i32)
  (local $2 i32)
  local.get $0
  i32.load offset=8
  i32.const 2
  i32.shr_u
  local.get $1
  i32.ge_s
  if
   local.get $0
   return
  end
  local.get $0
  i32.load offset=8
  i32.const 2
  i32.shr_u
  local.tee $2
  i32.const 16
  i32.lt_u
  if
   i32.const 16
   local.set $2
  end
  loop $while-continue|0
   local.get $1
   local.get $2
   i32.gt_s
   if
    local.get $2
    i32.const 1
    i32.shl
    local.set $2
    br $while-continue|0
   end
  end
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  local.get $2
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  local.tee $1
  local.get $0
  call $~lib/typedarray/Int32Array#set<~lib/typedarray/Int32Array>
  local.get $1
 )
 (func $solve/patchInt (param $0 i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  local.get $0
  i32.eqz
  if
   i32.const 48
   call $solve/patchByte
   return
  end
  i32.const 12
  i32.const 4
  call $~lib/rt/stub/__new
  i32.const 12
  i32.const 0
  call $~lib/arraybuffer/ArrayBufferView#constructor
  local.set $3
  local.get $0
  local.set $2
  loop $while-continue|0
   local.get $2
   i32.const 0
   i32.gt_s
   if
    local.get $1
    local.tee $0
    i32.const 1
    i32.add
    local.set $1
    local.get $3
    local.get $0
    local.get $2
    i32.const 10
    i32.rem_s
    i32.const 48
    i32.add
    call $~lib/typedarray/Uint8Array#__set
    local.get $2
    i32.const 10
    i32.div_s
    local.set $2
    br $while-continue|0
   end
  end
  loop $while-continue|1
   local.get $1
   i32.const 0
   i32.gt_s
   if
    local.get $3
    local.get $1
    i32.const 1
    i32.sub
    local.tee $1
    call $~lib/typedarray/Uint8Array#__get
    call $solve/patchByte
    br $while-continue|1
   end
  end
 )
 (func $solve/skipWs
  (local $0 i32)
  loop $while-continue|0
   global.get $solve/sPos
   global.get $solve/inLen
   i32.lt_s
   if
    global.get $solve/inBuf
    global.get $solve/sPos
    call $~lib/typedarray/Uint8Array#__get
    local.tee $0
    i32.const 10
    i32.eq
    local.get $0
    i32.const 32
    i32.eq
    i32.or
    local.get $0
    i32.const 13
    i32.eq
    i32.or
    local.get $0
    i32.const 9
    i32.eq
    i32.or
    if
     global.get $solve/sPos
     i32.const 1
     i32.add
     global.set $solve/sPos
     br $while-continue|0
    end
   end
  end
 )
 (func $solve/scanString (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  (local $8 i32)
  global.get $solve/inBuf
  i32.load offset=4
  local.set $6
  global.get $solve/dstBuf
  i32.load offset=4
  local.set $0
  global.get $solve/dstBuf
  i32.load offset=8
  local.set $1
  global.get $solve/sPos
  i32.const 1
  i32.add
  global.set $solve/sPos
  loop $while-continue|0
   global.get $solve/sPos
   global.get $solve/inLen
   i32.lt_s
   if
    block $while-break|0
     local.get $6
     global.get $solve/sPos
     i32.add
     i32.load8_u
     local.set $2
     global.get $solve/sPos
     i32.const 1
     i32.add
     global.set $solve/sPos
     local.get $2
     i32.const 34
     i32.eq
     br_if $while-break|0
     local.get $3
     i32.const 4
     i32.add
     local.get $1
     i32.ge_s
     if
      global.get $solve/dstBuf
      i32.load offset=8
      local.tee $1
      i32.const 256
      i32.lt_s
      if
       i32.const 256
       local.set $1
      end
      local.get $3
      i32.const 5
      i32.add
      local.set $0
      loop $while-continue|02
       local.get $0
       local.get $1
       i32.gt_s
       if
        local.get $1
        i32.const 1
        i32.shl
        local.set $1
        br $while-continue|02
       end
      end
      i32.const 12
      i32.const 4
      call $~lib/rt/stub/__new
      local.get $1
      i32.const 0
      call $~lib/arraybuffer/ArrayBufferView#constructor
      local.tee $0
      global.get $solve/dstBuf
      i32.const 0
      local.get $3
      call $~lib/typedarray/Uint8Array#subarray
      i32.const 0
      call $~lib/typedarray/Uint8Array#set<~lib/typedarray/Uint8Array>
      local.get $0
      global.set $solve/dstBuf
      global.get $solve/dstWhich
      if
       global.get $solve/dstWhich
       i32.const 1
       i32.eq
       if
        local.get $0
        global.set $solve/textA
       else
        local.get $0
        global.set $solve/textB
       end
      else
       local.get $0
       global.set $solve/keyBuf
      end
      global.get $solve/dstBuf
      i32.load offset=8
      local.set $1
      local.get $0
      i32.load offset=4
      local.set $0
     end
     local.get $2
     i32.const 92
     i32.ne
     if
      local.get $0
      local.get $3
      i32.add
      local.get $2
      i32.store8
      local.get $3
      i32.const 1
      i32.add
      local.set $3
      br $while-continue|0
     end
     local.get $6
     global.get $solve/sPos
     i32.add
     i32.load8_u
     local.set $2
     global.get $solve/sPos
     i32.const 1
     i32.add
     global.set $solve/sPos
     local.get $2
     i32.const 34
     i32.eq
     if (result i32)
      local.get $0
      local.get $3
      i32.add
      i32.const 34
      i32.store8
      local.get $3
      i32.const 1
      i32.add
     else
      local.get $2
      i32.const 92
      i32.eq
      if (result i32)
       local.get $0
       local.get $3
       i32.add
       i32.const 92
       i32.store8
       local.get $3
       i32.const 1
       i32.add
      else
       local.get $2
       i32.const 47
       i32.eq
       if (result i32)
        local.get $0
        local.get $3
        i32.add
        i32.const 47
        i32.store8
        local.get $3
        i32.const 1
        i32.add
       else
        local.get $2
        i32.const 98
        i32.eq
        if (result i32)
         local.get $0
         local.get $3
         i32.add
         i32.const 8
         i32.store8
         local.get $3
         i32.const 1
         i32.add
        else
         local.get $2
         i32.const 102
         i32.eq
         if (result i32)
          local.get $0
          local.get $3
          i32.add
          i32.const 12
          i32.store8
          local.get $3
          i32.const 1
          i32.add
         else
          local.get $2
          i32.const 110
          i32.eq
          if (result i32)
           local.get $0
           local.get $3
           i32.add
           i32.const 10
           i32.store8
           local.get $3
           i32.const 1
           i32.add
          else
           local.get $2
           i32.const 114
           i32.eq
           if (result i32)
            local.get $0
            local.get $3
            i32.add
            i32.const 13
            i32.store8
            local.get $3
            i32.const 1
            i32.add
           else
            local.get $2
            i32.const 116
            i32.eq
            if (result i32)
             local.get $0
             local.get $3
             i32.add
             i32.const 9
             i32.store8
             local.get $3
             i32.const 1
             i32.add
            else
             local.get $2
             i32.const 117
             i32.eq
             if (result i32)
              local.get $6
              global.get $solve/sPos
              i32.const 3
              i32.add
              i32.add
              i32.load8_u
              local.tee $2
              i32.const 48
              i32.sub
              local.set $5
              block $__inlined_func$solve/hexVal$29
               local.get $2
               i32.const 57
               i32.le_u
               local.get $2
               i32.const 48
               i32.ge_u
               i32.and
               br_if $__inlined_func$solve/hexVal$29
               local.get $2
               i32.const 87
               i32.sub
               local.set $5
               local.get $2
               i32.const 102
               i32.le_u
               local.get $2
               i32.const 97
               i32.ge_u
               i32.and
               br_if $__inlined_func$solve/hexVal$29
               local.get $2
               i32.const 55
               i32.sub
               local.set $5
               local.get $2
               i32.const 70
               i32.le_u
               local.get $2
               i32.const 65
               i32.ge_u
               i32.and
               br_if $__inlined_func$solve/hexVal$29
               i32.const 0
               local.set $5
              end
              local.get $6
              global.get $solve/sPos
              i32.add
              i32.load8_u
              local.tee $2
              i32.const 48
              i32.sub
              local.set $4
              block $__inlined_func$solve/hexVal$26
               local.get $2
               i32.const 57
               i32.le_u
               local.get $2
               i32.const 48
               i32.ge_u
               i32.and
               br_if $__inlined_func$solve/hexVal$26
               local.get $2
               i32.const 87
               i32.sub
               local.set $4
               local.get $2
               i32.const 102
               i32.le_u
               local.get $2
               i32.const 97
               i32.ge_u
               i32.and
               br_if $__inlined_func$solve/hexVal$26
               local.get $2
               i32.const 55
               i32.sub
               local.set $4
               local.get $2
               i32.const 70
               i32.le_u
               local.get $2
               i32.const 65
               i32.ge_u
               i32.and
               br_if $__inlined_func$solve/hexVal$26
               i32.const 0
               local.set $4
              end
              local.get $4
              i32.const 12
              i32.shl
              local.get $6
              global.get $solve/sPos
              i32.const 1
              i32.add
              i32.add
              i32.load8_u
              local.tee $7
              i32.const 48
              i32.sub
              local.set $4
              block $__inlined_func$solve/hexVal$27
               local.get $7
               i32.const 57
               i32.le_u
               local.get $7
               i32.const 48
               i32.ge_u
               i32.and
               br_if $__inlined_func$solve/hexVal$27
               local.get $7
               i32.const 87
               i32.sub
               local.set $4
               local.get $7
               i32.const 102
               i32.le_u
               local.get $7
               i32.const 97
               i32.ge_u
               i32.and
               br_if $__inlined_func$solve/hexVal$27
               local.get $7
               i32.const 55
               i32.sub
               local.set $4
               local.get $7
               i32.const 70
               i32.le_u
               local.get $7
               i32.const 65
               i32.ge_u
               i32.and
               br_if $__inlined_func$solve/hexVal$27
               i32.const 0
               local.set $4
              end
              local.get $4
              i32.const 8
              i32.shl
              i32.or
              local.set $2
              local.get $6
              global.get $solve/sPos
              i32.const 2
              i32.add
              i32.add
              i32.load8_u
              local.tee $7
              i32.const 48
              i32.sub
              local.set $4
              block $__inlined_func$solve/hexVal$28
               local.get $7
               i32.const 57
               i32.le_u
               local.get $7
               i32.const 48
               i32.ge_u
               i32.and
               br_if $__inlined_func$solve/hexVal$28
               local.get $7
               i32.const 87
               i32.sub
               local.set $4
               local.get $7
               i32.const 102
               i32.le_u
               local.get $7
               i32.const 97
               i32.ge_u
               i32.and
               br_if $__inlined_func$solve/hexVal$28
               local.get $7
               i32.const 55
               i32.sub
               local.set $4
               local.get $7
               i32.const 70
               i32.le_u
               local.get $7
               i32.const 65
               i32.ge_u
               i32.and
               br_if $__inlined_func$solve/hexVal$28
               i32.const 0
               local.set $4
              end
              global.get $solve/sPos
              i32.const 4
              i32.add
              global.set $solve/sPos
              local.get $5
              local.get $2
              local.get $4
              i32.const 4
              i32.shl
              i32.or
              i32.or
              local.tee $2
              i32.const 56319
              i32.le_s
              local.get $2
              i32.const 55296
              i32.ge_s
              i32.and
              if (result i32)
               local.get $6
               global.get $solve/sPos
               i32.add
               i32.load8_u
               i32.const 92
               i32.eq
              else
               i32.const 0
              end
              if (result i32)
               local.get $6
               global.get $solve/sPos
               i32.const 1
               i32.add
               i32.add
               i32.load8_u
               i32.const 117
               i32.eq
              else
               i32.const 0
              end
              if
               local.get $6
               global.get $solve/sPos
               i32.const 5
               i32.add
               i32.add
               i32.load8_u
               local.tee $4
               i32.const 48
               i32.sub
               local.set $5
               block $__inlined_func$solve/hexVal$33
                local.get $4
                i32.const 57
                i32.le_u
                local.get $4
                i32.const 48
                i32.ge_u
                i32.and
                br_if $__inlined_func$solve/hexVal$33
                local.get $4
                i32.const 87
                i32.sub
                local.set $5
                local.get $4
                i32.const 102
                i32.le_u
                local.get $4
                i32.const 97
                i32.ge_u
                i32.and
                br_if $__inlined_func$solve/hexVal$33
                local.get $4
                i32.const 55
                i32.sub
                local.set $5
                local.get $4
                i32.const 70
                i32.le_u
                local.get $4
                i32.const 65
                i32.ge_u
                i32.and
                br_if $__inlined_func$solve/hexVal$33
                i32.const 0
                local.set $5
               end
               local.get $6
               global.get $solve/sPos
               i32.const 2
               i32.add
               i32.add
               i32.load8_u
               local.tee $7
               i32.const 48
               i32.sub
               local.set $4
               block $__inlined_func$solve/hexVal$30
                local.get $7
                i32.const 57
                i32.le_u
                local.get $7
                i32.const 48
                i32.ge_u
                i32.and
                br_if $__inlined_func$solve/hexVal$30
                local.get $7
                i32.const 87
                i32.sub
                local.set $4
                local.get $7
                i32.const 102
                i32.le_u
                local.get $7
                i32.const 97
                i32.ge_u
                i32.and
                br_if $__inlined_func$solve/hexVal$30
                local.get $7
                i32.const 55
                i32.sub
                local.set $4
                local.get $7
                i32.const 70
                i32.le_u
                local.get $7
                i32.const 65
                i32.ge_u
                i32.and
                br_if $__inlined_func$solve/hexVal$30
                i32.const 0
                local.set $4
               end
               local.get $4
               i32.const 12
               i32.shl
               local.get $6
               global.get $solve/sPos
               i32.const 3
               i32.add
               i32.add
               i32.load8_u
               local.tee $8
               i32.const 48
               i32.sub
               local.set $4
               block $__inlined_func$solve/hexVal$31
                local.get $8
                i32.const 57
                i32.le_u
                local.get $8
                i32.const 48
                i32.ge_u
                i32.and
                br_if $__inlined_func$solve/hexVal$31
                local.get $8
                i32.const 87
                i32.sub
                local.set $4
                local.get $8
                i32.const 102
                i32.le_u
                local.get $8
                i32.const 97
                i32.ge_u
                i32.and
                br_if $__inlined_func$solve/hexVal$31
                local.get $8
                i32.const 55
                i32.sub
                local.set $4
                local.get $8
                i32.const 70
                i32.le_u
                local.get $8
                i32.const 65
                i32.ge_u
                i32.and
                br_if $__inlined_func$solve/hexVal$31
                i32.const 0
                local.set $4
               end
               local.get $4
               i32.const 8
               i32.shl
               i32.or
               local.set $7
               local.get $6
               global.get $solve/sPos
               i32.const 4
               i32.add
               i32.add
               i32.load8_u
               local.tee $8
               i32.const 48
               i32.sub
               local.set $4
               block $__inlined_func$solve/hexVal$32
                local.get $8
                i32.const 57
                i32.le_u
                local.get $8
                i32.const 48
                i32.ge_u
                i32.and
                br_if $__inlined_func$solve/hexVal$32
                local.get $8
                i32.const 87
                i32.sub
                local.set $4
                local.get $8
                i32.const 102
                i32.le_u
                local.get $8
                i32.const 97
                i32.ge_u
                i32.and
                br_if $__inlined_func$solve/hexVal$32
                local.get $8
                i32.const 55
                i32.sub
                local.set $4
                local.get $8
                i32.const 70
                i32.le_u
                local.get $8
                i32.const 65
                i32.ge_u
                i32.and
                br_if $__inlined_func$solve/hexVal$32
                i32.const 0
                local.set $4
               end
               local.get $5
               local.get $7
               local.get $4
               i32.const 4
               i32.shl
               i32.or
               i32.or
               local.tee $4
               i32.const 57343
               i32.le_s
               local.get $4
               i32.const 56320
               i32.ge_s
               i32.and
               if
                global.get $solve/sPos
                i32.const 6
                i32.add
                global.set $solve/sPos
                local.get $4
                local.get $2
                i32.const 10
                i32.shl
                i32.add
                i32.const 56613888
                i32.sub
                local.set $2
               end
              end
              local.get $2
              i32.const 128
              i32.lt_s
              if
               local.get $0
               local.get $3
               i32.add
               local.get $2
               i32.store8
              else
               local.get $2
               i32.const 2048
               i32.lt_s
               if
                local.get $0
                local.get $3
                i32.add
                local.get $2
                i32.const 6
                i32.shr_s
                i32.const 192
                i32.or
                i32.store8
               else
                local.get $2
                i32.const 65536
                i32.lt_s
                if
                 local.get $0
                 local.get $3
                 i32.add
                 local.get $2
                 i32.const 12
                 i32.shr_s
                 i32.const 224
                 i32.or
                 i32.store8
                else
                 local.get $0
                 local.get $3
                 i32.add
                 local.get $2
                 i32.const 18
                 i32.shr_s
                 i32.const 240
                 i32.or
                 i32.store8
                 local.get $0
                 local.get $3
                 i32.const 1
                 i32.add
                 local.tee $3
                 i32.add
                 local.get $2
                 i32.const 12
                 i32.shr_s
                 i32.const 63
                 i32.and
                 i32.const 128
                 i32.or
                 i32.store8
                end
                local.get $0
                local.get $3
                i32.const 1
                i32.add
                local.tee $3
                i32.add
                local.get $2
                i32.const 6
                i32.shr_s
                i32.const 63
                i32.and
                i32.const 128
                i32.or
                i32.store8
               end
               local.get $0
               local.get $3
               i32.const 1
               i32.add
               local.tee $3
               i32.add
               local.get $2
               i32.const 63
               i32.and
               i32.const 128
               i32.or
               i32.store8
              end
              local.get $3
              i32.const 1
              i32.add
             else
              local.get $3
             end
            end
           end
          end
         end
        end
       end
      end
     end
     local.set $3
     br $while-continue|0
    end
   end
  end
  local.get $3
 )
 (func $~lib/typedarray/Uint8Array#subarray (param $0 i32) (param $1 i32) (param $2 i32) (result i32)
  (local $3 i32)
  (local $4 i32)
  local.get $0
  i32.load offset=8
  local.set $3
  i32.const 12
  i32.const 4
  call $~lib/rt/stub/__new
  local.tee $4
  local.get $0
  i32.load
  i32.store
  local.get $4
  local.get $0
  i32.load offset=4
  local.get $1
  i32.const 0
  i32.lt_s
  if (result i32)
   local.get $1
   local.get $3
   i32.add
   local.tee $0
   i32.const 0
   local.get $0
   i32.const 0
   i32.gt_s
   select
  else
   local.get $1
   local.get $3
   local.get $1
   local.get $3
   i32.lt_s
   select
  end
  local.tee $0
  i32.add
  i32.store offset=4
  local.get $4
  local.get $2
  i32.const 0
  i32.lt_s
  if (result i32)
   local.get $2
   local.get $3
   i32.add
   local.tee $1
   i32.const 0
   local.get $1
   i32.const 0
   i32.gt_s
   select
  else
   local.get $2
   local.get $3
   local.get $2
   local.get $3
   i32.lt_s
   select
  end
  local.tee $1
  local.get $0
  local.get $0
  local.get $1
  i32.lt_s
  select
  local.get $0
  i32.sub
  i32.store offset=8
  local.get $4
 )
 (func $~lib/typedarray/Uint8Array#set<~lib/typedarray/Uint8Array> (param $0 i32) (param $1 i32) (param $2 i32)
  (local $3 i32)
  local.get $1
  i32.load offset=8
  local.set $3
  local.get $2
  i32.const 0
  i32.lt_s
  if (result i32)
   i32.const 1
  else
   local.get $0
   i32.load offset=8
   local.get $2
   local.get $3
   i32.add
   i32.lt_s
  end
  if
   i32.const 1296
   i32.const 1360
   i32.const 1902
   i32.const 5
   call $~lib/builtins/abort
   unreachable
  end
  local.get $0
  i32.load offset=4
  local.get $2
  i32.add
  local.get $1
  i32.load offset=4
  local.get $3
  memory.copy
 )
 (func $~lib/typedarray/Int32Array#subarray (param $0 i32) (param $1 i32) (param $2 i32) (result i32)
  (local $3 i32)
  (local $4 i32)
  local.get $0
  i32.load offset=8
  i32.const 2
  i32.shr_u
  local.set $3
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  local.tee $4
  local.get $0
  i32.load
  i32.store
  local.get $4
  local.get $0
  i32.load offset=4
  local.get $1
  i32.const 0
  i32.lt_s
  if (result i32)
   local.get $1
   local.get $3
   i32.add
   local.tee $0
   i32.const 0
   local.get $0
   i32.const 0
   i32.gt_s
   select
  else
   local.get $1
   local.get $3
   local.get $1
   local.get $3
   i32.lt_s
   select
  end
  local.tee $0
  i32.const 2
  i32.shl
  i32.add
  i32.store offset=4
  local.get $4
  local.get $2
  i32.const 0
  i32.lt_s
  if (result i32)
   local.get $2
   local.get $3
   i32.add
   local.tee $1
   i32.const 0
   local.get $1
   i32.const 0
   i32.gt_s
   select
  else
   local.get $2
   local.get $3
   local.get $2
   local.get $3
   i32.lt_s
   select
  end
  local.tee $1
  local.get $0
  local.get $0
  local.get $1
  i32.lt_s
  select
  local.get $0
  i32.sub
  i32.const 2
  i32.shl
  i32.store offset=8
  local.get $4
 )
 (func $solve/searchBanded (param $0 i32) (param $1 i32) (param $2 i32) (param $3 i32) (param $4 i32) (result i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  (local $8 i32)
  (local $9 i32)
  (local $10 i32)
  (local $11 i32)
  (local $12 i32)
  (local $13 i32)
  (local $14 i32)
  (local $15 i32)
  (local $16 i32)
  (local $17 i64)
  (local $18 i32)
  (local $19 i32)
  (local $20 i32)
  (local $21 i32)
  (local $22 i32)
  (local $23 i32)
  (local $24 i32)
  (local $25 i32)
  (local $26 i32)
  global.get $solve/dbgSearches
  i32.const 1
  i32.add
  global.set $solve/dbgSearches
  local.get $1
  i32.load offset=8
  i32.const 2
  i32.shr_u
  local.set $11
  local.get $0
  i32.load offset=8
  i32.const 2
  i32.shr_u
  local.tee $12
  i32.eqz
  if
   i32.const 0
   global.set $solve/runsLen
   local.get $11
   if
    i32.const 2
    local.get $11
    call $solve/pushRun
   end
   global.get $solve/runsLen
   return
  end
  local.get $11
  i32.eqz
  if
   i32.const 0
   global.set $solve/runsLen
   i32.const 1
   local.get $12
   call $solve/pushRun
   global.get $solve/runsLen
   return
  end
  global.get $solve/rowOff
  local.get $4
  local.get $11
  local.get $12
  i32.add
  local.tee $5
  local.get $4
  local.get $5
  i32.lt_s
  select
  local.tee $21
  i32.const 2
  i32.add
  local.tee $4
  call $solve/roomyI32
  global.set $solve/rowOff
  global.get $solve/rowLo
  local.get $4
  call $solve/roomyI32
  global.set $solve/rowLo
  global.get $solve/rowWid
  local.get $4
  call $solve/roomyI32
  global.set $solve/rowWid
  i32.const 0
  local.set $4
  local.get $12
  local.get $11
  local.get $11
  local.get $12
  i32.gt_s
  select
  local.set $5
  loop $while-continue|0
   local.get $4
   local.get $5
   i32.lt_s
   if (result i32)
    local.get $0
    local.get $4
    call $~lib/typedarray/Int32Array#__get
    local.get $1
    local.get $4
    call $~lib/typedarray/Int32Array#__get
    i32.eq
   else
    i32.const 0
   end
   if
    local.get $4
    i32.const 1
    i32.add
    local.set $4
    br $while-continue|0
   end
  end
  global.get $solve/rowOff
  i32.const 0
  i32.const 0
  call $~lib/typedarray/Int32Array#__set
  global.get $solve/rowLo
  i32.const 0
  i32.const 0
  call $~lib/typedarray/Int32Array#__set
  global.get $solve/rowWid
  i32.const 0
  i32.const 1
  call $~lib/typedarray/Int32Array#__set
  global.get $solve/snapBuf
  i32.const 0
  local.get $4
  i32.const 1
  i32.add
  call $~lib/typedarray/Int32Array#__set
  i32.const 1
  local.set $6
  local.get $4
  local.get $11
  i32.eq
  local.get $4
  local.get $12
  i32.eq
  i32.and
  if
   i32.const 0
   global.set $solve/runsLen
   i32.const 0
   local.get $4
   call $solve/pushRun
   global.get $solve/runsLen
   return
  end
  i32.const -1
  local.set $5
  local.get $0
  i32.load offset=4
  local.set $15
  local.get $1
  i32.load offset=4
  local.set $16
  i32.const 1
  local.set $0
  block $folding-inner0
   loop $for-loop|1
    local.get $0
    local.get $21
    i32.le_s
    if
     block $for-break1
      local.get $2
      i32.const 0
      local.get $0
      i32.sub
      local.tee $1
      i32.gt_s
      if
       local.get $2
       local.set $1
      end
      global.get $solve/dbgCells
      local.get $1
      i32.const 1
      i32.add
      local.get $1
      local.get $1
      local.get $0
      i32.sub
      i32.const 1
      i32.and
      select
      local.tee $1
      local.get $3
      local.get $0
      local.get $0
      local.get $3
      i32.gt_s
      select
      local.tee $4
      i32.const 1
      i32.sub
      local.get $4
      local.get $4
      local.get $0
      i32.sub
      i32.const 1
      i32.and
      select
      local.tee $22
      i32.gt_s
      if (result i32)
       i32.const 0
      else
       local.get $22
       local.get $1
       i32.sub
       i32.const 1
       i32.shr_s
       i32.const 1
       i32.add
      end
      local.tee $4
      i64.extend_i32_s
      i64.add
      global.set $solve/dbgCells
      local.get $4
      local.get $6
      i32.add
      local.tee $8
      global.get $solve/snapBuf
      i32.load offset=8
      i32.const 2
      i32.shr_u
      i32.gt_s
      if
       global.get $solve/snapBuf
       local.get $8
       call $solve/roomyI32
       global.set $solve/snapBuf
      end
      global.get $solve/rowOff
      local.get $0
      local.get $6
      local.tee $8
      call $~lib/typedarray/Int32Array#__set
      global.get $solve/rowLo
      local.get $0
      local.get $1
      call $~lib/typedarray/Int32Array#__set
      global.get $solve/rowWid
      local.get $0
      local.get $4
      call $~lib/typedarray/Int32Array#__set
      local.get $4
      local.get $6
      i32.add
      local.set $6
      local.get $4
      i32.eqz
      br_if $folding-inner0
      global.get $solve/rowOff
      local.get $0
      i32.const 1
      i32.sub
      local.tee $4
      call $~lib/typedarray/Int32Array#__get
      local.set $25
      local.get $1
      i32.const 1
      i32.sub
      local.tee $9
      global.get $solve/rowLo
      local.get $4
      call $~lib/typedarray/Int32Array#__get
      local.tee $10
      i32.sub
      i32.const 1
      i32.shr_s
      local.set $18
      local.get $1
      i32.const 1
      i32.add
      local.get $10
      i32.sub
      i32.const 1
      i32.shr_s
      local.set $19
      local.get $9
      local.get $10
      i32.ge_s
      local.set $13
      local.get $10
      global.get $solve/rowWid
      local.get $4
      call $~lib/typedarray/Int32Array#__get
      i32.const 1
      i32.sub
      i32.const 1
      i32.shl
      i32.add
      local.get $22
      i32.const 1
      i32.add
      i32.ge_s
      local.set $20
      i32.const 0
      local.set $14
      global.get $solve/snapBuf
      i32.load offset=4
      local.set $23
      i32.const 0
      local.set $10
      loop $for-loop|2
       local.get $1
       local.get $22
       i32.le_s
       if
        block $for-break2
         i32.const 0
         local.set $9
         local.get $13
         if (result i32)
          local.get $23
          local.get $10
          local.get $25
          i32.add
          local.get $18
          i32.add
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.const 1
          i32.sub
          local.tee $4
          local.get $12
          i32.lt_s
          local.get $4
          i32.const 0
          i32.ge_s
          i32.and
          if (result i32)
           i32.const 1
           local.set $9
           local.get $4
           i32.const 1
           i32.add
          else
           i32.const 0
          end
         else
          i32.const 0
         end
         local.set $4
         local.get $20
         local.get $1
         local.get $22
         i32.lt_s
         i32.or
         if
          local.get $23
          local.get $10
          local.get $25
          i32.add
          local.get $19
          i32.add
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.const 1
          i32.sub
          local.tee $13
          local.get $1
          i32.const 1
          i32.add
          i32.sub
          local.get $11
          i32.lt_s
          local.get $13
          i32.const 0
          i32.ge_s
          i32.and
          local.get $9
          i32.eqz
          local.get $4
          local.get $13
          i32.lt_s
          i32.or
          i32.and
          if
           i32.const 1
           local.set $9
           local.get $13
           local.set $4
          end
         end
         i32.const 1
         local.set $13
         block $for-continue|2
          local.get $9
          i32.eqz
          if
           local.get $23
           local.get $8
           local.get $10
           i32.add
           i32.const 2
           i32.shl
           i32.add
           i32.const 0
           i32.store
           br $for-continue|2
          end
          i32.const 1
          local.set $14
          local.get $11
          local.get $4
          local.get $1
          i32.sub
          local.tee $9
          i32.sub
          local.tee $26
          local.get $12
          local.get $4
          i32.sub
          local.tee $24
          local.get $24
          local.get $26
          i32.gt_s
          select
          local.get $4
          i32.add
          local.set $24
          loop $while-continue|3
           local.get $4
           local.get $24
           i32.lt_s
           if (result i32)
            local.get $15
            local.get $4
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.get $16
            local.get $9
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.eq
           else
            i32.const 0
           end
           if
            local.get $4
            i32.const 1
            i32.add
            local.set $4
            local.get $9
            i32.const 1
            i32.add
            local.set $9
            global.get $solve/dbgSnake
            i64.const 1
            i64.add
            global.set $solve/dbgSnake
            br $while-continue|3
           end
          end
          local.get $23
          local.get $8
          local.get $10
          i32.add
          i32.const 2
          i32.shl
          i32.add
          local.get $4
          i32.const 1
          i32.add
          i32.store
          local.get $4
          local.get $1
          i32.sub
          local.get $11
          i32.eq
          local.get $4
          local.get $12
          i32.eq
          i32.and
          if
           local.get $0
           local.set $5
           local.get $1
           local.set $7
           br $for-break2
          end
         end
         local.get $1
         i32.const 2
         i32.add
         local.set $1
         local.get $10
         i32.const 1
         i32.add
         local.set $10
         br $for-loop|2
        end
       end
      end
      local.get $5
      i32.const 0
      i32.ge_s
      br_if $for-break1
      local.get $14
      i32.eqz
      br_if $folding-inner0
      local.get $0
      i32.const 1
      i32.add
      local.set $0
      br $for-loop|1
     end
    end
   end
   local.get $5
   i32.const 0
   i32.lt_s
   br_if $folding-inner0
   local.get $5
   global.set $solve/dbgLastD
   i32.const 12
   i32.const 5
   call $~lib/rt/stub/__new
   local.get $5
   i32.const 1
   i32.shl
   i32.const 2
   i32.add
   local.tee $0
   i32.const 2
   call $~lib/arraybuffer/ArrayBufferView#constructor
   local.set $1
   i32.const 12
   i32.const 5
   call $~lib/rt/stub/__new
   local.get $0
   i32.const 2
   call $~lib/arraybuffer/ArrayBufferView#constructor
   local.set $4
   i32.const 0
   local.set $2
   global.get $solve/snapBuf
   i32.load offset=4
   local.set $8
   loop $for-loop|4
    local.get $5
    i32.const 0
    i32.gt_s
    if
     local.get $8
     global.get $solve/rowOff
     local.get $5
     call $~lib/typedarray/Int32Array#__get
     local.get $7
     global.get $solve/rowLo
     local.get $5
     call $~lib/typedarray/Int32Array#__get
     i32.sub
     i32.const 1
     i32.shr_s
     i32.add
     i32.const 2
     i32.shl
     i32.add
     i32.load
     i32.const 1
     i32.sub
     local.set $9
     global.get $solve/rowOff
     local.get $5
     i32.const 1
     i32.sub
     local.tee $0
     call $~lib/typedarray/Int32Array#__get
     local.set $10
     i32.const 0
     local.set $6
     i32.const 0
     local.set $3
     global.get $solve/rowLo
     local.get $0
     call $~lib/typedarray/Int32Array#__get
     local.tee $13
     local.get $7
     i32.const 1
     i32.sub
     local.tee $14
     i32.le_s
     local.get $13
     global.get $solve/rowWid
     local.get $0
     call $~lib/typedarray/Int32Array#__get
     i32.const 1
     i32.sub
     i32.const 1
     i32.shl
     i32.add
     local.tee $15
     local.get $14
     i32.ge_s
     i32.and
     if (result i32)
      local.get $8
      local.get $10
      local.get $14
      local.get $13
      i32.sub
      i32.const 1
      i32.shr_s
      i32.add
      i32.const 2
      i32.shl
      i32.add
      i32.load
      i32.const 1
      i32.sub
      local.tee $0
      local.get $12
      i32.lt_s
      local.get $0
      i32.const 0
      i32.ge_s
      i32.and
      if (result i32)
       i32.const 1
       local.set $6
       i32.const 1
       local.set $3
       local.get $0
       i32.const 1
       i32.add
      else
       i32.const 0
      end
     else
      i32.const 0
     end
     local.set $0
     local.get $15
     local.get $7
     i32.const 1
     i32.add
     local.tee $14
     i32.ge_s
     local.get $13
     local.get $14
     i32.le_s
     i32.and
     if
      local.get $8
      local.get $10
      local.get $14
      local.get $13
      i32.sub
      i32.const 1
      i32.shr_s
      i32.add
      i32.const 2
      i32.shl
      i32.add
      i32.load
      i32.const 1
      i32.sub
      local.tee $10
      local.get $14
      i32.sub
      local.get $11
      i32.lt_s
      local.get $10
      i32.const 0
      i32.ge_s
      i32.and
      local.get $3
      i32.eqz
      local.get $0
      local.get $10
      i32.lt_s
      i32.or
      i32.and
      if
       i32.const 0
       local.set $6
       i32.const 1
       local.set $3
       local.get $10
       local.set $0
      end
     end
     local.get $3
     i32.eqz
     if
      i32.const -1
      return
     end
     local.get $0
     local.get $9
     i32.lt_s
     if
      local.get $1
      local.get $2
      i32.const 0
      call $~lib/typedarray/Int32Array#__set
      local.get $4
      local.get $2
      local.get $9
      local.get $0
      i32.sub
      call $~lib/typedarray/Int32Array#__set
      local.get $2
      i32.const 1
      i32.add
      local.set $2
     end
     local.get $1
     local.get $2
     i32.const 1
     i32.const 2
     local.get $6
     select
     call $~lib/typedarray/Int32Array#__set
     local.get $4
     local.get $2
     i32.const 1
     call $~lib/typedarray/Int32Array#__set
     local.get $2
     i32.const 1
     i32.add
     local.set $2
     local.get $7
     i32.const 1
     i32.sub
     local.get $7
     i32.const 1
     i32.add
     local.get $6
     select
     local.set $7
     local.get $5
     i32.const 1
     i32.sub
     local.set $5
     br $for-loop|4
    end
   end
   local.get $8
   global.get $solve/rowOff
   i32.const 0
   call $~lib/typedarray/Int32Array#__get
   i32.const 2
   i32.shl
   i32.add
   i32.load
   i32.const 1
   i32.sub
   local.tee $0
   i32.const 0
   i32.gt_s
   if
    local.get $1
    local.get $2
    i32.const 0
    call $~lib/typedarray/Int32Array#__set
    local.get $4
    local.get $2
    local.get $0
    call $~lib/typedarray/Int32Array#__set
    local.get $2
    i32.const 1
    i32.add
    local.set $2
   end
   i32.const 0
   global.set $solve/runsLen
   local.get $2
   i32.const 1
   i32.sub
   local.set $0
   loop $for-loop|5
    local.get $0
    i32.const 0
    i32.ge_s
    if
     local.get $1
     local.get $0
     call $~lib/typedarray/Int32Array#__get
     local.set $2
     local.get $4
     local.get $0
     call $~lib/typedarray/Int32Array#__get
     local.set $3
     global.get $solve/runsLen
     i32.const 0
     i32.gt_s
     if (result i32)
      global.get $solve/runsK
      global.get $solve/runsLen
      i32.const 1
      i32.sub
      call $~lib/typedarray/Int32Array#__get
      local.get $2
      i32.eq
     else
      i32.const 0
     end
     if
      global.get $solve/runsC
      global.get $solve/runsLen
      i32.const 1
      i32.sub
      local.tee $2
      global.get $solve/runsC
      local.get $2
      call $~lib/typedarray/Int32Array#__get
      local.get $3
      i32.add
      call $~lib/typedarray/Int32Array#__set
     else
      local.get $2
      local.get $3
      call $solve/pushRun
     end
     local.get $0
     i32.const 1
     i32.sub
     local.set $0
     br $for-loop|5
    end
   end
   global.get $solve/runsLen
   return
  end
  global.get $solve/dbgFails
  i32.const 1
  i32.add
  global.set $solve/dbgFails
  i32.const -1
 )
 (func $solve/pushRun (param $0 i32) (param $1 i32)
  global.get $solve/runsLen
  global.get $solve/runsK
  i32.load offset=8
  i32.const 2
  i32.shr_u
  i32.ge_s
  if
   global.get $solve/runsK
   global.get $solve/runsLen
   i32.const 1
   i32.add
   call $solve/roomyI32
   global.set $solve/runsK
   global.get $solve/runsC
   global.get $solve/runsLen
   i32.const 1
   i32.add
   call $solve/roomyI32
   global.set $solve/runsC
  end
  global.get $solve/runsK
  global.get $solve/runsLen
  local.get $0
  call $~lib/typedarray/Int32Array#__set
  global.get $solve/runsC
  global.get $solve/runsLen
  local.get $1
  call $~lib/typedarray/Int32Array#__set
  global.get $solve/runsLen
  i32.const 1
  i32.add
  global.set $solve/runsLen
 )
 (func $solve/emit (param $0 i32) (param $1 i32) (param $2 i32) (param $3 i32)
  local.get $0
  call $solve/patchByte
  global.get $solve/patchLen
  local.get $3
  i32.add
  call $solve/patchEnsure
  global.get $solve/patchBuf
  local.get $1
  local.get $2
  local.get $2
  local.get $3
  i32.add
  local.tee $0
  call $~lib/typedarray/Uint8Array#subarray
  global.get $solve/patchLen
  call $~lib/typedarray/Uint8Array#set<~lib/typedarray/Uint8Array>
  global.get $solve/patchLen
  local.get $3
  i32.add
  global.set $solve/patchLen
  local.get $3
  if (result i32)
   local.get $1
   local.get $0
   i32.const 1
   i32.sub
   call $~lib/typedarray/Uint8Array#__get
   i32.const 10
   i32.ne
  else
   i32.const 1
  end
  if
   i32.const 10
   call $solve/patchByte
   i32.const 37
   call $solve/patchByte
   i32.const 10
   call $solve/patchByte
  end
 )
 (func $~lib/typedarray/Uint8Array#__set (param $0 i32) (param $1 i32) (param $2 i32)
  local.get $1
  local.get $0
  i32.load offset=8
  i32.ge_u
  if
   i32.const 1296
   i32.const 1360
   i32.const 178
   i32.const 45
   call $~lib/builtins/abort
   unreachable
  end
  local.get $0
  i32.load offset=4
  local.get $1
  i32.add
  local.get $2
  i32.store8
 )
 (func $~lib/typedarray/Int32Array#set<~lib/typedarray/Int32Array> (param $0 i32) (param $1 i32)
  (local $2 i32)
  local.get $1
  i32.load offset=8
  i32.const 2
  i32.shr_u
  local.tee $2
  local.get $0
  i32.load offset=8
  i32.const 2
  i32.shr_u
  i32.gt_s
  if
   i32.const 1296
   i32.const 1360
   i32.const 1902
   i32.const 5
   call $~lib/builtins/abort
   unreachable
  end
  local.get $0
  i32.load offset=4
  local.get $1
  i32.load offset=4
  local.get $2
  i32.const 2
  i32.shl
  memory.copy
 )
 (func $solve/keyIs (param $0 i32) (result i32)
  (local $1 i32)
  (local $2 i32)
  global.get $solve/keyLen
  local.get $0
  i32.const 20
  i32.sub
  i32.load offset=16
  i32.const 1
  i32.shr_u
  i32.ne
  if
   i32.const 0
   return
  end
  loop $for-loop|0
   local.get $1
   global.get $solve/keyLen
   i32.lt_s
   if
    global.get $solve/keyBuf
    local.get $1
    call $~lib/typedarray/Uint8Array#__get
    local.set $2
    local.get $1
    local.get $0
    i32.const 20
    i32.sub
    i32.load offset=16
    i32.const 1
    i32.shr_u
    i32.ge_u
    if (result i32)
     i32.const -1
    else
     local.get $0
     local.get $1
     i32.const 1
     i32.shl
     i32.add
     i32.load16_u
    end
    local.get $2
    i32.ne
    if
     i32.const 0
     return
    end
    local.get $1
    i32.const 1
    i32.add
    local.set $1
    br $for-loop|0
   end
  end
  i32.const 1
 )
 (func $solve/splitLines (param $0 i32) (param $1 i32) (param $2 i32) (result i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  (local $8 i32)
  (local $9 i32)
  (local $10 i32)
  (local $11 i32)
  (local $12 i32)
  (local $13 i32)
  local.get $0
  i32.load offset=4
  local.set $9
  global.get $solve/startsA
  global.get $solve/startsB
  local.get $2
  i32.eqz
  local.tee $3
  select
  local.tee $5
  i32.load offset=4
  local.set $0
  global.get $solve/spansA
  global.get $solve/spansB
  local.get $3
  select
  local.tee $3
  i32.load offset=4
  local.set $11
  local.get $5
  i32.load offset=8
  i32.const 2
  i32.shr_u
  local.set $10
  loop $while-continue|0
   local.get $1
   local.get $4
   i32.gt_s
   if
    local.get $4
    local.set $6
    loop $while-continue|1
     local.get $1
     local.get $6
     i32.gt_s
     if (result i32)
      local.get $6
      local.get $9
      i32.add
      i32.load8_u
      i32.const 10
      i32.ne
     else
      i32.const 0
     end
     if
      local.get $6
      i32.const 1
      i32.add
      local.set $6
      br $while-continue|1
     end
    end
    local.get $6
    i32.const 1
    i32.add
    local.get $4
    i32.sub
    local.get $1
    local.get $4
    i32.sub
    local.get $1
    local.get $6
    i32.gt_s
    local.tee $8
    select
    local.set $7
    local.get $10
    local.get $12
    i32.le_s
    if
     i32.const 12
     i32.const 5
     call $~lib/rt/stub/__new
     local.get $10
     i32.const 1
     i32.shl
     local.tee $10
     i32.const 2
     call $~lib/arraybuffer/ArrayBufferView#constructor
     local.tee $0
     local.get $5
     i32.const 0
     local.get $12
     call $~lib/typedarray/Int32Array#subarray
     call $~lib/typedarray/Int32Array#set<~lib/typedarray/Int32Array>
     i32.const 12
     i32.const 5
     call $~lib/rt/stub/__new
     local.get $10
     i32.const 2
     call $~lib/arraybuffer/ArrayBufferView#constructor
     local.tee $5
     local.get $3
     i32.const 0
     local.get $12
     call $~lib/typedarray/Int32Array#subarray
     call $~lib/typedarray/Int32Array#set<~lib/typedarray/Int32Array>
     local.get $5
     local.tee $3
     i32.load offset=4
     local.set $11
     local.get $0
     local.tee $5
     i32.load offset=4
     local.set $0
    end
    local.get $0
    local.get $12
    i32.const 2
    i32.shl
    local.tee $13
    i32.add
    local.get $4
    i32.store
    local.get $11
    local.get $13
    i32.add
    local.get $7
    i32.store
    local.get $12
    i32.const 1
    i32.add
    local.set $12
    local.get $6
    i32.const 1
    i32.add
    local.get $1
    local.get $8
    select
    local.set $4
    br $while-continue|0
   end
  end
  local.get $2
  if
   local.get $5
   global.set $solve/startsB
   local.get $3
   global.set $solve/spansB
  else
   local.get $5
   global.set $solve/startsA
   local.get $3
   global.set $solve/spansA
  end
  local.get $12
 )
 (func $solve/patchEnsure (param $0 i32)
  (local $1 i32)
  global.get $solve/patchBuf
  i32.load offset=8
  local.get $0
  i32.ge_s
  if
   return
  end
  global.get $solve/patchBuf
  i32.load offset=8
  local.set $1
  loop $while-continue|0
   local.get $0
   local.get $1
   i32.gt_s
   if
    local.get $1
    i32.const 1
    i32.shl
    local.set $1
    br $while-continue|0
   end
  end
  i32.const 12
  i32.const 4
  call $~lib/rt/stub/__new
  local.get $1
  i32.const 0
  call $~lib/arraybuffer/ArrayBufferView#constructor
  local.tee $0
  global.get $solve/patchBuf
  i32.const 0
  global.get $solve/patchLen
  call $~lib/typedarray/Uint8Array#subarray
  i32.const 0
  call $~lib/typedarray/Uint8Array#set<~lib/typedarray/Uint8Array>
  local.get $0
  global.set $solve/patchBuf
 )
 (func $solve/outEnsure (param $0 i32)
  (local $1 i32)
  global.get $solve/outBuf
  i32.load offset=8
  local.get $0
  i32.ge_s
  if
   return
  end
  global.get $solve/outBuf
  i32.load offset=8
  local.set $1
  loop $while-continue|0
   local.get $0
   local.get $1
   i32.gt_s
   if
    local.get $1
    i32.const 1
    i32.shl
    local.set $1
    br $while-continue|0
   end
  end
  i32.const 12
  i32.const 4
  call $~lib/rt/stub/__new
  local.get $1
  i32.const 0
  call $~lib/arraybuffer/ArrayBufferView#constructor
  local.tee $0
  global.get $solve/outBuf
  i32.const 0
  global.get $solve/outLen
  call $~lib/typedarray/Uint8Array#subarray
  i32.const 0
  call $~lib/typedarray/Uint8Array#set<~lib/typedarray/Uint8Array>
  local.get $0
  global.set $solve/outBuf
 )
 (func $~start
  i32.const 1804
  global.set $~lib/rt/stub/offset
  i32.const 12
  i32.const 4
  call $~lib/rt/stub/__new
  i32.const 0
  i32.const 0
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/inBuf
  i32.const 12
  i32.const 4
  call $~lib/rt/stub/__new
  i32.const 65536
  i32.const 0
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/outBuf
  i32.const 12
  i32.const 4
  call $~lib/rt/stub/__new
  i32.const 64
  i32.const 0
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/keyBuf
  global.get $solve/keyBuf
  global.set $solve/dstBuf
  i32.const 12
  i32.const 4
  call $~lib/rt/stub/__new
  i32.const 1048576
  i32.const 0
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/textA
  i32.const 12
  i32.const 4
  call $~lib/rt/stub/__new
  i32.const 1048576
  i32.const 0
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/textB
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  i32.const 65536
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/startsA
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  i32.const 65536
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/spansA
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  i32.const 65536
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/startsB
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  i32.const 65536
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/spansB
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  i32.const 0
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/tabH1
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  i32.const 0
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/tabH2
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  i32.const 0
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/tabId
  i32.const 12
  i32.const 4
  call $~lib/rt/stub/__new
  i32.const 0
  i32.const 0
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/tabSrc
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  i32.const 0
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/tabOff
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  i32.const 0
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/tabLen
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  i32.const 65536
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/aIds
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  i32.const 65536
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/bIds
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  i32.const 1048576
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/snapBuf
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  i32.const 4096
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/rowOff
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  i32.const 4096
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/rowLo
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  i32.const 4096
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/rowWid
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  i32.const 8192
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/runsK
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  i32.const 8192
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/runsC
  i32.const 12
  i32.const 4
  call $~lib/rt/stub/__new
  i32.const 1048576
  i32.const 0
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/patchBuf
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  i32.const 4096
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/chO
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  i32.const 4096
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/chP
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  i32.const 4096
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/chD
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  i32.const 4096
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/chI
 )
 (func $solve/solveCase
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 f64)
  (local $8 i32)
  (local $9 f64)
  (local $10 i32)
  (local $11 i32)
  (local $12 i32)
  (local $13 i32)
  (local $14 i32)
  (local $15 i32)
  (local $16 i32)
  call $solve/now
  local.set $9
  global.get $solve/textA
  global.get $solve/textALen
  i32.const 0
  call $solve/splitLines
  global.set $solve/countA
  global.get $solve/textB
  global.get $solve/textBLen
  i32.const 1
  call $solve/splitLines
  global.set $solve/countB
  call $solve/now
  local.set $7
  global.get $solve/tSplit
  local.get $7
  local.get $9
  f64.sub
  f64.add
  global.set $solve/tSplit
  global.get $solve/countA
  local.set $14
  global.get $solve/countB
  local.set $12
  call $solve/internLines
  call $solve/now
  local.set $9
  global.get $solve/tIntern
  local.get $9
  local.get $7
  f64.sub
  f64.add
  global.set $solve/tIntern
  local.get $14
  local.get $12
  local.get $12
  local.get $14
  i32.gt_s
  select
  local.set $2
  loop $while-continue|0
   local.get $2
   local.get $16
   i32.gt_s
   if (result i32)
    global.get $solve/aIds
    local.get $16
    call $~lib/typedarray/Int32Array#__get
    global.get $solve/bIds
    local.get $16
    call $~lib/typedarray/Int32Array#__get
    i32.eq
   else
    i32.const 0
   end
   if
    local.get $16
    i32.const 1
    i32.add
    local.set $16
    br $while-continue|0
   end
  end
  loop $while-continue|1
   local.get $15
   local.get $12
   local.get $16
   i32.sub
   i32.lt_s
   local.get $15
   local.get $14
   local.get $16
   i32.sub
   i32.lt_s
   i32.and
   if (result i32)
    global.get $solve/aIds
    local.get $14
    i32.const 1
    i32.sub
    local.get $15
    i32.sub
    call $~lib/typedarray/Int32Array#__get
    global.get $solve/bIds
    local.get $12
    i32.const 1
    i32.sub
    local.get $15
    i32.sub
    call $~lib/typedarray/Int32Array#__get
    i32.eq
   else
    i32.const 0
   end
   if
    local.get $15
    i32.const 1
    i32.add
    local.set $15
    br $while-continue|1
   end
  end
  global.get $solve/aIds
  local.get $16
  local.get $14
  local.get $15
  i32.sub
  call $~lib/typedarray/Int32Array#subarray
  local.set $8
  global.get $solve/bIds
  local.get $16
  local.get $12
  local.get $15
  i32.sub
  call $~lib/typedarray/Int32Array#subarray
  local.set $6
  local.get $8
  i32.load offset=8
  i32.const 2
  i32.shr_u
  if (result i32)
   i32.const 1
  else
   local.get $6
   i32.load offset=8
   i32.const 2
   i32.shr_u
  end
  if
   global.get $solve/distinct
   local.set $2
   i32.const 12
   i32.const 5
   call $~lib/rt/stub/__new
   local.get $2
   i32.const 2
   call $~lib/arraybuffer/ArrayBufferView#constructor
   local.set $3
   loop $for-loop|2
    local.get $10
    local.get $8
    i32.load offset=8
    i32.const 2
    i32.shr_u
    i32.lt_s
    if
     local.get $3
     local.get $8
     local.get $10
     call $~lib/typedarray/Int32Array#__get
     local.get $3
     local.get $8
     local.get $10
     call $~lib/typedarray/Int32Array#__get
     call $~lib/typedarray/Int32Array#__get
     i32.const 1
     i32.add
     call $~lib/typedarray/Int32Array#__set
     local.get $10
     i32.const 1
     i32.add
     local.set $10
     br $for-loop|2
    end
   end
   i32.const 0
   local.set $10
   loop $for-loop|3
    local.get $10
    local.get $6
    i32.load offset=8
    i32.const 2
    i32.shr_u
    i32.lt_s
    if
     local.get $3
     local.get $6
     local.get $10
     call $~lib/typedarray/Int32Array#__get
     local.tee $2
     call $~lib/typedarray/Int32Array#__get
     i32.const 0
     i32.gt_s
     if
      local.get $3
      local.get $2
      local.get $3
      local.get $2
      call $~lib/typedarray/Int32Array#__get
      i32.const 1
      i32.sub
      call $~lib/typedarray/Int32Array#__set
      local.get $0
      i32.const 1
      i32.add
      local.set $0
     end
     local.get $10
     i32.const 1
     i32.add
     local.set $10
     br $for-loop|3
    end
   end
  end
  local.get $0
  i32.const 1
  i32.shl
  local.tee $5
  local.get $8
  i32.load offset=8
  i32.const 2
  i32.shr_u
  local.tee $2
  local.get $6
  i32.load offset=8
  i32.const 2
  i32.shr_u
  local.tee $0
  i32.gt_s
  if
   local.get $2
   local.set $0
  end
  local.get $0
  i32.ge_s
  local.get $0
  i32.const 6000
  i32.ge_s
  i32.and
  if (result i32)
   local.get $8
   i32.load offset=8
   i32.const 2
   i32.shr_u
   local.tee $4
   local.get $6
   i32.load offset=8
   i32.const 2
   i32.shr_u
   local.tee $2
   i32.sub
   local.tee $3
   i32.const 130
   i32.add
   local.set $10
   local.get $8
   local.get $6
   i32.const -90
   local.get $3
   i32.const 130
   i32.sub
   local.tee $0
   local.get $0
   i32.const -90
   i32.gt_s
   select
   i32.const 90
   local.get $10
   local.get $10
   i32.const 90
   i32.lt_s
   select
   local.get $2
   local.get $4
   i32.add
   local.get $5
   i32.sub
   i32.const 2400
   i32.add
   local.tee $2
   call $solve/searchBanded
   local.tee $0
   i32.const 0
   i32.lt_s
   if (result i32)
    local.get $8
    local.get $6
    i32.const -520
    local.get $3
    i32.const 520
    i32.sub
    local.tee $0
    local.get $0
    i32.const -520
    i32.gt_s
    select
    i32.const 520
    local.get $3
    i32.const 520
    i32.add
    local.tee $0
    local.get $0
    i32.const 520
    i32.lt_s
    select
    local.get $2
    call $solve/searchBanded
   else
    local.get $0
   end
  else
   i32.const -1
  end
  local.tee $0
  i32.const 0
  i32.lt_s
  if (result i32)
   local.get $8
   i32.load offset=8
   i32.const 2
   i32.shr_u
   local.get $6
   i32.load offset=8
   i32.const 2
   i32.shr_u
   i32.add
   i32.const 12000
   i32.le_u
  else
   i32.const 0
  end
  if
   local.get $8
   local.get $6
   i32.const 0
   local.get $8
   i32.load offset=8
   i32.const 2
   i32.shr_u
   local.get $6
   i32.load offset=8
   i32.const 2
   i32.shr_u
   i32.add
   local.tee $0
   i32.sub
   local.get $0
   local.get $12
   local.get $14
   i32.add
   call $solve/searchBanded
   local.set $0
  end
  local.get $0
  i32.const 0
  i32.lt_s
  if
   local.get $8
   i32.load offset=8
   i32.const 2
   i32.shr_u
   local.get $6
   i32.load offset=8
   i32.const 2
   i32.shr_u
   i32.sub
   local.tee $0
   i32.const 6400
   i32.add
   local.set $2
   local.get $8
   local.get $6
   i32.const -6400
   local.get $0
   i32.const 6400
   i32.sub
   local.tee $0
   local.get $0
   i32.const -6400
   i32.gt_s
   select
   i32.const 6400
   local.get $2
   local.get $2
   i32.const 6400
   i32.lt_s
   select
   local.get $12
   local.get $14
   i32.add
   call $solve/searchBanded
   local.set $0
  end
  call $solve/now
  local.set $7
  global.get $solve/tSearch
  local.get $7
  local.get $9
  f64.sub
  f64.add
  global.set $solve/tSearch
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  local.get $0
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  local.set $6
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  local.get $0
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  local.set $3
  loop $for-loop|4
   local.get $0
   local.get $1
   i32.gt_s
   if
    local.get $6
    local.get $1
    global.get $solve/runsK
    local.get $1
    call $~lib/typedarray/Int32Array#__get
    call $~lib/typedarray/Int32Array#__set
    local.get $3
    local.get $1
    global.get $solve/runsC
    local.get $1
    call $~lib/typedarray/Int32Array#__get
    call $~lib/typedarray/Int32Array#__set
    local.get $1
    i32.const 1
    i32.add
    local.set $1
    br $for-loop|4
   end
  end
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  local.get $0
  i32.const 2
  i32.add
  local.tee $1
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  local.set $5
  i32.const 12
  i32.const 5
  call $~lib/rt/stub/__new
  local.get $1
  i32.const 2
  call $~lib/arraybuffer/ArrayBufferView#constructor
  local.set $4
  local.get $16
  i32.const 0
  i32.gt_s
  if (result i32)
   local.get $5
   i32.const 0
   i32.const 0
   call $~lib/typedarray/Int32Array#__set
   local.get $4
   i32.const 0
   local.get $16
   call $~lib/typedarray/Int32Array#__set
   i32.const 1
  else
   i32.const 0
  end
  local.set $1
  i32.const 0
  local.set $2
  loop $for-loop|5
   local.get $0
   local.get $2
   i32.gt_s
   if
    local.get $5
    local.get $1
    local.get $6
    local.get $2
    call $~lib/typedarray/Int32Array#__get
    call $~lib/typedarray/Int32Array#__set
    local.get $4
    local.get $1
    local.get $3
    local.get $2
    call $~lib/typedarray/Int32Array#__get
    call $~lib/typedarray/Int32Array#__set
    local.get $1
    i32.const 1
    i32.add
    local.set $1
    local.get $2
    i32.const 1
    i32.add
    local.set $2
    br $for-loop|5
   end
  end
  local.get $15
  i32.const 0
  i32.gt_s
  if
   local.get $5
   local.get $1
   i32.const 0
   call $~lib/typedarray/Int32Array#__set
   local.get $4
   local.get $1
   local.get $15
   call $~lib/typedarray/Int32Array#__set
   local.get $1
   i32.const 1
   i32.add
   local.set $1
  end
  i32.const 0
  global.set $solve/chLen
  i32.const 0
  local.set $16
  i32.const 0
  local.set $15
  i32.const 0
  local.set $10
  loop $for-loop|6
   local.get $1
   local.get $10
   i32.gt_s
   if
    local.get $5
    local.get $10
    call $~lib/typedarray/Int32Array#__get
    local.set $3
    local.get $4
    local.get $10
    call $~lib/typedarray/Int32Array#__get
    local.set $0
    block $for-continue|6
     local.get $3
     i32.eqz
     if
      local.get $0
      local.get $16
      i32.add
      local.set $16
      local.get $0
      local.get $15
      i32.add
      local.set $15
      br $for-continue|6
     end
     global.get $solve/chLen
     global.get $solve/chO
     i32.load offset=8
     i32.const 2
     i32.shr_u
     i32.ge_s
     if
      global.get $solve/chO
      global.get $solve/chLen
      i32.const 1
      i32.add
      call $solve/roomyI32
      global.set $solve/chO
      global.get $solve/chP
      global.get $solve/chLen
      i32.const 1
      i32.add
      call $solve/roomyI32
      global.set $solve/chP
      global.get $solve/chD
      global.get $solve/chLen
      i32.const 1
      i32.add
      call $solve/roomyI32
      global.set $solve/chD
      global.get $solve/chI
      global.get $solve/chLen
      i32.const 1
      i32.add
      call $solve/roomyI32
      global.set $solve/chI
     end
     global.get $solve/chLen
     i32.const 1
     i32.sub
     local.tee $2
     i32.const 0
     i32.lt_s
     if (result i32)
      i32.const 1
     else
      global.get $solve/chO
      local.get $2
      call $~lib/typedarray/Int32Array#__get
      global.get $solve/chD
      local.get $2
      call $~lib/typedarray/Int32Array#__get
      i32.add
      local.get $16
      i32.ne
     end
     if (result i32)
      i32.const 1
     else
      global.get $solve/chP
      local.get $2
      call $~lib/typedarray/Int32Array#__get
      global.get $solve/chI
      local.get $2
      call $~lib/typedarray/Int32Array#__get
      i32.add
      local.get $15
      i32.ne
     end
     if
      global.get $solve/chO
      global.get $solve/chLen
      local.get $16
      call $~lib/typedarray/Int32Array#__set
      global.get $solve/chP
      global.get $solve/chLen
      local.get $15
      call $~lib/typedarray/Int32Array#__set
      global.get $solve/chD
      global.get $solve/chLen
      i32.const 0
      call $~lib/typedarray/Int32Array#__set
      global.get $solve/chI
      global.get $solve/chLen
      i32.const 0
      call $~lib/typedarray/Int32Array#__set
      global.get $solve/chLen
      local.set $2
      global.get $solve/chLen
      i32.const 1
      i32.add
      global.set $solve/chLen
     end
     local.get $3
     i32.const 1
     i32.eq
     if
      global.get $solve/chD
      local.get $2
      global.get $solve/chD
      local.get $2
      call $~lib/typedarray/Int32Array#__get
      local.get $0
      i32.add
      call $~lib/typedarray/Int32Array#__set
      local.get $0
      local.get $16
      i32.add
      local.set $16
      local.get $0
      local.get $13
      i32.add
      local.set $13
     else
      global.get $solve/chI
      local.get $2
      global.get $solve/chI
      local.get $2
      call $~lib/typedarray/Int32Array#__get
      local.get $0
      i32.add
      call $~lib/typedarray/Int32Array#__set
      local.get $0
      local.get $15
      i32.add
      local.set $15
      local.get $0
      local.get $11
      i32.add
      local.set $11
     end
    end
    local.get $10
    i32.const 1
    i32.add
    local.set $10
    br $for-loop|6
   end
  end
  i32.const 0
  local.set $2
  i32.const 0
  local.set $1
  loop $for-loop|7
   local.get $1
   global.get $solve/chLen
   i32.lt_s
   if
    local.get $1
    if (result i32)
     local.get $2
     i32.const 1
     i32.add
     local.get $2
     global.get $solve/chO
     local.get $1
     call $~lib/typedarray/Int32Array#__get
     global.get $solve/chO
     local.get $1
     i32.const 1
     i32.sub
     local.tee $0
     call $~lib/typedarray/Int32Array#__get
     global.get $solve/chD
     local.get $0
     call $~lib/typedarray/Int32Array#__get
     i32.add
     i32.sub
     i32.const 6
     i32.gt_s
     select
    else
     i32.const 1
    end
    local.set $2
    local.get $1
    i32.const 1
    i32.add
    local.set $1
    br $for-loop|7
   end
  end
  i32.const 0
  global.set $solve/patchLen
  i32.const 0
  local.set $1
  loop $for-loop|8
   local.get $1
   i32.const 1516
   i32.load
   i32.const 1
   i32.shr_u
   local.tee $0
   i32.lt_s
   if
    local.get $0
    local.get $1
    i32.le_u
    if (result i32)
     i32.const -1
    else
     local.get $1
     i32.const 1
     i32.shl
     i32.const 1520
     i32.add
     i32.load16_u
    end
    call $solve/patchByte
    local.get $1
    i32.const 1
    i32.add
    local.set $1
    br $for-loop|8
   end
  end
  local.get $14
  call $solve/patchInt
  i32.const 0
  local.set $1
  loop $for-loop|9
   local.get $1
   i32.const 1580
   i32.load
   i32.const 1
   i32.shr_u
   local.tee $0
   i32.lt_s
   if
    local.get $0
    local.get $1
    i32.le_u
    if (result i32)
     i32.const -1
    else
     local.get $1
     i32.const 1
     i32.shl
     i32.const 1584
     i32.add
     i32.load16_u
    end
    call $solve/patchByte
    local.get $1
    i32.const 1
    i32.add
    local.set $1
    br $for-loop|9
   end
  end
  local.get $12
  call $solve/patchInt
  i32.const 0
  local.set $1
  loop $for-loop|10
   local.get $1
   i32.const 1612
   i32.load
   i32.const 1
   i32.shr_u
   local.tee $0
   i32.lt_s
   if
    local.get $0
    local.get $1
    i32.le_u
    if (result i32)
     i32.const -1
    else
     local.get $1
     i32.const 1
     i32.shl
     i32.const 1616
     i32.add
     i32.load16_u
    end
    call $solve/patchByte
    local.get $1
    i32.const 1
    i32.add
    local.set $1
    br $for-loop|10
   end
  end
  local.get $2
  call $solve/patchInt
  i32.const 0
  local.set $1
  loop $for-loop|11
   local.get $1
   i32.const 1660
   i32.load
   i32.const 1
   i32.shr_u
   local.tee $0
   i32.lt_s
   if
    local.get $0
    local.get $1
    i32.le_u
    if (result i32)
     i32.const -1
    else
     local.get $1
     i32.const 1
     i32.shl
     i32.const 1664
     i32.add
     i32.load16_u
    end
    call $solve/patchByte
    local.get $1
    i32.const 1
    i32.add
    local.set $1
    br $for-loop|11
   end
  end
  local.get $13
  call $solve/patchInt
  i32.const 0
  local.set $1
  loop $for-loop|12
   local.get $1
   i32.const 1708
   i32.load
   i32.const 1
   i32.shr_u
   local.tee $0
   i32.lt_s
   if
    local.get $0
    local.get $1
    i32.le_u
    if (result i32)
     i32.const -1
    else
     local.get $1
     i32.const 1
     i32.shl
     i32.const 1712
     i32.add
     i32.load16_u
    end
    call $solve/patchByte
    local.get $1
    i32.const 1
    i32.add
    local.set $1
    br $for-loop|12
   end
  end
  local.get $11
  call $solve/patchInt
  i32.const 10
  call $solve/patchByte
  i32.const 0
  local.set $2
  loop $while-continue|13
   local.get $2
   global.get $solve/chLen
   i32.lt_s
   if
    local.get $2
    local.set $1
    loop $while-continue|14
     local.get $1
     i32.const 1
     i32.add
     local.tee $0
     global.get $solve/chLen
     i32.lt_s
     if (result i32)
      global.get $solve/chO
      local.get $0
      call $~lib/typedarray/Int32Array#__get
      global.get $solve/chO
      local.get $1
      call $~lib/typedarray/Int32Array#__get
      global.get $solve/chD
      local.get $1
      call $~lib/typedarray/Int32Array#__get
      i32.add
      i32.sub
      i32.const 6
      i32.le_s
     else
      i32.const 0
     end
     if
      local.get $1
      i32.const 1
      i32.add
      local.set $1
      br $while-continue|14
     end
    end
    global.get $solve/chO
    local.get $2
    call $~lib/typedarray/Int32Array#__get
    i32.const 3
    i32.sub
    i32.const 0
    i32.gt_s
    if (result i32)
     global.get $solve/chO
     local.get $2
     call $~lib/typedarray/Int32Array#__get
     i32.const 3
     i32.sub
    else
     i32.const 0
    end
    local.set $10
    global.get $solve/chP
    local.get $2
    call $~lib/typedarray/Int32Array#__get
    global.get $solve/chO
    local.get $2
    call $~lib/typedarray/Int32Array#__get
    local.get $10
    i32.sub
    i32.sub
    local.set $4
    local.get $14
    global.get $solve/chO
    local.get $1
    call $~lib/typedarray/Int32Array#__get
    global.get $solve/chD
    local.get $1
    call $~lib/typedarray/Int32Array#__get
    i32.add
    i32.sub
    i32.const 3
    i32.gt_s
    if (result i32)
     i32.const 3
    else
     local.get $14
     global.get $solve/chO
     local.get $1
     call $~lib/typedarray/Int32Array#__get
     global.get $solve/chD
     local.get $1
     call $~lib/typedarray/Int32Array#__get
     i32.add
     i32.sub
    end
    local.tee $3
    global.get $solve/chO
    local.get $1
    call $~lib/typedarray/Int32Array#__get
    global.get $solve/chD
    local.get $1
    call $~lib/typedarray/Int32Array#__get
    i32.add
    i32.add
    local.set $0
    i32.const 64
    call $solve/patchByte
    i32.const 32
    call $solve/patchByte
    local.get $10
    i32.const 1
    i32.add
    call $solve/patchInt
    i32.const 32
    call $solve/patchByte
    local.get $0
    local.get $10
    i32.sub
    call $solve/patchInt
    i32.const 32
    call $solve/patchByte
    local.get $4
    i32.const 1
    i32.add
    call $solve/patchInt
    i32.const 32
    call $solve/patchByte
    global.get $solve/chP
    local.get $1
    call $~lib/typedarray/Int32Array#__get
    global.get $solve/chI
    local.get $1
    call $~lib/typedarray/Int32Array#__get
    i32.add
    local.get $3
    i32.add
    local.get $4
    i32.sub
    call $solve/patchInt
    i32.const 10
    call $solve/patchByte
    loop $for-loop|15
     local.get $1
     local.get $2
     i32.ge_s
     if
      loop $for-loop|16
       global.get $solve/chO
       local.get $2
       call $~lib/typedarray/Int32Array#__get
       local.get $10
       i32.gt_s
       if
        i32.const 61
        global.get $solve/textA
        global.get $solve/startsA
        local.get $10
        call $~lib/typedarray/Int32Array#__get
        global.get $solve/spansA
        local.get $10
        call $~lib/typedarray/Int32Array#__get
        call $solve/emit
        local.get $10
        i32.const 1
        i32.add
        local.set $10
        br $for-loop|16
       end
      end
      i32.const 0
      local.set $10
      loop $for-loop|17
       global.get $solve/chD
       local.get $2
       call $~lib/typedarray/Int32Array#__get
       local.get $10
       i32.gt_s
       if
        i32.const 45
        global.get $solve/textA
        global.get $solve/startsA
        global.get $solve/chO
        local.get $2
        call $~lib/typedarray/Int32Array#__get
        local.get $10
        i32.add
        call $~lib/typedarray/Int32Array#__get
        global.get $solve/spansA
        global.get $solve/chO
        local.get $2
        call $~lib/typedarray/Int32Array#__get
        local.get $10
        i32.add
        call $~lib/typedarray/Int32Array#__get
        call $solve/emit
        local.get $10
        i32.const 1
        i32.add
        local.set $10
        br $for-loop|17
       end
      end
      i32.const 0
      local.set $10
      loop $for-loop|18
       global.get $solve/chI
       local.get $2
       call $~lib/typedarray/Int32Array#__get
       local.get $10
       i32.gt_s
       if
        i32.const 43
        global.get $solve/textB
        global.get $solve/startsB
        global.get $solve/chP
        local.get $2
        call $~lib/typedarray/Int32Array#__get
        local.get $10
        i32.add
        call $~lib/typedarray/Int32Array#__get
        global.get $solve/spansB
        global.get $solve/chP
        local.get $2
        call $~lib/typedarray/Int32Array#__get
        local.get $10
        i32.add
        call $~lib/typedarray/Int32Array#__get
        call $solve/emit
        local.get $10
        i32.const 1
        i32.add
        local.set $10
        br $for-loop|18
       end
      end
      global.get $solve/chO
      local.get $2
      call $~lib/typedarray/Int32Array#__get
      global.get $solve/chD
      local.get $2
      call $~lib/typedarray/Int32Array#__get
      i32.add
      local.set $10
      local.get $2
      i32.const 1
      i32.add
      local.set $2
      br $for-loop|15
     end
    end
    loop $for-loop|19
     local.get $0
     local.get $10
     i32.gt_s
     if
      i32.const 61
      global.get $solve/textA
      global.get $solve/startsA
      local.get $10
      call $~lib/typedarray/Int32Array#__get
      global.get $solve/spansA
      local.get $10
      call $~lib/typedarray/Int32Array#__get
      call $solve/emit
      local.get $10
      i32.const 1
      i32.add
      local.set $10
      br $for-loop|19
     end
    end
    local.get $1
    i32.const 1
    i32.add
    local.set $2
    br $while-continue|13
   end
  end
  global.get $solve/tEmit
  call $solve/now
  local.get $7
  f64.sub
  f64.add
  global.set $solve/tEmit
 )
 (func $solve/solveAll (param $0 i32) (param $1 i32) (result i32)
  (local $2 f64)
  local.get $1
  global.set $solve/inLen
  i32.const 0
  global.set $solve/sPos
  i32.const 0
  global.set $solve/outLen
  i32.const 0
  global.set $solve/casesDone
  i32.const 0
  global.set $solve/haveOld
  i32.const 0
  global.set $solve/haveNew
  i32.const 0
  global.set $solve/textALen
  i32.const 0
  global.set $solve/textBLen
  i32.const 91
  call $solve/outByte
  call $solve/skipWs
  global.get $solve/sPos
  global.get $solve/inLen
  i32.lt_s
  if (result i32)
   global.get $solve/inBuf
   global.get $solve/sPos
   call $~lib/typedarray/Uint8Array#__get
   i32.const 91
   i32.eq
  else
   i32.const 0
  end
  if
   global.get $solve/sPos
   i32.const 1
   i32.add
   global.set $solve/sPos
  end
  call $solve/now
  local.set $2
  loop $while-continue|0
   global.get $solve/sPos
   global.get $solve/inLen
   i32.lt_s
   if
    block $while-break|0
     call $solve/skipWs
     global.get $solve/sPos
     global.get $solve/inLen
     i32.ge_s
     br_if $while-break|0
     global.get $solve/inBuf
     global.get $solve/sPos
     call $~lib/typedarray/Uint8Array#__get
     local.tee $0
     i32.const 93
     i32.eq
     if
      global.get $solve/sPos
      i32.const 1
      i32.add
      global.set $solve/sPos
      br $while-break|0
     end
     local.get $0
     i32.const 123
     i32.eq
     local.get $0
     i32.const 44
     i32.eq
     i32.or
     local.get $0
     i32.const 125
     i32.eq
     i32.or
     if
      global.get $solve/sPos
      i32.const 1
      i32.add
      global.set $solve/sPos
      br $while-continue|0
     end
     local.get $0
     i32.const 34
     i32.eq
     if
      global.get $solve/keyBuf
      global.set $solve/dstBuf
      i32.const 0
      global.set $solve/dstWhich
      call $solve/scanString
      global.set $solve/keyLen
      call $solve/skipWs
      global.get $solve/sPos
      global.get $solve/inLen
      i32.lt_s
      if (result i32)
       global.get $solve/inBuf
       global.get $solve/sPos
       call $~lib/typedarray/Uint8Array#__get
       i32.const 58
       i32.eq
      else
       i32.const 0
      end
      if
       global.get $solve/sPos
       i32.const 1
       i32.add
       global.set $solve/sPos
       call $solve/skipWs
       i32.const 1424
       call $solve/keyIs
       if
        global.get $solve/textA
        global.set $solve/dstBuf
        i32.const 1
        global.set $solve/dstWhich
        call $solve/scanString
        global.set $solve/textALen
        i32.const 1
        global.set $solve/haveOld
       else
        i32.const 1456
        call $solve/keyIs
        if
         global.get $solve/textB
         global.set $solve/dstBuf
         i32.const 2
         global.set $solve/dstWhich
         call $solve/scanString
         global.set $solve/textBLen
         i32.const 1
         global.set $solve/haveNew
        else
         i32.const 1488
         call $solve/keyIs
         i32.eqz
         if
          block $__inlined_func$solve/skipValue$74
           i32.const 0
           local.set $0
           call $solve/skipWs
           global.get $solve/sPos
           global.get $solve/inLen
           i32.ge_s
           br_if $__inlined_func$solve/skipValue$74
           global.get $solve/inBuf
           global.get $solve/sPos
           call $~lib/typedarray/Uint8Array#__get
           local.tee $1
           i32.const 34
           i32.eq
           if
            global.get $solve/keyBuf
            global.set $solve/dstBuf
            i32.const 0
            global.set $solve/dstWhich
            call $solve/scanString
            drop
            br $__inlined_func$solve/skipValue$74
           end
           local.get $1
           i32.const 91
           i32.eq
           local.get $1
           i32.const 123
           i32.eq
           i32.or
           if
            loop $while-continue|01
             global.get $solve/sPos
             global.get $solve/inLen
             i32.lt_s
             if
              global.get $solve/inBuf
              global.get $solve/sPos
              call $~lib/typedarray/Uint8Array#__get
              local.tee $1
              i32.const 34
              i32.eq
              if
               global.get $solve/keyBuf
               global.set $solve/dstBuf
               i32.const 0
               global.set $solve/dstWhich
               call $solve/scanString
               drop
               br $while-continue|01
              end
              local.get $1
              i32.const 91
              i32.eq
              local.get $1
              i32.const 123
              i32.eq
              i32.or
              if
               local.get $0
               i32.const 1
               i32.add
               local.set $0
              else
               local.get $1
               i32.const 93
               i32.eq
               local.get $1
               i32.const 125
               i32.eq
               i32.or
               if
                global.get $solve/sPos
                i32.const 1
                i32.add
                global.set $solve/sPos
                local.get $0
                i32.const 1
                i32.sub
                local.tee $0
                i32.eqz
                br_if $__inlined_func$solve/skipValue$74
                br $while-continue|01
               end
              end
              global.get $solve/sPos
              i32.const 1
              i32.add
              global.set $solve/sPos
              br $while-continue|01
             end
            end
            br $__inlined_func$solve/skipValue$74
           end
           loop $while-continue|1
            global.get $solve/sPos
            global.get $solve/inLen
            i32.lt_s
            if
             global.get $solve/inBuf
             global.get $solve/sPos
             call $~lib/typedarray/Uint8Array#__get
             local.tee $0
             i32.const 125
             i32.eq
             local.get $0
             i32.const 44
             i32.eq
             i32.or
             local.get $0
             i32.const 93
             i32.eq
             i32.or
             i32.eqz
             if
              global.get $solve/sPos
              i32.const 1
              i32.add
              global.set $solve/sPos
              br $while-continue|1
             end
            end
           end
          end
         end
        end
       end
       global.get $solve/haveNew
       i32.const 0
       global.get $solve/haveOld
       select
       if
        global.get $solve/tScan
        call $solve/now
        local.get $2
        f64.sub
        f64.add
        global.set $solve/tScan
        call $solve/solveCase
        call $solve/appendAnswer
        i32.const 0
        global.set $solve/haveOld
        i32.const 0
        global.set $solve/haveNew
        call $solve/now
        local.set $2
       end
      end
      br $while-continue|0
     end
     global.get $solve/sPos
     i32.const 1
     i32.add
     global.set $solve/sPos
     br $while-continue|0
    end
   end
  end
  global.get $solve/tScan
  call $solve/now
  local.get $2
  f64.sub
  f64.add
  global.set $solve/tScan
  i32.const 93
  call $solve/outByte
  global.get $solve/outLen
 )
 (func $solve/outPtr (result i32)
  global.get $solve/outBuf
  i32.load offset=4
 )
 (func $solve/internLines
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  (local $8 i32)
  (local $9 i32)
  (local $10 i32)
  (local $11 i32)
  (local $12 i32)
  (local $13 i32)
  (local $14 i32)
  (local $15 i32)
  (local $16 i32)
  (local $17 i32)
  (local $18 i32)
  (local $19 i32)
  (local $20 i32)
  (local $21 i32)
  (local $22 i32)
  (local $23 i32)
  (local $24 i32)
  (local $25 i32)
  (local $26 i32)
  (local $27 i32)
  (local $28 i32)
  global.get $solve/countA
  global.get $solve/countB
  i32.add
  i32.const 1
  i32.shl
  i32.const 16
  i32.add
  local.set $1
  i32.const 1024
  local.set $0
  loop $while-continue|0
   local.get $0
   local.get $1
   i32.lt_s
   if
    local.get $0
    i32.const 1
    i32.shl
    local.set $0
    br $while-continue|0
   end
  end
  local.get $0
  global.get $solve/tabCap
  i32.ne
  if
   local.get $0
   global.set $solve/tabCap
   i32.const 12
   i32.const 5
   call $~lib/rt/stub/__new
   local.get $0
   i32.const 2
   call $~lib/arraybuffer/ArrayBufferView#constructor
   global.set $solve/tabH1
   i32.const 12
   i32.const 5
   call $~lib/rt/stub/__new
   local.get $0
   i32.const 2
   call $~lib/arraybuffer/ArrayBufferView#constructor
   global.set $solve/tabH2
   i32.const 12
   i32.const 5
   call $~lib/rt/stub/__new
   local.get $0
   i32.const 2
   call $~lib/arraybuffer/ArrayBufferView#constructor
   global.set $solve/tabId
   i32.const 12
   i32.const 4
   call $~lib/rt/stub/__new
   local.get $0
   i32.const 0
   call $~lib/arraybuffer/ArrayBufferView#constructor
   global.set $solve/tabSrc
   i32.const 12
   i32.const 5
   call $~lib/rt/stub/__new
   local.get $0
   i32.const 2
   call $~lib/arraybuffer/ArrayBufferView#constructor
   global.set $solve/tabOff
   i32.const 12
   i32.const 5
   call $~lib/rt/stub/__new
   local.get $0
   i32.const 2
   call $~lib/arraybuffer/ArrayBufferView#constructor
   global.set $solve/tabLen
  end
  global.get $solve/tabId
  local.tee $1
  i32.load offset=4
  local.set $2
  local.get $1
  i32.load offset=8
  i32.const 2
  i32.shr_u
  local.tee $1
  if
   local.get $2
   i32.const -1
   local.get $1
   i32.const 2
   i32.shl
   memory.fill
  end
  local.get $0
  i32.const 1
  i32.sub
  local.set $10
  i32.const 0
  global.set $solve/distinct
  global.get $solve/countA
  global.get $solve/countB
  global.get $solve/countA
  global.get $solve/countB
  i32.gt_s
  select
  local.tee $1
  global.get $solve/aIds
  i32.load offset=8
  i32.const 2
  i32.shr_u
  local.tee $0
  i32.gt_s
  if
   loop $while-continue|01
    local.get $0
    local.get $1
    i32.lt_s
    if
     local.get $0
     i32.const 1
     i32.shl
     local.set $0
     br $while-continue|01
    end
   end
   i32.const 12
   i32.const 5
   call $~lib/rt/stub/__new
   local.get $0
   i32.const 2
   call $~lib/arraybuffer/ArrayBufferView#constructor
   global.set $solve/aIds
   i32.const 12
   i32.const 5
   call $~lib/rt/stub/__new
   local.get $0
   i32.const 2
   call $~lib/arraybuffer/ArrayBufferView#constructor
   global.set $solve/bIds
  end
  global.get $solve/tabH1
  i32.load offset=4
  local.set $11
  global.get $solve/tabH2
  i32.load offset=4
  local.set $12
  global.get $solve/tabId
  i32.load offset=4
  local.set $17
  global.get $solve/tabSrc
  i32.load offset=4
  local.set $13
  global.get $solve/tabOff
  i32.load offset=4
  local.set $14
  global.get $solve/tabLen
  i32.load offset=4
  local.set $15
  global.get $solve/aIds
  i32.load offset=4
  local.set $18
  global.get $solve/bIds
  i32.load offset=4
  local.set $19
  loop $for-loop|1
   local.get $5
   i32.const 2
   i32.lt_s
   if
    global.get $solve/countB
    global.get $solve/countA
    local.get $5
    select
    local.set $20
    global.get $solve/textB
    global.get $solve/textA
    local.get $5
    select
    local.tee $21
    i32.load offset=4
    local.set $9
    global.get $solve/startsB
    global.get $solve/startsA
    local.get $5
    select
    i32.load offset=4
    local.set $22
    global.get $solve/spansB
    global.get $solve/spansA
    local.get $5
    select
    i32.load offset=4
    local.set $23
    local.get $19
    local.get $18
    local.get $5
    select
    local.set $16
    i32.const 0
    local.set $8
    loop $for-loop|2
     local.get $8
     local.get $20
     i32.lt_s
     if
      local.get $9
      local.get $22
      local.get $8
      i32.const 2
      i32.shl
      local.tee $0
      i32.add
      i32.load
      local.tee $6
      local.get $0
      local.get $23
      i32.add
      i32.load
      local.tee $1
      i32.const 3
      i32.mul
      i32.const 2
      i32.shr_s
      i32.add
      i32.add
      i32.load8_u
      i32.const 1
      i32.add
      local.set $0
      local.get $9
      local.get $6
      local.get $1
      i32.const 1
      i32.shr_s
      i32.add
      i32.add
      i32.load8_u
      i32.const 1
      i32.add
      local.set $2
      local.get $9
      local.get $6
      local.get $1
      i32.const 2
      i32.shr_s
      i32.add
      i32.add
      i32.load8_u
      i32.const 1
      i32.add
      local.set $3
      local.get $6
      local.get $9
      i32.add
      i32.load8_u
      i32.const 1
      i32.add
      local.set $4
      local.get $1
      i32.const 1
      i32.gt_s
      if (result i32)
       local.get $9
       local.get $1
       local.get $6
       i32.add
       i32.const 1
       i32.sub
       i32.add
       i32.load8_u
      else
       i32.const 0
      end
      i32.const 1
      i32.add
      local.tee $7
      local.get $0
      i32.const 374761393
      i32.mul
      local.get $2
      i32.const 668265263
      i32.mul
      local.get $3
      i32.const -1028477379
      i32.mul
      local.get $1
      i32.const 1
      i32.add
      i32.const -1640531535
      i32.mul
      local.get $4
      i32.const -2048144777
      i32.mul
      i32.xor
      i32.xor
      i32.xor
      i32.xor
      i32.xor
      local.tee $24
      local.get $24
      i32.const 16
      i32.shr_u
      i32.xor
      i32.const -2048144777
      i32.mul
      local.tee $26
      i32.const -1640531535
      i32.mul
      local.get $4
      local.get $3
      i32.const 668265263
      i32.mul
      local.get $2
      i32.const -1640531535
      i32.mul
      local.get $7
      i32.const -1028477379
      i32.mul
      local.get $0
      i32.const -2048144777
      i32.mul
      i32.xor
      i32.xor
      i32.xor
      i32.xor
      local.tee $0
      local.get $0
      i32.const 16
      i32.shr_u
      i32.xor
      i32.const -1028477379
      i32.mul
      local.tee $25
      i32.xor
      local.get $10
      i32.and
      local.set $7
      loop $for-loop|3
       block $for-break3
        local.get $17
        local.get $7
        i32.const 2
        i32.shl
        local.tee $3
        i32.add
        local.tee $0
        i32.load
        local.tee $24
        i32.const -1
        i32.eq
        if
         local.get $0
         global.get $solve/distinct
         i32.store
         local.get $3
         local.get $11
         i32.add
         local.get $26
         i32.store
         local.get $3
         local.get $12
         i32.add
         local.get $25
         i32.store
         local.get $7
         local.get $13
         i32.add
         local.get $5
         i32.store8
         local.get $3
         local.get $14
         i32.add
         local.get $6
         i32.store
         local.get $3
         local.get $15
         i32.add
         local.get $1
         i32.store
         local.get $16
         local.get $8
         i32.const 2
         i32.shl
         i32.add
         global.get $solve/distinct
         i32.store
         global.get $solve/distinct
         i32.const 1
         i32.add
         global.set $solve/distinct
         br $for-break3
        end
        local.get $3
        local.get $11
        i32.add
        i32.load
        local.get $26
        i32.eq
        if (result i32)
         local.get $3
         local.get $12
         i32.add
         i32.load
         local.get $25
         i32.eq
        else
         i32.const 0
        end
        if (result i32)
         local.get $3
         local.get $15
         i32.add
         i32.load
         local.get $1
         i32.eq
        else
         i32.const 0
        end
        if (result i32)
         local.get $1
         local.set $0
         i32.const 0
         local.set $2
         block $~lib/util/memory/memcmp|inlined.0
          local.get $6
          local.get $21
          i32.load offset=4
          i32.add
          local.tee $4
          local.get $3
          local.get $14
          i32.add
          i32.load
          global.get $solve/textB
          global.get $solve/textA
          local.get $7
          local.get $13
          i32.add
          i32.load8_u
          select
          i32.load offset=4
          i32.add
          local.tee $3
          i32.eq
          br_if $~lib/util/memory/memcmp|inlined.0
          local.get $3
          i32.const 7
          i32.and
          local.get $4
          i32.const 7
          i32.and
          i32.eq
          if
           loop $while-continue|02
            local.get $3
            i32.const 7
            i32.and
            if
             i32.const 0
             local.set $2
             local.get $0
             i32.eqz
             br_if $~lib/util/memory/memcmp|inlined.0
             local.get $3
             i32.load8_u
             local.tee $27
             local.get $4
             i32.load8_u
             local.tee $28
             i32.sub
             local.set $2
             local.get $27
             local.get $28
             i32.ne
             br_if $~lib/util/memory/memcmp|inlined.0
             local.get $0
             i32.const 1
             i32.sub
             local.set $0
             local.get $3
             i32.const 1
             i32.add
             local.set $3
             local.get $4
             i32.const 1
             i32.add
             local.set $4
             br $while-continue|02
            end
           end
           loop $while-continue|1
            local.get $0
            i32.const 8
            i32.ge_u
            if
             local.get $3
             i64.load
             local.get $4
             i64.load
             i64.eq
             if
              local.get $3
              i32.const 8
              i32.add
              local.set $3
              local.get $4
              i32.const 8
              i32.add
              local.set $4
              local.get $0
              i32.const 8
              i32.sub
              local.set $0
              br $while-continue|1
             end
            end
           end
          end
          loop $while-continue|2
           local.get $0
           local.tee $2
           i32.const 1
           i32.sub
           local.set $0
           local.get $2
           if
            local.get $3
            i32.load8_u
            local.tee $27
            local.get $4
            i32.load8_u
            local.tee $28
            i32.sub
            local.set $2
            local.get $27
            local.get $28
            i32.ne
            br_if $~lib/util/memory/memcmp|inlined.0
            local.get $3
            i32.const 1
            i32.add
            local.set $3
            local.get $4
            i32.const 1
            i32.add
            local.set $4
            br $while-continue|2
           end
          end
          i32.const 0
          local.set $2
         end
         local.get $2
         i32.eqz
        else
         i32.const 0
        end
        if
         local.get $16
         local.get $8
         i32.const 2
         i32.shl
         i32.add
         local.get $24
         i32.store
        else
         local.get $7
         i32.const 1
         i32.add
         local.get $10
         i32.and
         local.set $7
         br $for-loop|3
        end
       end
      end
      local.get $8
      i32.const 1
      i32.add
      local.set $8
      br $for-loop|2
     end
    end
    local.get $5
    i32.const 1
    i32.add
    local.set $5
    br $for-loop|1
   end
  end
 )
 (func $solve/dbgSplitOut (result f64)
  global.get $solve/tSplit
 )
 (func $solve/dbgSnakeOut (result i64)
  global.get $solve/dbgSnake
 )
 (func $solve/dbgSearchesOut (result i32)
  global.get $solve/dbgSearches
 )
 (func $solve/dbgSearchOut (result f64)
  global.get $solve/tSearch
 )
 (func $solve/dbgScanOut (result f64)
  global.get $solve/tScan
 )
 (func $solve/dbgLastDOut (result i32)
  global.get $solve/dbgLastD
 )
 (func $solve/dbgInternOut (result f64)
  global.get $solve/tIntern
 )
 (func $solve/dbgFailsOut (result i32)
  global.get $solve/dbgFails
 )
 (func $solve/dbgEscapeOut (result f64)
  global.get $solve/tEscape
 )
 (func $solve/dbgEmitOut (result f64)
  global.get $solve/tEmit
 )
 (func $solve/dbgCellsOut (result i64)
  global.get $solve/dbgCells
 )
 (func $solve/appendAnswer
  (local $0 i32)
  (local $1 i32)
  (local $2 f64)
  (local $3 i32)
  (local $4 i32)
  call $solve/now
  local.set $2
  global.get $solve/casesDone
  i32.const 0
  i32.gt_s
  if
   i32.const 44
   call $solve/outByte
  end
  i32.const 34
  call $solve/outByte
  global.get $solve/patchBuf
  i32.load offset=4
  local.set $3
  loop $while-continue|0
   local.get $0
   global.get $solve/patchLen
   i32.lt_s
   if
    block $while-break|0
     local.get $0
     local.set $1
     loop $while-continue|1
      local.get $1
      global.get $solve/patchLen
      i32.lt_s
      if
       local.get $1
       local.get $3
       i32.add
       i32.load8_u
       local.tee $4
       i32.const 92
       i32.eq
       local.get $4
       i32.const 34
       i32.eq
       i32.or
       local.get $4
       i32.const 32
       i32.lt_u
       i32.or
       i32.eqz
       if
        local.get $1
        i32.const 1
        i32.add
        local.set $1
        br $while-continue|1
       end
      end
     end
     local.get $0
     local.get $1
     i32.lt_s
     if
      local.get $1
      local.get $0
      i32.sub
      local.tee $4
      global.get $solve/outLen
      i32.add
      call $solve/outEnsure
      global.get $solve/outLen
      global.get $solve/outBuf
      i32.load offset=4
      i32.add
      local.get $0
      local.get $3
      i32.add
      local.get $4
      memory.copy
      global.get $solve/outLen
      local.get $4
      i32.add
      global.set $solve/outLen
      local.get $1
      local.set $0
     end
     global.get $solve/patchLen
     local.get $0
     i32.le_s
     br_if $while-break|0
     local.get $0
     local.get $3
     i32.add
     i32.load8_u
     local.tee $1
     i32.const 34
     i32.eq
     if
      i32.const 92
      call $solve/outByte
      i32.const 34
      call $solve/outByte
     else
      local.get $1
      i32.const 92
      i32.eq
      if
       i32.const 92
       call $solve/outByte
       i32.const 92
       call $solve/outByte
      else
       local.get $1
       i32.const 10
       i32.eq
       if
        i32.const 92
        call $solve/outByte
        i32.const 110
        call $solve/outByte
       else
        local.get $1
        i32.const 13
        i32.eq
        if
         i32.const 92
         call $solve/outByte
         i32.const 114
         call $solve/outByte
        else
         local.get $1
         i32.const 9
         i32.eq
         if
          i32.const 92
          call $solve/outByte
          i32.const 116
          call $solve/outByte
         else
          local.get $1
          i32.const 8
          i32.eq
          if
           i32.const 92
           call $solve/outByte
           i32.const 98
           call $solve/outByte
          else
           local.get $1
           i32.const 12
           i32.eq
           if
            i32.const 92
            call $solve/outByte
            i32.const 102
            call $solve/outByte
           else
            i32.const 92
            call $solve/outByte
            i32.const 117
            call $solve/outByte
            i32.const 48
            call $solve/outByte
            i32.const 48
            call $solve/outByte
            local.get $1
            i32.const 4
            i32.shr_u
            local.tee $4
            i32.const 1756
            i32.load
            i32.const 1
            i32.shr_u
            i32.ge_u
            if (result i32)
             i32.const -1
            else
             local.get $4
             i32.const 1
             i32.shl
             i32.const 1760
             i32.add
             i32.load16_u
            end
            call $solve/outByte
            local.get $1
            i32.const 15
            i32.and
            local.tee $1
            i32.const 1756
            i32.load
            i32.const 1
            i32.shr_u
            i32.ge_u
            if (result i32)
             i32.const -1
            else
             local.get $1
             i32.const 1
             i32.shl
             i32.const 1760
             i32.add
             i32.load16_u
            end
            call $solve/outByte
           end
          end
         end
        end
       end
      end
     end
     local.get $0
     i32.const 1
     i32.add
     local.set $0
     br $while-continue|0
    end
   end
  end
  i32.const 34
  call $solve/outByte
  global.get $solve/casesDone
  i32.const 1
  i32.add
  global.set $solve/casesDone
  global.get $solve/tEscape
  call $solve/now
  local.get $2
  f64.sub
  f64.add
  global.set $solve/tEscape
 )
 (func $solve/allocInput (param $0 i32) (result i32)
  i32.const 12
  i32.const 4
  call $~lib/rt/stub/__new
  local.get $0
  i32.const 0
  call $~lib/arraybuffer/ArrayBufferView#constructor
  global.set $solve/inBuf
  local.get $0
  global.set $solve/inLen
  global.get $solve/inBuf
  i32.load offset=4
 )
)
