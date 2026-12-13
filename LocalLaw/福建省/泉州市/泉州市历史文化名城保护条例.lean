import Std

/- 《泉州市历史文化名城保护条例》
泉州市人民代表大会常务委员会 · 索引公布日 2021-11-01，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
-/

namespace LocalLaw.«福建省».«泉州市».«泉州市历史文化名城保护条例»

/- 原文
第二十二条　国有历史建筑，管理人为保护责任人；管理人不明确的，使用人为保护责任人；管理人不明确并且没有使用人的，由县（市、区）人民政府指定保护责任人。
非国有历史建筑，所有权人为保护责任人；所有权人下落不明或者房屋权属不清的，管理人或者使用人为保护责任人；所有权人与管理人或者使用人另有约定的，从其约定；所有权人、管理人、使用人均不明确或者下落不明的，由县（市、区）人民政府指定保护责任人并公示。
单位或者个人对指定的历史建筑保护责任人提出异议的，县（市、区）人民政府应当在收到异议的三十日内决定是否调整，并书面告知异议申请人、保护责任人，决定调整的应当重新公示。
-/

/- 第三款的指定异议处理。收到对指定保护责任人的异议后，县级人民政府须在三十日内作出决定，书面告知双方，决定调整时还须重新公示 -/
def objectionHandlingComplies (decisionDays : Nat)
    (notifiedApplicant notifiedResponsiblePerson adjusted publicizedAgain : Bool) : Prop :=
  decisionDays ≤ 30 ∧ notifiedApplicant = true ∧ notifiedResponsiblePerson = true ∧
    (adjusted = true → publicizedAgain = true)

theorem lateObjectionDecisionFails (days : Nat)
    (notifiedApplicant notifiedResponsiblePerson adjusted publicizedAgain : Bool)
    (late : 30 < days) :
    ¬ objectionHandlingComplies days notifiedApplicant notifiedResponsiblePerson adjusted publicizedAgain :=
  fun compliant => (Nat.not_le_of_gt late) compliant.1

example : objectionHandlingComplies 30 true true false false := by
  unfold objectionHandlingComplies
  decide

example : ¬ objectionHandlingComplies 30 true true true false := by
  unfold objectionHandlingComplies
  decide

end LocalLaw.«福建省».«泉州市».«泉州市历史文化名城保护条例»
