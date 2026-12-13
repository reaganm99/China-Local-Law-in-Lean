import Std

/- 《宣城市住宅小区物业管理条例》
宣城市人民代表大会常务委员会 · 索引公布日 2019-06-10，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
-/

namespace LocalLaw.«安徽省».«宣城市».«宣城市住宅小区物业管理条例»

/- 原文
第二十八条　物业服务用房按照下列要求配置：
（一）物业服务用房应当在地面以上。其中，物业服务大厅一般在地面一层根据实际需要设置，并配备无障碍设施等；
（二）物业服务用房应当进行简单装修，具备采光、通风、水、电、通信等正常使用功能；
（三）因规划调整导致总建筑面积发生变动的，应当对物业服务用房的配置作相应调整。
-/

/- 规划调整后的物业服务用房配置。规划调整导致总建筑面积发生变动的，应对物业服务用房的配置作相应调整。 -/
def art28ConfigurationAdjustment (planAdjusted areaChangeFromAdjustment : Bool) : Bool :=
  planAdjusted && areaChangeFromAdjustment

theorem service_space_adjustment_requires_area_change (areaChangeFromAdjustment : Bool) :
    art28ConfigurationAdjustment true areaChangeFromAdjustment = areaChangeFromAdjustment := by
  rfl

example : art28ConfigurationAdjustment true true = true := rfl
example : art28ConfigurationAdjustment true false = false := rfl

/- 原文
第四十二条　物业出租的，业主或者物业使用人应当在签订物业租赁合同后，及时将物业承租人、出租期限、物业服务费用交纳的约定等情况告知业主委员会、物业服务企业。
-/

/- 物业租赁合同签订后的告知。出租物业并签订租赁合同后，业主或物业使用人应及时向业主委员会和物业服务企业告知租赁有关情况。 -/
def art42NoticeCompliant
    (leased contractSigned timelyCommitteeNotice timelyProviderNotice : Bool) : Bool :=
  !(leased && contractSigned) || (timelyCommitteeNotice && timelyProviderNotice)

theorem lease_notice_requires_service_provider (timelyProviderNotice : Bool) :
    art42NoticeCompliant true true true timelyProviderNotice = timelyProviderNotice := by
  rfl

example : art42NoticeCompliant true true true true = true := rfl
example : art42NoticeCompliant true true true false = false := rfl

end LocalLaw.«安徽省».«宣城市».«宣城市住宅小区物业管理条例»


/- 《宣城市住宅小区物业管理条例》
宣城市人民代表大会常务委员会 · 索引公布日 2019-06-10，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
-/

namespace LocalLaw.«安徽省».«宣城市».«宣城市住宅小区物业管理条例».Extra10

/- 原文
第十条　房屋所有权人为业主。
业主身份的确认，以不动产登记簿或者法律、行政法规规定的其他有效证明为依据。
-/

/- 全条。以所有权确定业主资格，以不动产登记簿或法律、行政法规规定的其他有效证明作为确认依据 -/
def hasOwnerIdentificationBasis (landRegisterProof otherStatutoryProof : Bool) : Bool :=
  landRegisterProof || otherStatutoryProof

def canConfirmOwner (holdsOwnership landRegisterProof otherStatutoryProof : Bool) : Bool :=
  holdsOwnership &&
    hasOwnerIdentificationBasis landRegisterProof otherStatutoryProof

theorem propertyConfirmationCriterion (owner register alternative : Bool) :
    canConfirmOwner owner register alternative = true ↔
    owner = true ∧ (register = true ∨ alternative = true) := by
  simp [canConfirmOwner, hasOwnerIdentificationBasis]

theorem ownerCanBeIdentifiedByOtherStatutoryProof :
    canConfirmOwner true false true = true := by decide

example : canConfirmOwner true true false = true := by decide
example : canConfirmOwner true false false = false := by decide
example : canConfirmOwner false false true = false := by decide

end LocalLaw.«安徽省».«宣城市».«宣城市住宅小区物业管理条例».Extra10
