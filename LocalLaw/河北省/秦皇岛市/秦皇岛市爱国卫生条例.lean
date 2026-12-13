import Std

/- 《秦皇岛市爱国卫生条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2024-07-30，施行日 2024-07-30
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市爱国卫生条例»

/- 原文
第十二条　国家机关、社会团体、企业事业单位以及其他组织，应当成立爱国卫生工作组织，建立卫生管理制度，确定责任人员，配备卫生设施，确保室内外环境卫生达到规定标准；组织本单位职工参加爱国卫生活动，开展健康教育，建立工间健身制度，保护和促进职工健康。
各单位门前应当包净化、包绿化、包亮化、包美化、包秩序。
-/

/- 第二款单位门前五包。以五项独立履行事实表示门前责任，五项须同时履行 -/
def frontageDuties (clean green lit beautified orderly : Bool) : Bool :=
  clean && green && lit && beautified && orderly

theorem frontageFailsWithoutOrder (clean green lit beautified : Bool) :
    frontageDuties clean green lit beautified false = false := by
  simp [frontageDuties]

example : frontageDuties true true true true true = true := by decide
example : frontageDuties true true false true true = false := by decide

/- 原文
第十四条　每月的第一个星期五为本市的“卫生与健康行动日”，各单位应当集中开展环境卫生清理和健康教育宣传活动。
-/

/- 行动日的日期触发条件。对已给定的合法公历日期，以月内日序和星期判定各单位集中清理、宣传义务的日期触发 -/
def healthActionDay (dayOfMonth : Nat) (isFriday : Bool) : Bool :=
  isFriday && decide (1 ≤ dayOfMonth ∧ dayOfMonth ≤ 7)

theorem laterFridayOutsideActionDay (dayOfMonth : Nat) (h : 8 ≤ dayOfMonth) :
    healthActionDay dayOfMonth true = false := by
  have beyondFirstWeek : ¬ dayOfMonth ≤ 7 := by omega
  simp [healthActionDay, beyondFirstWeek]

example : healthActionDay 7 true = true := by decide
example : healthActionDay 2 false = false := by decide
example : healthActionDay 8 true = false := by decide

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市爱国卫生条例»


/- 《秦皇岛市爱国卫生条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2024-07-30，施行日 2024-07-30
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市爱国卫生条例».Extra13

/- 原文
第十三条　在每年四月的爱国卫生月活动期间，集中开展以环境卫生整治、病媒生物预防控制、健康教育宣传等为主要内容的社会性、群众性爱国卫生活动。
-/

/- 爱国卫生月活动安排。四月活动期间集中组织社会性、群众性爱国卫生活动。 -/
def concentratedActivitiesRequired (month : Nat) (duringCampaign : Bool) : Bool :=
  (month == 4) && duringCampaign

theorem aprilCampaignRequiresConcentratedActivities :
    concentratedActivitiesRequired 4 true = true := by decide

example : concentratedActivitiesRequired 4 false = false := by decide
example : concentratedActivitiesRequired 5 true = false := by decide

/- 原文
第二十四条　除因科研、教学以及其他特殊情况外，城市市区内禁止饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽。
饲养动物应当依法进行疫病检疫免疫。依法需要进行疫病强制免疫的动物，未经免疫不得携带外出。
-/

/- 市区家畜家禽饲养限制。在城市市区饲养家畜家禽，科研、教学或其他特殊情况构成第一款例外。 -/
def urbanKeepingProhibited (inUrbanArea isLivestockOrPoultry research teaching specialCase : Bool) : Bool :=
  inUrbanArea && isLivestockOrPoultry && !(research || teaching || specialCase)

theorem teachingExceptionAppliesInUrbanArea (research specialCase : Bool) :
    urbanKeepingProhibited true true research true specialCase = false := by
  simp [urbanKeepingProhibited]

example : urbanKeepingProhibited true true false false false = true := by decide
example : urbanKeepingProhibited false true false false false = false := by decide

/- 原文
第二十九条　有害生物防制服务机构应当具备合法资质和运营条件，并在我市首次提供服务十日前将资质等基本信息提供给市爱卫办，市爱卫办应当在其门户网站上公布在我市提供服务的有害生物防制服务机构的基本信息，方便单位和个人选择与监督。
-/

/- 服务机构资质与信息公布。机构须具备合法资质及运营条件，在首次本市服务十日前给市爱卫办提供基本信息；市爱卫办在门户网站公布本地服务机构基本信息。 -/
def providerAdministrativeRequirementsMet (qualified operational : Bool) (daysBeforeFirstService : Nat) : Bool :=
  qualified && operational && decide (10 ≤ daysBeforeFirstService)

def portalDisclosureRequired (servesCity : Bool) : Bool :=
  servesCity == true

theorem tenDayFilingAndLocalDisclosure :
    providerAdministrativeRequirementsMet true true 10 = true ∧
    portalDisclosureRequired true = true := by decide

example : providerAdministrativeRequirementsMet true true 9 = false := by decide
example : providerAdministrativeRequirementsMet false true 11 = false := by decide
example : portalDisclosureRequired false = false := by decide

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市爱国卫生条例».Extra13
