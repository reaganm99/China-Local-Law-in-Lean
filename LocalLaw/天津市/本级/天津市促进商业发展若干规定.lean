import Std

/- 《天津市促进商业发展若干规定》
天津市人民代表大会常务委员会 · 索引公布日 2013-07-23，施行日 2013-09-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
-/

namespace LocalLaw.«天津市».«天津市促进商业发展若干规定»

/- 原文
第八条　市商务行政管理部门会同城乡规划行政管理部门，根据城市总体规划、土地利用总体规划和本市商业发展专项规划，组织编制全市商业布局规划，经市人民政府批准后实施。
各区县人民政府应当依据全市商业布局规划确定本区域的实施规划，并与控制性详细规划相互衔接。
-/

/- 第一款全市商业布局规划。规划组织编制以三项规划为依据，由市商务行政管理部门会同城乡规划行政管理部门组织编制，经市人民政府批准后实施 -/
def layoutImplementationConditions (jointPreparation cityPlan landPlan commercePlan cityApproval : Bool) : Bool :=
  jointPreparation && cityPlan && landPlan && commercePlan && cityApproval

theorem cityApprovalCompletesLayoutConditions (approved : Bool) :
    layoutImplementationConditions true true true true approved = approved := by
  cases approved <;> rfl

example : layoutImplementationConditions true true true true true = true := rfl
example : layoutImplementationConditions true true false true true = false := rfl

end LocalLaw.«天津市».«天津市促进商业发展若干规定»
