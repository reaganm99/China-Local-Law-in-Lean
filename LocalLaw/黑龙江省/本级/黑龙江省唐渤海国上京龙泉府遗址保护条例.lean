import Std

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
黑龙江省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128468f5905ad
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
-/

namespace LocalLaw.«黑龙江省».«本级».«黑龙江省唐渤海国上京龙泉府遗址保护条例»

/- 原文
第十条　渤海上京遗址的保护经费、专项资金、事业性收入、国内外捐赠的资金和物品以及其他款项，应当专门用于渤海上京遗址保护，不得挪作他用。　　\
-/

/- 保护经费及物资用途。列明的保护资源专供遗址保护。 -/
inductive ProtectionResource where
  | protectionExpense | specialFunding | operatingIncome | donatedFunds | donatedGoods | otherPayment | unrelatedResource

def restrictedResource : ProtectionResource → Bool
  | .unrelatedResource => false
  | _ => true

def resourceUseSatisfiesRestriction (resource : ProtectionResource) (forSiteProtection : Bool) : Bool :=
  !restrictedResource resource || forSiteProtection

theorem specialFundingForOtherUseFails :
    resourceUseSatisfiesRestriction .specialFunding false = false := by decide

example : resourceUseSatisfiesRestriction .donatedGoods true = true := by decide
example : resourceUseSatisfiesRestriction .operatingIncome false = false := by decide

/- 原文
第二十五条　在保护范围和建设控制地带内，应当按照与渤海上京遗址保护规划相协调的原则依法编制村镇建设规划。　　\
未列入村镇建设规划的建设项目，应当经省文化（文物）行政部门同意后，按照法定程序批准实施。　　\
-/

/- 村镇建设规划及项目审批。区域内未列入村镇建设规划的项目，须经省文化（文物）行政部门同意后依法获批。 -/
def unlistedProjectProcedureSatisfied
    (inProtectionArea inConstructionControlZone listedInPlan consentThenLawfulApproval : Bool) : Bool :=
  !(inProtectionArea || inConstructionControlZone) || listedInPlan || consentThenLawfulApproval

theorem unlistedProjectNeedsApprovalAfterConsent
    (inProtectionArea inConstructionControlZone : Bool)
    (inside : (inProtectionArea || inConstructionControlZone) = true) :
    unlistedProjectProcedureSatisfied inProtectionArea inConstructionControlZone false false = false := by
  unfold unlistedProjectProcedureSatisfied
  rw [inside]
  decide

example : unlistedProjectProcedureSatisfied true false false true = true := by decide
example : unlistedProjectProcedureSatisfied false true false false = false := by decide

end LocalLaw.«黑龙江省».«本级».«黑龙江省唐渤海国上京龙泉府遗址保护条例»
