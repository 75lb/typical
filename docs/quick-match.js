const quickMatch = new Map()

/* Potentially writes to the block if patterns are matched within the blockString */
quickMatch.process = function (block, blockString) {
  for (const [re, f] of quickMatch.entries()) {
    if (re.test(blockString)) {
      const matches = re.exec(blockString)
      if (matches) {
        f(block, matches)
        blockString = blockString.replace(re, '')
      }
    }
  }
  return blockString
}

quickMatch.set(/\[boolFunc\]/, function boolFunc (block, matches) {
  block.content.data ||= {}
  block.content.data.codeType = 'Function'
  block.content.data.returns = 'boolean'
})

quickMatch.set(/¬\s*([\w> ]+)\s*¬/, function breadcrumb (block, matches) {
  const ids = matches[1].split(' > ')
  if (ids.length === 1) {
    block.id = ids[0].trim()
  } else if (ids.length === 2) {
    block.parentId = ids[0].trim()
    block.id = ids[1].trim()
  } else {
    throw new Error('Invalid breadcrumb: ' + matches[1])
  }
})

quickMatch.set(/\[P1\]/, function params1 (block, matches) {
  block.content.params = `Param | Type | Description
---   | ---  | ---
input | *    | The input to test`
})

quickMatch.toJSON = function () {
  return 'Typical quickMatch'
}

export default quickMatch
