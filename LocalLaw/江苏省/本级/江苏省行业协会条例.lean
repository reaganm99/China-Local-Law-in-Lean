import Std

/- 《江苏省行业协会条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-05-30，施行日 2025-05-30
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
-/

namespace LocalLaw.«江苏省».«本级».«江苏省行业协会条例»

/- 原文
第十一条　行业协会实行会员制。在本省注册登记的经济组织可以申请加入行业协会。
在本省连续营业六个月以上的非本省注册登记的企业分支机构或者其他经济组织，可以申请加入本省的行业协会。
-/

/- 经济组织申请入会资格。本省注册经济组织可申请入会，非本省注册企业分支机构或者其他经济组织须在本省连续营业至少六个月。 -/
def organizationMayApply (registeredLocally nonlocalEligibleType : Bool) (continuousLocalMonths : Nat) : Prop :=
  registeredLocally = true ∨ (nonlocalEligibleType = true ∧ 6 ≤ continuousLocalMonths)

theorem nonlocalApplication_iff (eligible : Bool) (months : Nat) :
    organizationMayApply false eligible months ↔ eligible = true ∧ 6 ≤ months := by
  simp [organizationMayApply]

example : organizationMayApply true false 0 := by unfold organizationMayApply; decide
example : organizationMayApply false true 6 := by unfold organizationMayApply; decide
example : ¬ organizationMayApply false true 5 := by unfold organizationMayApply; decide

/- 原文
第十三条　符合本条例第十一条规定条件的经济组织，以及农村承包经营户和与本行业有关的专家、学者等个人，承认协会章程，提出书面申请，并经理事会批准同意，可以成为该协会会员。行业协会吸收个人会员加入的，个人会员比例不得超过会员总数的百分之十。
-/

/- 个人入会及比例上限。符合个人申请主体范围、承认章程、书面申请、经理事会批准的个人可以入会，吸收后个人会员不得超过协会会员总数的百分之十。 -/
def individualMayJoin (eligibleIndividual acceptsCharter writtenApplication boardApproval : Bool)
    (individualsAfter totalAfter : Nat) : Prop :=
  eligibleIndividual = true ∧ acceptsCharter = true ∧ writtenApplication = true ∧
    boardApproval = true ∧ individualsAfter * 10 ≤ totalAfter

theorem individualAdmission_requiresCap (eligible charter written approved : Bool)
    (individuals total : Nat) (admission : individualMayJoin eligible charter written approved individuals total) :
    individuals * 10 ≤ total :=
  admission.2.2.2.2

example : individualMayJoin true true true true 1 10 := by unfold individualMayJoin; decide
example : ¬ individualMayJoin true true true true 1 9 := by unfold individualMayJoin; decide
example : ¬ individualMayJoin true true false true 1 20 := by unfold individualMayJoin; decide

end LocalLaw.«江苏省».«本级».«江苏省行业协会条例»
