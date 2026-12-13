import Std

/- 《重庆市城乡规划条例》
重庆市人民代表大会常务委员会 · 索引公布日 2019-09-26，施行日 2019-09-26
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
-/

namespace LocalLaw.«重庆市».«本级».«重庆市城乡规划条例»

/- 原文
第四十九条　建筑工程规划许可一般应当包括以下内容:建筑位置、建筑功能、建筑平面外轮廓线、建筑高度、建筑层数、层高、建筑四周场地标高、正负零标高、总建筑面积及各类计容建筑面积、配套设施位置及面积、停车位数量、车道开口位置、污水处理设施位置、外墙饰材的色彩及材质、屋顶形式等。
市政工程规划许可一般应当包含以下内容:道路走向及长度、宽度及路幅分配、最大纵坡等；管线位置及长度、管径等；机场、港口、铁路、桥梁、公交站场、水厂、污水厂、泵站、变电站、储配气站、垃圾站、加油加气站、电动汽车充电站等设施的功能、位置、用地范围、建筑面积等。
其他建设项目的许可内容根据实际情况在作出工程规划许可时确定。
-/

/- 规划许可内容分类。建筑、市政一般各核对所列许可内容，其他工程根据情况在许可作出时确定。 -/
inductive PlanningProject where
  | building | municipal | other
def planningPermissionContent (project : PlanningProject) (buildingLocationFormHeightAreasAndMaterials
    buildingAccessUtilityAndParking municipalRoads municipalPipelines municipalFacilities
    determinedAtIssuance : Bool) : Bool :=
  match project with
  | .building => buildingLocationFormHeightAreasAndMaterials && buildingAccessUtilityAndParking
  | .municipal => municipalRoads && municipalPipelines && municipalFacilities
  | .other => determinedAtIssuance
theorem municipalPlanningPermissionIff (roads pipes facilities : Bool) :
    planningPermissionContent .municipal false false roads pipes facilities false = true ↔
    roads = true ∧ pipes = true ∧ facilities = true := by
  simp [planningPermissionContent, Bool.and_eq_true, and_assoc]
example : planningPermissionContent .building true true false false false false = true := by decide
example : planningPermissionContent .municipal true true false true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市城乡规划条例»
