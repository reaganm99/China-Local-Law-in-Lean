import Std

/- 《丽江市文明行为促进条例》
丽江市人民代表大会常务委员会 · 索引公布日 2020-08-05，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
-/

namespace LocalLaw.«云南省».«丽江市».«丽江市文明行为促进条例»

/- 原文
第十五条　鼓励和支持公民无偿献血，自愿捐献造血干细胞、人体器官（组织），依法保障捐献者本人及其配偶和直系亲属的合法权益。
-/

/- 捐献者及家属的合法权益保障对象。依法保障捐献者本人、配偶和直系亲属的合法权益。 -/
inductive BeneficiaryRelation where
  | donor | spouse | directRelative | other
  deriving DecidableEq

def hasArticleRightsProtection : BeneficiaryRelation → Bool
  | .donor | .spouse | .directRelative => true
  | .other => false

theorem spouseAndDirectRelativeAreCovered :
    hasArticleRightsProtection .spouse = true ∧
    hasArticleRightsProtection .directRelative = true := by decide

example : hasArticleRightsProtection .donor = true := by decide
example : hasArticleRightsProtection .other = false := by decide

/- 原文
第二十三条　机场、车站、码头、政务大厅、医疗机构、大型商场、娱乐场所、旅游景区等公共场所应当按照规定配备母婴室，配套建设公共厕所，设置无障碍厕位等便利设施，确保正常开放、整洁卫生。
-/

/- 公共场所便利设施与开放卫生要求。适用公共场所按照规定提供母婴室、公厕、无障碍厕位等便利设施，并确保正常开放和整洁卫生。 -/
def publicFacilityDutyMet (coveredVenue motherAndBabyRoom publicToilet
    accessibleToilet otherRequiredFacilities normallyOpen clean : Bool) : Bool :=
  !coveredVenue || (motherAndBabyRoom && publicToilet && accessibleToilet &&
    otherRequiredFacilities && normallyOpen && clean)

theorem facilityPresenceDoesNotSatisfyOpeningDuty (clean : Bool) :
    publicFacilityDutyMet true true true true true false clean = false := by
  simp [publicFacilityDutyMet]

example : publicFacilityDutyMet true true true true true true true = true := by decide
example : publicFacilityDutyMet true true true false true true true = false := by decide

/- 原文
第三十二条　单位和个人有权对不文明行为进行劝阻、举报和投诉，对文明行为促进工作提出意见和建议，对不履行文明行为促进工作职责的情况予以反映。
-/

/- 单位和个人参与文明行为促进的权利。单位和个人可以劝阻、举报和投诉不文明行为，提出有关工作意见和建议，并反映未履职情况。 -/
inductive CivilParticipant where
  | organization | individual

inductive CivilAction where
  | dissuade | reportMisconduct | complain | giveOpinion | offerSuggestion
  | raiseFailureToPerform
  deriving DecidableEq

inductive CivilIssue where
  | uncivilConduct | civilityPromotionWork | failureToPerformDuty

def civilParticipationAllowed (_ : CivilParticipant) (issue : CivilIssue)
    (action : CivilAction) : Bool :=
  match issue with
  | .uncivilConduct => decide (action = .dissuade ∨ action = .reportMisconduct ∨ action = .complain)
  | .civilityPromotionWork => decide (action = .giveOpinion ∨ action = .offerSuggestion)
  | .failureToPerformDuty => decide (action = .raiseFailureToPerform)

theorem bothActorsMayRaiseFailureToPerform (actor : CivilParticipant) :
    civilParticipationAllowed actor .failureToPerformDuty .raiseFailureToPerform = true := by
  cases actor <;> decide

example : civilParticipationAllowed .organization .uncivilConduct .complain = true := by decide
example : civilParticipationAllowed .individual .uncivilConduct .offerSuggestion = false := by decide

end LocalLaw.«云南省».«丽江市».«丽江市文明行为促进条例»
