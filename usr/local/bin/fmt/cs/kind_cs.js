import {kind, Lang} from '@ast-grep/napi'

const o = Object.fromEntries(
  ['comment', 'ERROR', 'preproc_region', 'preproc_endregion'].map(e => [
    e,
    kind(Lang.CSharp, e)
  ])
)

export {
  o as default
}
