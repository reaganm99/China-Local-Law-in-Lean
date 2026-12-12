import Std

/- 《淮安市餐厨垃圾管理条例》
淮安市人民代表大会常务委员会 · 索引公布日 2023-04-10，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb35fd7e431b
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市餐厨垃圾管理条例»

/- 原文
第九条　市、县城市管理部门应当通过招标等公平竞争方式，选择具备条件的餐厨垃圾收集、运输、处置服务企业，依法颁发服务许可证，并向社会公布。
未取得服务许可证的单位和个人不得从事餐厨垃圾经营性收集、运输、处置活动。
-/

/- 第九条第二款。单位和个人无服务许可证时，不得开展经营性餐厨垃圾收集、运输或处置 -/
inductive WasteService where
  | collection | transport | disposal

def wasteServiceProhibited (licensed commercial : Bool) (_service : WasteService) : Bool :=
  !licensed && commercial

theorem allCommercialWasteServicesProhibitedWithoutLicense (service : WasteService) :
    wasteServiceProhibited false true service = true := rfl

example : wasteServiceProhibited false true .transport = true := rfl
example : wasteServiceProhibited true true .collection = false := rfl
example : wasteServiceProhibited false false .disposal = false := rfl

/- 原文
第十九条　单位和个人有权对违反本条例的行为向城市管理等相关部门投诉和举报。
城市管理等相关部门应当公布投诉举报渠道和方式，对投诉举报及时调查处理。
-/

/- 第十九条第二款。城市管理等相关部门应公布投诉举报渠道和方式，收到投诉举报后还应及时调查处理 -/
def complaintDutiesMet (channelsPublished methodsPublished received timelyInvestigated
    timelyHandled : Bool) : Bool :=
  channelsPublished && methodsPublished &&
    (!received || (timelyInvestigated && timelyHandled))

theorem publishedChannelsAloneDoNotSatisfyComplaintDuties :
    complaintDutiesMet true true true true false = false := rfl

example : complaintDutiesMet true true true true true = true := rfl
example : complaintDutiesMet true true false false false = true := rfl
example : complaintDutiesMet true false true true true = false := rfl

end LocalLaw.«江苏省».«淮安市».«淮安市餐厨垃圾管理条例»
