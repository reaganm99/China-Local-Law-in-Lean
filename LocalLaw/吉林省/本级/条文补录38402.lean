import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第七条（节选）　每年5月份最后一周为全省志愿服务活动宣传周，其中周六为全省志愿服务日。
志愿服务日所处周次
-/
-- 志愿服务日所处周次。输入是否属于当月最后一周与是否周六。
def volunteerDay_00447b73b3b8_7 (lastWeek saturday : Bool) (month : Nat) : Bool :=
  month == 5 && lastWeek && saturday
theorem rule_00447b73b3b8_7 : volunteerDay_00447b73b3b8_7 true true 5 = true ∧ volunteerDay_00447b73b3b8_7 true false 5 = false := by decide
example : volunteerDay_00447b73b3b8_7 true true 5 = true := by decide
example : volunteerDay_00447b73b3b8_7 true false 5 = false := by decide
example : volunteerDay_00447b73b3b8_7 false true 5 = false := by decide
example : volunteerDay_00447b73b3b8_7 true true 6 = false := by decide

end LocalLaw.Supplement
