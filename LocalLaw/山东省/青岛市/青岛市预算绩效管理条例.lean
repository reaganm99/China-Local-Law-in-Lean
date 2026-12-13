import Std

/- 《青岛市预算绩效管理条例》
青岛市人民代表大会常务委员会 · 索引公布日 2014-09-26
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市预算绩效管理条例»

/- 原文
第七条　除涉及国家秘密的内容外，财政部门应当定期公布预算绩效管理工作情况，预算部门应当向社会公开绩效目标、预算安排以及专项资金的项目承担单位、项目内容、支出用途、绩效评价结果等信息。
-/

/- 预算绩效的公开义务与秘密例外。财政部门定期公布管理情况，预算部门向社会公开所列项目信息，涉及国家秘密除外 -/
def publicBudgetPerformanceDisclosure (stateSecret financeDepartment periodicPerformanceDisclosure budgetDepartment listedProjectDisclosure : Bool) : Bool :=
  !stateSecret && ((financeDepartment && periodicPerformanceDisclosure) || (budgetDepartment && listedProjectDisclosure))

theorem publicBudgetPerformanceDisclosureBoundary :
    publicBudgetPerformanceDisclosure false true true true true = true ∧ publicBudgetPerformanceDisclosure true true true true true = false := by decide

example : publicBudgetPerformanceDisclosure false true true true true = true := by decide
example : publicBudgetPerformanceDisclosure true true true true true = false := by decide

/- 原文
第二十二条　除因政策变化、突发事件等客观原因影响绩效目标实现外，对预算执行中无绩效、明显低于或者严重偏离预期绩效目标的项目，预算部门应当交回相应未执行部分的预算资金，财政部门应当按照规定相应调整预算。
-/

/- 绩效偏离项目退回未执行预算。执行中无绩效或明显偏低、严重偏离绩效目标且无客观原因例外时交回未执行部分 -/
def unspentBudgetReturnRequired (duringBudgetExecution noPerformance clearlyBelowTarget seriousDeviation unspentFunds objectiveCauseAffected : Bool) : Bool :=
  duringBudgetExecution && (noPerformance || clearlyBelowTarget || seriousDeviation) && unspentFunds && !objectiveCauseAffected

theorem unspentBudgetReturnRequiredBoundary :
    unspentBudgetReturnRequired true true true true true false = true ∧ unspentBudgetReturnRequired true true true true true true = false := by decide

example : unspentBudgetReturnRequired true true true true true false = true := by decide
example : unspentBudgetReturnRequired true true true true true true = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市预算绩效管理条例»
