import Std

/- 《杭州市绩效管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2015-10-14
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市绩效管理条例»

/- 原文
第十九条　绩效管理机构、绩效管理相关部门、绩效责任单位应当针对绩效管理中的突出问题，系统分析，研究对策，改进工作，提升绩效管理水平，必要时应当邀请有关专家、利害关系人参加。
-/

/- 突出问题分析与受邀参与。三类绩效管理主体针对突出问题开展分析、研究和改进，必要时还应邀请专家、利害关系人 -/
def mustInviteForPerformanceReview
    (coveredBody prominentProblem invitationNecessary : Bool) : Bool :=
  coveredBody && prominentProblem && invitationNecessary

theorem neededInvitationFollowsFromProminentProblem (coveredBody : Bool) :
    mustInviteForPerformanceReview coveredBody true true = coveredBody := by
  cases coveredBody <;> rfl

example : mustInviteForPerformanceReview true true true = true := rfl
example : mustInviteForPerformanceReview true true false = false := rfl

/- 原文
第三十四条　对绩效评估结果不合格的单位给予通报批评，对直接负责的主管人员和其他直接责任人员，取消当年或者次年度评优评先资格。
对连续两年绩效评估结果不合格的单位，除按照第一款规定处理外，对直接负责的主管人员和其他直接责任人员一年内不得晋升职务。
对连续三年以上绩效评估结果不合格的单位，除按照第一款、第二款规定处理外，对直接负责的主管人员和其他直接责任人员予以调离岗位、降职、免职、解聘或者辞退。
-/

/- 连续不合格的累加处理。当年不合格触发通报及责任人员评优资格处理，连续两年起加一年内不得晋升，连续三年以上加岗位或人事处理 -/
def performanceFailureMeasures (consecutiveFailedYears : Nat) : Bool × Bool × Bool :=
  (decide (1 ≤ consecutiveFailedYears), decide (2 ≤ consecutiveFailedYears),
    decide (3 ≤ consecutiveFailedYears))

theorem thirdFailureRetainsEarlierMeasures (years : Nat) (h : 3 ≤ years) :
    performanceFailureMeasures years = (true, true, true) := by
  have first : 1 ≤ years := by omega
  have second : 2 ≤ years := by omega
  simp [performanceFailureMeasures, first, second, h]

example : performanceFailureMeasures 3 = (true, true, true) := rfl
example : performanceFailureMeasures 2 = (true, true, false) := rfl

end LocalLaw.«浙江省».«杭州市».«杭州市绩效管理条例»


/- 《杭州市绩效管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2015-10-14
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市绩效管理条例».Extra27

/- 原文
第二十七条　绩效管理机构每年度组织市和区、县（市）领导人员对本级绩效责任单位的总体工作情况进行满意度评价。
-/

/- 全文。绩效机构每年组织相应领导对本级责任单位整体工作满意度评价。 -/
def annualSatisfactionReview27 (performanceAgency annualReview municipalOrCountyLeadership ownLevelAccountableUnit : Bool) : Bool := performanceAgency && annualReview && municipalOrCountyLeadership && ownLevelAccountableUnit
theorem annualSatisfactionReview27Positive : annualSatisfactionReview27 true true true true = true := rfl
example : annualSatisfactionReview27 true true true true = true := rfl
example : annualSatisfactionReview27 true true false true = false := rfl

/- 原文
第三十二条　绩效评估结果作为政策调整、预算管理、编制管理、奖励惩戒、领导人员职务升降任免等方面的重要依据。
-/

/- 全文。绩效评估用于政策预算编制、奖惩及任免。 -/
def performanceAssessmentUses32 (assessmentResult policyAdjustment budget staffing rewardDiscipline appointment : Bool) : Bool := assessmentResult && (policyAdjustment || budget || staffing || rewardDiscipline || appointment)
theorem performanceAssessmentUses32Positive : performanceAssessmentUses32 true false false false false true = true := rfl
example : performanceAssessmentUses32 true false false false false true = true := rfl
example : performanceAssessmentUses32 false false false false false true = false := rfl

end LocalLaw.«浙江省».«杭州市».«杭州市绩效管理条例».Extra27
