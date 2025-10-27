#!/usr/bin/node

import {readFileSync, writeFileSync} from 'node:fs'
import {parse, Lang} from '@ast-grep/napi'
import _k from './kind_cs.js'
import {delta, _rdx, read_stdin} from '../util.js'

;(async _f => {
  let src;

  if(_f !== undefined) {
    src = readFileSync(_f, 'utf-8')
  } else {
    src = await read_stdin(process.stdin)
  }

  const root = parse(Lang.CSharp, src).root()

  const cm = [
    root.findAll(_k.comment),
    root.findAll(_k.preproc_region),
    root.findAll(_k.preproc_endregion),
  ].flat()

  let out = src
  if (cm.length !== 0) {
    out = cm.reduce(_rdx, src.split('')).join('').replaceAll(delta, '')
  }

  if (_f === undefined) {
    process.stdout.write(out)
  } else {
    writeFileSync(_f, out)
  }
})(process.argv[2])
