import Std

/- 《海东市人民代表大会及其常务委员会立法条例》
海东市人民代表大会常务委员会 · 索引公布日 2024-04-07，施行日 2024-04-07
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
-/

namespace LocalLaw.«青海省».«海东市».«海东市人民代表大会及其常务委员会立法条例»

/- 原文
第二条　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规及其相关立法活动，适用本条例。
-/

/- 制定地方性法规的适用范围。市人民代表大会或其常务委员会制定地方性法规时适用本条例。 -/
def appliesToEnactment (enactsLocalRegulation isCityCongressOrStandingCommittee : Bool) : Bool :=
  enactsLocalRegulation && isCityCongressOrStandingCommittee

theorem enactmentRequiresCoveredBody (enactsLocalRegulation : Bool) : appliesToEnactment enactsLocalRegulation false = false := by
  cases enactsLocalRegulation <;> rfl

example : appliesToEnactment true true = true := rfl
example : appliesToEnactment true false = false := rfl

/- 原文
第十九条　法制委员会根据各代表团和有关专门委员会审议意见，对地方性法规案进行统一审议，向主席团提出审议结果的报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议。
-/

/- 修改稿印发会议的程序。法制委员会提出修改稿，主席团会议审议通过后印发会议。 -/
def canDistributeRevisedDraft (revisedDraftSubmitted presidiumApproved : Bool) : Bool :=
  revisedDraftSubmitted && presidiumApproved

theorem distributionRequiresPresidiumApproval (revisedDraftSubmitted : Bool) : canDistributeRevisedDraft revisedDraftSubmitted false = false := by
  cases revisedDraftSubmitted <;> rfl

example : canDistributeRevisedDraft true true = true := rfl
example : canDistributeRevisedDraft true false = false := rfl

/- 原文
第五十四条　市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但不得与该地方性法规的基本原则相抵触。
-/

/- 闭会期间部分修改权限。闭会期间常务委员会可部分修改市人大制定的地方性法规，且不得抵触其基本原则。 -/
def partialAmendmentPermitted (congressInRecess consistentWithBasicPrinciples : Bool) : Bool :=
  congressInRecess && consistentWithBasicPrinciples

theorem amendmentRequiresConsistency (congressInRecess : Bool) : partialAmendmentPermitted congressInRecess false = false := by
  cases congressInRecess <;> rfl

example : partialAmendmentPermitted true true = true := rfl
example : partialAmendmentPermitted true false = false := rfl

/- 原文
第五十七条　市人民代表大会及其常务委员会加强市人大专门委员会和常务委员会工作机构立法人才专业化能力建设；注重发挥立法智库专家的专业优势，为地方立法提供智力支持；依托地方立法研究评估与咨询服务基地、科研单位等资源，适时开展地方立法评估工作。
-/

/- 地方立法评估的启动安排。市人大及其常委会依托研究评估与咨询服务基地等资源，适时开展地方立法评估。 -/
def readyForLegislativeEvaluation (supportResourcesAvailable timingAppropriate : Bool) : Bool :=
  supportResourcesAvailable && timingAppropriate

theorem evaluationRequiresAppropriateTiming (supportResourcesAvailable : Bool) : readyForLegislativeEvaluation supportResourcesAvailable false = false := by
  cases supportResourcesAvailable <;> rfl

example : readyForLegislativeEvaluation true true = true := rfl
example : readyForLegislativeEvaluation true false = false := rfl

end LocalLaw.«青海省».«海东市».«海东市人民代表大会及其常务委员会立法条例»
