syntax reset
let g:colors_name = 'nvl'


"highlight CursorIM       gui=reverse
"highlight CursorLineFold guifg=#123131 guibg=#ffffff
"highlight CursorLineSign guifg=#123131 guibg=#ffffff
"highlight lCursor        gui=reverse
"highlight TermCursor     gui=reverse
"highlight Cursor         gui=reverse guifg=bg guibg=fg

highlight! CursorIM       gui=bold guifg=#ff0000 guibg=#ff00ff
highlight! CursorLineFold gui=bold guifg=#ff0000 guibg=#ff00ff
highlight! CursorLineSign gui=bold guifg=#ff0000 guibg=#ff00ff
highlight! lCursor        gui=bold guifg=#ff0000 guibg=#ff00ff
highlight! TermCursor     gui=bold guifg=#ff0000 guibg=#ff00ff
highlight! Cursor         gui=bold guifg=#ff0000 guibg=#ff00ff

highlight Boolean                  guifg=#0d351e
highlight Character                guifg=#0d351e
highlight Comment                   gui=none guifg=#909590
highlight Conceal                  guifg=#102500
highlight Conditional              guifg=#404510
highlight Constant                 guifg=#0d351e
highlight Debug                    guifg=#182518
highlight Define                   guifg=#707538
highlight Deliminator              guifg=#182518
highlight DiagnosticDeprecated      gui=strikethrough guisp=Red
highlight DiagnosticError           guifg=Red
highlight DiagnosticHint            guifg=LightGrey
highlight DiagnosticInfo            guifg=LightBlue
highlight DiagnosticOk              guifg=LightGreen
highlight DiagnosticUnderlineError  gui=none guisp=Red
highlight DiagnosticUnderlineHint   gui=none guisp=LightGrey
highlight DiagnosticUnderlineInfo   gui=none guisp=LightBlue
highlight DiagnosticUnderlineOk     gui=none guisp=LightGreen
highlight DiagnosticUnderlineWarn   gui=none guisp=Orange
highlight DiagnosticWarn            guifg=Orange

highlight DiffAdd                   gui=none guifg=#000000 guibg=#83fcd4
highlight DiffChange                gui=none guifg=#000000 guibg=#fce2c5
highlight DiffDelete                gui=none guifg=#000000 guibg=#ffbc78
highlight DiffText                  gui=none guifg=#000000 guibg=#face00

highlight Directory                guifg=#104540
highlight EndOfBuffer              guifg=#123131 guibg=#ffffff
highlight Error                    guifg=#104540
highlight ErrorMsg                  gui=bold guibg=#e52207 guifg=#ffffff
highlight Exception                guifg=#404510
highlight Float                    guifg=#0d351e
highlight FloatShadow              guibg=Black blend=80
highlight FloatShadowThrough       guibg=Black blend=100
highlight FoldColumn                gui=none guifg=#123131 guibg=#b0beb0
highlight Folded                   guifg=#909590 guibg=#b0beb0
highlight Function                  gui=none guifg=#102500
highlight Identifier               guifg=#186518
highlight Ignore                   guifg=#104540
highlight Include                  guifg=#707538
highlight Keyword              guifg=#404510
highlight Label                guifg=#404510
highlight Macro                guifg=#707538
highlight MatchParen            gui=bold guibg=#ffbe2e guifg=#000000 
highlight ModeMsg               gui=none guifg=#102500
highlight MoreMsg               gui=none guifg=#102500
highlight NonText              guifg=#123131
highlight Normal               guifg=#123131 guibg=#ffffff
highlight Number               guifg=#0d351e
highlight NvimInternalError      guifg=Red guibg=Red
highlight Operator             guifg=#404510
highlight Pmenu                guibg=#b0beb0
highlight PmenuSbar            guifg=#123131
highlight PmenuSel             guifg=#ffffff guibg=#123131
highlight PmenuThumb           guifg=#123131
highlight PreCondit            guifg=#707538
highlight PreProc              guifg=#707538
highlight Question             guifg=#547570
highlight QuickFixLine         guifg=#102500
highlight RedrawDebug           guibg=Yellow
highlight RedrawDebugComposed   guibg=Green
highlight RedrawDebugNormal     gui=reverse
highlight RedrawDebugRecompose  guibg=Red
highlight Repeat               guifg=#404510
highlight Search               guifg=#000000 guibg=#ffbe2e
highlight IncSearch            guifg=#00ff00 guibg=#000000

