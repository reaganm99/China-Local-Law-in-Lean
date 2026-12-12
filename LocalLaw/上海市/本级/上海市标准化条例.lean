import Std

/- 《上海市标准化条例》
上海市人民代表大会常务委员会 · 索引公布日 2019-07-25，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
-/

namespace LocalLaw.«上海市».«上海市标准化条例»

/- 原文
第二十五条　本市推行"上海标准"标识制度。本市制定的地方标准、团体标准、企业标准，经自愿申请和第三方机构评价，符合国内领先、国际先进要求的，可以在标准文本上使用"上海标准"标识。
"上海标准"评价的技术规范，由市标准化行政主管部门指导第三方机构制定。
-/

/- 第一款，地方标准、团体标准、企业标准使用标识。本市制定的三类标准经自愿申请及第三方评价，符合国内领先和国际先进要求，可以在标准文本上使用标识。 -/
inductive StandardKind where
  | local | association | enterprise | other

def mayUseShanghaiMark (kind : StandardKind)
    (madeInShanghai applied evaluated domesticLeading internationalAdvanced : Bool) : Bool :=
  match kind with
  | .local | .association | .enterprise =>
    madeInShanghai && applied && evaluated && domesticLeading && internationalAdvanced
  | .other => false

theorem missingApplicationPrecludesMark (kind : StandardKind) :
    mayUseShanghaiMark kind true false true true true = false := by
  cases kind <;> decide

example : mayUseShanghaiMark .enterprise true true true true true = true := by decide
example : mayUseShanghaiMark .association true true true true false = false := by decide
example : mayUseShanghaiMark .other true true true true true = false := by decide

end LocalLaw.«上海市».«上海市标准化条例»
