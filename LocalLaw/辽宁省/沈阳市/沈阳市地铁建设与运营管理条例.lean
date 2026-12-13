import Std

/- 《沈阳市地铁建设与运营管理条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2017-11-02，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市地铁建设与运营管理条例»

/- 原文
第十六条　地铁工程建设涉及供电、供水、供气、排水、通信等管线以及其他相关设施和建（构）筑物的， 有关部门和产权单位应当根据地铁工程建设需要，及时向地铁建设单位提供档案资料，配合勘察、施工，避免造成损坏。 
-/

/- 限工程建设所涉管线、设施或建构筑物的相关部门和产权单位。依工程需要及时向地铁建设单位提供档案并配合勘察、施工。主体相关性、工程需要和及时性由外部认定，避免损坏作为条文目的 -/
def Article16 (involvesAssets archivesOnTime surveyCooperation constructionCooperation : Prop) : Prop :=
  involvesAssets → archivesOnTime ∧ surveyCooperation ∧ constructionCooperation

theorem article16_requires_survey_cooperation
    {involvesAssets archivesOnTime surveyCooperation constructionCooperation : Prop}
    (complies : Article16 involvesAssets archivesOnTime surveyCooperation constructionCooperation)
    (involves : involvesAssets) : surveyCooperation :=
  (complies involves).2.1

example : Article16 True True True True := by unfold Article16; decide
example : ¬ Article16 True True False True := by unfold Article16; decide

/- 原文
第二十条　地铁工程施工期间，公安机关交通管理部门应当会同建设、城建、交通等主管部门以及地铁建设单位制定交通疏解方案，避免或者减少因地铁工程施工对城市交通造成的影响。
-/

/- 限地铁工程施工期间交通疏解方案的制定程序。公安机关交通管理部门应会同列举的有关主管部门及地铁建设单位制定方案。施工状态、相关主管部门范围及会同事实由外部认定 -/
def Article20 (underConstruction planMade withAuthorities withConstructionUnit : Prop) : Prop :=
  underConstruction → planMade ∧ withAuthorities ∧ withConstructionUnit

theorem article20_requires_construction_unit
    {underConstruction planMade withAuthorities withConstructionUnit : Prop}
    (complies : Article20 underConstruction planMade withAuthorities withConstructionUnit)
    (active : underConstruction) : withConstructionUnit :=
  (complies active).2.2

example : Article20 True True True True := by unfold Article20; decide
example : ¬ Article20 True True True False := by unfold Article20; decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市地铁建设与运营管理条例»


/- 《沈阳市地铁建设与运营管理条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2017-11-02，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市地铁建设与运营管理条例».Extra13

/- 原文
第十三条　与地铁配套的警务、消防、安防等设施项目应当与地铁工程同步规划建设、同步投入使用。
-/

/- 地铁配套项目同步建设投用。条列配套项目须与地铁工程同步规划建设及同步投用 -/
def metroAncillaryProjectCoordination (listedMetroAncillaryProject coordinatedPlanningAndConstruction coordinatedUse : Bool) : Bool :=
  listedMetroAncillaryProject && coordinatedPlanningAndConstruction && coordinatedUse

theorem metroAncillaryProjectCoordinationBoundary :
    metroAncillaryProjectCoordination true true true = true ∧ metroAncillaryProjectCoordination true true false = false := by decide

example : metroAncillaryProjectCoordination true true true = true := by decide
example : metroAncillaryProjectCoordination true true false = false := by decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市地铁建设与运营管理条例».Extra13
