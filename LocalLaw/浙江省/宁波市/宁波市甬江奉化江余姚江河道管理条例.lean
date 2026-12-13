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


/- 《宁波市甬江奉化江余姚江河道管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2019-08-20，施行日 2019-08-20
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市甬江奉化江余姚江河道管理条例».Extra34

/- 原文
第三十四条　本条例所称的三江河道为甬江、奉化江、余姚江中的下列河段：甬江自宁波市区三江口至镇海出海口河段，奉化江自奉化方桥三江交汇处至宁波市区三江口河段，余姚江自余姚蜀山大闸至宁波市区三江口河段。
前款所称宁波市区三江口为新江桥、甬江大桥、江厦桥之间的水域；镇海出海口为镇海外游山东长跳咀与北仑夏老太婆礁灯连线。
-/

/- 三江河段及地理边界。分别记录甬江、奉化江和余姚江法定河段端点，并标识两个术语的地理构成。 -/
inductive River where
  | yong | fenghua | yuyao
def threeRiverEndpoints : River → String × String
  | .yong => ("宁波市区三江口", "镇海出海口")
  | .fenghua => ("奉化方桥三江交汇处", "宁波市区三江口")
  | .yuyao => ("余姚蜀山大闸", "宁波市区三江口")
def cityConfluenceBridges : List String := ["新江桥", "甬江大桥", "江厦桥"]
def zhenhaiEstuaryLine : String × String := ("镇海外游山东长跳咀", "北仑夏老太婆礁灯")
theorem allThreeRiversReachCityConfluence (river : River) :
    (threeRiverEndpoints river).1 = "宁波市区三江口" ∨
    (threeRiverEndpoints river).2 = "宁波市区三江口" := by
  cases river <;> decide
example : (threeRiverEndpoints .yuyao).1 = "余姚蜀山大闸" := by decide
example : (threeRiverEndpoints .yuyao).1 ≠ "镇海出海口" := by decide

/- 原文
第三十五条　本条例所称的护堤地为三江河道堤防背水坡脚起向外延伸十米的地带；有护塘河的，以护塘河为界。
-/

/- 护堤地界线。从堤防背水坡脚外延十米，有护塘河的改以护塘河为界。 -/
def withinLeveeProtection (hasProtectiveRiver withinProtectiveRiverBoundary : Bool)
    (distanceFromLandsideFoot : Nat) : Bool :=
  if hasProtectiveRiver then withinProtectiveRiverBoundary else decide (distanceFromLandsideFoot ≤ 10)
theorem leveeDefaultBoundary (withinProtectiveRiverBoundary : Bool) (distanceFromLandsideFoot : Nat) :
    withinLeveeProtection false withinProtectiveRiverBoundary distanceFromLandsideFoot = true ↔
    distanceFromLandsideFoot ≤ 10 := by simp [withinLeveeProtection]
example : withinLeveeProtection false false 10 = true := by decide
example : withinLeveeProtection false false 11 = false := by decide
example : withinLeveeProtection true true 11 = true := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市甬江奉化江余姚江河道管理条例».Extra34
