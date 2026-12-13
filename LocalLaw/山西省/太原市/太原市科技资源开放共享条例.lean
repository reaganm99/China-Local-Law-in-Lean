import Std

/- 《太原市科技资源开放共享条例》
太原市人民代表大会常务委员会 · 施行日 2011-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281981015a5b
-/

namespace LocalLaw.«山西省».«太原市».«太原市科技资源开放共享条例»

/- 原文
第十条　科技资源拥有者提供科技资源共享服务享有下列权利，并履行相应义务：
（一）科技资源的所有权和其他权利受法律保护；
（二）按照本条例第九条的规定收取费用；
（三）提供共享服务达到考核要求的，可以获得财政资金的运行补贴和升级改造补助费；
（四）具备保管、维护科技资源的技术水平、专业人员、相关设施以及管理制度等条件，保持科技资源的完好正常，保证用户使用；
（五）为用户保守技术秘密。
-/

/- 第三项财政补助。科技资源拥有者提供共享服务达到考核要求后，可以获得财政资金运行补贴和升级改造补助费 -/
def subsidyEligibility (providesSharedServices meetsAssessment : Bool) : Bool :=
  providesSharedServices && meetsAssessment

theorem subsidyEligibility_iff (providesSharedServices meetsAssessment : Bool) :
    subsidyEligibility providesSharedServices meetsAssessment = true ↔
      providesSharedServices = true ∧ meetsAssessment = true := by
  simp [subsidyEligibility]

example : subsidyEligibility true true = true := by decide
example : subsidyEligibility true false = false := by decide

/- 原文
第十一条　科技资源使用者享有下列权利，并履行相应义务：
（一）依法使用共享科技资源的权利；
（二）除法律另有规定或者双方当事人另有约定外，对利用共享科技资源形成的成果和新的科技资源，具有所有权；
（三）按照本条例第九条的规定支付费用；
（四）合理、妥善使用科技资源，采取有效保护和管理措施，防止科技资源的损毁或者丢失；
（五）不得侵犯科技资源拥有者的知识产权和相关权益。
-/

/- 第二项成果和新资源所有权。利用共享资源形成的成果和新的科技资源原则上归使用者所有，法律另有规定或双方另有约定时从其规定或约定 -/
def defaultOwnership (formedUsingSharedResources lawProvidesOtherwise
    partiesAgreeOtherwise : Bool) : Bool :=
  formedUsingSharedResources && !lawProvidesOtherwise && !partiesAgreeOtherwise

theorem defaultOwnership_iff (formedUsingSharedResources lawProvidesOtherwise partiesAgreeOtherwise : Bool) :
    defaultOwnership formedUsingSharedResources lawProvidesOtherwise partiesAgreeOtherwise = true ↔
      formedUsingSharedResources = true ∧ lawProvidesOtherwise = false ∧
        partiesAgreeOtherwise = false := by
  simp [defaultOwnership, and_assoc]

example : defaultOwnership true false false = true := by decide
example : defaultOwnership true true false = false := by decide
example : defaultOwnership true false true = false := by decide

end LocalLaw.«山西省».«太原市».«太原市科技资源开放共享条例»
