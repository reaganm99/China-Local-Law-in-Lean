import Std

/- 《滁州市人民代表大会及其常务委员会立法程序规定》
滁州市人民代表大会 · 施行日 2016-05-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326
-/

namespace LocalLaw.«安徽省».«滁州市».«滁州市人民代表大会及其常务委员会立法程序规定»

/- 原文
第一条　根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《安徽省人民代表大会及其常务委员会立法条例》，结合本市实际，制定本规定。
-/

/- 制定依据。记录三项制定依据与本市实际。 -/
def localContextRequiredRule (legislation organization provincial localContext : Bool) : Bool :=
  legislation && organization && provincial && localContext

theorem localContextRequired (a b c : Bool) :
    localContextRequiredRule a b c false = false := by
  simp [localContextRequiredRule]

example : localContextRequiredRule true true true true = true := by decide
example : localContextRequiredRule true false true true = false := by decide

/- 原文
第二条　本规定适用于市人民代表大会及其常务委员会制定、修改、解释和废止法规的活动。
-/

/- 适用范围。市人大或其常委会进行法规制定、修改、解释、废止时纳入适用。 -/
def specifiedBodyRequiredRule (specifiedBody enact amend interpret repeal : Bool) : Bool :=
  specifiedBody && (enact || amend || interpret || repeal)

theorem specifiedBodyRequired (a b c d : Bool) :
    specifiedBodyRequiredRule false a b c d = false := by
  simp [specifiedBodyRequiredRule]

example : specifiedBodyRequiredRule true false false false true = true := by decide
example : specifiedBodyRequiredRule true false false false false = false := by decide

/- 原文
第二十条　常务委员会分组审议法规案时，应全文宣读法规草案或法规草案修改文本；提交常务委员会表决的法规草案表决稿，在表决前应在全体会议上全文宣读。
-/

/- 全文宣读。分组审议环节与全体会议表决前分别核对全文宣读。 -/
def preVoteReadingRequiredRule (groupReview submitted groupRead plenaryReadBeforeVote : Bool) : Bool :=
  (!groupReview || groupRead) && (!submitted || plenaryReadBeforeVote)

theorem preVoteReadingRequired (read : Bool) :
    preVoteReadingRequiredRule true true read false = false := by
  simp [preVoteReadingRequiredRule]

example : preVoteReadingRequiredRule true true true true = true := by decide
example : preVoteReadingRequiredRule true true false true = false := by decide

end LocalLaw.«安徽省».«滁州市».«滁州市人民代表大会及其常务委员会立法程序规定»
