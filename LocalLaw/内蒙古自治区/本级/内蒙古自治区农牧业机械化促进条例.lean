import Std

/- 《内蒙古自治区农牧业机械化促进条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2018-07-26，施行日 2018-07-26
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区农牧业机械化促进条例»

/- 原文
第十条　自治区人民政府农牧业机械化主管部门会同本级财政、发展改革部门，根据促进农牧业结构调整、保护自然资源与生态环境、推广农牧业新技术与加快农机具更新的原则，确定、公布自治区人民政府支持推广的农牧业机械产品目录，并定期调整。
列入前款目录的产品，应当由农牧业机械生产者自愿提出申请，并通过农牧业机械鉴定机构的推广鉴定。
-/

/- 自治区支持推广目录的产品条件。列入目录的产品须由生产者自愿申请并通过推广鉴定 -/
def MeetsCatalogueProductConditions (voluntaryProducerApplication passedPromotionAppraisal : Bool) : Bool :=
  voluntaryProducerApplication && passedPromotionAppraisal

theorem catalogueConditionsRequireApplicationAndAppraisal
    (voluntaryProducerApplication passedPromotionAppraisal : Bool) :
    MeetsCatalogueProductConditions voluntaryProducerApplication passedPromotionAppraisal = true ↔
      voluntaryProducerApplication = true ∧ passedPromotionAppraisal = true := by
  cases voluntaryProducerApplication <;> cases passedPromotionAppraisal <;> decide

example : MeetsCatalogueProductConditions true true = true := by decide
example : MeetsCatalogueProductConditions false true = false := by decide
example : MeetsCatalogueProductConditions true false = false := by decide

/- 原文
第十八条　销售农牧业机械及其零配件，应当具备与其所销售产品相应的设施、设备等条件，配备专业技术人员。
-/

/- 农牧业机械及零配件的销售条件。销售者须具有与产品相应的设施、设备等条件并配备专业技术人员 -/
def MeetsMachinerySalesConditions (suitableFacilitiesAndEquipment professionalStaff : Bool) : Bool :=
  suitableFacilitiesAndEquipment && professionalStaff

theorem salesConditionsRequireProductResourcesAndStaff
    (suitableFacilitiesAndEquipment professionalStaff : Bool) :
    MeetsMachinerySalesConditions suitableFacilitiesAndEquipment professionalStaff = true ↔
      suitableFacilitiesAndEquipment = true ∧ professionalStaff = true := by
  cases suitableFacilitiesAndEquipment <;> cases professionalStaff <;> decide

example : MeetsMachinerySalesConditions true true = true := by decide
example : MeetsMachinerySalesConditions false true = false := by decide
example : MeetsMachinerySalesConditions true false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区农牧业机械化促进条例»
