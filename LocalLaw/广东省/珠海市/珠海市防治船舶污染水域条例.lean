import Std

/- 《珠海市防治船舶污染水域条例》
珠海市人民代表大会常务委员会 · 索引公布日 2019-01-19，施行日 2019-01-19
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
-/

namespace LocalLaw.«广东省».«珠海市».«珠海市防治船舶污染水域条例»

/- 原文
第二条　本条例适用于珠海市辖区水域内（以下简称水域）的船舶、码头、水上装卸设施及其所有人、经营人和从事有关作业活动的任何单位和个人。
在水域以外发生船舶污染事故，造成水域污染损害的，也适用本条例。
-/

/- 域内对象及域外事故。辖区内受规制对象适用条例，辖区外船舶污染事故造成辖区水域污染损害的也适用。 -/
def pollutionOrdinanceApplies (localCoveredSubject outsideVesselAccident localWaterDamage : Bool) : Bool :=
  localCoveredSubject || (outsideVesselAccident && localWaterDamage)

theorem outsideAccidentWithLocalDamageCovered :
    pollutionOrdinanceApplies false true true = true := rfl

example : pollutionOrdinanceApplies true false false = true := rfl
example : pollutionOrdinanceApplies false true false = false := rfl

/- 原文
第三十三条　船舶修造厂修理船舶产生的垃圾、油污水和其他废弃物，由船舶修造厂负责回收处理，不得投弃入水。
-/

/- 修船废弃物。船舶修造厂须回收处理修船废弃物，且不得投弃入水。 -/
def repairWasteCompliance (recoveredAndHandled dumpedIntoWater : Bool) : Bool :=
  recoveredAndHandled && !dumpedIntoWater

theorem disposalIntoWaterFails : repairWasteCompliance true true = false := rfl

example : repairWasteCompliance true false = true := rfl
example : repairWasteCompliance false false = false := rfl

/- 原文
第四十三条　船舶造成水域污染，必须缴纳有关清除污染、打捞、拖航等强制措施的费用以及罚款或者提供相应的经济担保，并经主管部门认可后，方可开航。
-/

/- 污染船舶开航条件。发生水域污染的船舶须缴纳费用及罚款或提供经济担保，并经主管部门认可后才能开航。 -/
def departureAfterPollution (feesPaid finesPaid guaranteed approved : Bool) : Bool :=
  ((feesPaid && finesPaid) || guaranteed) && approved

theorem approvedGuaranteeSuffices (feesPaid finesPaid : Bool) :
    departureAfterPollution feesPaid finesPaid true true = true := by
  simp [departureAfterPollution]

example : departureAfterPollution true true false true = true := rfl
example : departureAfterPollution false false true false = false := rfl

end LocalLaw.«广东省».«珠海市».«珠海市防治船舶污染水域条例»
