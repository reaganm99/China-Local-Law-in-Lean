import Std

/- 《巴音郭楞蒙古自治州农田防护林建设保护条例》
巴音郭楞蒙古自治州人民代表大会常务委员会 · 索引公布日 2023-04-19，施行日 2023-04-19
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881eb1c9a957a5
-/

namespace LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州农田防护林建设保护条例»

/- 原文
第七条　林业和草原部门负责制定本行政区域内农田防护林建设专项规划。农田防护林建设专项规划应当与国土空间规划、生态环境保护规划、高标准农田建设规划、用水总量控制方案等相衔接。
-/

/- 农田防护林专项规划衔接。专项规划须与国土空间规划、生态环境保护规划、高标准农田建设规划和用水总量控制方案等相衔接。 -/
def listedPlanAlignment (landSpace ecology highStandardFarmland waterControl : Bool) : Bool :=
  landSpace && ecology && highStandardFarmland && waterControl

theorem listedPlanAlignmentRequiresWaterControl :
    listedPlanAlignment true true true false = false := by decide

example : listedPlanAlignment true true true true = true := by decide
example : listedPlanAlignment true false true true = false := by decide

/- 原文
第八条　对依法取得土地使用权的农田，在规划划定的农田防护林用地范围内营造的防护林，由县（市）人民政府不动产登记机构予以登记造册，核发证书，确认林木所有权。
国有土地上的农田防护林，土地使用者应当按照农田防护林专项规划的时间、地点、面积、林种、标准完成营造、更新和管护。
集体土地上的农田防护林，土地承包经营者应当与集体经济组织签订农田防护林建设管护合同，完成农田防护林的营造、更新和管护。
-/

/- 农田防护林林木所有权登记。对依法取得土地使用权的农田，在规划划定的用地范围内营造的防护林，由县（市）人民政府不动产登记机构登记造册并核证确认林木所有权。 -/
def treeRegistrationApplies (lawfulFarmlandUse withinDesignatedArea forestEstablished : Bool) : Bool :=
  lawfulFarmlandUse && withinDesignatedArea && forestEstablished

theorem treeRegistrationRequiresEstablishedForest :
    treeRegistrationApplies true true false = false := by decide

example : treeRegistrationApplies true true true = true := by decide
example : treeRegistrationApplies true false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州农田防护林建设保护条例»


/- 《巴音郭楞蒙古自治州农田防护林建设保护条例》
巴音郭楞蒙古自治州人民代表大会常务委员会 · 索引公布日 2023-04-19，施行日 2023-04-19
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881eb1c9a957a5
-/

namespace LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州农田防护林建设保护条例».Extra5

/- 原文
第五条　自治州林业和草原部门、县（市）人民政府确定的主管部门（以下统称林业和草原部门）负责农田防护林的建设保护指导和管理监督；农业农村、水利、自然资源、交通运输、财政、生态环境、气象、电力等部门依照各自职责做好农田防护林建设保护工作。
-/

/- 农田防护林部门的主管权限。州林草部门与县市政府确定的主管部门指导并监督防护林建设保护 -/
def farmlandShelterbeltDepartmentDuties (prefectureForestryDepartment countyDesignatedDepartment farmlandShelterbelt developmentGuidance conservationSupervision : Bool) : Bool :=
  (prefectureForestryDepartment || countyDesignatedDepartment) && farmlandShelterbelt && (developmentGuidance || conservationSupervision)

theorem farmlandShelterbeltDepartmentDutiesBoundary :
    farmlandShelterbeltDepartmentDuties true true true true true = true ∧ farmlandShelterbeltDepartmentDuties true true false true true = false := by decide

example : farmlandShelterbeltDepartmentDuties true true true true true = true := by decide
example : farmlandShelterbeltDepartmentDuties true true false true true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州农田防护林建设保护条例».Extra5
