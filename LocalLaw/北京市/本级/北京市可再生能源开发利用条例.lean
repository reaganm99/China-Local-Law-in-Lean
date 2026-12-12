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
