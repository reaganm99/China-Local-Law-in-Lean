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


/- 《珠海市防治船舶污染水域条例》
珠海市人民代表大会常务委员会 · 索引公布日 2019-01-19，施行日 2019-01-19
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
-/

namespace LocalLaw.«广东省».«珠海市».«珠海市防治船舶污染水域条例».Extra30

/- 原文
第三十条　来自疫情港口水域的船舶垃圾、压载水，必须申请出入境检验检疫部门进行卫生处理后方可接收处理。
-/

/- 疫情港口来源废物接收程序。来自疫情港口水域的船舶垃圾或压载水，须申请出入境检验检疫部门卫生处理并完成后方可接收。 -/
def portWasteReceptionCompliance (epidemicPort coveredWaste appliedToInspectionQuarantine
    sanitationCompletedBeforeReception : Bool) : Bool :=
  !(epidemicPort && coveredWaste) || (appliedToInspectionQuarantine && sanitationCompletedBeforeReception)
theorem portWasteReceptionProcedureIff (appliedToInspectionQuarantine sanitationCompletedBeforeReception : Bool) :
    portWasteReceptionCompliance true true appliedToInspectionQuarantine sanitationCompletedBeforeReception = true ↔
    appliedToInspectionQuarantine = true ∧ sanitationCompletedBeforeReception = true := by
  simp [portWasteReceptionCompliance, Bool.and_eq_true]
example : portWasteReceptionCompliance true true true true = true := by decide
example : portWasteReceptionCompliance true true true false = false := by decide

/- 原文
第三十七条　有关主管部门应当对水域进行监视，对船舶、码头、水上过驳作业区以及其他有关作业现场进行监督，发现违反本条例规定的行为时，应当予以制止，并依法处理。
-/

/- 主管部门监督与处置。主管部门须监视水域、监督现场，发现违反条例须制止并依法处理。 -/
def maritimePollutionOversight (monitorsWaters overseesSites findsViolation stopsViolation lawfullyHandles : Bool) : Bool :=
  monitorsWaters && overseesSites && (!findsViolation || (stopsViolation && lawfullyHandles))
theorem maritimePollutionEnforcementIff (monitorsWaters overseesSites stopsViolation lawfullyHandles : Bool) :
    maritimePollutionOversight monitorsWaters overseesSites true stopsViolation lawfullyHandles = true ↔
    monitorsWaters = true ∧ overseesSites = true ∧ stopsViolation = true ∧ lawfullyHandles = true := by
  simp [maritimePollutionOversight, Bool.and_eq_true, and_assoc]
example : maritimePollutionOversight true true false false false = true := by decide
example : maritimePollutionOversight true true true true false = false := by decide

/- 原文
第五十五条　珠海市渔业行政主管部门负责对渔港水域内的非军事船舶和渔港水域外渔业船舶行使本条例规定的主管部门的职权。
-/

/- 渔业主管部门管辖。渔港水域内非军事船舶及水域外渔业船舶由市渔业行政主管部门行使条例职权。 -/
def municipalFisheryAuthority (insideFishingHarbor nonMilitary fishingVessel : Bool) : Bool :=
  if insideFishingHarbor then nonMilitary else fishingVessel
theorem fisheryAuthorityInsidePortIff (nonMilitary fishingVessel : Bool) :
    municipalFisheryAuthority true nonMilitary fishingVessel = true ↔ nonMilitary = true := by rfl
example : municipalFisheryAuthority false true true = true := by decide
example : municipalFisheryAuthority false true false = false := by decide
example : municipalFisheryAuthority true false false = false := by decide

end LocalLaw.«广东省».«珠海市».«珠海市防治船舶污染水域条例».Extra30
