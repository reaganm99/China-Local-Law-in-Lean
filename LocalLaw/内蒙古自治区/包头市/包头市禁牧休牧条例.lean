import Std

/- 《包头市禁牧休牧条例》
包头市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc8be076e1
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市禁牧休牧条例»

/- 原文
第十六条　违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国草原法》、《中华人民共和国森林法》、《内蒙古自治区草畜平衡和禁牧休牧条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 适用已有具体处罚规定。须存在本条例所定违法行为，且有关法律法规对该行为已有具体处罚规定 -/
def appliesExistingPenalty (violatesOrdinance hasApplicableSpecificPenalty : Bool) : Bool :=
  violatesOrdinance && hasApplicableSpecificPenalty

theorem externalPenaltyRequiresSpecificProvision (violatesOrdinance : Bool) :
    appliesExistingPenalty violatesOrdinance false = false := by
  simp [appliesExistingPenalty]

example : appliesExistingPenalty true true = true := by decide
example : appliesExistingPenalty true false = false := by decide
example : appliesExistingPenalty false true = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市禁牧休牧条例»
