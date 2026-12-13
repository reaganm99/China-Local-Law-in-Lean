import Std

/- 《济南市绩效管理条例》
济南市人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2018-12-01
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
-/

namespace LocalLaw.«山东省».«济南市».«济南市绩效管理条例»

/- 原文
第八条　市和区县人民代表大会常务委员会每年四月底前听取本行政区域上年度绩效管理工作情况的报告。
-/

/- 全文。市、区县人大常委会每年4月底前听取本区域上一年度绩效管理报告。 -/
def reportTimely8 (relevantStandingCommittee ownRegion previousYear : Bool) (month day : Nat) : Bool :=
  relevantStandingCommittee && ownRegion && previousYear &&
    decide (1 ≤ month ∧ 1 ≤ day ∧ (month < 4 ∨ (month = 4 ∧ day ≤ 30)))
theorem aprilReportingBoundary8 : reportTimely8 true true true 4 30 = true := by decide
example : reportTimely8 true true true 4 29 = true := by decide
example : reportTimely8 true true true 5 1 = false := by decide

/- 原文
第二十八条　绩效考核结果作为奖励惩戒、职务升降任免、预算管理、编制管理等方面的重要依据。
-/

/- 全文。考核结果作为奖惩、升降任免、预算及编制管理的重要依据。 -/
def performanceResultBasis28 (assessmentResult rewardOrDiscipline appointmentOrPromotion budget staffing : Bool) : Bool := assessmentResult && (rewardOrDiscipline || appointmentOrPromotion || budget || staffing)
theorem performanceResultBasis28Positive : performanceResultBasis28 true false false true false = true := rfl
example : performanceResultBasis28 true false false true false = true := rfl
example : performanceResultBasis28 false true true true true = false := rfl

/- 原文
第三十五条　本条例第二条规定以外的适用和参照《中华人民共和国公务员法》管理的单位、个人，市绩效管理委员会确定的实行绩效管理的企业、事业单位及其相关人员的绩效管理，参照本条例执行。
-/

/- 全文。第二条占有范围以外，适用参照公务员法管理者及市绩效委员会确定的单位和相关人员参照执行。 -/
def referenceApplication35 (outsideArticleTwo civilServiceLaw committeeDesignatedEntity orRelatedStaff : Bool) : Bool := outsideArticleTwo && (civilServiceLaw || committeeDesignatedEntity || orRelatedStaff)
theorem referenceApplication35Positive : referenceApplication35 true false true false = true := rfl
example : referenceApplication35 true false true false = true := rfl
example : referenceApplication35 false true true true = false := rfl

end LocalLaw.«山东省».«济南市».«济南市绩效管理条例»
