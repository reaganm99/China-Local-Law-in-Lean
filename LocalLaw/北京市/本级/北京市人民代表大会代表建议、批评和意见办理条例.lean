import Std

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
国家库镜像公布日 2026-07-31，施行日 2026-07-31
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
-/

namespace LocalLaw.«北京市».«本级».«北京市人民代表大会代表建议、批评和意见办理条例»

/- 原文 · 第二十五条
第二十五条　代表应当自收到答复意见之日起十五个工作日内，书面反馈对建议、批评和意见办理工作的意见。因特殊原因不能及时反馈的，应当说明情况。
-/

/-- 1 号「自收到答复意见之日起十五个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft25 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (15 - (elapsed : Int))
  | _, _ => none

theorem notOverdue25 (elapsed : Nat) :
    ((∃ r : Int, daysLeft25 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 15) := by
  all_goals simp [daysLeft25] <;> omega

example : (daysLeft25 1 true 14, daysLeft25 1 true 15, daysLeft25 1 true 16, daysLeft25 1 false 15) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.«北京市».«本级».«北京市人民代表大会代表建议、批评和意见办理条例»
