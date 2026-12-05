from bril import Code
from types import Graph, BasicBlock, is_control_passing

def buildx(instructions: List[Code]) raises -> Graph:
  var label = "main"
  var block_count = 1
  var g = Graph()
  var group: List[Code] = []

  g.add_node(label)

  # build graph nodes.
  for code in instructions:
    if code.is_label():
      g.add_node(code.label().name())

  # map instructions to nodes.
  for code in instructions:
    if code.is_instr():
      var instruction = code.instr().copy()
      group.append(instruction.copy())

      if is_control_passing(instruction.op):
        g.add(
          label,
          BasicBlock(
            name = "blk-{}".format(block_count),
            instructions = group^,
            dest = instruction.labels.copy(),
          )
        )
        block_count += 1
        group = []
    else:
      # handles fallthrough scenarios where a block does not
      # terminate with a control flow, so execution just moves
      # to next label
      if len(group) != 0:
        var fallthrough_label: List[String] = [code.label().name()]
        g.add(
          label,
          BasicBlock(
            name = "blk-{}".format(block_count),
            instructions = group^,
            dest = fallthrough_label.copy()
          )
        )
        block_count += 1
      group = []
      label = code.label().name()

  # insert last block
  g.add(
    label,
    BasicBlock(
      name = "blk-{}".format(block_count),
      instructions = group^,
    )
  )
  return g^
