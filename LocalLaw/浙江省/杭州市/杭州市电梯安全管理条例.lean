import Std

/- 《杭州市电梯安全管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2019-12-18，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市电梯安全管理条例»

/- 原文
第十七条　电梯安装、改造、重大修理完成并经监督检验合格，电梯施工单位将钥匙、相关技术资料和文件等移交给电梯所有权人，即为交付使用。电梯施工单位应当在交付使用前采取措施防止电梯被他人使用。
-/

/- 电梯安装、改造、重大修理后的交付使用认定。施工完成且监督检验合格，施工单位将钥匙、相关技术资料和文件等移交所有权人，即为交付使用 -/
structure ElevatorDelivery where
  workCompleted : Prop
  supervisionInspectionPassed : Prop
  handoverByContractorToOwnerCompleted : Prop

def deliveredForUse (delivery : ElevatorDelivery) : Prop :=
  delivery.workCompleted ∧ delivery.supervisionInspectionPassed ∧
    delivery.handoverByContractorToOwnerCompleted

theorem deliveryRequiresInspectionAndTransfer
    (delivery : ElevatorDelivery) (h : deliveredForUse delivery) :
    delivery.supervisionInspectionPassed ∧ delivery.handoverByContractorToOwnerCompleted :=
  h.2

example : deliveredForUse ⟨True, True, True⟩ :=
  ⟨True.intro, True.intro, True.intro⟩

example : ¬ deliveredForUse ⟨True, False, True⟩ := by
  intro h
  exact h.2.1

/- 原文
第二十三条　经业主大会决定，利用住宅小区电梯投放商业广告的收入可以优先用于电梯维护保养和修理。
-/

/- 住宅小区电梯商业广告收入的优先用途。住宅小区电梯商业广告收入经业主大会决定，可以优先用于电梯维护保养和修理 -/
structure ElevatorRevenueUse where
  revenueFromResidentialElevatorCommercialAds : Prop
  ownersAssemblyDecided : Prop
  proposedUseForElevatorMaintenanceAndRepair : Prop

def eligibleForElevatorRevenuePriority (use : ElevatorRevenueUse) : Prop :=
  use.revenueFromResidentialElevatorCommercialAds ∧ use.ownersAssemblyDecided ∧
    use.proposedUseForElevatorMaintenanceAndRepair

theorem priorityUseConditions (use : ElevatorRevenueUse) :
    eligibleForElevatorRevenuePriority use ↔
      use.revenueFromResidentialElevatorCommercialAds ∧
      (use.proposedUseForElevatorMaintenanceAndRepair ∧ use.ownersAssemblyDecided) := by
  constructor
  · rintro ⟨source, decision, purpose⟩
    exact ⟨source, purpose, decision⟩
  · rintro ⟨source, purpose, decision⟩
    exact ⟨source, decision, purpose⟩

example : eligibleForElevatorRevenuePriority ⟨True, True, True⟩ :=
  ⟨True.intro, True.intro, True.intro⟩

example : ¬ eligibleForElevatorRevenuePriority ⟨False, True, True⟩ :=
  fun eligible => eligible.1

example : ¬ eligibleForElevatorRevenuePriority ⟨True, False, True⟩ :=
  fun eligible => eligible.2.1

example : ¬ eligibleForElevatorRevenuePriority ⟨True, True, False⟩ :=
  fun eligible => eligible.2.2

end LocalLaw.«浙江省».«杭州市».«杭州市电梯安全管理条例»
