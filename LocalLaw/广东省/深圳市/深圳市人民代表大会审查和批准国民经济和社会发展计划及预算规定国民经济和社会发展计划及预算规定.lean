import Std

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
深圳市人民代表大会 · 索引公布日 2001-07-22，施行日 2001-10-01
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定»

/- 原文
第二条　深圳市人民代表大会（以下简称市人民代表大会）审查和批准深圳市国民经济和社会发展长期规划、五年计划、年度计划、年度政府投资项目计划（以下统称计划）和预算以及它们执行情况的报告。
在市人民代表大会闭会期间，市人民代表大会常务委员会（以下简称常务委员会）审查和批准年度计划、政府投资项目计划和本级预算在执行过程中所必须作的部分调整方案；审查和批准本级决算。
-/

/- 闭会期间常务委员会审查批准事项。闭会期间常务委员会审查批准执行中的法定部分调整方案及本级决算。 -/
def standingCommitteeRecessSubjectsCheck (necessaryAdjustmentToCoveredInstrument accountsForSameLevel : Bool) : Bool :=
  necessaryAdjustmentToCoveredInstrument || accountsForSameLevel

theorem standingCommitteeRecessSubjects (accountsForSameLevel : Bool) :
    standingCommitteeRecessSubjectsCheck true accountsForSameLevel = true := by
  simp [standingCommitteeRecessSubjectsCheck]

example : standingCommitteeRecessSubjectsCheck false true = true := by decide
example : standingCommitteeRecessSubjectsCheck false false = false := by decide

/- 原文
第二十条　市人民代表大会批准的计划、预算的决议和决议中同意的计划预算委员会的审查结果的报告应一并向社会公布。
-/

/- 一并公布。批准计划、预算的决议与决议同意的审查结果报告应一并向社会公布。 -/
def jointPublicReleaseCheck (resolutionPublished approvedReviewReportPublished publishedTogether : Bool) : Bool :=
  resolutionPublished && approvedReviewReportPublished && publishedTogether

theorem jointPublicRelease  :
    jointPublicReleaseCheck true true true = true := by
  decide

example : jointPublicReleaseCheck true true true = true := by decide
example : jointPublicReleaseCheck true true false = false := by decide

/- 原文
第三十五条　本规定自2001年10月1日起施行。《深圳市人民代表大会审查和批准国民经济和社会发展计划及财政预算暂行规定》同时废止。
-/

/- 施行起点。原文规定自2001年10月1日起施行并同时废止暂行规定。 -/
def budgetReviewProvisionStartCheck (yyyymmdd : Nat) : Bool :=
  decide (20011001 ≤ yyyymmdd)

theorem budgetReviewProvisionStart :
    budgetReviewProvisionStartCheck 20011001 = true ∧ budgetReviewProvisionStartCheck 20010930 = false := by decide

example : budgetReviewProvisionStartCheck 20011002 = true := by decide
example : budgetReviewProvisionStartCheck 20010930 = false := by decide

/- 原文
第三十六条　除特别指明外，本规定所称的计划是指国民经济和社会发展长期规划、五年计划、年度计划和政府投资项目计划。
-/

/- 计划所指类别。无特别指明时，计划包括长期规划、五年计划、年度计划和政府投资项目计划。 -/
inductive PlanCategory
  | longTerm | fiveYear | annual | publicInvestment | other

def article36DefaultPlan : PlanCategory → Bool
  | .longTerm | .fiveYear | .annual | .publicInvestment => true
  | .other => false

theorem includedPlanCategories :
    article36DefaultPlan .fiveYear = true ∧
    article36DefaultPlan .publicInvestment = true := by decide

example : article36DefaultPlan .annual = true := by decide
example : article36DefaultPlan .other = false := by decide

end LocalLaw.«广东省».«深圳市».«深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定»
