import Std

/- 《白城市市政设施保护条例》
白城市人民代表大会常务委员会 · 索引公布日 2019-04-25，施行日 2019-04-25
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
-/

namespace LocalLaw.«吉林省».«白城市».«白城市市政设施保护条例»

/- 原文
第十六条　需要挖掘城市道路的，应当在每年12月31日前，将下一年度道路挖掘计划报市政设施行政主管部门，由市政设施行政主管部门统一安排施工作业时间，能够结合施工的，应当交叉合并施工。
逾期未报送计划，因特殊情况确需挖掘的，经市政设施行政主管部门同意，可补报计划。
-/

/- 道路挖掘计划逾期补报。逾期未报且因特殊情况确需挖掘的，经市政设施主管部门同意可补报。 -/
def LatePlanAllowed (specialNeed approved : Prop) : Prop :=
  specialNeed ∧ approved
theorem latePlanAllowed_iff (specialNeed approved : Prop) :
    LatePlanAllowed specialNeed approved ↔ specialNeed ∧ approved := Iff.rfl
example : LatePlanAllowed True True := ⟨trivial, trivial⟩
example : ¬ LatePlanAllowed True False := fun h => h.2

/- 原文
第十七条　因紧急抢修地下管线，未能事先办理道路挖掘审批手续的，应先立即通知市政设施行政主管部门和公安机关交通管理部门，并在开挖道路一个工作日内补办手续。
-/

/- 紧急抢修挖掘道路补办。紧急抢修地下管线无法事先审批的，须立即通知两个指定部门，并在开挖后一个工作日内补办。 -/
def EmergencyProcedure (municipalNotified trafficNotified : Prop) (workdays : Nat) : Prop :=
  municipalNotified ∧ trafficNotified ∧ workdays ≤ 1
theorem emergencyProcedure_iff (municipalNotified trafficNotified : Prop) (workdays : Nat) :
    EmergencyProcedure municipalNotified trafficNotified workdays ↔
      municipalNotified ∧ trafficNotified ∧ workdays ≤ 1 := Iff.rfl
example : EmergencyProcedure True True 1 := ⟨trivial, trivial, by decide⟩
example : ¬ EmergencyProcedure True True 2 := fun h => (by decide : ¬ 2 ≤ 1) h.2.2
example : ¬ EmergencyProcedure True False 0 := fun h => h.2.1

end LocalLaw.«吉林省».«白城市».«白城市市政设施保护条例»


/- 《白城市市政设施保护条例》
白城市人民代表大会常务委员会 · 索引公布日 2019-04-25，施行日 2019-04-25
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
-/

namespace LocalLaw.«吉林省».«白城市».«白城市市政设施保护条例».Extra20

/- 原文
第二十条　在城市桥涵及其设施管理范围内，禁止下列行为：
（一）从事本条例第十条第（二）项至第（九）项所列的行为；
（二）擅自占用桥涵或者改变桥涵结构；
（三）利用桥涵从事牵拉、吊装等作业；
（四）堆放、储存腐蚀性物品、易燃易爆物品或者其它危险物品；
（五）其他损害、侵占城市桥涵及其设施的行为。
-/

/- 第一至三项及第五项。城市桥涵及其设施管理范围内禁止第十条第二至九项所列行为、擅自占用桥涵或改变结构、利用桥涵作业及其他损害或侵占行为 -/
inductive BridgeConduct where
  | unauthorizedAccessOrRamp
  | unauthorizedStructureOrFacility
  | unauthorizedRoadOccupationForProductionOrBusiness
  | brakeTestOnUndesignatedRoad
  | cargoScrapesOrPollutesRoadOrHeavyObjectStrikesRoad
  | mixConstructionMaterialsOnRoad
  | dumpBurnSpillPileOrDryItems
  | dischargeWastewaterExtractSoilOrSetRoadblock
  | washRepairOrMaintainVehiclesOnLanesOrSidewalk
  | unauthorizedBridgeOccupationOrAlteration
  | useBridgeForPullingLiftingOrSimilarWork
  | otherDamageOrEncroachment
  | outsideListedConduct

def bridgeConductProhibited (withinArea : Bool) (conduct : BridgeConduct) : Bool :=
  withinArea && match conduct with
  | .outsideListedConduct => false
  | _ => true

theorem bridgeConductNeedsArea (conduct : BridgeConduct) :
    bridgeConductProhibited false conduct = false := by
  simp [bridgeConductProhibited]

example : bridgeConductProhibited true .unauthorizedAccessOrRamp = true := by decide
example : bridgeConductProhibited true .useBridgeForPullingLiftingOrSimilarWork = true := by decide
example : bridgeConductProhibited false .unauthorizedAccessOrRamp = false := by decide
example : bridgeConductProhibited true .outsideListedConduct = false := by decide

end LocalLaw.«吉林省».«白城市».«白城市市政设施保护条例».Extra20
