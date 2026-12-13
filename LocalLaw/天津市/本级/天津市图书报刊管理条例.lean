import Std

/- 《天津市图书报刊管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2016-03-30，施行日 2016-03-30
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
-/

namespace LocalLaw.«天津市».«本级».«天津市图书报刊管理条例»

/- 原文
第二十条　准印证按一种内部资料一证的原则核发，一次性使用有效。
-/

/- 内部资料准印证核发与使用次数。一种资料一证，且证件仅一次有效 -/
def internalPublicationPermitUse (onePublicationCovered onePermitIssued alreadyUsed : Bool) : Bool :=
  onePublicationCovered && onePermitIssued && !alreadyUsed

theorem internalPublicationPermitUseBoundary :
    internalPublicationPermitUse true true false = true ∧ internalPublicationPermitUse true true true = false := by decide

example : internalPublicationPermitUse true true false = true := by decide
example : internalPublicationPermitUse true true true = false := by decide

end LocalLaw.«天津市».«本级».«天津市图书报刊管理条例»
