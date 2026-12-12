import Std

/-
《北京市实施《中华人民共和国红十字会法》办法》 · 1994年10月19日通过，自公布之日起施行
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceeef00ed7
-/

namespace LocalLaw.«北京市».«实施红十字会法»

/- 原文
第十四条
各级红十字会应当建立经费收支、财产管理和所办社会福利单位经济活动的审查监督制度，并每年向理事会报告。
-/

-- 社会福利单位经济活动的覆盖条件按实际开办情况判断。
@[reducible]
def oversightMeetsArticle
    (finances property hasWelfareUnits welfareActivities annualCouncilReport : Bool) : Prop :=
  finances = true ∧ property = true ∧
    (hasWelfareUnits = true → welfareActivities = true) ∧ annualCouncilReport = true

theorem welfareUnitsRequireCoverage {finances property welfareActivities report : Bool}
    (h : oversightMeetsArticle finances property true welfareActivities report) :
    welfareActivities = true ∧ report = true :=
  ⟨h.2.2.1 rfl, h.2.2.2⟩

example : oversightMeetsArticle true true false false true := by decide
example : ¬ oversightMeetsArticle true true true false true := by decide
example : ¬ oversightMeetsArticle true true true true false := by decide

end LocalLaw.«北京市».«实施红十字会法»
