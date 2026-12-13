import Std

/- 《长治市文明行为促进条例》
长治市人民代表大会常务委员会 · 索引公布日 2021-04-20，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
-/

namespace LocalLaw.«山西省».«长治市».«长治市文明行为促进条例»

/- 原文
第五十二条　公民、法人和其他组织有权投诉和举报不文明行为，有关主管部门接到投诉、举报后，应当及时处理，并为投诉人、举报人保密。
-/

/- 主管部门接到投诉、举报后的义务。主管部门接到不文明行为投诉或举报后，应及时处理并为投诉人或举报人保密。 -/
def complaintDutySatisfied
    (receivedComplaint receivedReport handledPromptly protectedIdentity : Bool) : Bool :=
  !(receivedComplaint || receivedReport) || (handledPromptly && protectedIdentity)

theorem receivedReportRequiresHandlingAndConfidentiality (timely confidential : Bool) :
    complaintDutySatisfied false true timely confidential = (timely && confidential) := by
  rfl

example : complaintDutySatisfied true false true true = true := by decide
example : complaintDutySatisfied false true true false = false := by decide

/- 原文
第五十三条　精神文明建设工作机构、有关部门应当建立不文明行为公开曝光制度，对情节严重的不文明行为依法以适当的方式予以公开曝光，但是涉及个人隐私、国家秘密、商业秘密、未成年人个人信息以及法律、法规规定不得公开曝光的信息除外。
-/

/- 严重不文明行为的公开曝光和例外。以合法、适当方式公开曝光严重不文明行为时，须排除涉及个人隐私、国家秘密、商业秘密、未成年人个人信息及其他法定不得曝光的信息。 -/
def exposureUnderArticle53
    (serious lawfulAppropriate privacy stateSecret tradeSecret minorInfo otherExclusion : Bool) :
    Bool :=
  serious && lawfulAppropriate &&
    !(privacy || stateSecret || tradeSecret || minorInfo || otherExclusion)

theorem minorInformationPrecludesExposure (otherExclusion : Bool) :
    exposureUnderArticle53 true true false false false true otherExclusion = false := by
  rfl

example : exposureUnderArticle53 true true false false false false false = true := by decide
example : exposureUnderArticle53 true true false false true false false = false := by decide

end LocalLaw.«山西省».«长治市».«长治市文明行为促进条例»
