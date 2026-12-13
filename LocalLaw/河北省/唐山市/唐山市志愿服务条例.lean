import Std

/- 《唐山市志愿服务条例》
唐山市人民代表大会常务委员会 · 施行日 2010-09-15
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市志愿服务条例»

/- 原文
第八条　志愿者应当具备相应的民事行为能力，参加与其年龄、智力、身体、技能等状况相适应的志愿服务活动。
-/

/- 志愿服务参与条件。志愿者应具备相应民事行为能力，参加与年龄、智力、身体、技能等状况相适应的志愿服务活动 -/
structure VolunteerFit where
  requisiteCivilCapacity : Bool
  ageSuitable : Bool
  cognitionSuitable : Bool
  physicallySuitable : Bool
  skillsSuitable : Bool
  otherCircumstancesSuitable : Bool

def satisfiesParticipationConditions (fit : VolunteerFit) : Bool :=
  fit.requisiteCivilCapacity && fit.ageSuitable && fit.cognitionSuitable &&
    fit.physicallySuitable && fit.skillsSuitable && fit.otherCircumstancesSuitable

theorem unsuitableSkillsFailParticipationConditions (fit : VolunteerFit)
    (h : fit.skillsSuitable = false) : satisfiesParticipationConditions fit = false := by
  simp [satisfiesParticipationConditions, h]

example : satisfiesParticipationConditions ⟨true, true, true, true, true, true⟩ = true := by decide
example : satisfiesParticipationConditions ⟨false, true, true, true, true, true⟩ = false := by decide

/- 原文
第三十二条　志愿者根据志愿服务组织的安排，在开展服务期间，造成服务对象或者第三人损害的，有关的志愿服务组织应当依照法律规定承担相应的民事责任，但志愿服务组织与服务对象另有约定的除外。
志愿者有故意或者重大过失的，志愿服务组织承担民事责任后有权向志愿者追偿。
-/

/- 民事责任及追偿。按志愿服务组织安排开展服务期间致服务对象或第三人损害的，除组织与服务对象另有约定外，组织依法承担相应民事责任；志愿者有故意或重大过失的，组织承担责任后有权追偿 -/
def triggersOrganizationLiability
    (arrangedByOrganization duringService harmsRecipient harmsThirdParty
      separateAgreementWithRecipient : Bool) : Bool :=
  arrangedByOrganization && duringService && (harmsRecipient || harmsThirdParty) &&
    !separateAgreementWithRecipient

def maySeekRecourse (organizationBoreCivilLiability intent grossNegligence : Bool) : Bool :=
  organizationBoreCivilLiability && (intent || grossNegligence)

theorem grossNegligenceAllowsRecourseAfterLiability (intent : Bool) :
    maySeekRecourse true intent true = true := by
  simp [maySeekRecourse]

example : triggersOrganizationLiability true true false true false = true := by decide
example : triggersOrganizationLiability true true true false true = false := by decide
example : maySeekRecourse true false true = true := by decide
example : maySeekRecourse false true true = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市志愿服务条例»
