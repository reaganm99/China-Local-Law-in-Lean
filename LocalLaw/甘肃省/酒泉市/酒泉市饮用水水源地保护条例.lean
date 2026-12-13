import Std

/- 《酒泉市饮用水水源地保护条例》
酒泉市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
-/

namespace LocalLaw.«甘肃省».«酒泉市».«酒泉市饮用水水源地保护条例»

/- 原文
第六条　跨县（市、区）的饮用水水源地保护由相关县（市、区）人民政府及其有关部门共同负责，市人民政府生态环境行政主管部门实施监督管理。
-/

/- 跨县级行政区域的水源地。相关县级政府及其部门共同负责，市生态环境主管部门监督 -/
def crossCountyProtection (crossesCounty localJointResponsibility cityOversight : Bool) : Bool :=
  !crossesCounty || (localJointResponsibility && cityOversight)

theorem crossCountyRequiresBothRoles (localJointResponsibility cityOversight : Bool) :
    crossCountyProtection true localJointResponsibility cityOversight =
      (localJointResponsibility && cityOversight) := by rfl

example : crossCountyProtection true true true = true := by decide
example : crossCountyProtection true true false = false := by decide

/- 原文
第二十条　禁止在分散式饮用水水源保护范围内从事下列活动：
（一）修建与供水设施和保护水源无关的建筑物；
（二）畜禽放养，丢弃、掩埋动物尸体；
（三）使用农药；
（四）挖坑、挖沟、取土、堆渣、爆破、打桩；
（五）堆放、倾倒垃圾、粪便、农业生产废弃物；
（六）修建墓地；
（七）其他可能污染饮用水水源的行为。
-/

/- 分散式饮用水水源保护范围内的无关建筑、废弃物及墓地情形。区域内有无关建筑施工、所列废弃物堆放倾倒或墓地施工即触发相应禁令 -/
def dispersedSourceProhibition (inScope unrelatedBuilding listedWasteDisposal cemeteryConstruction : Bool) : Bool :=
  inScope && (unrelatedBuilding || listedWasteDisposal || cemeteryConstruction)

theorem outsideDispersedSourceScope (building waste cemetery : Bool) :
    dispersedSourceProhibition false building waste cemetery = false := by rfl

example : dispersedSourceProhibition true false true false = true := by decide
example : dispersedSourceProhibition true false false false = false := by decide

/- 原文
第二十七条　饮用水水源流域范围内的农业生产者应当采用新技术和病虫害绿色综合防控技术，安全、合理使用化肥、农药，减少使用量，降低农业面源污染。
-/

/- 饮用水水源流域内农业生产者的减量职责。以农业生产者身份且处于该流域作为减量职责的适用条件 -/
def agriculturalInputReductionDuty (agriculturalProducer inSourceBasin : Bool) : Bool :=
  agriculturalProducer && inSourceBasin

theorem farmProducerInBasinHasReductionDuty :
    agriculturalInputReductionDuty true true = true := by decide

example : agriculturalInputReductionDuty true true = true := by decide
example : agriculturalInputReductionDuty true false = false := by decide

/- 原文
第四十二条　违反本条例的规定，造成饮用水水源污染或者损害饮用水水源保护区、分散式饮用水水源保护范围内生态环境的，应当限期采取治理措施，消除污染或者实施生态修复，所需费用由违法者承担。
-/

/- 违规造成水源污染或保护区域生态损害。违规且造成所列后果时须限期治理，由违法者承担费用 -/
def waterSourceRemediationDuty (violation sourcePollution protectedAreaDamage : Bool) : Bool :=
  violation && (sourcePollution || protectedAreaDamage)

theorem noRemediationTriggerWithoutListedHarm (violation : Bool) :
    waterSourceRemediationDuty violation false false = false := by
  cases violation <;> rfl

example : waterSourceRemediationDuty true false true = true := by decide
example : waterSourceRemediationDuty false true false = false := by decide

end LocalLaw.«甘肃省».«酒泉市».«酒泉市饮用水水源地保护条例»
