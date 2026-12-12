import Std

/- 《江苏省绿色建筑发展条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-01-14，施行日 2025-01-14
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
-/

namespace LocalLaw.«江苏省».«本级».«江苏省绿色建筑发展条例»

/- 原文
第十一条　绿色建筑按照国家规定实行等级管理。
本省新建民用建筑的规划、设计、建设，应当采用基本级以上绿色建筑标准。
政府投资的公共建筑，应当采用二星级以上的绿色建筑标准进行规划、设计、建设。其他使用国有资金投资或者国家融资的大型公共建筑，应当采用高于基本级的绿色建筑标准进行规划、设计、建设。
鼓励其他建筑按照高于基本级的绿色建筑标准进行规划、设计、建设。
-/

/- 新建民用建筑绿色建筑等级。新建民用建筑至少达到基本级，政府投资公共建筑至少为二星级，其他使用国有资金投资或者国家融资的大型公共建筑须高于基本级。 -/
def MeetsGreenGrade (governmentPublic otherStateFundedLargePublic : Prop) (stars : Nat) : Prop :=
  (governmentPublic → 2 ≤ stars) ∧ (otherStateFundedLargePublic → 1 ≤ stars)

theorem twoStarsMeetGovernmentBuildingThreshold {governmentPublic otherStateFundedLargePublic : Prop} {stars : Nat}
    (h : 2 ≤ stars) : MeetsGreenGrade governmentPublic otherStateFundedLargePublic stars :=
  ⟨fun _ => h, fun _ => Nat.le_trans (by decide) h⟩

example : MeetsGreenGrade False True 1 := by unfold MeetsGreenGrade; decide
example : ¬ MeetsGreenGrade True False 1 := by unfold MeetsGreenGrade; decide

/- 原文
第三十四条　使用国有资金投资或者国家融资的大型公共建筑，未达到设计使用年限，确需提前拆除的，应当向社会公示征求意见，并报本级人民政府批准后，向上一级人民政府建设主管部门备案。
-/

/- 大型公共建筑提前拆除程序。国有资金投资或者国家融资的大型公共建筑，在设计使用年限届满前确需拆除的，应公开征求意见，报本级政府批准后向上一级政府建设主管部门备案。 -/
def MeetsEarlyDemolitionProcedure
    (stateInvestment stateFinancing largePublic beforeDesignLife necessary
      publicConsultation localApproval thenFiledWithHigherAuthority : Prop) : Prop :=
  ((stateInvestment ∨ stateFinancing) ∧ largePublic ∧ beforeDesignLife ∧ necessary) →
    publicConsultation ∧ localApproval ∧ thenFiledWithHigherAuthority

theorem earlyDemolitionNeedsThreeProceduralSteps
    {stateInvestment stateFinancing largePublic beforeDesignLife necessary
      publicConsultation localApproval thenFiledWithHigherAuthority : Prop}
    (h : MeetsEarlyDemolitionProcedure stateInvestment stateFinancing largePublic beforeDesignLife necessary
      publicConsultation localApproval thenFiledWithHigherAuthority)
    (funding : stateInvestment ∨ stateFinancing) (building : largePublic)
    (early : beforeDesignLife) (need : necessary) :
    publicConsultation ∧ localApproval ∧ thenFiledWithHigherAuthority :=
  h ⟨funding, building, early, need⟩

example : MeetsEarlyDemolitionProcedure False True True True True True True True := by
  unfold MeetsEarlyDemolitionProcedure
  decide
example : ¬ MeetsEarlyDemolitionProcedure True False True True True True True False := by
  unfold MeetsEarlyDemolitionProcedure
  decide

end LocalLaw.«江苏省».«本级».«江苏省绿色建筑发展条例»
