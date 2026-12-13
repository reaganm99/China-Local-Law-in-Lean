import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第十一条（节选）　各级植物检疫机构对本地区的植物检疫对象应每三年至五年调查一次，重点对象一年调查一次，并根据调查结果编制检疫对象分布资料。
本地区检疫对象调查的法定年间隔
-/
-- 本地区检疫对象调查的法定年间隔。限各级植物检疫机构，重点对象单列，年间隔按完整调查周期输入，资料编制义务另计。
def surveyInterval_e3255757ff90_11 (prioritySubject : Bool) (years : Nat) : Bool :=
  if prioritySubject then years == 1 else decide (3 ≤ years ∧ years ≤ 5)
theorem rule_e3255757ff90_11 : surveyInterval_e3255757ff90_11 true 1 = true ∧ surveyInterval_e3255757ff90_11 true 0 = false := by decide
example : surveyInterval_e3255757ff90_11 true 1 = true := by decide
example : surveyInterval_e3255757ff90_11 false 3 = true := by decide
example : surveyInterval_e3255757ff90_11 false 4 = true := by decide
example : surveyInterval_e3255757ff90_11 false 5 = true := by decide
example : surveyInterval_e3255757ff90_11 true 0 = false := by decide
example : surveyInterval_e3255757ff90_11 true 2 = false := by decide
example : surveyInterval_e3255757ff90_11 false 2 = false := by decide
example : surveyInterval_e3255757ff90_11 false 6 = false := by decide

end LocalLaw.Supplement
