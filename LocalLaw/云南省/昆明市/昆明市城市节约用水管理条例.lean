import Std

/- 《昆明市城市节约用水管理条例》
昆明市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127e41f1c2322
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市城市节约用水管理条例»

/- 原文
第十六条　经批准开凿的地下水井，取用地下水应装表计量，缴纳地下水资源费和污水处理费，纳入计划用水管理。
-/

/- 批准水井取水管理。获批地下水井取水须装表计量、缴水资源及处理费并纳入计划。 -/
def groundwaterWellAdministration (approvedGroundwaterWell extractsGroundwater measuresWithMeter paysGroundwaterResourceFee paysWastewaterTreatmentFee includedInPlannedUse : Bool) : Bool :=
  !(approvedGroundwaterWell && extractsGroundwater) || (measuresWithMeter && paysGroundwaterResourceFee && paysWastewaterTreatmentFee && includedInPlannedUse)
theorem groundwaterWellAdministrationRequired (measuresWithMeter paysGroundwaterResourceFee paysWastewaterTreatmentFee includedInPlannedUse : Bool) :
    groundwaterWellAdministration true true measuresWithMeter paysGroundwaterResourceFee paysWastewaterTreatmentFee includedInPlannedUse = true ↔ measuresWithMeter = true ∧ paysGroundwaterResourceFee = true ∧ paysWastewaterTreatmentFee = true ∧ includedInPlannedUse = true := by
  simp [groundwaterWellAdministration, Bool.and_eq_true, and_assoc]
example : groundwaterWellAdministration true true true true true true = true := by decide
example : groundwaterWellAdministration true true false true true true = false := by decide

/- 原文
第三十二条　积极采用低洼草坪、渗水地面等雨水收集利用方法节约用水。
-/

/- 雨水利用倡导。积极采用低洼草坪、透水地面等集雨措施，节约用水。 -/
def rainwaterConservationApproach (usesRainwaterCollectionMethod servesWaterConservation : Bool) : Bool :=
  usesRainwaterCollectionMethod && servesWaterConservation

theorem rainwaterConservationApproachIff (usesRainwaterCollectionMethod servesWaterConservation : Bool) :
    rainwaterConservationApproach usesRainwaterCollectionMethod servesWaterConservation = true ↔ usesRainwaterCollectionMethod = true ∧ servesWaterConservation = true := by
  simp [rainwaterConservationApproach, Bool.and_eq_true]

example : rainwaterConservationApproach true true = true := by decide
example : rainwaterConservationApproach false true = false := by decide
example : rainwaterConservationApproach true false = false := by decide

/- 原文
第三十九条　再生水的管道、水箱等外部设施表面应涂成浅绿色，并严禁与自来水、地下水供水管道直接连接，出水口必须标有"非饮用水"字样和其他明显标志。
-/

/- 再生水标识及隔离。外表浅绿色，禁止直接连自来水或地下水管道，出水口有非饮用水字样及醒目标识。 -/
def reclaimedWaterCompliance (lightGreen directlyConnectedTap directlyConnectedGroundwater
    markedNonPotable conspicuousOtherMark : Bool) : Bool :=
  lightGreen && !directlyConnectedTap && !directlyConnectedGroundwater && markedNonPotable && conspicuousOtherMark
theorem reclaimedPipingSeparation (directlyConnectedTap directlyConnectedGroundwater : Bool) :
    reclaimedWaterCompliance true directlyConnectedTap directlyConnectedGroundwater true true = true ↔
    directlyConnectedTap = false ∧ directlyConnectedGroundwater = false := by
  cases directlyConnectedTap <;> cases directlyConnectedGroundwater <;> decide
example : reclaimedWaterCompliance true false false true true = true := by decide
example : reclaimedWaterCompliance true false true true true = false := by decide

end LocalLaw.«云南省».«昆明市».«昆明市城市节约用水管理条例»
