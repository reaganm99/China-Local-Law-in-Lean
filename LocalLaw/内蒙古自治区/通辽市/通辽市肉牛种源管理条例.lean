import Std

/- 《通辽市肉牛种源管理条例》
通辽市人民代表大会常务委员会 · 索引公布日 2026-09-20，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118ede9977f3b
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市肉牛种源管理条例»

/- 原文
第十八条　违反本条例规定的行为，《中华人民共和国畜牧法》、《中华人民共和国动物防疫法》、《中华人民共和国广告法》等有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 处罚规定的适用。行为违反本条例且有关法律、法规已有具体处罚规定时，从其规定。 -/
def appliesExistingPenaltyRule (violatesOrdinance hasSpecificPenalty : Bool) : Bool :=
  violatesOrdinance && hasSpecificPenalty

theorem existingPenaltyRuleAppliesWhenBothConditionsHold
    (violatesOrdinance hasSpecificPenalty : Bool) :
    appliesExistingPenaltyRule violatesOrdinance hasSpecificPenalty = true ↔
      violatesOrdinance = true ∧ hasSpecificPenalty = true := by
  cases violatesOrdinance <;> cases hasSpecificPenalty <;>
    decide

example : appliesExistingPenaltyRule true true = true := by decide
example : appliesExistingPenaltyRule true false = false := by decide
example : appliesExistingPenaltyRule false true = false := by decide

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市肉牛种源管理条例»
