import Std

/- 《塞罕坝森林草原防火条例》
河北省人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
-/

namespace LocalLaw.«河北省».«本级».«塞罕坝森林草原防火条例»

/- 原文
第八条　省、市、县人民政府应当将塞罕坝森林草原防火基础设施建设纳入国民经济和社会发展规划,将森林草原火灾预防、扑救、保障等所需工作经费列入本级财政预算。
-/

/- 省、市、县人民政府的规划与预算。防火基础设施建设应纳入发展规划，预防、扑救和保障工作经费应纳入本级预算 -/
def planningAndBudget (inPlan prevention response support : Bool) : Bool :=
  inPlan && prevention && response && support

theorem missingSupportBudget (inPlan prevention response : Bool) :
    planningAndBudget inPlan prevention response false = false := by
  simp [planningAndBudget]

example : planningAndBudget true true true true = true := by decide
example : planningAndBudget true true false true = false := by decide

/- 原文
第二十三条　省、市、县人民代表大会常务委员会应当加强对塞罕坝森林草原防火工作的法律监督和工作监督。
省、市、县人民政府应当每年向同级人民代表大会常务委员会报告塞罕坝森林草原防火工作。
-/

/- 省、市、县人民政府的年度报告。森林草原防火工作报告应每年提交同级人大常委会 -/
def annualReportCompliant (reportedThisYear recipientIsSameLevelStandingCommittee : Bool) : Bool :=
  reportedThisYear && recipientIsSameLevelStandingCommittee

theorem annualReportRequiresSameLevel (reportedThisYear : Bool) :
    annualReportCompliant reportedThisYear false = false := by
  simp [annualReportCompliant]

example : annualReportCompliant true true = true := by decide
example : annualReportCompliant false true = false := by decide

end LocalLaw.«河北省».«本级».«塞罕坝森林草原防火条例»
