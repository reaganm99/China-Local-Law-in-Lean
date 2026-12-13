import Std

/- 《包头市老年人权益保障条例》
包头市人民代表大会常务委员会 · 索引公布日 2025-08-07，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市老年人权益保障条例»

/- 原文
第十七条　赡养人不得以放弃继承权、老年人婚姻关系变化或者其他理由，拒绝履行赡养义务。
赡养人不履行赡养义务，老年人有权要求赡养人履行给付赡养费等赡养义务。
赡养人不得要求老年人承担力不能及的劳动。
-/

/- 不履行时的请求权与超出能力的劳动要求。以赡养关系已核实为前提。赡养人不履行时老年人有权请求履行。赡养人提出超出该老年人能力的劳动要求，另记为禁止行为。 -/
def supportRecord (supporter defaulted requested beyondCapacity : Bool) : Bool × Bool :=
  (supporter && defaulted, supporter && requested && beyondCapacity)

theorem supportBranches (d q b : Bool) :
    supportRecord true d q b = (d, q && b) := by simp [supportRecord]

example : supportRecord true true true true = (true, true) := rfl
example : supportRecord true true true false = (true, false) := rfl
example : supportRecord true false true true = (false, true) := rfl
example : supportRecord false true true true = (false, false) := rfl

/- 原文
第三十二条　老年人可以与集体经济组织、居民委员会、嘎查村民委员会、养老机构等组织或者个人签订遗赠扶养协议或者其他扶助协议。
负有扶养义务的组织或者个人按照遗赠扶养协议，承担该老年人生养死葬的义务，享有受遗赠的权利。
-/

/- 遗赠扶养协议所列义务与权利。给定已依法签订的协议，对承担扶养义务的组织或个人，仅遗赠扶养协议触发第二款列出的生养死葬义务及受遗赠权利。其他扶助协议另核。 -/
inductive SupportAgreement where
  | legacy
  | otherAssistance
  deriving DecidableEq

def legacyEffects (signed obligated : Bool) (kind : SupportAgreement) : Bool :=
  signed && obligated && decide (kind = .legacy)

theorem legacyRequiresSpecificAgreement (signed obligated : Bool) (kind : SupportAgreement) :
    legacyEffects signed obligated kind = true ↔
      signed = true ∧ obligated = true ∧ kind = .legacy := by
  simp [legacyEffects, and_assoc]

example : legacyEffects true true .legacy = true := by decide
example : legacyEffects true false .legacy = false := by decide
example : legacyEffects true true .otherAssistance = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市老年人权益保障条例»


/- 《包头市老年人权益保障条例》
包头市人民代表大会常务委员会 · 索引公布日 2025-08-07，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市老年人权益保障条例».Extra40

/- 原文
第四十条　按照本条例规定对老年人实行优待的单位、场所，在入口处、收费处、营业室等适当位置设置为老年人提供优先服务、凭证优惠及免费等内容的明显标志。
-/

/- 全文。提供法定老年优待的单位场所须在适当位置显著标示具体优待。 -/
def seniorBenefitSignDuty40 (providesStatutoryPreferentialTreatment conspicuous suitableLocation describesBenefits : Bool) : Bool := providesStatutoryPreferentialTreatment && conspicuous && suitableLocation && describesBenefits
theorem seniorBenefitSignDuty40Positive : seniorBenefitSignDuty40 true true true true = true := rfl
example : seniorBenefitSignDuty40 true true true true = true := rfl
example : seniorBenefitSignDuty40 true true false true = false := rfl

end LocalLaw.«内蒙古自治区».«包头市».«包头市老年人权益保障条例».Extra40
