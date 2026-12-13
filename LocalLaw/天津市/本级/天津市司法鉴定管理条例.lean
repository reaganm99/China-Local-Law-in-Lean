import Std

/- 《天津市司法鉴定管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2019-09-27，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
-/

namespace LocalLaw.«天津市».«本级».«天津市司法鉴定管理条例»

/- 原文
第十四条　司法鉴定人和司法鉴定机构变更登记事项，应当由司法鉴定机构向市司法行政部门提出变更登记申请，市司法行政部门按照有关规定审核办理。
-/

/- 变更登记申请和审核。司法鉴定人或司法鉴定机构的登记事项变更均由司法鉴定机构向市司法行政部门申请，由市司法行政部门依规审核办理。 -/
inductive RegistrationActor where
  | examiner
  | institution
  | municipalJusticeDepartment
  | districtJusticeDepartment
  deriving DecidableEq

def registrationChangeRoute (applicant recipient reviewer : RegistrationActor) : Prop :=
  applicant = .institution ∧ recipient = .municipalJusticeDepartment ∧
    reviewer = .municipalJusticeDepartment

theorem examinerCannotApplyDirectly (recipient reviewer : RegistrationActor) :
    ¬ registrationChangeRoute .examiner recipient reviewer := by
  simp [registrationChangeRoute]

example : registrationChangeRoute .institution .municipalJusticeDepartment
    .municipalJusticeDepartment := by unfold registrationChangeRoute; decide
example : ¬ registrationChangeRoute .institution .districtJusticeDepartment
    .districtJusticeDepartment := by unfold registrationChangeRoute; decide

/- 原文
第四十条　司法鉴定人或者司法鉴定机构有下列情形之一的，由市司法行政部门给予停止从事司法鉴定业务三个月以上一年以下的处罚；情节严重的，撤销登记：
（一）因严重不负责任给当事人合法权益造成重大损失的；
（二）提供虚假证明文件或者采取其他欺诈手段，骗取登记的；
（三）经人民法院依法通知，拒绝出庭作证的；
（四）法律、行政法规规定的其他情形。
司法鉴定人故意作虚假鉴定，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依照前款规定处罚。
-/

/- 第一款所列情形的行政处罚。将第一款所列任一情形成立作为输入，情节严重时撤销登记，其余情形停业三个月以上一年以下。 -/
inductive FirstParagraphSanction where
  | suspend (months : Nat)
  | revokeRegistration
  deriving DecidableEq

def firstParagraphSanctionFits (listedGround serious : Bool)
    (sanction : FirstParagraphSanction) : Prop :=
  listedGround = true ∧
    match sanction with
    | .suspend months => serious = false ∧ 3 ≤ months ∧ months ≤ 12
    | .revokeRegistration => serious = true

theorem ordinarySuspensionMonthBounds (months : Nat) (listedGround : Bool)
    (h : firstParagraphSanctionFits listedGround false (.suspend months)) :
    3 ≤ months ∧ months ≤ 12 :=
  h.2.2

example : firstParagraphSanctionFits true false (.suspend 12) := by
  unfold firstParagraphSanctionFits
  decide
example : ¬ firstParagraphSanctionFits true true (.suspend 3) := by
  unfold firstParagraphSanctionFits
  decide
example : firstParagraphSanctionFits true true .revokeRegistration := by
  unfold firstParagraphSanctionFits
  decide

end LocalLaw.«天津市».«本级».«天津市司法鉴定管理条例»
