import Std

/- 《内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-07-24，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c50ef73254
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法»

/- 原文
第五条　归侨、侨眷的身份，由其户籍所在地的旗县级以上人民政府负责侨务工作的机构根据本人申请审核认定。
-/

/- 归侨、侨眷的身份审核认定。本人提出申请，由其户籍所在地旗县级以上人民政府负责侨务工作的机构审核认定。 -/
def recognitionReview (personalApplication registeredLocality countyOrAbove overseasChineseOffice : Bool) : Bool :=
  personalApplication && registeredLocality && countyOrAbove && overseasChineseOffice

theorem recognition_requires_registered_locality (level office : Bool) :
    recognitionReview true false level office = false := by
  rfl

example : recognitionReview true true true true = true := by decide
example : recognitionReview false true true true = false := by decide

/- 原文
第九条　旗县级以上人民政府负责侨务工作的机构，按照国家有关规定受理、审批华侨回国定居申请，签发《华侨回国定居证》。公安机关依据《华侨回国定居证》负责办理常住户口登记手续。
-/

/- 华侨回国定居审批和常住户口登记。旗县级以上政府负责侨务工作的机构依国家规定受理、审批和签发定居证，公安机关依据该证办理常住户口登记。 -/
def settlementIssuanceOffice (countyOrAbove overseasChineseOffice : Bool) : Bool :=
  countyOrAbove && overseasChineseOffice

def settlementRegistration (publicSecurity hasSettlementCertificate : Bool) : Bool :=
  publicSecurity && hasSettlementCertificate

theorem registration_requires_settlement_certificate (publicSecurity : Bool) :
    settlementRegistration publicSecurity false = false := by
  cases publicSecurity <;> rfl

example : settlementIssuanceOffice true true = true ∧ settlementRegistration true true = true := by decide
example : settlementIssuanceOffice true true = true ∧ settlementRegistration true false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法»
