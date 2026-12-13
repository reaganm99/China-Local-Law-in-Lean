import Std

/- 《潍坊市12345政务服务便民热线条例》
潍坊市人民代表大会常务委员会 · 索引公布日 2021-12-06，施行日 2021-12-15
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
-/

namespace LocalLaw.«山东省».«潍坊市».«潍坊市12345政务服务便民热线条例»

/- 原文
第二条　12345政务服务便民热线（以下简称12345热线），是指本市设立的由12345电话以及配套设置的微信、微博等通讯媒介共同组成的服务平台。
12345热线服务对象（以下简称服务对象），是指通过12345热线对本市政务服务领域提出咨询求助、办事服务、意见建议和投诉举报等事项（以下统称热线事项）的公民、法人或者其他组织。
-/

/- 第二款服务对象。公民、法人或者其他组织通过热线提出本市政务服务领域的热线事项，属于服务对象。 -/
def hotlineServiceObject (eligibleParty submittedViaHotline cityServiceMatter hotlineMatter : Bool) : Bool :=
  eligibleParty && submittedViaHotline && cityServiceMatter && hotlineMatter

theorem qualifies_for_hotline_service :
    hotlineServiceObject true true true true = true := rfl

example : hotlineServiceObject true true true true = true := rfl
example : hotlineServiceObject true false true true = false := rfl
example : hotlineServiceObject true true false true = false := rfl

/- 原文
第七条　12345热线工作中涉及的国家秘密、商业秘密、个人隐私以及有关个人信息，有关部门、单位和工作人员应当依法履行保密义务，不得泄露。
-/

/- 热线工作中的保密义务。有关部门、单位和工作人员对热线工作中涉及的国家秘密、商业秘密、个人隐私和有关个人信息依法负保密义务。 -/
def hotlineConfidentialityRequired
    (responsibleParty inHotlineWork stateSecret tradeSecret personalPrivacy personalInformation : Bool) : Bool :=
  responsibleParty && inHotlineWork &&
    (stateSecret || tradeSecret || personalPrivacy || personalInformation)

theorem personal_information_requires_confidentiality :
    hotlineConfidentialityRequired true true false false false true = true := rfl

example : hotlineConfidentialityRequired true true false true false false = true := rfl
example : hotlineConfidentialityRequired true false false true false false = false := rfl
example : hotlineConfidentialityRequired true true false false false false = false := rfl

end LocalLaw.«山东省».«潍坊市».«潍坊市12345政务服务便民热线条例»


/- 《潍坊市12345政务服务便民热线条例》
潍坊市人民代表大会常务委员会 · 索引公布日 2021-12-06，施行日 2021-12-15
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
-/

namespace LocalLaw.«山东省».«潍坊市».«潍坊市12345政务服务便民热线条例».Extra13

/- 原文
第十三条　服务对象对其提出的热线事项办理进度和办理结果享有知情权，但涉及国家秘密、商业秘密、个人隐私以及有关个人信息的除外。
-/

/- 服务对象本人提出的热线事项的进度与结果。四类保密或个人权益事项属于知情权例外。 -/
inductive HotlineUpdate where
  | progress | outcome

def hasHotlineRightToKnow (_update : HotlineUpdate) (ownRequest stateSecret
    tradeSecret privacy personalInformation : Bool) : Bool :=
  ownRequest && !(stateSecret || tradeSecret || privacy || personalInformation)

theorem personalInformationExcludesRight (update : HotlineUpdate)
    (stateSecret tradeSecret privacy : Bool) :
    hasHotlineRightToKnow update true stateSecret tradeSecret privacy true = false := by
  cases stateSecret <;> cases tradeSecret <;> cases privacy <;> rfl

example : hasHotlineRightToKnow .outcome true false false false false = true := rfl
example : hasHotlineRightToKnow .progress true false true false false = false := rfl
example : hasHotlineRightToKnow .outcome false false false false false = false := rfl

/- 原文
第十七条　12345热线提供二十四小时（含节假日）人工服务，全时段受理热线事项。
-/

/- 12345热线人工服务及受理时段。以每日从零点起计的分钟表示时段，节假日与其他日期均全时段人工服务并受理热线事项。 -/
def hotlineStaffedAndAcceptingAt (_holiday : Bool) (minuteOfDay : Nat) : Bool :=
  decide (minuteOfDay < 24 * 60)

theorem holidayMinuteIsCovered (minuteOfDay : Nat) (h : minuteOfDay < 1440) :
    hotlineStaffedAndAcceptingAt true minuteOfDay = true :=
  decide_eq_true h

example : hotlineStaffedAndAcceptingAt true 1439 = true := by decide
example : hotlineStaffedAndAcceptingAt false 0 = true := by decide
example : hotlineStaffedAndAcceptingAt true 1440 = false := by decide

/- 原文
第三十九条　本条例所称非紧急类事项是指除应当通过110、119、120、122等紧急热线反映的事项之外的其他事项。
-/

/- 非紧急类事项的定义。应当通过列明或其他紧急热线反映的事项排除在非紧急类事项之外。 -/
def isNonEmergencyMatter (police fire medical traffic otherEmergencyLine : Bool) : Bool :=
  !(police || fire || medical || traffic || otherEmergencyLine)

theorem otherEmergencyLineExcludesNonEmergency (police fire medical traffic : Bool) :
    isNonEmergencyMatter police fire medical traffic true = false := by
  cases police <;> cases fire <;> cases medical <;> cases traffic <;> rfl

example : isNonEmergencyMatter false false false false false = true := rfl
example : isNonEmergencyMatter false false false true false = false := rfl

end LocalLaw.«山东省».«潍坊市».«潍坊市12345政务服务便民热线条例».Extra13
