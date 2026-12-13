import Std

/- 《南京市志愿服务条例》
南京市人民代表大会常务委员会 · 索引公布日 2005-06-06
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
-/

namespace LocalLaw.«江苏省».«南京市».«南京市志愿服务条例»

/- 原文
第七条　本条例所称的志愿者是指为社会和他人提供志愿服务的个人。
未成年人经监护人同意，在成年人的指导下可以参加与其年龄、身心状况相适宜的志愿服务活动。
-/

/- 第二款未成年人参加志愿服务。未成年人须经监护人同意，在成年人指导下参加与其年龄、身心状况均相适宜的活动。 -/
def minorCanParticipate (guardianConsent adultGuidance ageAppropriate conditionAppropriate : Bool) : Bool :=
  guardianConsent && adultGuidance && ageAppropriate && conditionAppropriate

theorem adult_guidance_is_required (consent ageAppropriate conditionAppropriate : Bool) :
    minorCanParticipate consent false ageAppropriate conditionAppropriate = false := by
  cases consent <;> rfl

example : minorCanParticipate true true true true = true := by decide
example : minorCanParticipate true true true false = false := by decide

/- 原文
第二十九条　志愿服务对象在接受志愿服务过程中，因故意或者重大过失对志愿者、志愿者组织造成损害的，应当依法承担责任。
-/

/- 志愿服务对象对志愿者或志愿者组织的损害责任。在接受志愿服务过程中，服务对象因故意或重大过失对志愿者或志愿者组织造成损害的，应依法承担责任。 -/
def serviceRecipientLiable (duringService intentionalHarm grossNegligenceCausedHarm harmedVolunteer harmedOrganization : Bool) : Bool :=
  duringService && (intentionalHarm || grossNegligenceCausedHarm) && (harmedVolunteer || harmedOrganization)

theorem gross_negligence_harming_organization_triggers_liability (intentionalHarm : Bool) :
    serviceRecipientLiable true intentionalHarm true false true = true := by
  cases intentionalHarm <;> rfl

example : serviceRecipientLiable true true false true false = true := by decide
example : serviceRecipientLiable true false false true false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市志愿服务条例»


/- 《南京市志愿服务条例》
南京市人民代表大会常务委员会 · 索引公布日 2005-06-06
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
-/

namespace LocalLaw.«江苏省».«南京市».«南京市志愿服务条例».Extra18

/- 原文
第十八条　志愿者、志愿者组织与志愿服务对象之间是自愿、平等和相互尊重的服务与被服务关系。
-/

/- 全文。志愿服务关系应当自愿、平等、相互尊重。 -/
def volunteerRelation18 (volunteerOrOrganization recipient voluntary equal mutualRespect : Bool) : Bool := volunteerOrOrganization && recipient && voluntary && equal && mutualRespect
theorem volunteerRelation18Positive : volunteerRelation18 true true true true true = true := rfl
example : volunteerRelation18 true true true true true = true := rfl
example : volunteerRelation18 true true false true true = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市志愿服务条例».Extra18
