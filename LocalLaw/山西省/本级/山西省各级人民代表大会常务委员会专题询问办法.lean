import Std

/- 《山西省各级人民代表大会常务委员会专题询问办法》
山西省人民代表大会常务委员会 · 索引公布日 2016-05-31
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edff742dc2
-/

namespace LocalLaw.«山西省».«本级».«山西省各级人民代表大会常务委员会专题询问办法»

/- 原文
第十条　  询问人提出的问题应当围绕询问提纲，结合应询单位职责，紧扣议题、抓住关键、明确具体，不得事先告知应询单位。
-/

/- 询问内容和事先告知。询问须围绕提纲、结合应询单位职责、紧扣议题、抓住关键、明确具体，且问题不得事先告知应询单位 -/
structure InquiryQuestion where
  followsOutline : Prop
  reflectsRespondentDuties : Prop
  sticksToTopic : Prop
  addressesKeyPoints : Prop
  clearAndSpecific : Prop
  disclosedToRespondentInAdvance : Prop

def meetsArticle10 (question : InquiryQuestion) : Prop :=
  question.followsOutline ∧ question.reflectsRespondentDuties ∧
    question.sticksToTopic ∧ question.addressesKeyPoints ∧
    question.clearAndSpecific ∧ ¬ question.disclosedToRespondentInAdvance

theorem noncompliantAfterAdvanceDisclosure {question : InquiryQuestion}
    (disclosed : question.disclosedToRespondentInAdvance) :
    ¬ meetsArticle10 question :=
  fun complies => complies.2.2.2.2.2 disclosed

example : meetsArticle10 ⟨True, True, True, True, True, False⟩ :=
  ⟨trivial, trivial, trivial, trivial, trivial, id⟩

example : ¬ meetsArticle10 ⟨True, True, True, True, True, True⟩ :=
  noncompliantAfterAdvanceDisclosure trivial

/- 原文
第十一条　根据询问议题所涉及的工作，人民政府、人民法院、人民检察院有关负责人应当到会回答询问，其所属部门的主要负责人同时到会回答询问。
询问问题涉及多个部门的，应当由承担主要职责的部门为主答复，其他有关部门补充答复。
-/

/- 跨部门问题的答复分工。询问涉及多个部门时，承担主要职责的部门主答，其他有关部门补充答复 -/
structure DepartmentalInquiry where
  involvesMultipleDepartments : Prop
  responsibleDepartmentLeadsReply : Prop
  otherRelevantDepartmentsSupplementReply : Prop

def meetsArticle11ResponseAllocation (inquiry : DepartmentalInquiry) : Prop :=
  inquiry.involvesMultipleDepartments →
    inquiry.responsibleDepartmentLeadsReply ∧
    inquiry.otherRelevantDepartmentsSupplementReply

theorem multipleDepartmentsRequireLeadAndSupplement {inquiry : DepartmentalInquiry}
    (complies : meetsArticle11ResponseAllocation inquiry)
    (multiple : inquiry.involvesMultipleDepartments) :
    inquiry.responsibleDepartmentLeadsReply ∧
    inquiry.otherRelevantDepartmentsSupplementReply :=
  complies multiple

example : meetsArticle11ResponseAllocation ⟨True, True, True⟩ :=
  fun _ => ⟨trivial, trivial⟩

example : ¬ meetsArticle11ResponseAllocation ⟨True, True, False⟩ :=
  fun complies => (multipleDepartmentsRequireLeadAndSupplement complies trivial).2

end LocalLaw.«山西省».«本级».«山西省各级人民代表大会常务委员会专题询问办法»
