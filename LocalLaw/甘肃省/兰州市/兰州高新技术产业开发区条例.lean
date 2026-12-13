import Std

/- 《兰州高新技术产业开发区条例》
兰州市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127f7795537fe
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州高新技术产业开发区条例»

/- 原文
第九条　高新区管委会根据有关规定，按照"精简、统一、效能"原则，可以设立相应的职能部门，负责相关管理工作。
-/

/- 高新区管委会设立职能部门。依有关规定和精简、统一、效能原则，管委会可设立负责相关管理工作的职能部门 -/
def mayEstablishDepartment (followsRules streamlined unified effective : Bool) : Bool :=
  followsRules && streamlined && unified && effective

theorem functionalDepartmentPermission :
    mayEstablishDepartment true true true true = true := by decide

example : mayEstablishDepartment true true true true = true := by decide
example : mayEstablishDepartment false true true true = false := by decide

/- 原文
第十条　高新区管委会应当向社会公开有关的优惠政策、审批事项、收费项目与标准、办事程序、服务承诺以及其他可以向社会公开的政务信息，为高新区的组织和个人提供优质、高效、便捷的服务。
-/

/- 管委会政务公开和服务职责。管委会应向社会公开优惠政策、审批事项、收费项目与标准、办事程序、服务承诺和其他可公开政务信息，并为区内组织和个人提供优质、高效、便捷的服务 -/
inductive ZoneInformation where
  | preferentialPolicy | approvalItem | chargeItemAndStandard | procedure | serviceCommitment
  | other (disclosable : Bool)

def requiresPublicDisclosure : ZoneInformation → Bool
  | .other disclosable => disclosable
  | _ => true

inductive ZoneRecipient where
  | organization (inZone : Bool)
  | individual (inZone : Bool)

def qualifiesForZoneService : ZoneRecipient → Bool
  | .organization inZone | .individual inZone => inZone

def meetsZoneServiceStandard (quality efficient convenient : Bool) : Bool :=
  quality && efficient && convenient

theorem committeeTransparencyAndService (disclosable : Bool) :
    requiresPublicDisclosure .chargeItemAndStandard = true ∧
    requiresPublicDisclosure (.other disclosable) = disclosable ∧
    qualifiesForZoneService (.organization true) = true ∧
    qualifiesForZoneService (.individual true) = true ∧
    meetsZoneServiceStandard true true true = true := by
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

example : requiresPublicDisclosure .serviceCommitment = true := by decide
example : requiresPublicDisclosure (.other false) = false := by decide
example : meetsZoneServiceStandard true false true = false := by decide

end LocalLaw.«甘肃省».«兰州市».«兰州高新技术产业开发区条例»
