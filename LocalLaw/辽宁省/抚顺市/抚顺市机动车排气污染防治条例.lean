import Std

/- 《抚顺市机动车排气污染防治条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2019-07-30，施行日 2019-07-30，修正说明所列抚顺市制定机关，档案题头机关有异，按2019年修正文本建模
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ec9376d146f2
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市机动车排气污染防治条例»

/- 原文
第十四条　机动车由外地转入本市的，应当符合机动车污染物排放标准，在办理注册登记手续时，应当出具有效期内的环保检验合格证明。未提供环保检验合格证明的，公安交通管理部门不予办理机动车注册登记手续。
-/

/- 外地机动车转入的注册登记条件。转入本市的机动车应当符合排放标准，并在办理注册登记时出具有效期内的环保检验合格证明 -/
def transferRegistrationConditions (meetsEmissionStandard hasValidInspectionProof : Bool) : Bool :=
  meetsEmissionStandard && hasValidInspectionProof

theorem transferWithoutValidProofFails (meetsEmissionStandard : Bool) :
    transferRegistrationConditions meetsEmissionStandard false = false := by
  cases meetsEmissionStandard <;> rfl

example : transferRegistrationConditions true true = true := by decide
example : transferRegistrationConditions true false = false := by decide
example : transferRegistrationConditions false true = false := by decide

/- 原文
第二十条　机动车经环保检验不符合机动车污染物排放标准的，生态环境行政主管部门责令限期维修治理并进行复检。
经维修治理仍无法达到制造当时污染物排放标准的，应当按照国家机动车报废制度予以报废。
-/

/- 环保检验后的限期维修复检与报废。环保检验不达标触发限期维修治理和复检，经过维修治理后仍达不到制造当时排放标准触发报废 -/
def repairOrderComplete (failed deadlineRepairOrdered retestOrdered : Bool) : Bool :=
  !failed || (deadlineRepairOrdered && retestOrdered)

def requiresScrappingAfterRepair (repairCompleted meetsOriginalStandard : Bool) : Bool :=
  repairCompleted && !meetsOriginalStandard

theorem noScrappingTriggerBeforeRepair (meetsOriginalStandard : Bool) :
    requiresScrappingAfterRepair false meetsOriginalStandard = false := rfl

example : repairOrderComplete true true true = true := by decide
example : repairOrderComplete true true false = false := by decide
example : repairOrderComplete true false true = false := by decide
example : requiresScrappingAfterRepair true false = true := by decide
example : requiresScrappingAfterRepair true true = false := by decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市机动车排气污染防治条例»