highlight SignColumn           guifg=#123131
highlight SpecialChar          guifg=#182518
highlight SpecialComments      guifg=#182518
highlight Special              guifg=#182518
highlight SpecialKey            gui=none guifg=#104540
highlight SpellBad              gui=none guisp=#404510
highlight SpellCap              gui=none guisp=#102500
highlight SpellLocal            gui=none guisp=#102500
highlight SpellRare             gui=none guisp=#102500
highlight Statement             gui=none guifg=#404510

highlight StorageClass         guifg=#547570
highlight Structure            guifg=#547570
highlight TabLineFill          guifg=#123131 guibg=#c0cec0
highlight TabLine              guifg=#123131 guibg=#e3f5e1
highlight TabLineSel           guifg=#123131 guibg=#b0beb0
highlight Tag                  guifg=#182518
highlight Terminal             guifg=#123131 guibg=#ffffff
highlight Title                guifg=#404510
highlight Todo                 guifg=#104540
highlight Typedef              guifg=#547570
highlight Type                  gui=none guifg=#547570
highlight Underlined guifg=#104540 gui=none

highlight ColorColumn   guibg=#e3f5e1
highlight LineNr        guifg=#123131 guibg=#e3f5e1
highlight LineNrAbove   guifg=#909590
highlight LineNrBelow   guifg=#404140 guibg=#e3f5e1
highlight CursorLineNr   gui=none guifg=#38380b guibg=#e7f434
highlight CursorColumn   guibg=#e3f5e1
highlight CursorLine     guibg=#e3f5e1
highlight StatusLine    guifg=#38380b guibg=#e7f434 gui=none
highlight StatusLineNC  guifg=#123131 guibg=#ffffff gui=none
highlight VertSplit     guifg=#e3f5e1 guibg=#ffffff gui=none 
highlight Visual        guibg=#e7f434
highlight String        guifg=#0d351e guibg=#c9fbeb

highlight WarningMsg  gui=bold guibg=#ffbe2e guifg=#000000
highlight WildMenu   guifg=#ffffff guibg=#404510
highlight WinBar      gui=none

