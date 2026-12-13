import Std

/- 《昆明市旅游业监察条例》
昆明市人民代表大会常务委员会 · 索引公布日 2019-08-07，施行日 2019-08-07
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市旅游业监察条例»

/- 原文
第八条　旅游业监察采用年度审查、日常检查、联合检查、电子信息检查和案件专查等方式。
-/

/- 旅游监察列明方式。旅游业监察可采用年度审查、日常检查、联合检查、电子信息检查和案件专查 -/
def tourismInspectionMethods (tourismOversight annualReview routineCheck jointCheck informationCheck caseSpecificCheck : Bool) : Bool :=
  tourismOversight && (annualReview || routineCheck || jointCheck || informationCheck || caseSpecificCheck)

theorem tourismInspectionMethodsBoundary :
    tourismInspectionMethods true true true true true true = true ∧ tourismInspectionMethods false true true true true true = false := by decide

example : tourismInspectionMethods true true true true true true = true := by decide
example : tourismInspectionMethods false true true true true true = false := by decide

end LocalLaw.«云南省».«昆明市».«昆明市旅游业监察条例»
