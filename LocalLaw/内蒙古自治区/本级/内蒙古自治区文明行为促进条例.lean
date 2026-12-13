import Std

/- 《内蒙古自治区文明行为促进条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2020-09-23，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区文明行为促进条例»

/- 原文
第四十六条　违反本条例规定，《中华人民共和国治安管理处罚法》等法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 行政处罚依据的衔接。违反本条例且其他法律、法规已有具体处罚规定时适用该规定 -/
def existingPenaltyApplies (violatesOrdinance hasSpecificPenalty : Bool) : Bool :=
  violatesOrdinance && hasSpecificPenalty

theorem existingPenaltyApplies_iff (violatesOrdinance hasSpecificPenalty : Bool) :
    existingPenaltyApplies violatesOrdinance hasSpecificPenalty = true ↔
      violatesOrdinance = true ∧ hasSpecificPenalty = true := by
  cases violatesOrdinance <;> cases hasSpecificPenalty <;> decide

example : existingPenaltyApplies true true = true := by decide
example : existingPenaltyApplies true false = false := by decide
example : existingPenaltyApplies false true = false := by decide

/- 原文
第五十七条　违反本条例规定实施不文明行为，当事人主动消除或者减轻违法行为危害后果的，应当依法从轻、减轻处罚；违法行为轻微并及时纠正，没有造成危害后果的，不予行政处罚。
违反本条例规定实施不文明行为，当事人自愿参加社会服务的，可以依法从轻、减轻处罚。社会服务的具体实施办法，由自治区人民政府制定。
违反本条例规定实施不文明行为，拒不改正或者多次违反的，有关行政执法部门可以在法律、法规规定的行政处罚幅度范围内从重处罚。
-/

/- 第一款后句的不予行政处罚。违反本条例实施不文明行为且行为轻微、及时纠正、没有危害后果时不予行政处罚 -/
def noAdministrativePenalty (violatesOrdinance minor correctedInTime hasHarm : Bool) : Bool :=
  violatesOrdinance && minor && correctedInTime && !hasHarm

theorem noAdministrativePenalty_requiresCorrectionAndNoHarm
    (violatesOrdinance minor correctedInTime hasHarm : Bool)
    (qualifies : noAdministrativePenalty violatesOrdinance minor correctedInTime hasHarm = true) :
    correctedInTime = true ∧ hasHarm = false := by
  cases violatesOrdinance <;> cases minor <;> cases correctedInTime <;> cases hasHarm <;>
    simp_all [noAdministrativePenalty]

example : noAdministrativePenalty true true true false = true := by decide
example : noAdministrativePenalty true true false false = false := by decide
example : noAdministrativePenalty true true true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区文明行为促进条例»
