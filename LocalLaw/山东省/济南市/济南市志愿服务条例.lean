import Std

/- 《济南市志愿服务条例》
济南市人民代表大会常务委员会 · 索引公布日 2006-07-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
-/

namespace LocalLaw.«山东省».«济南市».«济南市志愿服务条例»

/- 原文
第十一条　未成年人申请加入志愿服务组织成为志愿者，需经其监护人同意。
未成年人参加志愿服务活动需经其监护人同意，并在成年人的指导下进行。
-/

/- 参加活动规则。未成年人加入须监护人同意，参加活动还须成人指导。 -/
def minorVolunteerActivity11 (minor guardianConsent adultGuidance : Bool) : Bool := minor && guardianConsent && adultGuidance
theorem minorVolunteerActivity11Positive : minorVolunteerActivity11 true true true = true := rfl
example : minorVolunteerActivity11 true true true = true := rfl
example : minorVolunteerActivity11 true true false = false := rfl

/- 原文
第十八条　志愿服务主要包括帮残助弱、扶贫济困、支教助学、环境资源保护、抢险救灾、救死扶伤、治安防范、法律援助、社区服务和大型社会活动等服务。
-/

/- 全文。志愿服务主要涵盖帮扶、教育、环保、救灾、治安、法援及社区大型活动。 -/
def volunteeringFields18 (volunteering aidAndPoverty education environmental rescue publicSafety legalAid communityOrMajorEvent : Bool) : Bool := volunteering && (aidAndPoverty || education || environmental || rescue || publicSafety || legalAid || communityOrMajorEvent)
theorem volunteeringFields18Positive : volunteeringFields18 true false false false false false true false = true := rfl
example : volunteeringFields18 true false false false false false true false = true := rfl
example : volunteeringFields18 false false false false false false true false = false := rfl

/- 原文
第二十条　志愿服务组织根据申请人的申请和实际情况，经确认后提供力所能及的志愿服务；不能提供志愿服务的，及时答复申请人。
-/

/- 全文。组织审核申请，确认后力所能及提供服务，不能提供时及时答复。 -/
def volunteerApplicationResponse20 (organization application circumstancesReviewed confirmedAndCanServe cannotServeAndTimelyReply : Bool) : Bool := organization && application && circumstancesReviewed && (confirmedAndCanServe || cannotServeAndTimelyReply)
theorem volunteerApplicationResponse20Positive : volunteerApplicationResponse20 true true true false true = true := rfl
example : volunteerApplicationResponse20 true true true false true = true := rfl
example : volunteerApplicationResponse20 true true true false false = false := rfl

end LocalLaw.«山东省».«济南市».«济南市志愿服务条例»
