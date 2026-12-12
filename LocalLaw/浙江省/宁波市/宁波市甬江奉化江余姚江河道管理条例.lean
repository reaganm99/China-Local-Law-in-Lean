import Std

/- 《宁波市甬江奉化江余姚江河道管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2019-08-20，施行日 2019-08-20
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市甬江奉化江余姚江河道管理条例»

/- 原文
第二条　本条例适用于甬江、奉化江、余姚江河道（以下简称三江河道）及其配套工程的规划、整治、利用、保护和其他相关管理活动。
河道内的航道，同时适用有关航道管理的法律、法规。
-/

/- 适用范围和河道内航道的并行适用。三江河道及其配套工程的相关活动纳入条例范围，涉及三江河道内航道的同时适用航道管理法律法规 -/
inductive ManagedActivity where
  | river
  | supportingWorks
  | outside
  deriving DecidableEq

def applyRiverOrdinance : ManagedActivity → Bool
  | .river | .supportingWorks => true
  | .outside => false

def applyConcurrentChannelRules (activity : ManagedActivity) (inRiverChannel : Bool) : Bool :=
  applyRiverOrdinance activity && inRiverChannel

theorem concurrentChannelRules (activity : ManagedActivity) (inRiverChannel : Bool) :
    applyConcurrentChannelRules activity inRiverChannel = true ↔
      (activity = .river ∨ activity = .supportingWorks) ∧ inRiverChannel = true := by
  cases activity <;> cases inRiverChannel <;> decide

example : applyConcurrentChannelRules .river true = true := by decide
example : applyConcurrentChannelRules .supportingWorks false = false := by decide

/- 原文
第四条　市水行政主管部门是三江河道的主管机关，负责三江河道的监督管理,其所属的市三江河道管理机构具体承担三江河道的相关管理工作。
沿江区（市）水行政主管部门按照规定的职责负责本行政区域内三江河道的相关管理工作。
-/

/- 第二款沿江区（市）水行政主管部门职责。沿江区（市）水行政主管部门按规定的职责处理本行政区域内的三江河道相关管理工作 -/
def districtWaterAuthorityResponsible (assignedDuty inDistrict threeRiverMatter : Bool) : Bool :=
  assignedDuty && inDistrict && threeRiverMatter

theorem districtWaterAuthorityConditions (assignedDuty inDistrict threeRiverMatter : Bool) :
    districtWaterAuthorityResponsible assignedDuty inDistrict threeRiverMatter = true ↔
      assignedDuty = true ∧ inDistrict = true ∧ threeRiverMatter = true := by
  cases assignedDuty <;> cases inDistrict <;> cases threeRiverMatter <;> decide

example : districtWaterAuthorityResponsible true true true = true := by decide
example : districtWaterAuthorityResponsible true false true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市甬江奉化江余姚江河道管理条例»
