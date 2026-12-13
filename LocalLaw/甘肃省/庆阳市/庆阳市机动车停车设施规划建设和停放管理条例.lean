import Std

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
庆阳市人民代表大会常务委员会 · 索引公布日 2021-04-26，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
-/

namespace LocalLaw.«甘肃省».«庆阳市».«庆阳市机动车停车设施规划建设和停放管理条例»

/- 原文
第二条　本市行政区域内机动车停车设施的规划、建设、使用及停车服务、管理等活动和行为适用本条例。
本条例所称机动车停车设施，是指用于机动车停放的露天或者室内（含地上和地下，平面和立体）场所，包括公共停车场（库）、专用停车场（库）、临时停车场和道路停车泊位。
公共停车场（库）是指主要供社会车辆停放的场所。
专用停车场（库）是指主要供本单位人员、本居住区业主或者其他特定人员停放机动车以及危险化学品运输等特种车辆停放的场所。
临时停车场是指临时设置的停放机动车的场所。
道路停车泊位是指依法在道路内施划并规定使用时间的临时占用道路停放机动车的场所。
-/

/- 适用活动及地域。本市行政区域内停车设施规划、建设、使用及停车服务、管理活动适用。 -/
inductive ParkingActivity where
  | planning | construction | use | service | administration | unrelated

def parkingRulesApply (inCity : Bool) (activity : ParkingActivity) : Bool :=
  inCity && (match activity with | .unrelated => false | _ => true)

theorem parking_service_outside_city : parkingRulesApply false .service = false := rfl

example : parkingRulesApply true .planning = true := rfl
example : parkingRulesApply true .unrelated = false := rfl

/- 原文
第十三条　新建、改建、扩建下列建筑和场所时，应当按照标准配建、增（扩）建停车场（库）：
（一）火车站、港口、航空港和公路客运、货运枢纽；
（二）行政事业单位办公场所、学校、幼儿园、体育（场）馆、影（剧）院、图书馆、医院和会展场所；
（三）风景名胜区及其他旅游景点；
（四）大（中）型商场、集贸市场、宾馆、饭店和商务办公场所等经营性场所；
（五）法律法规和规章规定的其他大型公共建筑。
本条前款规定的公共建筑、经营性场所，在本条例实施前未配建停车场（库）或者配建停车场（库）达不到标准的，应当根据实际情况补建停车场（库）。
-/

/- 列明建筑和场所的停车场建设义务。列明场所的新建、改建或扩建须按标准配建或增建。实施前未达到配建标准的列明公共建筑和经营性场所须根据实际情况补建。 -/
inductive ParkingProvision where
  | absent | belowStandard | meetsStandard

def requiresParkingWithWorks (listed newRebuiltOrExpanded : Bool) : Bool :=
  listed && newRebuiltOrExpanded

def requiresParkingSupplement (listedPublicOrCommercial predatesOrdinance : Bool)
    (provision : ParkingProvision) : Bool :=
  listedPublicOrCommercial && predatesOrdinance &&
    (match provision with | .meetsStandard => false | _ => true)

theorem listed_existing_without_parking :
    requiresParkingSupplement true true .absent = true := rfl

example : requiresParkingWithWorks true true = true := rfl
example : requiresParkingSupplement true true .meetsStandard = false := rfl

end LocalLaw.«甘肃省».«庆阳市».«庆阳市机动车停车设施规划建设和停放管理条例»
