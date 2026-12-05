from bril import Code, parse_bril
from dce import dce
from std.io.file import open
from cfg import buildx

def main() raises:
  var file = open("/dev/stdin", "r")
  var raw_content = file.read()
  var program = parse_bril(raw_content)
  var instructions = program.functions[0].instrs.copy()

  # control-flow-algorithm
  var cfg = buildx(instructions)

  # run dead-code elimination algorithm
  var result: List[Code]
  while True:
    __match dce(instructions):
      case (instr, changed):
        if changed:
          continue
        else:
          result = instr.copy()
          break
  print(result)
