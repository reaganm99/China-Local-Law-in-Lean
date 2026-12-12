import Std

/- 《杭州市公路条例》
杭州市人民代表大会常务委员会 · 索引公布日 2015-08-24
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市公路条例»

/- 原文
第二十条　同时具有城市道路功能的公路路段，经同级人民政府决定移交管理的，由公路管理机构移交相应的管理单位负责养护和管理。
因公路改建或者改线等原因，原有公路不再作为公路使用的，应当按照公路报废的有关规定处理，由原管理单位移交给所在地区、县（市）人民政府指定的行政管理部门接收。属于村道的，由原管理单位移交给村道所在地的村民委员会。
-/

/- 第二款原公路报废后的接收单位。原公路不再作为公路使用时，由原管理单位向指定行政管理部门移交，村道移交所在地村民委员会 -/
inductive RetiredRoadRecipient where
  | designatedDepartment
  | villageCommittee
  deriving DecidableEq

def retiredRoadRecipient (noLongerUsedAsRoad isVillageRoad : Bool) :
    Option RetiredRoadRecipient :=
  if noLongerUsedAsRoad then
    if isVillageRoad then some .villageCommittee else some .designatedDepartment
  else none

theorem retiredVillageRoadGoesToVillageCommittee :
    retiredRoadRecipient true true = some .villageCommittee := rfl

example : retiredRoadRecipient true false = some .designatedDepartment := rfl
example : retiredRoadRecipient false true = none := rfl

/- 原文
第三十九条　收费公路经营企业应当对收费公路服务区的各种设施进行维护，使其保持良好的运行状态。
服务区内的停车场、公共厕所和供电、供水、加油等设施应当二十四小时提供服务。其中，停车场、公共厕所、供水设施应当免费。
服务区内新建公共厕所，应当充分考虑人流量和男女性别差异，并设置一定数量的无障碍设施和婴儿护理台，为女性、残疾人和携带婴儿者提供便利。
服务区内已有的公共厕所应当在本条例实施后一年内按照前款规定的要求进行改造。
-/

/- 第二款明列设施的服务时间和收费。收费公路服务区的明列设施全天提供服务，停车场、公共厕所和供水设施还应免费 -/
inductive ServiceAreaFacility where
  | parking
  | publicToilet
  | electricity
  | water
  | fuel

def facilityMeetsServiceRules (facility : ServiceAreaFacility)
    (openAllDay freeOfCharge : Bool) : Bool :=
  openAllDay && match facility with
  | .parking | .publicToilet | .water => freeOfCharge
  | .electricity | .fuel => true

theorem publicToiletMustBeOpenAndFree (openAllDay freeOfCharge : Bool)
    (compliant : facilityMeetsServiceRules .publicToilet openAllDay freeOfCharge = true) :
    openAllDay = true ∧ freeOfCharge = true := by
  exact Bool.and_eq_true_iff.mp compliant

example : facilityMeetsServiceRules .water true true = true := rfl
example : facilityMeetsServiceRules .parking true false = false := rfl
example : facilityMeetsServiceRules .fuel false true = false := rfl

end LocalLaw.«浙江省».«杭州市».«杭州市公路条例»
