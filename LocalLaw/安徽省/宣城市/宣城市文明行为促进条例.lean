import Std

/- 《宣城市文明行为促进条例》
宣城市人民代表大会常务委员会 · 索引公布日 2018-10-19，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
-/

namespace LocalLaw.«安徽省».«宣城市».«宣城市文明行为促进条例»

/- 原文
第三十七条　任何单位和个人有权通过电话、信函、电子邮件等方式对文明行为促进工作提出意见和建议，对违反本条例的不文明行为和相关部门、单位不履行文明行为促进工作职责予以投诉、举报。负责处理投诉、举报的部门应当依法及时处理、答复，并为投诉、举报人保密。
-/

/- 投诉、举报的处理和保密。负责处理投诉、举报的部门应依法及时处理、答复并保护投诉、举报人身份。 -/
def art37Compliant (responsible timelyHandled timelyReplied confidential : Bool) : Bool :=
  !responsible || (timelyHandled && timelyReplied && confidential)

theorem responsible_response_requires_confidentiality (confidential : Bool) :
    art37Compliant true true true confidential = confidential := by
  rfl

example : art37Compliant true true true true = true := rfl
example : art37Compliant true true true false = false := rfl

/- 原文
第四十二条　行政执法部门应当将违反本条例规定，造成恶劣社会影响、拒不履行行政处罚决定的行为，按照国家规定录入公共信用信息平台。
-/

/- 违法行为的公共信用信息录入。违反条例、造成恶劣社会影响且拒不履行行政处罚决定时，行政执法部门应按国家规定录入。 -/
def art42CreditEntry (violates seriousImpact refusesDecision : Bool) : Bool :=
  violates && seriousImpact && refusesDecision

theorem credit_entry_under_serious_impact (refusesDecision : Bool) :
    art42CreditEntry true true refusesDecision = refusesDecision := by
  rfl

example : art42CreditEntry true true true = true := rfl
example : art42CreditEntry true false true = false := rfl

end LocalLaw.«安徽省».«宣城市».«宣城市文明行为促进条例»


/- 《宣城市文明行为促进条例》
宣城市人民代表大会常务委员会 · 索引公布日 2018-10-19，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
-/

namespace LocalLaw.«安徽省».«宣城市».«宣城市文明行为促进条例».Extra18

/- 原文
第十八条　增强国防意识，保护军事设施。关怀、尊重军人及其家属，自觉遵守、执行军人及其家属优待规定。
第3章  鼓励与促进
-/

/- 第二句关怀、尊重及优待规定。关怀和尊重军人及其家属，并自觉遵守、执行适用的优待规定 -/
inductive Article18Person where
  | serviceMember
  | familyMember
  | other
  deriving DecidableEq

def requiresCareAndRespect : Article18Person → Bool
  | .serviceMember | .familyMember => true
  | .other => false

def requiresFollowingAndApplyingPreferenceRules
    (person : Article18Person) (hasApplicablePreferenceRule : Bool) : Bool :=
  requiresCareAndRespect person && hasApplicablePreferenceRule

theorem familyIsRespectedWithoutApplicablePreferenceRule :
    requiresCareAndRespect .familyMember = true ∧
      requiresFollowingAndApplyingPreferenceRules .familyMember false = false := by decide

example : requiresFollowingAndApplyingPreferenceRules .serviceMember true = true := by decide
example : requiresFollowingAndApplyingPreferenceRules .familyMember true = true := by decide
example : requiresFollowingAndApplyingPreferenceRules .other true = false := by decide

/- 原文
第二十四条　鼓励无偿献血和自愿捐献造血干细胞、遗体、组织及器官；无偿献血者及其配偶、直系亲属可以在临床需要用血时，依法获得优先、优惠待遇。
-/

/- 无偿献血待遇分句。无偿献血者本人、配偶、直系亲属在临床需要用血时可以依法获得优先、优惠待遇 -/
inductive BloodDonorRelationship where
  | donor
  | spouse
  | directRelative
  | other
  deriving DecidableEq

def eligibleForBloodUseBenefits (relationship : BloodDonorRelationship)
    (donatedWithoutCompensation clinicalNeed statutoryConditionsMet : Bool) : Bool :=
  decide (relationship ≠ .other) &&
    donatedWithoutCompensation && clinicalNeed && statutoryConditionsMet

theorem directRelativeEligibleForBenefits :
    eligibleForBloodUseBenefits .directRelative true true true = true := by decide

example : eligibleForBloodUseBenefits .spouse true true true = true := by decide
example : eligibleForBloodUseBenefits .other true true true = false := by decide
example : eligibleForBloodUseBenefits .donor true false true = false := by decide
example : eligibleForBloodUseBenefits .donor true true false = false := by decide

end LocalLaw.«安徽省».«宣城市».«宣城市文明行为促进条例».Extra18
