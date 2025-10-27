#!/usr/bin/node

import {readFileSync, writeFileSync} from 'node:fs'
import {parse, Lang} from '@ast-grep/napi'
import {read_stdin} from '../util.js'

;(async _f => {
  let src;

  if(_f !== undefined) {
    src = readFileSync(_f, 'utf-8')
  } else {
    src = await read_stdin(process.stdin)
  }

  const root = parse(Lang.Tsx, src).root()

  const exp = root.findAll('export {$$$X}')

  let out = src

  if (exp.length === 1) {
    const r = exp[0].range()
    const fl = n => n.kind() === 'export_specifier'
    const mp = n => n.text()

    out = src.slice(0, r.start.index) +
    `export {
  ${exp[0].getMultipleMatches('X').filter(fl).map(mp).join(',\n  ')}
}` +
    (exp[0].field('source') !== null
      ? ' from ' + exp[0].field('source').text()
      : '') +
    src.slice(r.end.index)
  }

  if (_f === undefined) {
    process.stdout.write(out)
  } else {
    writeFileSync(_f, out)
  }
})(process.argv[2])
