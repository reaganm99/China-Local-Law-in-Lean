import Std

/- 《永州市森林火源管理若干规定》
永州市人民代表大会常务委员会 · 索引公布日 2023-12-22，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcf6f5a0572a
-/

namespace LocalLaw.«湖南省».«永州市».«永州市森林火源管理若干规定»

/- 原文
第二条　本规定适用于本市行政区域内森林防火区火源管理活动。
本规定所称森林防火区是指林地及距离林地边缘不少于30米范围内的区域。
本市森林防火区分为重点森林防火区、一般森林防火区。重点森林防火区是指自然保护地、国有林场、风景名胜区、重要军事设施、革命纪念地和具有重要生态价值的大面积天然林、公益林、集体经济林区；一般森林防火区是指重点森林防火区以外的森林防火区。
重点森林防火区和一般森林防火区的范围由县级人民政府划定，向社会公布，报市人民政府备案。
-/

/- 防火区划定后的程序。县级人民政府划定范围并向社会公布，报市人民政府备案。 -/
def zoneProcedureComplete (countyDelineated published filedWithCity : Bool) : Bool :=
  countyDelineated && published && filedWithCity

theorem publicationWithoutFilingInsufficient :
    zoneProcedureComplete true true false = false := rfl

example : zoneProcedureComplete true true true = true := rfl
example : zoneProcedureComplete true false true = false := rfl

/- 原文
第三条　市、县级人民政府负责组织、协调和指导本行政区域内森林防火区火源管理工作。
市、县级人民政府林业主管部门负责本行政区域内森林防火区火源的管控和监督工作。
应急管理、公安、农业农村、生态环境、气象、工信、文旅广体、交通运输等有关部门按照职责分工，负责有关的森林火源管理工作。
乡（镇）人民政府、街道办事处负责本辖区内的森林防火区火源管控具体工作。村（居）民委员会协助做好本辖区内有关森林火源管控工作。
自然保护地、国有林场、风景名胜区、重要军事设施、革命纪念地等管理机构以及森林、林木、林地的经营单位和个人，负责其管理经营范围内火源日常管理工作。
森林防火区内的公路、铁路、电力、通信线路及设备、石油天然气管道等的经营主体单位及工矿企业应当公布故障报警电话，开展日常检查，及时检测检修，加强输配线路森林防火通道维护管理，消除火灾隐患。
-/

/- 组织协调指导职责。市、县级人民政府承担本行政区域内的组织、协调和指导职责。 -/
inductive GovernmentLevel where
  | city | county | township

def coordinatesFireSourceManagement : GovernmentLevel → Bool
  | .city | .county => true
  | .township => false

theorem cityAndCountyCoordinate :
    coordinatesFireSourceManagement .city = true ∧
    coordinatesFireSourceManagement .county = true := ⟨rfl, rfl⟩

example : coordinatesFireSourceManagement .county = true := rfl
example : coordinatesFireSourceManagement .township = false := rfl

/- 原文
第八条　在春节、元宵、清明、中元等传统民俗拜祭节日期间，县级人民政府可以决定在自然保护地、国有林场、风景名胜区、重要军事设施、革命纪念地等地设立临时森林火源检查劝导站，对进入森林防火区的人员和车辆进行火源检查，对携带的火种、易燃易爆物品及其他可能引起森林火灾的物品，实行集中保管。任何单位和个人应当积极配合，不得拒绝、阻碍检查劝导。
-/

/- 自然保护地临时站点的决定主体。条文授予县级人民政府在所列传统民俗拜祭节日期间决定在自然保护地设立临时站点的权限。 -/
inductive StationDecisionBody where
  | countyGovernment | townshipGovernment

def authorizedReserveStationDecision (body : StationDecisionBody)
    (duringSpecifiedFestival : Bool) : Bool :=
  match body with
  | .countyGovernment => duringSpecifiedFestival
  | .townshipGovernment => false

theorem countyAuthorizesFestivalStation :
    authorizedReserveStationDecision .countyGovernment true = true := rfl

example : authorizedReserveStationDecision .countyGovernment false = false := rfl
example : authorizedReserveStationDecision .townshipGovernment true = false := rfl
example : authorizedReserveStationDecision .countyGovernment true = true := rfl

end LocalLaw.«湖南省».«永州市».«永州市森林火源管理若干规定»