highlight link @boolean                   Boolean
highlight link @character                 Character
highlight link @character.special         SpecialChar
highlight link @comment                   Comment
highlight link @conditional               Conditional
highlight link @constant.builtin          Special
highlight link @constant                  Constant
highlight link @constant.macro            Define
highlight link @constructor               Special
highlight link @debug                     Debug
highlight link @define                    Define
highlight link Delimiter                  Special
highlight link DiagnosticFloatingError    DiagnosticError
highlight link DiagnosticFloatingHint     DiagnosticHint
highlight link DiagnosticFloatingInfo     DiagnosticInfo
highlight link DiagnosticFloatingOk       DiagnosticOk
highlight link DiagnosticFloatingWarn     DiagnosticWarn
highlight link DiagnosticSignError        DiagnosticError
highlight link DiagnosticSignHint         DiagnosticHint
highlight link DiagnosticSignInfo         DiagnosticInfo
highlight link DiagnosticSignOk           DiagnosticOk
highlight link DiagnosticSignWarn         DiagnosticWarn
highlight link DiagnosticUnnecessary      Comment
highlight link DiagnosticVirtualTextError DiagnosticError
highlight link DiagnosticVirtualTextHint  DiagnosticHint
highlight link DiagnosticVirtualTextInfo  DiagnosticInfo
highlight link DiagnosticVirtualTextOk    DiagnosticOk
highlight link DiagnosticVirtualTextWarn  DiagnosticWarn
highlight link @exception                 Exception
highlight link @field                     Identifier
highlight link FloatBorder                WinSeparator
highlight link @float                     Float
highlight link FloatTitle                 Title
highlight link @function.builtin          Special
highlight link @function                  Function
highlight link @function.macro            Macro
highlight link @include                   Include
highlight link javaScriptBoolean          Boolean
highlight link javaScriptBraces           Function
highlight link javaScriptBranch           Conditional
highlight link javaScriptCharacter        Character
highlight link javaScriptComment          Comment
highlight link javaScriptCommentTodo      Todo
highlight link javaScriptConditional      Conditional
highlight link javaScriptConstant         Label
highlight link javaScriptDebug            Debug
highlight link javaScriptDeprecated       Exception
highlight link javaScriptEmbed            Special
highlight link javaScriptError            Error
highlight link javaScriptException        Exception
highlight link javaScriptFunction         Function
highlight link javaScriptGlobal           Keyword
highlight link javaScriptIdentifier       Identifier
highlight link javaScriptLabel            Label
highlight link javaScriptLineComment      Comment
highlight link javaScriptMember           Keyword
highlight link javaScriptMessage          Keyword
highlight link javaScriptNull             Keyword
highlight link javaScriptNumber           javaScriptValue
highlight link javaScriptOperator         Operator
highlight link javaScriptRegexpString     String
highlight link javaScriptRepeat           Repeat
highlight link javaScriptReserved         Keyword
highlight link javaScriptSpecialCharacter javaScriptSpecial
highlight link javaScriptSpecial          Special
highlight link javaScriptStatement        Statement
highlight link javaScriptStringD          String
highlight link javaScriptStringS          String
highlight link javaScriptStringT          String
highlight link javaScriptType             Type
highlight link javaScrParenError          javaScriptError
highlight link jsxAttribKeyword           jsxAttrib
highlight link jsxAttrib                  Type
highlight link jsxBraces                  Special
highlight link jsxClosePunct              jsxPunct
highlight link jsxCloseString             Comment
highlight link jsxCloseTag                jsxCloseString
highlight link jsxComment                 Comment
highlight link jsxComponentName           Function
highlight link jsxDot                     Operator
highlight link jsxEqual                   Operator
highlight link jsxNamespace               Operator
highlight link jsxOpenPunct               jsxPunct
highlight link jsxPunct                   jsxCloseString
highlight link jsxSpreadOperator          Operator
highlight link jsxString                  String
highlight link jsxTag                     Function
highlight link jsxTagName                 Identifier
highlight link @keyword                   Keyword
highlight link @label                     Label
highlight link @lsp.type.class            Structure
highlight link @lsp.type.comment          Comment
highlight link @lsp.type.decorator        Function
highlight link @lsp.type.enum             Structure
highlight link @lsp.type.enumMember       Constant
highlight link @lsp.type.function         Function
highlight link @lsp.type.interface        Structure
highlight link @lsp.type.macro            Macro
highlight link @lsp.type.method           Function
highlight link @lsp.type.namespace        Structure
highlight link @lsp.type.parameter        Identifier
highlight link @lsp.type.property         Identifier
highlight link @lsp.type.struct           Structure
highlight link @lsp.type.type             Type
highlight link @lsp.type.typeParameter    Typedef
highlight link @lsp.type.variable         Identifier
highlight link @macro                     Macro
highlight link @method                    Function
highlight link MsgSeparator               StatusLine
highlight link @namespace                 Identifier
highlight link NormalFloat                Pmenu
highlight link @number                    Number
highlight link NvimAnd                    NvimBinaryOperator
highlight link NvimArrow                  Delimiter
highlight link NvimAssignment             Operator
highlight link NvimAssignmentWithAddition NvimAugmentedAssignment
highlight link NvimAssignmentWithConcatenation NvimAugmentedAssignment
highlight link NvimAssignmentWithSubtraction   NvimAugmentedAssignment
highlight link NvimAugmentedAssignment         NvimAssignment
highlight link NvimBinaryMinus                 NvimBinaryOperator
highlight link NvimBinaryOperator              NvimOperator
highlight link NvimBinaryPlus                  NvimBinaryOperator
highlight link NvimCallingParenthesis          NvimParenthesis
highlight link NvimColon                       Delimiter
highlight link NvimComma                       Delimiter
highlight link NvimComparison                  NvimBinaryOperator
highlight link NvimComparisonModifier          NvimComparison
highlight link NvimConcat                      NvimBinaryOperator
highlight link NvimConcatOrSubscript           NvimConcat
highlight link NvimContainer                   NvimParenthesis
highlight link NvimCurly                       NvimSubscript
highlight link NvimDict                        NvimContainer
highlight link NvimDivision                    NvimBinaryOperator
highlight link NvimDoubleQuotedBody            NvimStringBody
highlight link NvimDoubleQuotedEscape          NvimStringSpecial
highlight link NvimDoubleQuotedUnknownEscape   NvimInvalidValue
highlight link NvimDoubleQuote                 NvimStringQuote
highlight link NvimEnvironmentName             NvimIdentifier
highlight link NvimEnvironmentSigil            NvimOptionSigil
highlight link NvimFigureBrace                 NvimInternalError
highlight link NvimFloat                       NvimNumber
highlight link NvimIdentifierKey               NvimIdentifier
highlight link NvimIdentifier                  Identifier
highlight link NvimIdentifierName              NvimIdentifier
highlight link NvimIdentifierScopeDelimiter    NvimIdentifier
highlight link NvimIdentifierScope             NvimIdentifier
highlight link NvimInvalidAnd                  NvimInvalidBinaryOperator
highlight link NvimInvalidArrow                NvimInvalidDelimiter
highlight link NvimInvalidAssignment           NvimInvalid
highlight link NvimInvalidAssignmentWithAddition      NvimInvalidAugmentedAssignment
highlight link NvimInvalidAssignmentWithConcatenation NvimInvalidAugmentedAssignment
highlight link NvimInvalidAssignmentWithSubtraction   NvimInvalidAugmentedAssignment
highlight link NvimInvalidAugmentedAssignment         NvimInvalidAssignment
highlight link NvimInvalidBinaryMinus                 NvimInvalidBinaryOperator
highlight link NvimInvalidBinaryOperator              NvimInvalidOperator
highlight link NvimInvalidBinaryPlus                  NvimInvalidBinaryOperator
highlight link NvimInvalidCallingParenthesis          NvimInvalidParenthesis
highlight link NvimInvalidColon                       NvimInvalidDelimiter
highlight link NvimInvalidComma                       NvimInvalidDelimiter
highlight link NvimInvalidComparison                  NvimInvalidBinaryOperator
highlight link NvimInvalidComparisonModifier          NvimInvalidComparison
highlight link NvimInvalidConcat                      NvimInvalidBinaryOperator
highlight link NvimInvalidConcatOrSubscript           NvimInvalidConcat
highlight link NvimInvalidContainer                   NvimInvalidParenthesis
highlight link NvimInvalidCurly                       NvimInvalidSubscript
highlight link NvimInvalidDelimiter                   NvimInvalid
highlight link NvimInvalidDict                        NvimInvalidContainer
highlight link NvimInvalidDivision                    NvimInvalidBinaryOperator
highlight link NvimInvalidDoubleQuotedBody            NvimInvalidStringBody
highlight link NvimInvalidDoubleQuotedEscape          NvimInvalidStringSpecial
highlight link NvimInvalidDoubleQuotedUnknownEscape   NvimInvalidValue
highlight link NvimInvalidDoubleQuote                 NvimInvalidStringQuote
highlight link NvimInvalidEnvironmentName             NvimInvalidIdentifier
highlight link NvimInvalidEnvironmentSigil            NvimInvalidOptionSigil
highlight link NvimInvalidFigureBrace                 NvimInvalidDelimiter
highlight link NvimInvalidFloat                       NvimInvalidNumber
highlight link NvimInvalidIdentifierKey               NvimInvalidIdentifier
highlight link NvimInvalidIdentifier                  NvimInvalidValue
highlight link NvimInvalidIdentifierName              NvimInvalidIdentifier
highlight link NvimInvalidIdentifierScopeDelimiter    NvimInvalidIdentifier
highlight link NvimInvalidIdentifierScope             NvimInvalidIdentifier
highlight link NvimInvalidLambda                      NvimInvalidParenthesis
highlight link NvimInvalid                            Error
highlight link NvimInvalidList                        NvimInvalidContainer
highlight link NvimInvalidMod                         NvimInvalidBinaryOperator
highlight link NvimInvalidMultiplication              NvimInvalidBinaryOperator
highlight link NvimInvalidNestingParenthesis          NvimInvalidParenthesis
highlight link NvimInvalidNot                         NvimInvalidUnaryOperator
highlight link NvimInvalidNumber                      NvimInvalidValue
highlight link NvimInvalidNumberPrefix                NvimInvalidNumber
highlight link NvimInvalidOperator                    NvimInvalid
highlight link NvimInvalidOptionName                  NvimInvalidIdentifier
highlight link NvimInvalidOptionScopeDelimiter        NvimInvalidIdentifierScopeDelimiter
highlight link NvimInvalidOptionScope                 NvimInvalidIdentifierScope
highlight link NvimInvalidOptionSigil                 NvimInvalidIdentifier
highlight link NvimInvalidOr                          NvimInvalidBinaryOperator
highlight link NvimInvalidParenthesis                 NvimInvalidDelimiter
highlight link NvimInvalidPlainAssignment             NvimInvalidAssignment
highlight link NvimInvalidRegister                    NvimInvalidValue
highlight link NvimInvalidSingleQuotedBody            NvimInvalidStringBody
highlight link NvimInvalidSingleQuotedQuote           NvimInvalidStringSpecial
highlight link NvimInvalidSingleQuotedUnknownEscape   NvimInternalError
highlight link NvimInvalidSingleQuote                 NvimInvalidStringQuote
highlight link NvimInvalidSpacing                     ErrorMsg
highlight link NvimInvalidStringBody                  NvimStringBody
highlight link NvimInvalidString                      NvimInvalidValue
highlight link NvimInvalidStringQuote                 NvimInvalidString
highlight link NvimInvalidStringSpecial               NvimStringSpecial
highlight link NvimInvalidSubscriptBracket            NvimInvalidSubscript
highlight link NvimInvalidSubscriptColon              NvimInvalidSubscript
highlight link NvimInvalidSubscript                   NvimInvalidParenthesis
highlight link NvimInvalidTernaryColon                NvimInvalidTernary
highlight link NvimInvalidTernary                     NvimInvalidOperator
highlight link NvimInvalidUnaryMinus                  NvimInvalidUnaryOperator
highlight link NvimInvalidUnaryOperator               NvimInvalidOperator
highlight link NvimInvalidUnaryPlus                   NvimInvalidUnaryOperator
highlight link NvimInvalidValue                       NvimInvalid
highlight link NvimLambda                             NvimParenthesis
highlight link NvimList                               NvimContainer
highlight link NvimMod                                NvimBinaryOperator
highlight link NvimMultiplication                     NvimBinaryOperator
highlight link NvimNestingParenthesis                 NvimParenthesis
highlight link NvimNot                                NvimUnaryOperator
highlight link NvimNumber                             Number
highlight link NvimNumberPrefix                       Type
highlight link NvimOperator                           Operator
highlight link NvimOptionName                         NvimIdentifier
highlight link NvimOptionScopeDelimiter               NvimIdentifierScopeDelimiter
highlight link NvimOptionScope                        NvimIdentifierScope
highlight link NvimOptionSigil                        Type
highlight link NvimOr                                 NvimBinaryOperator
highlight link NvimParenthesis                        Delimiter
highlight link NvimPlainAssignment                    NvimAssignment
highlight link NvimRegister                           SpecialChar
highlight link NvimSingleQuotedBody                   NvimStringBody
highlight link NvimSingleQuotedQuote                  NvimStringSpecial
highlight link NvimSingleQuotedUnknownEscape          NvimInternalError
highlight link NvimSingleQuote                        NvimStringQuote
highlight link NvimSpacing                            Normal
highlight link NvimStringBody                         NvimString
highlight link NvimString                             String
highlight link NvimStringQuote                        NvimString
highlight link NvimStringSpecial                      SpecialChar
highlight link NvimSubscriptBracket                   NvimSubscript
highlight link NvimSubscriptColon                     NvimSubscript
highlight link NvimSubscript                          NvimParenthesis
highlight link NvimTernaryColon                       NvimTernary
highlight link NvimTernary                            NvimOperator
highlight link NvimUnaryMinus                         NvimUnaryOperator
highlight link NvimUnaryOperator                      NvimOperator
highlight link NvimUnaryPlus                          NvimUnaryOperator
highlight link @operator                              Operator
highlight link @parameter                             Identifier
highlight link PmenuExtra                             Pmenu
highlight link PmenuExtraSel                          PmenuSel
highlight link PmenuKind                              Pmenu
highlight link PmenuKindSel                           PmenuSel
highlight link @preproc                               PreProc
highlight link @property                              Identifier
highlight link @punctuation                           Delimiter
highlight link @repeat                                Repeat
highlight link shellbang                              Comment
highlight link SpecialComment                         Special
highlight link @storageclass                          StorageClass
highlight link @string.escape                         SpecialChar
highlight link @string                                String
highlight link @string.special                        SpecialChar
highlight link Substitute                             Search
highlight link @tag                                   Tag
highlight link @text.literal                          Comment
highlight link @text.reference                        Identifier
highlight link @text.title                            Title
highlight link @text.todo                             Todo
highlight link @text.underline                        Underlined
highlight link @text.uri                              Underlined
highlight link tsxAttrib                              Type
highlight link tsxBlockComment                        Comment
highlight link tsxCloseString                         Identifier
highlight link tsxCloseTag                            htmlTag
highlight link tsxCommentInvalid                      Error
highlight link tsxEscJs                               tsxEscapeJs
highlight link tsxIntrinsicTagName                    htmlTagName
highlight link tsxLineComment                         Comment
highlight link tsxNameSpace                           Function
highlight link tsxString                              String
highlight link tsxTag                                 htmlTag
highlight link tsxTagName                             Function
highlight link @type.definition                       Typedef
highlight link @type                                  Type
highlight link typescriptAbstract                     Special
highlight link typescriptAccessibilityModifier        Keyword
highlight link typescriptAliasDeclaration             Identifier
highlight link typescriptAliasKeyword                 Keyword
highlight link typescriptAmbientDeclaration           Special
highlight link typescriptAnimationEvent               Title
highlight link typescriptArrayMethod                  Keyword
highlight link typescriptArrayStaticMethod            Keyword
highlight link typescriptArrowFuncArg                 PreProc
highlight link typescriptArrowFunc                    Type
highlight link typescriptASCII                        Special
highlight link typescriptAssertType                   Keyword
highlight link typescriptAsyncFor                     Keyword
highlight link typescriptAsyncFuncKeyword             Keyword
highlight link typescriptAsyncFunc                    Keyword
highlight link typescriptBlobMethod                   Keyword
highlight link typescriptBOMHistoryMethod             Keyword
highlight link typescriptBOMHistoryProp               Keyword
highlight link typescriptBOM                          Structure
highlight link typescriptBOMLocationMethod            Keyword
highlight link typescriptBOMLocationProp              Keyword
highlight link typescriptBOMNavigatorMethod           Keyword
highlight link typescriptBOMNavigatorProp             Keyword
highlight link typescriptBOMNetworkProp               Keyword
highlight link typescriptBOMWindowCons                Structure
highlight link typescriptBOMWindowEvent               Keyword
highlight link typescriptBOMWindowMethod              Structure
highlight link typescriptBOMWindowProp                Structure
highlight link typescriptBoolean                      Boolean
highlight link typescriptBraces                       Function
highlight link typescriptBranch                       Conditional
highlight link typescriptCacheMethod                  Keyword
highlight link typescriptCall                         PreProc
highlight link typescriptCase                         Conditional
highlight link typescriptCastKeyword                  Special
highlight link typescriptClassExtends                 Keyword
highlight link typescriptClassKeyword                 Keyword
highlight link typescriptClassStatic                  StorageClass
highlight link typescriptComment                      Comment
highlight link typescriptCommentTodo                  Todo
highlight link typescriptConditionalElse              Conditional
highlight link typescriptConditional                  Conditional
highlight link typescriptConsoleMethod                Keyword
highlight link typescriptConstraint                   Keyword
highlight link typescriptConstructor                  Keyword
highlight link typescriptConstructorType              Function
highlight link typescriptConstructSignature           Identifier
highlight link typescriptCryptoGlobal                 Structure
highlight link typescriptCryptoMethod                 Keyword
highlight link typescriptCryptoProp                   Keyword
highlight link typescriptCSSEvent                     Title
highlight link typescriptDatabaseEvent                Title
highlight link typescriptDateMethod                   Keyword
highlight link typescriptDateStaticMethod             Keyword
highlight link typescriptDecorator                    Special
highlight link typescriptDefault                      typescriptCase
highlight link typescriptDestructureLabel             Function
highlight link typescriptDestructureString            String
highlight link typescriptDestructureVariable          PreProc
highlight link typescriptDocComment                   Comment
highlight link typescriptDocEventRef                  Function
highlight link typescriptDocNamedParamType            Type
highlight link typescriptDocNGParam                   typescriptDocParam
highlight link typescriptDocNotation                  SpecialComment
highlight link typescriptDocNumParam                  Function
highlight link typescriptDocParam                     Function
highlight link typescriptDocParamName                 Type
highlight link typescriptDocParamType                 Type
highlight link typescriptDocTags                      SpecialComment
highlight link typescriptDocumentEvent                Title
highlight link typescriptDOMDocMethod                 Keyword
highlight link typescriptDOMDocProp                   Keyword
highlight link typescriptDOMElemAttrs                 Keyword
highlight link typescriptDOMElemFuncs                 Keyword
highlight link typescriptDOMEventCons                 Structure
highlight link typescriptDOMEventMethod               Keyword
highlight link typescriptDOMEventProp                 Keyword
highlight link typescriptDOMEventTargetMethod         Keyword
highlight link typescriptDOMFormMethod                Keyword
highlight link typescriptDOMFormProp                  Keyword
highlight link typescriptDOMMutationEvent             Title
highlight link typescriptDOMNodeMethod                Keyword
highlight link typescriptDOMNodeProp                  Keyword
highlight link typescriptDOMNodeType                  Keyword
highlight link typescriptDOMStorage                   Keyword
highlight link typescriptDOMStorageMethod             Keyword
highlight link typescriptDOMStorageProp               Keyword
highlight link typescriptDOMStyle                     Keyword
highlight link typescriptDragEvent                    Title
highlight link typescriptElementEvent                 Title
highlight link typescriptEncodingGlobal               Structure
highlight link typescriptEncodingMethod               Keyword
highlight link typescriptEncodingProp                 Keyword
highlight link typescriptEndColons                    Exception
highlight link typescriptEnumKeyword                  Identifier
highlight link typescriptES6MapMethod                 Keyword
highlight link typescriptES6MapProp                   Keyword
highlight link typescriptES6SetMethod                 Keyword
highlight link typescriptES6SetProp                   Keyword
highlight link typescriptEventString                  String
highlight link typescriptExceptions                   Special
highlight link typescriptExport                       Special
highlight link typescriptExportType                   Special
highlight link typescriptFileListMethod               Keyword
highlight link typescriptFileMethod                   Keyword
highlight link typescriptFileReaderMethod             Keyword
highlight link typescriptFileReaderProp               Keyword
highlight link typescriptFocusEvent                   Title
highlight link typescriptFormEvent                    Title
highlight link typescriptForOperator                  Repeat
highlight link typescriptFrameEvent                   Title
highlight link typescriptFuncArg                      PreProc
highlight link typescriptFuncComma                    Operator
highlight link typescriptFuncKeyword                  Keyword
highlight link typescriptFuncName                     Function
highlight link typescriptFunctionMethod               Keyword
highlight link typescriptFuncTypeArrow                Function
highlight link typescriptFuncType                     Special
highlight link typescriptGeolocationMethod            Keyword
highlight link typescriptGlobal                       Structure
highlight link typescriptGlobalMethod                 Structure
highlight link typescriptHeadersMethod                Keyword
highlight link typescriptIdentifier                   Structure
highlight link typescriptImport                       Special
highlight link typescriptImportType                   Special
highlight link typescriptInputDeviceEvent             Title
highlight link typescriptInterfaceExtends             Keyword
highlight link typescriptInterfaceKeyword             Keyword
highlight link typescriptInterfaceName                Function
highlight link typescriptIntlMethod                   Keyword
highlight link typescriptJSONStaticMethod             Keyword
highlight link typescriptKeywordOp                    Identifier
highlight link typescriptLabel                        Label
highlight link typescriptLineComment                  Comment
highlight link typescriptMagicComment                 SpecialComment
highlight link typescriptMappedIn                     Special
highlight link typescriptMathStaticMethod             Keyword
highlight link typescriptMathStaticProp               Keyword
highlight link typescriptMediaEvent                   Title
highlight link typescriptMember                       Function
highlight link typescriptMenuEvent                    Title
highlight link typescriptMessage                      Keyword
highlight link typescriptMethodAccessor               Operator
highlight link typescriptModule                       Special
highlight link typescriptNetworkEvent                 Title
highlight link typescriptNodeGlobal                   Structure
highlight link typescriptNull                         Boolean
highlight link typescriptNumber                       Number
highlight link typescriptNumberMethod                 Keyword
highlight link typescriptNumberStaticMethod           Keyword
highlight link typescriptNumberStaticProp             Keyword
highlight link typescriptObjectAsyncKeyword           Keyword
highlight link typescriptObjectLabel                  typescriptLabel
highlight link typescriptObjectMethod                 Keyword
highlight link typescriptObjectStaticMethod           Keyword
highlight link typescriptOperator                     Identifier
highlight link typescriptOptionalMark                 PreProc
highlight link typescriptParamImpl                    PreProc
highlight link typescriptParens                       Normal
highlight link typescriptPaymentAddressProp           Keyword
highlight link typescriptPaymentEvent                 Keyword
highlight link typescriptPaymentMethod                Keyword
highlight link typescriptPaymentProp                  Keyword
highlight link typescriptPaymentResponseMethod        Keyword
highlight link typescriptPaymentResponseProp          Keyword
highlight link typescriptPaymentShippingOptionProp    Keyword
highlight link typescriptPredefinedType               Type
highlight link typescriptProgressEvent                Title
highlight link typescriptPromiseMethod                Keyword
highlight link typescriptPromiseStaticMethod          Keyword
highlight link typescriptPrototype                    Type
highlight link typescriptProxyAPI                     Keyword
highlight link typescriptReadonlyArrayKeyword         Keyword
highlight link typescriptReadonlyModifier             Keyword
highlight link typescriptReflectMethod                Keyword
highlight link typescriptRef                          Include
highlight link typescriptRegExpMethod                 Keyword
highlight link typescriptRegExpProp                   Keyword
highlight link typescriptRegExpStaticProp             Keyword
highlight link typescriptRegexpString                 String
highlight link typescriptRepeat                       Repeat
highlight link typescriptRequestMethod                Keyword
highlight link typescriptRequestProp                  Keyword
highlight link typescriptReserved                     Error
highlight link typescriptResourceEvent                Title
highlight link typescriptResponseMethod               Keyword
highlight link typescriptResponseProp                 Keyword
highlight link typescriptScriptEvent                  Title
highlight link typescriptSensorEvent                  Title
highlight link typescriptServiceWorkerEvent           Title
highlight link typescriptServiceWorkerMethod          Keyword
highlight link typescriptServiceWorkerProp            Keyword
highlight link typescriptSessionHistoryEvent          Title
highlight link typescriptSpecial                      Special
highlight link typescriptStatementKeyword             Statement
highlight link typescriptStorageEvent                 Title
highlight link typescriptString                       String
highlight link typescriptStringLiteralType            String
highlight link typescriptStringMember                 String
highlight link typescriptStringMethod                 Keyword
highlight link typescriptStringProperty               String
highlight link typescriptStringStaticMethod           Keyword
highlight link typescriptSubtleCryptoMethod           Keyword
highlight link typescriptSVGEvent                     Title
highlight link typescriptSymbols                      Normal
highlight link typescriptSymbolStaticMethod           Keyword
highlight link typescriptSymbolStaticProp             Keyword
highlight link typescriptTabEvent                     Title
highlight link typescriptTemplate                     String
highlight link typescriptTemplateLiteralType          String
highlight link typescriptTemplateSB                   Label
highlight link typescriptTestGlobal                   Function
highlight link typescriptTextEvent                    Title
highlight link typescriptTouchEvent                   Title
highlight link typescriptTry                          Special
highlight link typescriptTupleLable                   Label
highlight link typescriptType                         Type
highlight link typescriptTypeParameter                Identifier
highlight link typescriptTypeQuery                    Keyword
highlight link typescriptTypeReference                Identifier
highlight link typescriptUncategorizedEvent           Title
highlight link typescriptUnion                        Operator
highlight link typescriptUpdateEvent                  Title
highlight link typescriptURLStaticMethod              Keyword
highlight link typescriptURLUtilsProp                 Keyword
highlight link typescriptUserDefinedType              Keyword
highlight link typescriptValueChangeEvent             Title
highlight link typescriptVariable                     Identifier
highlight link typescriptViewEvent                    Title
highlight link typescriptWebsocketEvent               Title
highlight link typescriptWindowEvent                  Title
highlight link typescriptXHRGlobal                    Structure
highlight link typescriptXHRMethod                    Keyword
highlight link typescriptXHRProp                      Keyword
highlight link @variable                              Identifier
highlight link Whitespace                             NonText
highlight link WinBarNC                               WinBar
highlight link WinSeparator                           VertSplit
