import Std

/- 《石家庄市河道管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2020-03-31，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市河道管理条例»

/- 原文
第二十条　河道清淤和加固堤防取土以及按照防洪规划进行河道治理需要占用的土地，由当地人民政府依照相关法律、法规调剂解决。因修建水库、治理河道所增加的可利用土地，属于国家所有，可以由市、县级人民政府用于移民安置和河道整治工程。
-/

/- 新增可利用土地的用途。修建水库或治理河道增加的可利用土地，可以由市、县级人民政府用于移民安置和河道整治工程。 -/
inductive AddedLandOrigin where
  | reservoirConstruction
  | riverManagement
  | other

inductive LandUsePurpose where
  | resettlement
  | riverImprovementWorks
  | other

def allowedAddedLandUse (origin : AddedLandOrigin) (newUsableLand cityOrCountyGov : Bool)
    (purpose : LandUsePurpose) : Bool :=
  let qualifyingOrigin := match origin with
    | .reservoirConstruction | .riverManagement => true
    | .other => false
  let qualifyingPurpose := match purpose with
    | .resettlement | .riverImprovementWorks => true
    | .other => false
  qualifyingOrigin && newUsableLand && cityOrCountyGov && qualifyingPurpose

theorem countyMayUseRiverWorksLandForResettlement :
    allowedAddedLandUse .riverManagement true true .resettlement = true := by decide

example : allowedAddedLandUse .reservoirConstruction true true .riverImprovementWorks = true := by
  decide

example : allowedAddedLandUse .reservoirConstruction true true .other = false := by decide

example : allowedAddedLandUse .riverManagement true false .resettlement = false := by decide

/- 原文
第二十七条　在河道管理范围内新建、扩建、改建跨河、穿河、穿堤、临河的桥梁（栈道）、码头（亲水平台）、道路、渡口、管道、缆线、取水、排水等建筑物及设施（以下简称涉河建设项目），建设单位应当在涉河建设项目开工前，将工程建设相关文件报经相关审批部门批准，未经批准的，项目不得开工建设。
-/

/- 涉河建设开工审批。在河道管理范围内新建、扩建、改建条款所列涉河设施，工程建设相关文件未经相关审批部门批准的，不得开工。 -/
inductive RiverProjectChange where
  | newBuild
  | expansion
  | alteration
  | other

def riverProjectStartBarred (inManagedArea coveredRiverFacility : Bool)
    (change : RiverProjectChange) (approvedByRelevantDepartment : Bool) : Bool :=
  let qualifyingChange := match change with
    | .newBuild | .expansion | .alteration => true
    | .other => false
  inManagedArea && coveredRiverFacility && qualifyingChange && !approvedByRelevantDepartment

theorem unapprovedRiverFacilityAlterationCannotStart :
    riverProjectStartBarred true true .alteration false = true := by decide

example : riverProjectStartBarred true true .newBuild false = true := by decide

example : riverProjectStartBarred true true .expansion true = false := by decide

example : riverProjectStartBarred false true .newBuild false = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市河道管理条例»


/- 《石家庄市河道管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2020-03-31，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市河道管理条例».Extra14

/- 原文
第十四条　河道治理包括河道清理、清淤疏浚、堤岸建设与防护、截污导污、湿地修复、生态补水、水系连通、环境整治等。
-/

/- 河道治理法定活动范围。河道治理包括清理疏浚、岸线建设防护、截污导污、水系连通和生态环境治理 -/
def riverGovernanceActivityScope (riverManagement cleaningOrDredging bankProtection pollutionDiversion ecologicalRestoration connectivityImprovement : Bool) : Bool :=
  riverManagement && (cleaningOrDredging || bankProtection || pollutionDiversion || ecologicalRestoration || connectivityImprovement)

theorem riverGovernanceActivityScopeBoundary :
    riverGovernanceActivityScope true true true true true true = true ∧ riverGovernanceActivityScope false true true true true true = false := by decide

example : riverGovernanceActivityScope true true true true true true = true := by decide
example : riverGovernanceActivityScope false true true true true true = false := by decide

/- 原文
第四十一条　河长制年度考核内容纳入年度绩效考核评价体系，考核结果作为领导班子和领导干部综合考核评价的重要依据。
-/

/- 年度考核及领导评价用途。河长制年度考核纳入绩效体系并作为班子干部综合考核重要依据 -/
def riverChiefPerformanceAssessment (annualRiverChiefAssessment includedInPerformanceSystem informsLeadershipEvaluation : Bool) : Bool :=
  annualRiverChiefAssessment && includedInPerformanceSystem && informsLeadershipEvaluation

theorem riverChiefPerformanceAssessmentBoundary :
    riverChiefPerformanceAssessment true true true = true ∧ riverChiefPerformanceAssessment true true false = false := by decide

example : riverChiefPerformanceAssessment true true true = true := by decide
example : riverChiefPerformanceAssessment true true false = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市河道管理条例».Extra14
