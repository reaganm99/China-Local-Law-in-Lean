import Std

/- 《北京市实施《中华人民共和国矿山安全法》办法》
国家库镜像公布日 2021-09-24，施行日 2021-09-24
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国矿山安全法》办法»

/- 原文 · 第十九条
第十九条　当事人应当自收到行政处罚决定书之日起十五日内，到指定的银行缴纳罚款；到期不缴纳罚款的，每日按罚款数额的百分之三加处罚款，加处罚款的数额不得超出罚款的数额。
-/

/-- 1 号「自收到行政处罚决定书之日起十五日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft19 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (15 - (elapsed : Int))
  | _, _ => none

theorem notOverdue19 (elapsed : Nat) :
    ((∃ r : Int, daysLeft19 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 15) := by
  all_goals simp [daysLeft19] <;> omega

example : (daysLeft19 1 false 14, daysLeft19 1 false 15, daysLeft19 1 false 16, daysLeft19 1 true 15) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国矿山安全法》办法»
