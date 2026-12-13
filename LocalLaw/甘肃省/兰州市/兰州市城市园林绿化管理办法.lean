import Std

/- 《兰州市城市园林绿化管理办法》
兰州市人民代表大会常务委员会 · 索引公布日 2021-04-14，施行日 2021-04-14
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州市城市园林绿化管理办法»

/- 原文
第三条　本办法所称城市绿地，是指公共绿地、居住区绿地、单位附属绿地、防护绿地、生产绿地和城市风景林地。
-/

/- 城市绿地的定义。城市绿地包括公共、居住区、单位附属、防护、生产绿地及城市风景林地 -/
inductive LandKind where
  | publicGreen | residentialGreen | attachedGreen | protectiveGreen
  | productionGreen | scenicForest | other

def urbanGreenSpace : LandKind → Bool
  | .publicGreen | .residentialGreen | .attachedGreen | .protectiveGreen
  | .productionGreen | .scenicForest => true
  | .other => false

theorem attached_green_space_is_urban : urbanGreenSpace .attachedGreen = true := rfl

example : urbanGreenSpace .scenicForest = true := rfl
example : urbanGreenSpace .other = false := rfl

/- 原文
第十三条　本市行政区域内的单位和个人都有责任和义务保护城市绿地、树木花草和园林设施，参加绿化、美化城市的活动，有权制止、检举和控告侵占、危害、破坏城市绿地、树木花草和园林设施的行为。
-/

/- 保护义务与行为救济。市内单位和个人均负保护义务，对侵占、危害或破坏列明对象的行为有权制止、检举和控告 -/
inductive Actor where
  | organization | person

def greeningParticipationDuty (insideCity : Bool) (_actor : Actor) : Bool :=
  insideCity

inductive GreenAsset where
  | greenSpace | treesAndFlowers | gardenFacility

inductive Response where
  | stop | report | complain

def protectionDuty (insideCity : Bool) : Actor → GreenAsset → Bool
  | .organization, _ | .person, _ => insideCity

def protectedResponse (insideCity encroaches endangers damages : Bool)
    (actor : Actor) (asset : GreenAsset) : Response → Bool
  | .stop | .report | .complain =>
    protectionDuty insideCity actor asset && (encroaches || endangers || damages)

theorem person_can_complain_about_facility_damage :
    protectedResponse true false false true .person .gardenFacility .complain = true := rfl

example : protectedResponse true true false false .organization .greenSpace .stop = true := rfl
example : protectedResponse true false false false .person .treesAndFlowers .report = false := rfl

/- 原文
第二十一条　市、区（县）城市园林绿化专业单位，要做好管辖范围内城市绿地、树木花草的养护管理工作，适时松土、浇水、施肥、修剪，去除死树、枯枝。对遭受意外伤害的树木及时采取救护措施，并查明原因和责任。要加强病虫害的预测预报及防治工作。
各种树木、花卉和种子未经检疫或检疫不合格的，不得调入、调出本市。
-/

/- 专业养护职责与调运检疫条件。专业单位负责辖区养护，对意外受伤树木及时救护并查明原因和责任。两种调运方向均受检疫条件约束 -/
inductive MaintenanceTask where
  | loosenSoil | water | fertilize | prune | removeDeadTrees | removeDeadBranches
  | forecastPests | preventAndControlPests

def maintenanceDuty (professionalUnit withinJurisdiction : Bool) (_task : MaintenanceTask) : Bool :=
  professionalUnit && withinJurisdiction

example : maintenanceDuty true true .removeDeadBranches = true := rfl
example : maintenanceDuty true false .water = false := rfl

inductive TransferDirection where
  | inward | outward

inductive CoveredPlant where
  | tree | flower | seed

def accidentResponseDuty (withinJurisdiction accidentalTreeInjury : Bool) : Bool :=
  withinJurisdiction && accidentalTreeInjury

def transferProhibited (_direction : TransferDirection) (_plant : CoveredPlant)
    (inspected passed : Bool) : Bool :=
  !(inspected && passed)

theorem uninspected_items_barred_both_directions (direction : TransferDirection)
    (plant : CoveredPlant) (passed : Bool) :
    transferProhibited direction plant false passed = true := rfl

example : accidentResponseDuty true true = true := rfl
example : accidentResponseDuty false true = false := rfl
example : transferProhibited .outward .seed true false = true := rfl
example : transferProhibited .inward .flower true true = false := rfl

end LocalLaw.«甘肃省».«兰州市».«兰州市城市园林绿化管理办法»
