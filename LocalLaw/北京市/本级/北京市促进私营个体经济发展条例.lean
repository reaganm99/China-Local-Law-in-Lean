import Std

/- 《北京市促进私营个体经济发展条例》
国家库镜像公布日 2021-03-12，施行日 2021-03-12
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
-/

namespace LocalLaw.«北京市».«本级».«北京市促进私营个体经济发展条例»

/- 原文 · 第二十八条
第二十八条　政府有关部门对于私营企业、个体工商户提出的投诉事项，应当自接到投诉之日起十个工作日内作出处理。对不属于本部门职权范围内的投诉事项，应当自接到投诉之日起五个工作日内向负有责任的部门移送，并通知投诉人。政府有关部门对于私营个体经济协会反映的问题，应当在十个工作日内给予答复。
-/

/-- 1 号「自接到投诉之日起十个工作日内」、2 号「自接到投诉之日起五个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft28 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (10 - (elapsed : Int))
  | 2, true => some (5 - (elapsed : Int))
  | _, _ => none

theorem notOverdue28 (elapsed : Nat) :
    ((∃ r : Int, daysLeft28 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 10) ∧
    ((∃ r : Int, daysLeft28 2 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 5) := by
  refine ⟨?_, ?_⟩
  all_goals simp [daysLeft28] <;> omega

example : (daysLeft28 1 true 9, daysLeft28 1 true 10, daysLeft28 1 true 11, daysLeft28 1 false 10) =
    (some 1, some 0, some (-1), none) := by decide
example : (daysLeft28 2 true 4, daysLeft28 2 true 5, daysLeft28 2 true 6, daysLeft28 2 false 5) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.«北京市».«本级».«北京市促进私营个体经济发展条例»
