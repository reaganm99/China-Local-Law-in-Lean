import Std

/- 《天津市市场主体登记管理若干规定》
天津市人民代表大会常务委员会 · 索引公布日 2022-01-07，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6c10eaea0429
-/

namespace LocalLaw.«天津市».«天津市市场主体登记管理若干规定»

/- 原文
第九条　市场主体只能登记一个住所或者主要经营场所。
本市市场主体在住所或者主要经营场所外有多个符合规定的实际经营场所，可以自主选择在登记地或者其他实际经营场所所在地的市场监督管理部门申报多址信息，免于设立分支机构。国家和本市另有规定的除外。
-/

/- 多址信息申报的分支机构豁免。本市市场主体在登记的住所或主要经营场所之外有两个以上符合规定的实际经营场所时，可选择登记地或其他实际经营场所所在地申报，国家或本市另有规定的情形除外。 -/
inductive MultiSiteFilingOffice where
  | registrationPlace
  | otherOperatingPlace
  | elsewhere
  deriving DecidableEq

def canFileWithoutSettingUpBranches (localEntity specialProvision : Bool)
    (qualifyingAdditionalSites : Nat) (office : MultiSiteFilingOffice) : Prop :=
  localEntity = true ∧ 2 ≤ qualifyingAdditionalSites ∧
    (office = .registrationPlace ∨ office = .otherOperatingPlace) ∧ specialProvision = false

theorem specialProvisionPrecludesBranchExemption (localEntity : Bool)
    (sites : Nat) (office : MultiSiteFilingOffice) :
    ¬ canFileWithoutSettingUpBranches localEntity true sites office := by
  simp [canFileWithoutSettingUpBranches]

example : canFileWithoutSettingUpBranches true false 2 .otherOperatingPlace := by
  unfold canFileWithoutSettingUpBranches
  decide
example : ¬ canFileWithoutSettingUpBranches true false 1 .registrationPlace := by
  unfold canFileWithoutSettingUpBranches
  decide
example : ¬ canFileWithoutSettingUpBranches true false 3 .elsewhere := by
  unfold canFileWithoutSettingUpBranches
  decide

end LocalLaw.«天津市».«天津市市场主体登记管理若干规定»
