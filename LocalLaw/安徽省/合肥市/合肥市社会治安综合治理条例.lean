import Std

/- 《合肥市社会治安综合治理条例》
合肥市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612845a43a04e3
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845a43a04e3
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市社会治安综合治理条例»

/- 原文
第六条　各级人民政府社会治安综合治理工作机构所需经费，列入各级财政预算。
机关、学校、企业、事业单位内部社会治安综合治理所需经费，列入本单位经费管理收支计划。
社会治安综合治理群防群治的费用，严格按市财政、物价部门核定的范围、标准收取，执行收支两条线，专款专用，接受财政、物价、监察、审计部门和群众监督。
-/

/- 前两款。政府工作机构经费列同级财政预算，单位内部经费列本单位收支计划 -/
def budgetEntriesComplete (publicBudget unitPlan : Bool) : Bool :=
  publicBudget && unitPlan

theorem bothBudgetEntriesRequired (publicBudget unitPlan : Bool)
    (h : budgetEntriesComplete publicBudget unitPlan = true) :
    publicBudget = true ∧ unitPlan = true := by
  simpa [budgetEntriesComplete] using h

example : budgetEntriesComplete true true = true := by decide
example : budgetEntriesComplete true false = false := by decide

/- 原文
第七条　市、县、区和蜀山镇设立社会治安综合治理委员会，由市长、县长、区长、镇长任主任委员，设副主任委员、委员若干名，其中一名副主任主持日常工作。
各级社会治安综合治理委员会设办公室，配备专职人员，负责处理日常工作。
-/

/- 第二款。各级委员会设办公室并配备专职人员处理日常工作 -/
def hasDailyAdministration (hasOffice fullTimeStaff : Bool) : Bool :=
  hasOffice && fullTimeStaff

theorem officeAloneInsufficient (hasOffice : Bool) :
    hasDailyAdministration hasOffice false = false := by
  simp [hasDailyAdministration]

example : hasDailyAdministration true true = true := by decide
example : hasDailyAdministration true false = false := by decide

end LocalLaw.«安徽省».«合肥市».«合肥市社会治安综合治理条例»
