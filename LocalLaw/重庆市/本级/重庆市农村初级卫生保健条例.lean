import Std

/- 《重庆市农村初级卫生保健条例》
重庆市人民代表大会常务委员会 · 索引公布日 1998-08-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9
-/

namespace LocalLaw.«重庆市».«重庆市农村初级卫生保健条例»

/- 原文
第四条　各级人民政府应当将农村初级卫生保健工作纳入国民经济和社会发展计划，组织有关单位共同完成农村初级卫生保健任务。
县级以上人民政府卫生行政部门负责本行政区域农村初级卫生保健的组织实施和监督检查工作，其他有关部门负责本部门职责范围内的农村初级卫生保健工作。
-/

/- 政府计划与组织职责。将初级卫生保健工作纳入发展计划并组织有关单位共同完成任务 -/
def governmentPlanning (inPlan organized : Bool) : Bool :=
  inPlan && organized

theorem governmentPlanningRequiresBoth (inPlan organized : Bool)
    (h : governmentPlanning inPlan organized = true) :
    inPlan = true ∧ organized = true := by
  simpa [governmentPlanning] using h

example : governmentPlanning true true = true := by decide
example : governmentPlanning true false = false := by decide

/- 原文
第九条　健全完善县、乡、村三级医疗预防保健网。按国家有关规定设立的农村医疗卫生保健机构应承担农村初级卫生保健的服务任务。
区县（自治县）人民政府应当将农村医疗卫生机构的基本建设纳入当地城乡建设总体规划。全市防疫站、妇幼保健所、乡（镇）卫生院应达到国家和市卫生行政部门规定的有关标准。
乡级医疗卫生机构的基本建设所需经费由乡级财政列入预算。市和区县（自治县）人民政府应当安排专项资金，用于补助农村医疗卫生机构的基本建设。
-/

/- 乡级基本建设预算及两级专项资金。乡级财政列预算，市和区县政府分别安排专项资金补助农村医疗卫生机构基本建设 -/
def constructionFunding (townBudget cityFund countyFund : Bool) : Bool :=
  townBudget && cityFund && countyFund

theorem constructionFundingRequiresAllLevels (townBudget cityFund countyFund : Bool) :
    constructionFunding townBudget cityFund countyFund = true ↔
      townBudget = true ∧ cityFund = true ∧ countyFund = true := by
  cases townBudget <;> cases cityFund <;> cases countyFund <;> decide

example : constructionFunding true true true = true := by decide
example : constructionFunding true true false = false := by decide

/- 原文
第二十四条　有关部门不履行本条例规定的职责，由上级主管机关或所在地人民政府责令其改正，拒不改正的，对其主管人员和直接责任人员分别追究行政责任；构成犯罪的，依法追究刑事责任。
-/

/- 不履职的责令改正与拒不改正的行政追责。有关部门不履行法定职责时责令改正，拒不改正时追究主管人员和直接责任人员的行政责任 -/
def orderCorrection (failedDuty : Bool) : Bool := failedDuty

def administrativeAccountability (failedDuty refusedCorrection : Bool) : Bool :=
  failedDuty && refusedCorrection

theorem correctionWithoutRefusal :
    orderCorrection true = true ∧ administrativeAccountability true false = false := by
  decide

example : administrativeAccountability true true = true := by decide
example : administrativeAccountability true false = false := by decide

end LocalLaw.«重庆市».«重庆市农村初级卫生保健条例»
