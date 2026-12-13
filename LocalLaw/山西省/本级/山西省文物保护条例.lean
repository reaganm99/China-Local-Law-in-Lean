import Std

/- 《山西省文物保护条例》
山西省人民代表大会常务委员会 · 索引公布日 2025-06-04，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
-/

namespace LocalLaw.«山西省».«本级».«山西省文物保护条例»

/- 原文
第十四条　国有不可移动文物由使用人负责管理；没有使用人的，根据文物保护单位的级别，由县级以上人民政府设置专门机构或者指定机构负责管理。
非国有不可移动文物由所有人或者使用人负责管理。
-/

/- 不可移动文物管理责任。区分所有制和使用人是否存在，确定可负责管理的主体 -/
inductive RelicManager
  | user | owner | governmentEstablishedOrDesignatedInstitution
  deriving DecidableEq

def relicCanBeManagedBy (stateOwned hasUser : Bool) (manager : RelicManager) : Prop :=
  match stateOwned, hasUser with
  | true, true => manager = .user
  | true, false => manager = .governmentEstablishedOrDesignatedInstitution
  | false, true => manager = .owner ∨ manager = .user
  | false, false => manager = .owner

theorem unusedStateOwnedRelicRequiresDesignatedInstitution {manager : RelicManager}
    (h : relicCanBeManagedBy true false manager) :
    manager = .governmentEstablishedOrDesignatedInstitution := h

example : relicCanBeManagedBy false true .owner := Or.inl rfl
example : ¬ relicCanBeManagedBy true true .owner := by
  intro h
  cases h

/- 原文
第二十三条　国有省级文物保护单位中的纪念建筑物或者古建筑，除可以建立博物馆、文物保管所或者辟为参观游览场所外，改作其他用途的，应当由设区的市人民政府征得省人民政府文物行政部门审核同意后，报省人民政府批准。
-/

/- 国有省级文物建筑改作其他用途的审批。纪念建筑物和古建筑改作其他用途时，设区的市人民政府先取得省文物行政部门审核同意，再报省人民政府批准 -/
inductive ProtectedBuildingUse
  | museum | relicRepository | visitorSite | other
  deriving DecidableEq

def satisfiesReuseApproval (stateOwnedProvincialProtected historicalBuilding : Bool)
    (newUse : ProtectedBuildingUse) (municipalSubmissionAfterReview provincialApproval : Bool) : Prop :=
  (stateOwnedProvincialProtected = true ∧ historicalBuilding = true ∧ newUse = .other) →
    municipalSubmissionAfterReview = true ∧ provincialApproval = true

theorem otherUseNeedsProvincialApproval {submitted approved : Bool}
    (h : satisfiesReuseApproval true true .other submitted approved) : approved = true :=
  (h ⟨rfl, rfl, rfl⟩).2

example : satisfiesReuseApproval true true .other true true :=
  fun _ => ⟨rfl, rfl⟩
example : ¬ satisfiesReuseApproval true true .other true false := by
  intro h
  cases otherUseNeedsProvincialApproval h

end LocalLaw.«山西省».«本级».«山西省文物保护条例»
