import Std

/- 《广西壮族自治区志愿服务条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2020-07-24，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区志愿服务条例»

/- 原文
第十二条　志愿者可以通过国务院民政部门指定的志愿服务信息系统自行注册，也可以通过志愿服务组织进行注册。
通过志愿服务组织进行注册的，志愿服务组织应当及时将相关信息录入志愿服务信息系统。志愿服务组织发现志愿者的个人基本信息有明显错误、缺漏，或者与实际情况不一致的，应当要求志愿者修改、补充。
-/

/- 组织办理志愿者注册。经志愿服务组织办理时应及时录入；发现个人基本信息明显错误、缺漏或失实，应要求修改补充。 -/
def volunteerRegistrationDuties (throughOrganization obviousError omission inconsistent :
    Bool) : Bool × Bool :=
  (throughOrganization, obviousError || omission || inconsistent)

theorem discovered_error_requires_correction (throughOrganization omission inconsistent : Bool) :
    (volunteerRegistrationDuties throughOrganization true omission inconsistent).2 = true := by
  rfl

example : volunteerRegistrationDuties true false true false = (true, true) := by decide
example : volunteerRegistrationDuties false false false false = (false, false) := by decide

/- 原文
第十七条　尚不具备登记条件，依托国家机关、企业事业单位、人民团体、基层群众性自治组织、社会组织等成立的志愿服务团队，可以向志愿服务组织申请成为其团体会员或者分支机构。
其他不具备登记条件的志愿服务团队开展志愿服务活动，应当向县级人民政府民政部门备案。
-/

/- 未具备登记条件的志愿服务团队。有规定依托单位的团队可以申请成为团体会员或分支机构；其余未达登记条件的团队开展服务须备案。 -/
def volunteerTeamRoutes (eligibleForRegistration affiliated conductingService : Bool) :
    Bool × Bool :=
  (!eligibleForRegistration && affiliated,
    !eligibleForRegistration && !affiliated && conductingService)

theorem affiliated_team_may_apply (conductingService : Bool) :
    volunteerTeamRoutes false true conductingService = (true, false) := by
  rfl

example : volunteerTeamRoutes false false true = (false, true) := by decide
example : volunteerTeamRoutes false false false = (false, false) := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区志愿服务条例»
