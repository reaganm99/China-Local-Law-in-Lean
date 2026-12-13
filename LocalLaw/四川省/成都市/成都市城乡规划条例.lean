import Std

/- 《成都市城乡规划条例》
成都市人民代表大会常务委员会 · 索引公布日 2018-10-11，施行日 2018-10-11
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
-/

namespace LocalLaw.«四川省».«成都市».«成都市城乡规划条例»

/- 原文
第三条　本市城乡规划包括城市规划、镇（乡）规划和村规划。城市规划、镇（乡）规划分为总体规划和控制性详细规划。
-/

/- 城乡规划分类。城乡规划包括城市、镇（乡）、村规划。总体规划和控制性详细规划两类划分适用于城市规划和镇（乡）规划。 -/
inductive PlanningArea where
  | city | townOrTownship | village
inductive PlanningLevel where
  | overall | controlledDetail
def listedPlanningDivision (area : PlanningArea) (_level : PlanningLevel) : Bool :=
  match area with
  | .city | .townOrTownship => true
  | .village => false
theorem urbanControlledDetail :
    listedPlanningDivision .city .controlledDetail = true := by decide
example : listedPlanningDivision .townOrTownship .overall = true := by decide
example : listedPlanningDivision .village .overall = false := by decide

/- 原文
第四十二条　建筑项目建设工程规划许可管理要素分为规定性要素和指导性要素。
规定性要素包括：用地范围、用地面积、用地性质、容积率、建筑密度、绿地率、建筑高度、建筑退界、公共设施配套要求、项目设施配套要求、地下空间开发利用要求等。
指导性要素包括：建筑体量、风格、风貌、色彩和景观环境要求等。
-/

/- 规划许可管理要素。对列举的规定性及指导性要素分类，未列举要素不作归类。 -/
inductive PermitElement where
  | siteExtent | siteArea | landUse | floorAreaRatio | buildingDensity | greenSpaceRatio
  | buildingHeight | buildingSetback | publicFacilities | projectFacilities | undergroundSpace
  | buildingMass | style | appearance | color | landscapeEnvironment | other
inductive ElementGroup where
  | mandatory | advisory
deriving DecidableEq
def permitElementGroup (element : PermitElement) : Option ElementGroup :=
  match element with
  | .siteExtent | .siteArea | .landUse | .floorAreaRatio | .buildingDensity
  | .greenSpaceRatio | .buildingHeight | .buildingSetback | .publicFacilities
  | .projectFacilities | .undergroundSpace => some .mandatory
  | .buildingMass | .style | .appearance | .color | .landscapeEnvironment => some .advisory
  | .other => none
theorem buildingHeightIsMandatory :
    permitElementGroup .buildingHeight = some .mandatory := by decide
example : permitElementGroup .color = some .advisory := by decide
example : permitElementGroup .color ≠ some .mandatory := by decide

end LocalLaw.«四川省».«成都市».«成都市城乡规划条例»
