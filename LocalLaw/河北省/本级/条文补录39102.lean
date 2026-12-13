import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文节选
第七条（节选）　每年教师节所在周为终身教育活动周。
终身教育活动周
-/
-- 终身教育活动周。教师节所在周按同一适用年历给定，不额外假设一周的起止日。
def teacherWeek_1b439d67e303_7 (eventYear teachersDayYear week teachersDayWeek : Nat) : Bool :=
  eventYear == teachersDayYear && week == teachersDayWeek
theorem rule_1b439d67e303_7 : teacherWeek_1b439d67e303_7 2024 2024 37 37 = true ∧ teacherWeek_1b439d67e303_7 2024 2024 37 36 = false := by decide
example : teacherWeek_1b439d67e303_7 2024 2024 37 37 = true := by decide
example : teacherWeek_1b439d67e303_7 2024 2024 37 36 = false := by decide
example : teacherWeek_1b439d67e303_7 2024 2025 37 37 = false := by decide

end LocalLaw.Supplement
