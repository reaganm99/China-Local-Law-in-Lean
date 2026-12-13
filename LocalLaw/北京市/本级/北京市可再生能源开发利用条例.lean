import Std

/-
《北京市可再生能源开发利用条例》 · 2025年3月26日通过，2025年5月1日起施行
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
-/

namespace LocalLaw.«北京市».«可再生能源开发利用»

/- 原文（建模范围：第二款）
第八条　市发展改革部门应当会同经济和信息化、规划和自然资源、城市管理、水务、气象等部门和区人民政府，对本市可再生能源的类型、分布情况、应用领域等资源情况开展调查。

可再生能源资源的调查结果应当公布，但国家和本市规定需要保密的内容除外。
-/

@[reducible]
def disclosureRequired (nationallySecret municipallySecret : Bool) : Prop :=
  nationallySecret = false ∧ municipallySecret = false

theorem municipalSecrecyExceptsDisclosure (nationallySecret : Bool) :
    ¬ disclosureRequired nationallySecret true := by
  simp [disclosureRequired]

example : disclosureRequired false false := by decide
example : ¬ disclosureRequired true false := by decide

/- 原文（建模范围：全文）
第二十四条　建设项目需要编制固定资产投资项目节能报告的，建设单位应当在节能报告中明确可再生能源开发利用情况，发展改革部门应当依法进行审查。
-/

@[reducible]
def energyReportObligationsMet (reportRequired renewableUseStated lawfullyReviewed : Bool) : Prop :=
  reportRequired = true → renewableUseStated = true ∧ lawfullyReviewed = true

theorem requiredReportNeedsDisclosureAndReview {stated reviewed : Bool}
    (h : energyReportObligationsMet true stated reviewed) :
    stated = true ∧ reviewed = true := h rfl

example : energyReportObligationsMet true true true := by decide
example : ¬ energyReportObligationsMet true true false := by decide
example : energyReportObligationsMet false false false := by decide

/- 原文（建模范围：第二款）
第三十四条　本市优化可再生能源开发利用项目的相关审批程序，简化申报材料，缩短审批时间。

在固定资产投资项目立项手续中，对建设项目主体工程已经明确可再生能源开发利用内容的，不再单独办理可再生能源项目立项手续。
-/

@[reducible]
def separateProjectApprovalDispensedWith
    (inFixedAssetApproval specifiedInMainWorks : Bool) : Prop :=
  inFixedAssetApproval = true ∧ specifiedInMainWorks = true

theorem specifiedInMainWorksDispensesWithSeparateApproval {specified : Bool}
    (h : specified = true) : separateProjectApprovalDispensedWith true specified :=
  ⟨rfl, h⟩

example : separateProjectApprovalDispensedWith true true := by decide
example : ¬ separateProjectApprovalDispensedWith true false := by decide
example : ¬ separateProjectApprovalDispensedWith false true := by decide

end LocalLaw.«北京市».«可再生能源开发利用»


/- 《北京市可再生能源开发利用条例》
北京市人民代表大会常务委员会 · 索引公布日 2025-03-26，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
-/

namespace LocalLaw.«北京市».«本级».«北京市可再生能源开发利用条例».Extra20

/- 原文
第二十条　本市科学布局和建设可再生能源制氢、加氢基础设施，拓展氢能在发电、供热、交通等领域的应用。
-/

/- 可再生能源制氢相关设施规划和应用领域。本市科学布局有关基础设施并拓展氢能发电供热交通等应用 -/
def renewableHydrogenPublicPlanning (municipalRenewableEnergyPlanning coveredHydrogenInfrastructure power heating transportation : Bool) : Bool :=
  municipalRenewableEnergyPlanning && coveredHydrogenInfrastructure && (power || heating || transportation)

theorem renewableHydrogenPublicPlanningBoundary :
    renewableHydrogenPublicPlanning true true true true true = true ∧ renewableHydrogenPublicPlanning true false true true true = false := by decide

example : renewableHydrogenPublicPlanning true true true true true = true := by decide
example : renewableHydrogenPublicPlanning true false true true true = false := by decide

end LocalLaw.«北京市».«本级».«北京市可再生能源开发利用条例».Extra20
