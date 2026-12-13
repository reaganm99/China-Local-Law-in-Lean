import Std

/- 《呼和浩特市燃气管理条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2023-12-13，施行日 2023-12-13
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市燃气管理条例»

/- 原文
第十九条　取得《燃气经营许可证》的燃气经营者增设或者取消加气站、瓶装供应站、气化站等各类供应站（点），应当依法向发证机关申请变更许可范围，增设站（点）未申请变更许可范围的，按无证经营查处。
-/

/- 持证经营者变更许可范围的申请义务与增设未申请的处理。已有经营许可证时，增设或取消供应站点均须申请变更。条文仅就增设且未申请的情形规定按无证经营查处。 -/
inductive StationChange where
  | addition | removal | unchanged

def mustApplyForScopeChange : StationChange → Bool
  | .addition | .removal => true
  | .unchanged => false

def listedUnlicensedEnforcement (change : StationChange) (applied : Bool) : Bool :=
  match change with
  | .addition => !applied
  | .removal | .unchanged => false

theorem licensedStationChangeRules (change : StationChange) (applied : Bool) :
    (mustApplyForScopeChange change = true ↔
      change = .addition ∨ change = .removal) ∧
    (listedUnlicensedEnforcement change applied = true ↔
      change = .addition ∧ applied = false) := by
  cases change <;> cases applied <;> simp [mustApplyForScopeChange, listedUnlicensedEnforcement]

example : mustApplyForScopeChange .removal = true := rfl
example : listedUnlicensedEnforcement .addition false = true := rfl
example : listedUnlicensedEnforcement .addition true = false := rfl
example : listedUnlicensedEnforcement .removal false = false := rfl

/- 原文
第三十七条　新建住宅小区必须设计和安装智能燃气计量表、安全自闭阀，费用列入工程造价支出，建设单位不得向业主另行收取费用。
-/

/- 新建住宅小区列明设施的费用安排。列明设施费用应列入工程造价支出，建设单位不得向业主另行收取该费用。 -/
def listedCostArrangementComplies (includedInProjectCost separatelyCharged : Bool) : Bool :=
  includedInProjectCost && !separatelyCharged

theorem newResidentialCostConditions (includedInProjectCost separatelyCharged : Bool) :
    listedCostArrangementComplies includedInProjectCost separatelyCharged = true ↔
      includedInProjectCost = true ∧ separatelyCharged = false := by
  cases includedInProjectCost <;> cases separatelyCharged <;> decide

example : listedCostArrangementComplies true false = true := rfl
example : listedCostArrangementComplies true true = false := rfl
example : listedCostArrangementComplies false false = false := rfl

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市燃气管理条例»
