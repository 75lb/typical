#!/usr/bin/bash

dcdoc io-read \
        --inputs index.js test/test.js \
      replace \
      dcdoc-parse \
        --blocks ~/Documents/dcdoc-zone/dcdoc/parse/lib/block/short.js ~/Documents/dcdoc-zone/dcdoc/parse/lib/block/test.js \
        --quick-match ~/Documents/dcdoc-zone/dcdoc/parse/lib/quick-match.js \
      --json \
      > docs/template-data.json

dcdoc io-read \
        --inputs index.js test/test.js \
      replace \
      dcdoc-parse \
        --blocks ~/Documents/dcdoc-zone/dcdoc/parse/lib/block/short.js ~/Documents/dcdoc-zone/dcdoc/parse/lib/block/test.js \
        --quick-match ~/Documents/dcdoc-zone/dcdoc/parse/lib/quick-match.js \
      array-to-tree \
      --json \
      > docs/template-tree.json

# exit 0

dcdoc io-read \
        --inputs index.js test/test.js \
      replace \
      dcdoc-parse \
        --blocks ~/Documents/dcdoc-zone/dcdoc/parse/lib/block/short.js ~/Documents/dcdoc-zone/dcdoc/parse/lib/block/test.js \
        --quick-match ~/Documents/dcdoc-zone/dcdoc/parse/lib/quick-match.js \
      array-to-tree \
      render-tree \
        --registry ~/Documents/dcdoc-zone/dcdoc/short-block-tree/index.js \
        --type-template block-short BlockTree \
        --var baseLevel 0 \
      insert-into-template \
        --template docs/readme.template \
      body-to-stdout \
      > readme.md
