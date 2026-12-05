from types import Code
from std.collections import Set

# Simple dead code elimination program
def dce(mut instructions: List[Code]) -> Tuple[List[Code], Bool]:
  var used_args: Set[String] = Set[String]()
  var changed: Bool = False

  # 1. Find all used instructions
  for code in instructions:
    if code.is_instr():
      var instruction = code.instr().copy()
      for i in instruction.args:
        used_args.add(i)

  # remove all unsed instructions
  # TODO: work on unreachable instructions
  for idx, code in enumerate(instructions):
    if code.is_instr():
      var instruction = code.instr().copy()
      if instruction.dest and instruction.dest.value() not in used_args:
        _ = instructions.pop(idx)
        changed = True

  return (instructions.copy(), changed)
