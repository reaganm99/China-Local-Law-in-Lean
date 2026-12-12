import Std

/- 《扬州市市区停车场建设和管理条例》
扬州市人民代表大会常务委员会 · 索引公布日 2023-08-10，施行日 2023-08-10
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市市区停车场建设和管理条例»

/- 原文
第九条　市自然资源和规划主管部门会同市公安机关、住房和城乡建设、城市管理、交通运输等主管部门，根据国土空间规划和交通发展需要组织编制停车场专项规划，经市人民政府批准后公布实施。
经批准的停车场专项规划，应当纳入国土空间控制性详细规划，任何单位和个人不得擅自变更。确需变更的，应当依照原审批程序报批，但不得减少停车泊位总量。
-/

/- 经批准的停车场专项规划变更。规划确需变更时应依原审批程序报批并维持停车泊位总量。 -/
def planChangeMeetsRequirements (necessary reportedThroughOriginalProcedure : Bool)
    (beforeSpaces afterSpaces : Nat) : Prop :=
  necessary = true ∧ reportedThroughOriginalProcedure = true ∧ beforeSpaces ≤ afterSpaces

theorem fewerSpacesPrecludePlanChange (beforeSpaces afterSpaces : Nat)
    (decreased : afterSpaces < beforeSpaces) :
    ¬ planChangeMeetsRequirements true true beforeSpaces afterSpaces := by
  intro meetsRequirements
  exact (Nat.not_le_of_lt decreased) meetsRequirements.2.2

example : planChangeMeetsRequirements true true 80 80 := by
  unfold planChangeMeetsRequirements
  decide

example : ¬ planChangeMeetsRequirements true false 80 100 := by
  unfold planChangeMeetsRequirements
  decide

/- 原文
第十九条　老旧住宅区等停车供需矛盾突出区域，区人民政府、市功能区管理委员会应当结合住宅区停车需求等因素制定片区停车综合改善方案。
规划改造老旧住宅区，可以利用住宅区以及周边存量土地建设停车场，但应当征得土地所有权人或者使用权人同意且不得违反规划要求。
-/

/- 利用存量土地改造老旧住宅区停车设施。利用住宅区或周边存量土地建设停车场须征得土地所有权人或者使用权人同意，并满足规划要求。 -/
def mayBuildOnExistingLand (ownerConsent useRightHolderConsent planningCompliant : Bool) : Bool :=
  (ownerConsent || useRightHolderConsent) && planningCompliant

theorem consentDoesNotOverridePlanningRequirements (ownerConsent useRightHolderConsent : Bool) :
    mayBuildOnExistingLand ownerConsent useRightHolderConsent false = false := by
  cases ownerConsent <;> cases useRightHolderConsent <;> decide

example : mayBuildOnExistingLand false true true = true := by decide
example : mayBuildOnExistingLand false false true = false := by decide

end LocalLaw.«江苏省».«扬州市».«扬州市市区停车场建设和管理条例»
