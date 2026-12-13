import Std

/- 《辽宁省文明行为促进条例》
辽宁省人民代表大会 · 索引公布日 2024-01-26，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省文明行为促进条例»

/- 原文
第三十四条　因不文明行为引发的纠纷，可以由乡镇人民政府、街道办事处、村（居）民委员会协调解决或者人民调解委员会依法调解。
-/

/- 纠纷协调和调解主体。因不文明行为引发纠纷时，乡镇人民政府、街道办事处及村（居）民委员会可以协调解决，人民调解委员会可以依法调解。 -/
inductive DisputeOffice where
  | townshipGovernment | streetOffice | villageOrResidentsCommittee
  | peoplesMediationCommittee
  deriving DecidableEq

inductive DisputeRoute where
  | coordination | mediationAccordingToLaw
  deriving DecidableEq

def permittedDisputeRoute (arisesFromUncivilConduct : Bool) :
    DisputeOffice → DisputeRoute → Bool
  | .townshipGovernment, .coordination
  | .streetOffice, .coordination
  | .villageOrResidentsCommittee, .coordination
  | .peoplesMediationCommittee, .mediationAccordingToLaw => arisesFromUncivilConduct
  | _, _ => false

theorem streetCoordinationAndMediation (cause : Bool) :
    permittedDisputeRoute cause .streetOffice .coordination =
      permittedDisputeRoute cause .peoplesMediationCommittee .mediationAccordingToLaw := rfl

example : permittedDisputeRoute true .townshipGovernment .coordination = true := rfl
example : permittedDisputeRoute true .streetOffice .mediationAccordingToLaw = false := rfl
example : permittedDisputeRoute false .peoplesMediationCommittee .mediationAccordingToLaw = false := rfl

/- 原文
第三十九条　公民因实施不文明行为，多次受到行政处罚仍不改正的，由负责处理的行政执法部门通报行为人所在单位或者村（居）民委员会；经征求同级精神文明建设工作机构意见，可以在合理范围内公开其不文明行为，但应当依法保护行为人的隐私和其他合法权益。
-/

/- 反复受行政处罚仍不改正时的通报及公开条件。负责处理的行政执法部门应当向所在单位或者村（居）民委员会通报。公开须征求同级精神文明建设工作机构意见，在合理范围内进行，并依法保护隐私和其他合法权益。 -/
def noticeTrigger (punishedMultipleTimes remainsUncorrected : Bool) : Bool :=
  punishedMultipleTimes && remainsUncorrected

def disclosurePermitted (punishedMultipleTimes remainsUncorrected
    consultedPeerInstitution reasonableScope lawfulRightsProtection : Bool) : Bool :=
  noticeTrigger punishedMultipleTimes remainsUncorrected &&
    (consultedPeerInstitution && reasonableScope && lawfulRightsProtection)

theorem disclosureImpliesNoticeTrigger
    (repeated uncorrected consulted reasonable protectedRights : Bool)
    (h : disclosurePermitted repeated uncorrected consulted reasonable protectedRights = true) :
    noticeTrigger repeated uncorrected = true :=
  (Bool.and_eq_true_iff.mp h).1

example : disclosurePermitted true true true true true = true := rfl
example : disclosurePermitted true true false true true = false := rfl
example : disclosurePermitted true false true true true = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省文明行为促进条例»
