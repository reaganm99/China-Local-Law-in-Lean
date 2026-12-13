import Std

/- 《武威市城市绿化条例》
武威市人民代表大会常务委员会 · 索引公布日 2023-08-08，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
-/

namespace LocalLaw.«甘肃省».«武威市».«武威市城市绿化条例»

/- 原文
第十五条　城市绿化建设应当注重改善城市整体的生态环境，植物造景应当优先选用耐旱寒、耐瘠薄、抗风沙的本地适生植物，广泛栽植市树市花，均衡配置乔木、灌木、地被植物和花卉，保持植物群落的多样性和合理性。
坚持以节水为导向，优先使用再生水、雨水等资源；充分运用节水造林种草技术，提高水资源利用率。
-/

/- 第二款再生水、雨水利用。城市绿化建设坚持节水导向，优先使用再生水、雨水等资源。 -/
def waterConservationDuties (urbanGreeningConstruction : Bool) : Bool × Bool :=
  if urbanGreeningConstruction then (true, true) else (false, false)

theorem urbanGreeningTriggersWaterConservation :
    waterConservationDuties true = (true, true) := rfl

example : (waterConservationDuties true).2 = true := rfl
example : waterConservationDuties false = (false, false) := rfl

/- 原文
第十七条　具备绿化条件的室外公共停车场、停车位，应当配植庇荫乔木、绿化隔离带，铺设植草地坪，建成生态停车场、停车位。
-/

/- 室外公共停车场、停车位的绿化条件。具备绿化条件的室外公共停车场、停车位应同时配置庇荫乔木、绿化隔离带和植草地坪。 -/
def parkingGreeningSatisfied
    (outdoorPublicParking greeningFeasible shadeTrees greenBuffer grassPaving : Bool) : Bool :=
  !(outdoorPublicParking && greeningFeasible) || (shadeTrees && greenBuffer && grassPaving)

theorem eligibleParkingWithoutGrassPavingFails :
    parkingGreeningSatisfied true true true true false = false := rfl

example : parkingGreeningSatisfied true true true true true = true := rfl
example : parkingGreeningSatisfied true true false true true = false := rfl
example : parkingGreeningSatisfied true false false false false = true := rfl

/- 原文
第三十六条　城市绿化、林草行政主管部门应当加强绿化植物的防疫和有害生物防治，编制有害生物灾害事件应急预案，健全有害生物预警预防控制体系。
城市绿化行政主管部门应当在绿化、树木种植、养护、管理、有害生物防治等方面，向社会提供技术支持和咨询服务。
城市绿化不得使用带有检疫性有害生物的植物及植物材料等，不得使用剧毒药剂。
-/

/- 第二款普通城市绿化事务的公众服务。城市绿化行政主管部门在绿化、树木种植、养护和管理等事务向社会提供技术支持和咨询服务。 -/
def greeningPublicServiceSatisfied
    (urbanGreeningAuthority ordinaryGreeningMatter technicalSupport consultation : Bool) : Bool :=
  !(urbanGreeningAuthority && ordinaryGreeningMatter) || (technicalSupport && consultation)

theorem technicalSupportAloneInsufficient :
    greeningPublicServiceSatisfied true true true false = false := rfl

example : greeningPublicServiceSatisfied true true true true = true := rfl
example : greeningPublicServiceSatisfied true true false true = false := rfl

end LocalLaw.«甘肃省».«武威市».«武威市城市绿化条例»
