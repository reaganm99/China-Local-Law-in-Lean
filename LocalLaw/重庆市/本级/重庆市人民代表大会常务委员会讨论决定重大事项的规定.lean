import Std

/- 《重庆市人民代表大会常务委员会讨论决定重大事项的规定》
重庆市人民代表大会常务委员会 · 索引公布日 2018-09-29，施行日 2018-10-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701669a1f56f90670
-/

namespace LocalLaw.«重庆市».«重庆市人民代表大会常务委员会讨论决定重大事项的规定»

/- 原文
第八条　提请市人大常委会讨论决定的重大事项的议案、报告，应当包括以下内容：
（一）重大事项的基本情况；
（二）讨论决定重大事项的必要性、可行性的说明；
（三）与重大事项有关的法律、法规、政策依据及决策参考资料；
（四）需要解决的主要问题；
（五）解决方案及社会稳定风险评估报告。
法律、法规对议案、报告的内容有规定的，适用其规定。
-/

/- 议案和报告内容。法律、法规另有内容规定时适用其规定，否则适用本条列举的内容要求。 -/
def majorMatterContentOk (special specialOk basic necessityFeasibility basis problems solution risk : Bool) : Bool :=
  if special then specialOk else basic && necessityFeasibility && basis && problems && solution && risk

theorem specialContentRuleControls (specialOk basic necessityFeasibility basis problems solution risk : Bool) :
    majorMatterContentOk true specialOk basic necessityFeasibility basis problems solution risk = specialOk := rfl

example : majorMatterContentOk true true false false false false false false = true := by decide
example : majorMatterContentOk false true true true true true true false = false := by decide

/- 原文
第九条　市人大常委会讨论决定重大事项前，主任会议可以组织市人大常委会组成人员、人大代表视察或者调查研究，也可以要求市人民代表大会有关专门委员会或者市人大常委会工作机构开展调查研究。
调查研究结束后应当提出报告，印发市人大常委会组成人员和提议案人。
对专业性、技术性较强的重大事项，应当组织专家、智库、专业机构进行深入论证和评估，或者要求有关国家机关进行补充论证。
-/

/- 专业技术论证。对专业性或技术性较强的事项，组织专业力量深入论证和评估，或者要求有关国家机关补充论证。 -/
def specialistReviewOk (strongSpecialization strongTechnicality expertReviewAndAssessment supplementaryRequest : Bool) : Bool :=
  !(strongSpecialization || strongTechnicality) || expertReviewAndAssessment || supplementaryRequest

theorem supplementaryReviewSuffices (strongSpecialization strongTechnicality expertReviewAndAssessment : Bool) :
    specialistReviewOk strongSpecialization strongTechnicality expertReviewAndAssessment true = true := by
  simp [specialistReviewOk]

example : specialistReviewOk true false true false = true := by decide
example : specialistReviewOk false true false false = false := by decide

/- 原文
第十一条　市人大常委会讨论决定重大事项，应当广泛听取社会公众意见。
对存在重大意见分歧或者涉及利益关系重大调整的重大事项，应当召开听证会听取各方面意见。
对社会关注度高的重大事项、重大决策，应当公开相关信息、进行解释说明，根据需要可以通过网络、报刊等媒体向社会公开征求意见。
-/

/- 公众听证与信息公开。重大意见分歧或重大利益关系调整均触发听证，社会关注度高则另须公开信息并解释说明。 -/
def publicParticipationOk (majorDisagreement majorInterestChange highPublicInterest hearing disclosure explanation : Bool) : Bool :=
  (!(majorDisagreement || majorInterestChange) || hearing) &&
  (!highPublicInterest || (disclosure && explanation))

theorem controversialHighInterestRequiresBoth (change hearing disclosure explanation : Bool) :
    publicParticipationOk true change true hearing disclosure explanation =
      (hearing && (disclosure && explanation)) := by
  simp [publicParticipationOk]

example : publicParticipationOk false true false true false false = true := by decide
example : publicParticipationOk true false true true true false = false := by decide

end LocalLaw.«重庆市».«重庆市人民代表大会常务委员会讨论决定重大事项的规定»
