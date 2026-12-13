import Std

/- 《天津市志愿服务条例》
天津市人民代表大会常务委员会 · 索引公布日 2017-11-28，施行日 2017-12-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
-/

namespace LocalLaw.«天津市».«天津市志愿服务条例»

/- 原文
第九条　鼓励和支持志愿者依法开展志愿服务活动。
志愿者应当具有相应的民事行为能力。限制民事行为能力的志愿者，经其监护人同意，可以参加符合其年龄、智力、身心状况的志愿服务活动。
-/

/- 第二款限制民事行为能力的志愿者。参加该项活动须获监护人同意，并符合其年龄、智力和身心状况。 -/
def mayParticipateWithLimitedCapacity
    (guardianConsent suitableAge suitableIntellect suitableWellbeing : Bool) : Bool :=
  guardianConsent && suitableAge && suitableIntellect && suitableWellbeing

theorem guardianConsentRequired (suitableAge suitableIntellect suitableWellbeing : Bool) :
    mayParticipateWithLimitedCapacity false suitableAge suitableIntellect suitableWellbeing =
      false := rfl

example : mayParticipateWithLimitedCapacity true true true true = true := rfl
example : mayParticipateWithLimitedCapacity true true false true = false := rfl

/- 原文
第十三条　志愿服务组织可以采取社会团体、社会服务机构、基金会等组织形式，依法向市或者区登记审批部门登记，并接受民政部门监督管理。
不具备独立登记条件的，可以向依法登记的志愿服务组织申请成为其团体会员或者分支机构，也可以向所在地乡镇人民政府、街道办事处备案成为社区的志愿服务组织。
-/

/- 第二款不具备独立登记条件的组织。可向依法登记的志愿服务组织申请团体会员或分支机构，也可向所在地乡镇政府或街道办事处备案。 -/
inductive OrganizationRoute where
  | groupMembership (hostRegistered : Bool)
  | branch (hostRegistered : Bool)
  | communityFiling (localTownshipOrSubdistrict : Bool)

def routeAvailableWithoutIndependentRegistration (route : OrganizationRoute) : Bool :=
  match route with
  | .groupMembership hostRegistered | .branch hostRegistered => hostRegistered
  | .communityFiling localTownshipOrSubdistrict => localTownshipOrSubdistrict

theorem unregisteredHostCannotAcceptBranch :
    routeAvailableWithoutIndependentRegistration (.branch false) = false := rfl

example : routeAvailableWithoutIndependentRegistration (.groupMembership true) = true := rfl
example : routeAvailableWithoutIndependentRegistration (.communityFiling true) = true := rfl
example : routeAvailableWithoutIndependentRegistration (.communityFiling false) = false := rfl

end LocalLaw.«天津市».«天津市志愿服务条例»


/- 《天津市志愿服务条例》
天津市人民代表大会常务委员会 · 索引公布日 2017-11-28，施行日 2017-12-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
-/

namespace LocalLaw.«天津市».«本级».«天津市志愿服务条例».Extra20

/- 原文
第二十条　志愿服务活动范围主要包括：扶贫助困、支教助学、扶老助幼、帮孤助残，社区服务、文化服务、展会服务、赛事服务，生态保护、环境维护、医疗救护、心理疏导，治安防范、交通疏导、应急救援、法律援助，文明宣传、科普宣传、普法宣传、健康宣传，以及其他社会公益服务活动。
-/

/- 志愿服务的主要公益范围。扶贫助困、社区文体、生态保护、应急救援、法律援助和宣传等公益活动 -/
def volunteerServiceEligibleActivities (volunteerService supportsVulnerablePeople communityCulturalService environmentalProtection emergencyAssistance legalAid educationOutreach otherPublicWelfare : Bool) : Bool :=
  volunteerService && (supportsVulnerablePeople || communityCulturalService || environmentalProtection || emergencyAssistance || legalAid || educationOutreach || otherPublicWelfare)

theorem volunteerServiceEligibleActivitiesBoundary :
    volunteerServiceEligibleActivities true true true true true true true true = true ∧ volunteerServiceEligibleActivities false true true true true true true true = false := by decide

example : volunteerServiceEligibleActivities true true true true true true true true = true := by decide
example : volunteerServiceEligibleActivities false true true true true true true true = false := by decide

end LocalLaw.«天津市».«本级».«天津市志愿服务条例».Extra20
