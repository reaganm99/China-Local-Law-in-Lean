import Std

/- 《辽宁省企业国有资产监督管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2019-07-31，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省企业国有资产监督管理条例»

/- 原文
第四条　省、市、县人民政府应当坚持政企分开、社会公共管理职能与企业国有资产出资人职能分开、所有权与经营权分离和不干预企业依法自主经营的原则，依法履行出资人职责。
-/

/- 省、市、县人民政府依法行使出资人职责。依法履行出资人职责须遵守政企分开、公共管理与出资职能分开、所有权与经营权分离及不干预依法自主经营四项原则。 -/
def investorRoleCompliant (governmentEnterpriseSeparate publicInvestorSeparate
    ownershipManagementSeparate independentOperationRespected lawfulDuties : Prop) : Prop :=
  lawfulDuties ∧ governmentEnterpriseSeparate ∧ publicInvestorSeparate ∧
    ownershipManagementSeparate ∧ independentOperationRespected

theorem investorRolePrinciplesRequired {a b c d duties : Prop}
    (h : investorRoleCompliant a b c d duties) : a ∧ b ∧ c ∧ d := h.2

example : investorRoleCompliant True True True True True := by
  unfold investorRoleCompliant
  decide

example : ¬ investorRoleCompliant True False True True True := by
  unfold investorRoleCompliant
  decide

/- 原文
第十六条　国有独资企业、国有独资公司、国有资本控股公司管理者实行任期制，每届任期三年，连选可以连任。
国有独资公司的董事长、总经理在同一职位任职一般不得超过三个任期。
-/

/- 国有独资企业、国有独资公司及国有资本控股公司管理者任期。管理者每届任期三年，连选可以连任。国有独资公司的董事长、总经理同一职位一般不超过三届。 -/
def assetManagementTermYears : Nat := 3

def assetManagementMayContinue (coveredManager reelected : Prop) : Prop :=
  coveredManager ∧ reelected

def whollyOwnedLeadershipOrdinaryLimit (termsInSameRole : Nat) : Prop :=
  termsInSameRole ≤ 3

theorem fourthTermExceedsOrdinaryLimit : ¬ whollyOwnedLeadershipOrdinaryLimit 4 := by
  unfold whollyOwnedLeadershipOrdinaryLimit
  decide

example : assetManagementTermYears = 3 := rfl

example : whollyOwnedLeadershipOrdinaryLimit 3 := by
  unfold whollyOwnedLeadershipOrdinaryLimit
  decide

example : ¬ assetManagementMayContinue True False := by
  unfold assetManagementMayContinue
  decide

end LocalLaw.«辽宁省».«本级».«辽宁省企业国有资产监督管理条例»
