import Std

/- 《乌海市地下水保护条例》
乌海市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
-/

namespace LocalLaw.«内蒙古自治区».«乌海市».«乌海市地下水保护条例»

/- 原文
第十六条　禁止利用无防渗漏措施的沟渠、坑塘等输送或者贮存含有毒有害污染物的废水、含病原体的污水和其他废弃物。
-/

/- 含有毒有害污染物废水支路。以借助沟渠、坑塘等输送或贮存该类废水且相应设施未采取防渗漏措施为禁止条件 -/
def wastewaterConductBarred
    (coveredFacility containsToxicPollutants conveys stores hasSeepageControl : Bool) : Bool :=
  coveredFacility && containsToxicPollutants && (conveys || stores) && !hasSeepageControl

theorem coveredWastewaterConduct (conveys stores : Bool) :
    wastewaterConductBarred true true conveys stores false = (conveys || stores) ∧
    wastewaterConductBarred true true conveys stores true = false := by
  cases conveys <;> cases stores <;> decide

example : wastewaterConductBarred true true false true false = true := by decide
example : wastewaterConductBarred true true true false true = false := by decide

/- 原文
第二十五条　违反本条例规定的行为，《中华人民共和国生态环境法典》和有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 具体处罚规定的转致。行为违反本条例，且生态环境法典或有关法律、法规已有具体处罚规定时，从其规定 -/
def followSpecificPenalty
    (violatesOrdinance codeSpecifiesPenalty otherLawSpecifiesPenalty : Bool) : Bool :=
  violatesOrdinance && (codeSpecifiesPenalty || otherLawSpecifiesPenalty)

theorem specificPenaltySources (codeRule otherRule : Bool) :
    followSpecificPenalty true codeRule otherRule = (codeRule || otherRule) ∧
    followSpecificPenalty false codeRule otherRule = false := by
  cases codeRule <;> cases otherRule <;> decide

example : followSpecificPenalty true false true = true := by decide
example : followSpecificPenalty false true true = false := by decide

end LocalLaw.«内蒙古自治区».«乌海市».«乌海市地下水保护条例»
