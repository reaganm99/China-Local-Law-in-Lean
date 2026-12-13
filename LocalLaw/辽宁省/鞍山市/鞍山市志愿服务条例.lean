import Std

/- 《鞍山市志愿服务条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2020-05-18，施行日 2020-05-18
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市志愿服务条例»

/- 原文
第八条　每年3月5日当周为志愿服务宣传周。
-/

/- 志愿服务宣传周。按给定年度周历，以包含三月五日的一周为宣传周。 -/
def volunteerPublicityWeek (weekOfMarchFive week : Nat) : Bool :=
  week == weekOfMarchFive

theorem followingWeekExcluded (week : Nat) :
    volunteerPublicityWeek week (week + 1) = false := by
  simp [volunteerPublicityWeek, Nat.succ_ne_self]

example : volunteerPublicityWeek 10 10 = true := by decide
example : volunteerPublicityWeek 10 9 = false := by decide

/- 原文
第三十一条　国家机关、社会团体、企业事业单位、大专院校和其他组织在招录公务员、招聘员工、招生时，鼓励其在同等条件下优先录用、聘用、录取有良好表现的志愿者。
-/

/- 招录、招聘及招生时的优先鼓励。在同等条件下，鼓励优先选择表现良好的志愿者。 -/
def encouragedVolunteerPreference (equalConditions goodVolunteerRecord : Bool) : Bool :=
  equalConditions && goodVolunteerRecord

theorem equalConditionsRequiredForPreference (record : Bool) :
    encouragedVolunteerPreference false record = false := rfl

example : encouragedVolunteerPreference true true = true := by decide
example : encouragedVolunteerPreference true false = false := by decide

/- 原文
第三十五条　建立志愿服务时间储蓄和回馈制度，志愿者需要帮助时，可按本人志愿服务累计时间换取适当时间的回馈服务。
-/

/- 按累计志愿服务时间换取回馈服务。志愿者需要帮助且有累计服务时间时，可以按照累计时间申请适当的回馈服务。 -/
def mayRequestReturnService (needsHelp : Bool) (accumulatedHours : Nat) : Bool :=
  needsHelp && (accumulatedHours > 0)

theorem needForHelpRequired (hours : Nat) :
    mayRequestReturnService false hours = false := rfl

example : mayRequestReturnService true 4 = true := by decide
example : mayRequestReturnService true 0 = false := by decide

/- 原文
第三十六条　违反本条例规定，利用志愿服务组织名义、志愿者身份、志愿服务标识进行营利性活动的，由民政、市场监管、公安等部门按照各自职责予以制止，并依法追究法律责任;构成犯罪的，依法追究刑事责任。
-/

/- 利用志愿服务名义等开展营利活动的制止。违法利用志愿服务组织名义、志愿者身份或标识开展营利活动，由有职责的部门制止。 -/
def stopVolunteerMisuse (nameUsed identityUsed markUsed forProfit hasJurisdiction : Bool) :
    Bool :=
  (nameUsed || identityUsed || markUsed) && forProfit && hasJurisdiction

theorem forProfitUseOfMarkTriggersIntervention :
    stopVolunteerMisuse false false true true true = true := rfl

example : stopVolunteerMisuse true false false true true = true := by decide
example : stopVolunteerMisuse false true false false true = false := by decide

end LocalLaw.«辽宁省».«鞍山市».«鞍山市志愿服务条例»
