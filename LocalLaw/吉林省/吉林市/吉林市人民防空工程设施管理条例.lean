import Std

/- 《吉林市人民防空工程设施管理条例》
吉林市人民代表大会常务委员会 · 索引公布日 2025-04-15，施行日 2025-04-15
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市人民防空工程设施管理条例»

/- 原文
第十一条　结合民用建筑修建防空地下室的，必须列入该建设项目计划，所需资金应纳入建设项目的总投资计划。
-/

/- 建设项目计划与总投资计划。结合民用建筑修建防空地下室时，建设事项和所需资金分别纳入项目计划和总投资计划。 -/
def planningRequirementsSatisfied
    (builtWithCivilBuilding includedInProjectPlan includedInTotalInvestmentPlan : Bool) : Bool :=
  !builtWithCivilBuilding || (includedInProjectPlan && includedInTotalInvestmentPlan)

theorem projectPlanAloneInsufficient :
    planningRequirementsSatisfied true true false = false := rfl

example : planningRequirementsSatisfied true true true = true := rfl
example : planningRequirementsSatisfied true false true = false := rfl
example : planningRequirementsSatisfied false false false = true := rfl

/- 原文
第二十七条　使用公用人防工程设施的，须经人防主管部门批准，签订使用合同。使用单位人防工程设施的，须经人防主管部门审查同意。
未经人防主管部门批准，任何单位和个人不得转让和转租公用人防工程设施。
-/

/- 设施使用手续。公用设施使用须经主管部门批准并签订合同，单位设施使用须经主管部门审查同意。 -/
inductive FacilityOwnership where
  | publicFacility | unitFacility

def useProceduresSatisfied (ownership : FacilityOwnership)
    (approved reviewedAndAgreed contractSigned : Bool) : Bool :=
  match ownership with
  | .publicFacility => approved && contractSigned
  | .unitFacility => reviewedAndAgreed

theorem publicUseApprovalRequiresContract (reviewedAndAgreed : Bool) :
    useProceduresSatisfied .publicFacility true reviewedAndAgreed false = false := rfl

example : useProceduresSatisfied .publicFacility true false true = true := rfl
example : useProceduresSatisfied .publicFacility false true true = false := rfl
example : useProceduresSatisfied .unitFacility false true false = true := rfl
example : useProceduresSatisfied .unitFacility true false true = false := rfl

/- 原文
第三十三条　当事人对处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。逾期不申请复议，不提起诉讼，又不履行行政处罚决定的，依照有关法律规定予以强制执行。
-/

/- 处罚决定救济及强制执行条件。当事人不服处罚决定可依法申请复议或提起诉讼；逾期未申请复议、未提起诉讼且未履行决定时依法强制执行。 -/
def defaultEnforcementConditions
    (deadlineExpired requestedReconsideration broughtLitigation complied : Bool) : Bool :=
  deadlineExpired && !requestedReconsideration && !broughtLitigation && !complied

theorem reconsiderationPrecludesDefaultEnforcement
    (deadlineExpired broughtLitigation complied : Bool) :
    defaultEnforcementConditions deadlineExpired true broughtLitigation complied = false := by
  simp [defaultEnforcementConditions]

example : defaultEnforcementConditions true false false false = true := rfl
example : defaultEnforcementConditions true false true false = false := rfl
example : defaultEnforcementConditions false false false false = false := rfl
example : defaultEnforcementConditions true false false true = false := rfl

end LocalLaw.«吉林省».«吉林市».«吉林市人民防空工程设施管理条例»
