import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第十一条（节选）　全省性的农业资源种类、数量、质量、分布及其性状的调查，每十年进行一次。区域性的调查周期可根据需要相应适当缩短。
农业资源调查
-/
-- 农业资源调查。前一分支为全省调查的十年周期，后一分支只判断区域性调查按需缩短的情形，不排除区域沿用十年周期。
def resourceSurvey_fab2807a45f4_11 (provinceWide localNeed : Bool) (periodYears : Nat) : Bool :=
  if provinceWide then periodYears == 10 else localNeed && decide (0 < periodYears ∧ periodYears < 10)
theorem rule_fab2807a45f4_11 : resourceSurvey_fab2807a45f4_11 true false 10 = true ∧ resourceSurvey_fab2807a45f4_11 true true 9 = false := by decide
example : resourceSurvey_fab2807a45f4_11 true false 10 = true := by decide
example : resourceSurvey_fab2807a45f4_11 false true 9 = true := by decide
example : resourceSurvey_fab2807a45f4_11 true true 9 = false := by decide
example : resourceSurvey_fab2807a45f4_11 false false 9 = false := by decide
example : resourceSurvey_fab2807a45f4_11 false true 11 = false := by decide

end LocalLaw.Supplement
