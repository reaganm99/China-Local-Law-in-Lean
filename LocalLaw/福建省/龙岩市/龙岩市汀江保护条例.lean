import Std

/- 《龙岩市汀江保护条例》
龙岩市人民代表大会常务委员会 · 索引公布日 2026-10-08，施行日 2026-10-08
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
-/

namespace LocalLaw.«福建省».«龙岩市».«龙岩市汀江保护条例»

/- 原文
第三十九条　汀江流域保护实行河长制，建立市、县、乡、村四级河长责任体系，并由所在地公安机关在市、县、乡对应的河段设置河道警长，分级分段组织领导本行政区域内汀江流域水资源保护、水域岸线管理保护、水污染防治、水环境治理、水生态修复、执法监管等工作。
河道专管员负责有关河段的日常巡查及其情况报告，配合有关主管部门现场执法和涉河涉水纠纷调处等工作。
-/

/- 汀江流域河长分级、河道警长设置与专管员职责。河长责任体系覆盖市、县、乡、村。所在地公安机关在市、县、乡对应河段设置河道警长。本行政区域内六项列举工作应分级分段组织领导。专管员负责日常巡查、报告情况，并配合现场执法和涉河涉水纠纷调处。 -/
inductive RiverGovernanceLevel where
  | city | county | township | village

def riverChiefCoverageComplete (hasChief : RiverGovernanceLevel → Bool) : Bool :=
  hasChief .city && hasChief .county && hasChief .township && hasChief .village

def riverPoliceCoverageComplete (localPoliceAssigned : RiverGovernanceLevel → Bool) : Bool :=
  localPoliceAssigned .city && localPoliceAssigned .county && localPoliceAssigned .township

def riverPatrolStaffComplies
    (inspectsDaily reportsFindings assistsEnforcement assistsDisputeResolution : Bool) : Bool :=
  inspectsDaily && reportsFindings && assistsEnforcement && assistsDisputeResolution

theorem villageHasRiverChiefRequirement :
    let coverage : RiverGovernanceLevel → Bool := fun level =>
      match level with
      | .village => false
      | _ => true
    riverChiefCoverageComplete coverage = false ∧
      riverPoliceCoverageComplete coverage = true := by
  decide

example : riverChiefCoverageComplete (fun _ => true) = true := by decide
example : riverPoliceCoverageComplete (fun level =>
    match level with
    | .township => false
    | _ => true) = false := by decide
example : riverPatrolStaffComplies true true true true = true := by decide
example : riverPatrolStaffComplies true false true true = false := by decide


inductive RiverProtectionWork where
  | waterResources | watersAndBanks | pollutionPrevention | waterEnvironment
  | ecologicalRestoration | enforcementOversight

def riverSectionLeadershipComplete (inJurisdiction : Bool)
    (organizedByLevelAndSection : RiverProtectionWork → Bool) : Bool :=
  !inJurisdiction ||
    (organizedByLevelAndSection .waterResources &&
     organizedByLevelAndSection .watersAndBanks &&
     organizedByLevelAndSection .pollutionPrevention &&
     organizedByLevelAndSection .waterEnvironment &&
     organizedByLevelAndSection .ecologicalRestoration &&
     organizedByLevelAndSection .enforcementOversight)

example : riverSectionLeadershipComplete true (fun _ => true) = true := by decide
example : riverSectionLeadershipComplete true (fun work =>
    match work with
    | .ecologicalRestoration => false
    | _ => true) = false := by decide

end LocalLaw.«福建省».«龙岩市».«龙岩市汀江保护条例»
