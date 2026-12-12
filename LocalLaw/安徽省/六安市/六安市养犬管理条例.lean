import Std

/-
《六安市养犬管理条例》 · 国家库镜像公布日 2021-12-02，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
-/

namespace LocalLaw.«安徽省».«六安市».«外地犬只登记»

/- 原文 · 第十四条
第十四条　禁止携带禁养犬进入重点管理区。
携带未在本市登记的犬只进入重点管理区的，应当持动物诊疗机构出具的免疫证明，遵守重点管理区的养犬管理规定；犬只连续逗留三个月以上的，应当按照本条例规定办理养犬登记。
-/

-- 逗留时长以连续届满的月数输入，仅判断第二款的登记义务。
def registrationRequired (locallyRegistered inKeyArea : Bool) (completedMonths : Nat) : Prop :=
  locallyRegistered = false ∧ inKeyArea = true ∧ 3 ≤ completedMonths

theorem registrationThreshold {completedMonths : Nat} :
    registrationRequired false true completedMonths ↔ 3 ≤ completedMonths := by
  simp [registrationRequired]

example : registrationRequired false true 3 := by unfold registrationRequired; decide
example : ¬ registrationRequired false true 2 := by unfold registrationRequired; decide
example : ¬ registrationRequired true true 3 := by unfold registrationRequired; decide
example : ¬ registrationRequired false false 3 := by unfold registrationRequired; decide

end LocalLaw.«安徽省».«六安市».«外地犬只登记»
