import Std

/- 《苏州市优化营商环境条例》
苏州市人民代表大会常务委员会 · 索引公布日 2025-04-09，施行日 2025-04-09
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市优化营商环境条例»

/- 原文
第十五条　推进市场主体年度报告涉及市场监管、税务、社会保险、海关等事项的多报合一制度。市场主体提交的年度报告涉及政府有关部门已有的信息，有关部门应当共享，不得要求市场主体重复提交。
-/

/- 市场主体已提交的年度报告所涉及的信息。已经由政府有关部门掌握的年报信息应共享，且不得要求重复提交。 -/
def annualReportReuse (reportSubmitted informationInReport alreadyHeld : Bool) : Bool × Bool :=
  let applies := reportSubmitted && informationInReport && alreadyHeld
  (applies, applies)

theorem annualReportReuseOfHeldInformation
    (reportSubmitted informationInReport alreadyHeld : Bool)
    (hSubmitted : reportSubmitted = true) (hInReport : informationInReport = true) :
    annualReportReuse reportSubmitted informationInReport alreadyHeld = (alreadyHeld, alreadyHeld) := by
  simp [annualReportReuse, hSubmitted, hInReport]

example : annualReportReuse true true true = (true, true) := by decide
example : annualReportReuse true false true = (false, false) := by decide
example : annualReportReuse true true false = (false, false) := by decide

/- 原文
第三十八条　在本市省级以上开发区、自由贸易试验区和其他有条件的区域实行区域评估，区域管理机构应当统筹组织对区域压覆重要矿产资源、地质灾害危险性、环境影响评价、文物资源等事项进行统一评估。区域评估费用由实施评估的区域管理机构承担。
已经实施区域评估的，评估结果应当向社会公开，由区域内市场主体免费共享，不再对市场主体提出单独评估要求，但是法律、法规另有规定的除外。
-/

/- 已实施区域评估后的市场主体单独评估要求。区域内市场主体免费共享已实施的区域评估结果，不再提出单独评估要求，但法律法规另有规定的除外。 -/
def regionalAssessmentTreatment
    (assessed subjectInRegion statutoryException : Bool) : Bool × Bool :=
  let covered := assessed && subjectInRegion
  (covered, covered && !statutoryException)

theorem regionalAssessmentSeparateRequirementException (exception : Bool) :
    regionalAssessmentTreatment true true exception = (true, !exception) := by
  simp [regionalAssessmentTreatment]

example : regionalAssessmentTreatment true true false = (true, true) := by decide
example : regionalAssessmentTreatment true true true = (true, false) := by decide
example : regionalAssessmentTreatment true false false = (false, false) := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市优化营商环境条例»
