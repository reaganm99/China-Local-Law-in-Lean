import Std

/- 《新疆维吾尔自治区产品质量监督条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2020-05-14，施行日 2020-05-14
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区产品质量监督条例»

/- 原文
第九条　监督检查计划由县级以上市场监督管理部门统一协调、审批、下达并组织实施。下级监督检查计划应当报上一级市场监督管理部门备案。
上级监督抽查的产品，下级不得重复抽查。产品质量监督检验数据在同一检查周期内应当作为有关部门监督检查的共同依据。企业有权拒绝法律、法规未规定或者未纳入计划的监督检查。
-/

/- 企业拒绝监督检查。企业有权拒绝法律、法规未规定或者未纳入计划的监督检查。 -/
def EnterpriseMayRefuse (providedByLaw includedInPlan : Bool) : Prop :=
  providedByLaw = false ∨ includedInPlan = false

theorem missingBasisAllowsRefusal (providedByLaw includedInPlan : Bool)
    (missingBasis : providedByLaw = false) :
    EnterpriseMayRefuse providedByLaw includedInPlan :=
  Or.inl missingBasis

example : EnterpriseMayRefuse false true := by unfold EnterpriseMayRefuse; decide
example : EnterpriseMayRefuse true false := by unfold EnterpriseMayRefuse; decide
example : ¬ EnterpriseMayRefuse true true := by unfold EnterpriseMayRefuse; decide

/- 原文
第十一条　产品质量检验机构应当按照规定的程序、检验方法和期限检验产品，出具真实、准确、公正的检验数据和检验结论。
被检查者对检验结果有异议的，可在接到检验报告之日起十五日内，向实施监督抽查的市场监督管理部门或者其上级市场监督管理部门申请复检，由受理复检的市场监督管理部门作出复检结论。
-/

/- 异议复检申请。被检查者有异议的，可在接到检验报告之日起十五日内向实施监督抽查的市场监督管理部门或其上级申请复检。 -/
inductive ReviewAuthority where
  | inspecting
  | superior
  | other
  deriving DecidableEq

def ReviewApplicationAllowed (objects : Bool) (elapsedDays : Nat) (authority : ReviewAuthority) : Prop :=
  objects = true ∧ elapsedDays ≤ 15 ∧
    (authority = .inspecting ∨ authority = .superior)

theorem higherAuthorityAcceptsApplication (objects : Bool) (elapsedDays : Nat)
    (objection : objects = true) (timely : elapsedDays ≤ 15) :
    ReviewApplicationAllowed objects elapsedDays .superior :=
  ⟨objection, timely, Or.inr rfl⟩

example : ReviewApplicationAllowed true 15 .inspecting := by unfold ReviewApplicationAllowed; decide
example : ¬ ReviewApplicationAllowed true 16 .superior := by unfold ReviewApplicationAllowed; decide
example : ¬ ReviewApplicationAllowed true 15 .other := by unfold ReviewApplicationAllowed; decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区产品质量监督条例»
