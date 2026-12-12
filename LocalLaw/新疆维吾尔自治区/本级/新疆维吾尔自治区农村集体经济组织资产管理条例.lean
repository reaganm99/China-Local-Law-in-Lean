import Std

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2024-11-29，施行日 2024-11-29
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区农村集体经济组织资产管理条例»

/- 原文
第十四条　农村集体资金的投放，必须实行抵押、担保和借款合同及投放前调查、投放后检查制度。
农村集体经济组织资金的使用应实行短期、小额、高效的原则，优先解决当年生产流动资金的不足。
-/

/- 农村集体资金投放的制度要求。核对抵押、担保、借款合同、投放前调查和投放后检查。 -/
def placementComplies (mortgage guarantee contract priorInquiry laterCheck : Bool) : Bool :=
  mortgage && guarantee && contract && priorInquiry && laterCheck

theorem placementRequiresBothChecks (mortgage guarantee contract priorInquiry laterCheck : Bool)
    (h : placementComplies mortgage guarantee contract priorInquiry laterCheck = true) :
    priorInquiry = true ∧ laterCheck = true := by
  simp [placementComplies] at h
  exact ⟨h.1.2, h.2⟩

example : placementComplies true true true true true = true := by decide
example : placementComplies true true true true false = false := by decide

/- 原文
第十八条　下列事项必须经农村集体经济组织成员大会或成员代表大会讨论通过：
（一）农村集体经济组织年度财务预算、决算；
（二）农村集体经济组织资产经营方式的确定和重大变更；
（三）重大投资项目，包括乡村道路、公共福利、文化、卫生等设施建设；
（四）主要资产的处置；
（五）其他重大事项。
-/

/- 集体经济组织重大事项的讨论通过。将五类应讨论通过的事项与其他事项区分，并分别记录成员大会和成员代表大会是否讨论通过。 -/
inductive Matter where
  | budgetOrAccounts | operatingModeDecisionOrMajorChange | majorInvestment
  | principalAssetDisposal | otherMajorMatter | other

def needsAssemblyApproval : Matter → Bool
  | .other => false
  | _ => true

def assemblyRequirementMet (matter : Matter) (memberAssembly delegateAssembly : Bool) : Bool :=
  !needsAssemblyApproval matter || memberAssembly || delegateAssembly

theorem listedMatterRequiresAssemblyApproval (matter : Matter)
    (h : needsAssemblyApproval matter = true) :
    assemblyRequirementMet matter false false = false := by
  simp [assemblyRequirementMet, h]

example : assemblyRequirementMet .majorInvestment false true = true := by decide
example : assemblyRequirementMet .principalAssetDisposal false false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区农村集体经济组织资产管理条例»
