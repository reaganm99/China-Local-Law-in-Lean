import Std

/- 《秦皇岛市入海河流污染防治条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2026-03-31，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市入海河流污染防治条例»

/- 原文
第二条　本条例适用于本市入海河流流域范围内的干流、支流以及入河沟渠等水体的污染防治。
-/

/- 污染防治适用范围。区分市内入海河流流域与水体类型 -/
inductive BasinWater where
  | mainstream | tributary | inflowDitch | otherCoveredWater
  deriving DecidableEq

def pollutionControlCovered (inCityBasin pollutionControl : Bool)
    (_ : BasinWater) : Bool :=
  inCityBasin && pollutionControl

theorem tributary_within_city_basin (pollutionControl : Bool) :
    pollutionControlCovered true pollutionControl .tributary = pollutionControl := by
  rfl

example : pollutionControlCovered true true .inflowDitch = true := by decide
example : pollutionControlCovered false true .mainstream = false := by decide
example : pollutionControlCovered true false .tributary = false := by decide

/- 原文
第二十二条　入海河流流域范围内的水产养殖活动，应当符合本市养殖水域滩涂规划，根据水体承载能力，科学确定养殖密度，推广水产生态养殖技术，合理投饵和使用药物，防止污染水环境。
规划养殖区内从事水产养殖的单位、个人或者其他生产经营者应当依法办理水产养殖证，配套建设尾水处理设施或者采取相应防治措施，确保养殖尾水达标排放。
工厂化养殖和设置统一排污口的集中连片养殖的排污单位，应当按照有关规定对养殖尾水自行监测，并保存原始监测记录，原始监测记录至少保存五年。
-/

/- 第三款排污单位自行监测和记录保存。工厂化养殖或设置统一排污口的集中连片养殖排污单位，应自行监测且原始记录至少保存五年 -/
def aquacultureMonitoringApplies
    (inBasin isDischargingUnit factoryFarming concentratedFarming unifiedOutlet : Bool) : Bool :=
  inBasin && isDischargingUnit && (factoryFarming || (concentratedFarming && unifiedOutlet))

def aquacultureMonitoringCompliant (applies selfMonitored : Bool) (years : Nat) : Bool :=
  !applies || (selfMonitored && decide (5 ≤ years))

theorem four_years_insufficient_for_covered_aquaculture (selfMonitored : Bool) :
    aquacultureMonitoringCompliant true selfMonitored 4 = false := by
  cases selfMonitored <;> decide

example : aquacultureMonitoringCompliant
    (aquacultureMonitoringApplies true true false true true) true 5 = true := by decide
example : aquacultureMonitoringCompliant
    (aquacultureMonitoringApplies true true true false false) false 5 = false := by decide
example : aquacultureMonitoringApplies true true false true false = false := by decide

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市入海河流污染防治条例»


/- 《秦皇岛市入海河流污染防治条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2026-03-31，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市入海河流污染防治条例».Extra39

/- 原文
第三十九条　本条例所称入海河流由东向西为石河、沙河、排洪河、新开河、汤河、新河、戴河、洋河、人造河、东沙河、饮马河、七里海、滦河等主要河流。
-/

/- 列举河流。列出由东向西的主要入海河流。 -/
def namedSeaRivers39 : List String :=
  ["石河", "沙河", "排洪河", "新开河", "汤河", "新河", "戴河", "洋河", "人造河", "东沙河", "饮马河", "七里海", "滦河"]
def namedSeaRiver39 (name : String) : Bool := namedSeaRivers39.contains name
theorem shiheListed39 : namedSeaRiver39 "石河" = true := by decide
example : namedSeaRiver39 "滦河" = true := by decide
example : namedSeaRiver39 "黄河" = false := by decide

/- 原文
第四十条　本条例中未指明有关行政主管部门级别的，系指市、县两级有关行政主管部门或者市级有关行政主管部门及其派出机构。
-/

/- 全文。未指明级别时，法定含市、县部门或市部门及其派出机构。 -/
def defaultDepartmentLevel40 (levelUnspecified relevantDepartment city county municipalBranch : Bool) : Bool := levelUnspecified && relevantDepartment && (city || county || municipalBranch)
theorem defaultDepartmentLevel40Positive : defaultDepartmentLevel40 true true false false true = true := rfl
example : defaultDepartmentLevel40 true true false false true = true := rfl
example : defaultDepartmentLevel40 false true true false false = false := rfl

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市入海河流污染防治条例».Extra39
