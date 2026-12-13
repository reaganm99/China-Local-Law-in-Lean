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
