import Std

/- 《马鞍山市海绵城市建设管理条例》
马鞍山市人民代表大会常务委员会 · 索引公布日 2023-09-27，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e
-/

namespace LocalLaw.«安徽省».«马鞍山市».«马鞍山市海绵城市建设管理条例»

/- 原文
第二十二条　城市道路广场、公园绿地、排水防涝设施、城市水系等市政基础设施项目的海绵设施由有关主管部门或者其委托的单位运行维护。
公共建筑、住宅小区、工业项目等其他项目的海绵设施由所有权人或者其委托的单位运行维护。
-/

/- 海绵设施运行维护。市政基础设施由有关主管部门或受托单位负责，其他项目由所有权人或受托单位负责 -/
inductive SpongeProject where
  | municipal | other
  deriving DecidableEq

inductive SpongeMaintainer where
  | competentDepartment | owner | departmentDelegate | ownerDelegate
  deriving DecidableEq

def mayMaintainSpongeFacility : SpongeProject → SpongeMaintainer → Bool
  | .municipal, .competentDepartment | .municipal, .departmentDelegate => true
  | .other, .owner | .other, .ownerDelegate => true
  | _, _ => false

theorem municipalFacilitiesMayUseDelegate :
    mayMaintainSpongeFacility .municipal .departmentDelegate = true := rfl

example : mayMaintainSpongeFacility .other .ownerDelegate = true := rfl
example : mayMaintainSpongeFacility .other .departmentDelegate = false := rfl

end LocalLaw.«安徽省».«马鞍山市».«马鞍山市海绵城市建设管理条例»
