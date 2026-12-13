import Std

/- 《大连太平湾合作创新区条例》
大连市人民代表大会常务委员会 · 索引公布日 2023-05-30，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
-/

namespace LocalLaw.«辽宁省».«大连市».«大连太平湾合作创新区条例»

/- 原文
第四条　合作创新区采取政企合作、管委会+公司的综合开发建设和运营模式，开发期限、具体运营模式以及收益分配由合作创新区相关合作方协商议定。
-/

/- 合作方协商事项。合作方协商议定开发期限、具体运营模式及收益分配 -/
def cooperationTermsAgreed (developmentTerm operatingModel revenueAllocation : Bool) : Prop :=
  developmentTerm = true ∧ operatingModel = true ∧ revenueAllocation = true

theorem negotiationRequiresRevenueAllocation (developmentTerm operatingModel : Bool) :
    ¬ cooperationTermsAgreed developmentTerm operatingModel false := by
  intro agreed
  cases agreed.2.2

example : cooperationTermsAgreed true true true := by
  unfold cooperationTermsAgreed
  decide

example : ¬ cooperationTermsAgreed false true true := by
  unfold cooperationTermsAgreed
  decide

/- 原文
第二十三条　市人民政府及其有关部门根据具体立项，负责投资建设跨合作创新区或者区外延伸至合作创新区的公共基础设施。
-/

/- 跨区或者区外延伸的公共基础设施。市政府及其有关部门根据具体立项负责投资建设两类公共基础设施 -/
def publicInfrastructureInvestmentApplies
    (specificProject publicInfrastructure crossesZone extendsFromOutside : Bool) : Prop :=
  specificProject = true ∧ publicInfrastructure = true ∧
    (crossesZone = true ∨ extendsFromOutside = true)

theorem outwardOriginPublicProjectCovered (crossesZone : Bool) :
    publicInfrastructureInvestmentApplies true true crossesZone true :=
  ⟨rfl, rfl, Or.inr rfl⟩

example : publicInfrastructureInvestmentApplies true true true false :=
  ⟨rfl, rfl, Or.inl rfl⟩

example : ¬ publicInfrastructureInvestmentApplies true true false false := by
  unfold publicInfrastructureInvestmentApplies
  decide

end LocalLaw.«辽宁省».«大连市».«大连太平湾合作创新区条例»


/- 《大连太平湾合作创新区条例》
大连市人民代表大会常务委员会 · 索引公布日 2023-05-30，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
-/

namespace LocalLaw.«辽宁省».«大连市».«大连太平湾合作创新区条例».Extra9

/- 原文
第九条　管委会依据市人民政府授权享有一级财政管理权限，并建立健全财政管理制度。
-/

/- 管委会一级财政管理权限和制度。管委会依据市政府授权行使一级财政管理权限，并健全财政管理制度 -/
def innovationZoneFiscalAuthority (managementCommittee municipalAuthorization fiscalManagementSystem : Bool) : Bool :=
  managementCommittee && municipalAuthorization && fiscalManagementSystem

theorem innovationZoneFiscalAuthorityBoundary :
    innovationZoneFiscalAuthority true true true = true ∧ innovationZoneFiscalAuthority true true false = false := by decide

example : innovationZoneFiscalAuthority true true true = true := by decide
example : innovationZoneFiscalAuthority true true false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连太平湾合作创新区条例».Extra9
