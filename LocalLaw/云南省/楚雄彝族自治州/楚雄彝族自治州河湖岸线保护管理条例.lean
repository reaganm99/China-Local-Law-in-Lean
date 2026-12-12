import Std

/- 《楚雄彝族自治州河湖岸线保护管理条例》
楚雄彝族自治州人民代表大会常务委员会 · 索引公布日 2022-12-06，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
-/

namespace LocalLaw.«云南省».«楚雄彝族自治州».«楚雄彝族自治州河湖岸线保护管理条例»

/- 原文
第二条　楚雄州行政区域内径流面积50平方千米以上的河流、总库容10万立方米以上的湖泊（水库）、水面面积2万平方米以上的城镇公共景观水体的河湖岸线保护管理，适用本条例。
金沙江楚雄段等长江流域的河流、湖泊（水库）岸线的保护管理，按照《中华人民共和国长江保护法》等法律、法规和国家、省的有关规定执行。
本条例所称河湖岸线是指河流两侧，湖泊（水库）、城镇公共景观水体周边一定范围内水陆相交的带状区域。
本条例所称城镇公共景观水体是指城镇规划区内天然形成或者人工建造的，具备改善生态、美化城市、游览观赏、休憩娱乐功能并向公众开放的水体，包括公园水体和其他景观水体。
-/

/- 岸线保护管理范围。按州内水体类型判定第一款的数量门槛，分别使用径流面积、总库容和水面面积，单位依次为平方千米、立方米、平方米。 -/
inductive ShorelineWaterBody where
  | river (drainageSquareKilometers : Nat)
  | lakeOrReservoir (capacityCubicMeters : Nat)
  | urbanPublicLandscapeWater (areaSquareMeters : Nat)

def meetsShorelineScopeThreshold (inPrefecture : Bool) (waterBody : ShorelineWaterBody) : Bool :=
  inPrefecture && match waterBody with
    | .river drainage => decide (50 ≤ drainage)
    | .lakeOrReservoir capacity => decide (100000 ≤ capacity)
    | .urbanPublicLandscapeWater area => decide (20000 ≤ area)

theorem localRiverMeetsSizeThreshold (drainage : Nat) :
    meetsShorelineScopeThreshold true (.river drainage) = true ↔ 50 ≤ drainage := by
  simp [meetsShorelineScopeThreshold]

example : meetsShorelineScopeThreshold true (.lakeOrReservoir 100000) = true := by decide
example : meetsShorelineScopeThreshold true (.urbanPublicLandscapeWater 19999) = false := by decide

/- 原文
第十条　径流面积1千平方千米以上的河流和州管湖泊（水库）岸线保护规划由州水行政主管部门组织编制；城镇公共景观水体岸线保护规划由县（市）住房城乡建设行政主管部门组织编制。其余河湖岸线保护规划由县（市）水行政主管部门组织编制。
-/

/- 岸线保护规划组织编制。按水体类别、河流径流面积以及湖库是否州管确定组织编制部门。 -/
inductive ShorelinePlanCategory where
  | river (drainageSquareKilometers : Nat)
  | lakeOrReservoir (managedByPrefecture : Bool)
  | urbanPublicLandscapeWater

inductive ShorelinePlanAuthority where
  | prefectureWater
  | countyWater
  | countyHousingAndUrbanRuralDevelopment
  deriving DecidableEq

def shorelinePlanAuthority (category : ShorelinePlanCategory) : ShorelinePlanAuthority :=
  match category with
  | .river drainage => if 1000 ≤ drainage then .prefectureWater else .countyWater
  | .lakeOrReservoir managedByPrefecture =>
    if managedByPrefecture then .prefectureWater else .countyWater
  | .urbanPublicLandscapeWater => .countyHousingAndUrbanRuralDevelopment

theorem largeRiverPlanningAuthority (drainage : Nat) (h : 1000 ≤ drainage) :
    shorelinePlanAuthority (.river drainage) = .prefectureWater := by
  simp [shorelinePlanAuthority, h]

example : shorelinePlanAuthority (.river 1000) = .prefectureWater := by decide
example : shorelinePlanAuthority (.river 999) ≠ .prefectureWater := by decide

end LocalLaw.«云南省».«楚雄彝族自治州».«楚雄彝族自治州河湖岸线保护管理条例»
