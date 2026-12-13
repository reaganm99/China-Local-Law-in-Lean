import Std

/- 《本溪市科学技术进步条例》
本溪市人民代表大会常务委员会 · 索引公布日 2017-10-20，施行日 2017-10-20
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市科学技术进步条例»

/- 原文
第二十八条　各级人民政府应鼓励科研单位、大专院校和企业承担国家、省和市的科学技术计划项目，在项目完成鉴定后，经市科学技术行政部门批准，可以从项目完成后的结余经费中，提取一定数额奖励项目承担人员。
-/

/- 计划项目结余经费奖励。科研单位、大专院校和企业承担的国家、省或市科技计划项目完成鉴定后，经市科技行政部门批准，可从结余经费提取一定数额奖励项目承担人员。 -/
def rewardFromProjectBalance
    (coveredProjectAndEntity appraisalCompleted cityApproved : Bool)
    (amount remainingFunds : Nat) : Prop :=
  coveredProjectAndEntity = true ∧ appraisalCompleted = true ∧ cityApproved = true ∧
    0 < amount ∧ amount ≤ remainingFunds

theorem projectRewardRequiresMunicipalApproval
    (coveredProjectAndEntity appraisalCompleted cityApproved : Bool)
    (amount remainingFunds : Nat)
    (permitted : rewardFromProjectBalance coveredProjectAndEntity appraisalCompleted
      cityApproved amount remainingFunds) : cityApproved = true :=
  permitted.2.2.1

example : rewardFromProjectBalance true true true 2 3 := by
  unfold rewardFromProjectBalance
  decide
example : ¬ rewardFromProjectBalance true true false 2 3 := by
  unfold rewardFromProjectBalance
  decide
example : ¬ rewardFromProjectBalance true true true 4 3 := by
  unfold rewardFromProjectBalance
  decide

/- 原文
第三十条　各银行和其他金融机构，应当调剂资金，每年从贷款总规模中划出一定比例作为科学技术开发贷款。省级以上科学技术项目贷款规模下达到市后，优先于其他项目给予安排；市级科学技术贷款项目由市科学技术行政部门统一提出并与有关金融机构共同审定。
-/

/- 科技项目贷款安排和审定。省级以上科技项目贷款规模下达到市后优先安排，市级科技贷款项目由市科技行政部门统一提出并与有关金融机构共同审定。 -/
def priorityForHigherLevelLoan (provincialOrHigher quotaAllocatedToCity : Bool) : Bool :=
  provincialOrHigher && quotaAllocatedToCity

def cityLoanProcedure (unifiedSubmissionByCityDepartment jointReview : Bool) : Bool :=
  unifiedSubmissionByCityDepartment && jointReview

theorem cityLoanProcedureNeedsJointReview (submitted : Bool) :
    cityLoanProcedure submitted false = false := by simp [cityLoanProcedure]

example : priorityForHigherLevelLoan true true = true := by decide
example : priorityForHigherLevelLoan true false = false := by decide
example : cityLoanProcedure true true = true := by decide
example : cityLoanProcedure true false = false := by decide

/- 原文
第四十四条　违反财经制度，挪用、克扣、截留各级科学技术经费的，由主管机关责令限期归还。情节轻微的由其主管部门给予行政处分；情节严重的，对责任人员处以三个月以下基本工资总额的罚款；构成犯罪的，由司法机关追究责任人的刑事责任。
-/

/- 科技经费违规处理。违反财经制度挪用、克扣或截留科技经费的，主管机关责令限期归还。严重情节下对责任人员的罚款以三个月基本工资总额为上限。 -/
def returnOrder (financialRulesViolated misappropriated withheld retained : Bool) : Bool :=
  financialRulesViolated && (misappropriated || withheld || retained)

def seriousViolationFine (coveredViolation serious responsible : Bool)
    (fine threeMonthBasicPay : Nat) : Prop :=
  coveredViolation = true ∧ serious = true ∧ responsible = true ∧
    0 < fine ∧ fine ≤ threeMonthBasicPay

theorem seriousViolationFineWithinThreeMonthTotal (violation serious responsible : Bool)
    (fine threeMonthBasicPay : Nat)
    (covered : seriousViolationFine violation serious responsible fine threeMonthBasicPay) :
    fine ≤ threeMonthBasicPay :=
  covered.2.2.2.2

example : returnOrder true false true false = true := by decide
example : returnOrder false true false false = false := by decide
example : seriousViolationFine true true true 30 30 := by
  unfold seriousViolationFine
  decide
example : ¬ seriousViolationFine true true true 31 30 := by
  unfold seriousViolationFine
  decide

end LocalLaw.«辽宁省».«本溪市».«本溪市科学技术进步条例»


/- 《本溪市科学技术进步条例》
本溪市人民代表大会常务委员会 · 索引公布日 2017-10-20，施行日 2017-10-20
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市科学技术进步条例».Extra6

/- 原文
第六条　全市科学技术进步工作，在市人民政府的领导下，实行各级人民政府分级负责制。
-/

/- 全条。分级负责制以市政府领导并由各级政府分级负责为条件。 -/
def tieredSystem (cityLeads : Bool) (responsibilityByLevel : List Bool) : Bool :=
  cityLeads && responsibilityByLevel.all id

theorem missingLevelDefeatsSystem (cityLeads : Bool) (remaining : List Bool) :
    tieredSystem cityLeads (false :: remaining) = false := by cases cityLeads <;> rfl

example : tieredSystem true [true, true] = true := rfl
example : tieredSystem false [true, true] = false := rfl

/- 原文
第七条　各级人民政府科学技术行政部门，是主管科学技术工作的职能部门，对本行政区域内科学技术进步工作实施协调、指导和综合管理。
政府其他行政部门，按政府规定的职责范围，负责有关的科学技术进步工作。
-/

/- 全条。区分科技部门的属地综合管理与其他部门按规定职责处理有关工作。 -/
inductive ScienceAssignment where
  | coordinationGuidanceAndGeneralManagement | relatedWork
  deriving DecidableEq

def scienceAssignment (scienceDepartment ownTerritory inAssignedScope : Bool) :
    Option ScienceAssignment :=
  if scienceDepartment then
    if ownTerritory then some .coordinationGuidanceAndGeneralManagement else none
  else if inAssignedScope then some .relatedWork else none

theorem otherDepartmentOutsideAssignedScope (ownTerritory : Bool) :
    scienceAssignment false ownTerritory false = none := rfl

example : scienceAssignment true true false = some .coordinationGuidanceAndGeneralManagement := rfl
example : scienceAssignment false true true = some .relatedWork := rfl
example : scienceAssignment true false true = none := rfl

/- 原文
第十八条　市人民政府应选择采用高新技术改造传统产业的重大项目，对我市传统产业的关键工艺、关键设备进行改造，不断提高产品技术含量和质量，形成生产规模，增强市场竞争能力。
-/

/- 全条。市政府选择采用高新技术改造传统产业的重大项目，安排关键工艺和关键设备改造，并以条文列举的方向为目标。 -/
def projectSelection (major highTechTransformsTraditionalIndustry : Bool) : Bool :=
  major && highTechTransformsTraditionalIndustry

def coversKeyTargets (process equipment : Bool) : Bool :=
  process && equipment

inductive ModernizationGoal where
  | improvedProductTechnology | improvedProductQuality | productionScale | marketCompetitiveness
  deriving DecidableEq

def assignedModernizationGoals (cityGovernment major highTechTransformsTraditionalIndustry : Bool) :
    List ModernizationGoal :=
  if cityGovernment && projectSelection major highTechTransformsTraditionalIndustry then
    [.improvedProductTechnology, .improvedProductQuality, .productionScale, .marketCompetitiveness]
  else []

theorem keyEquipmentRequired (process : Bool) :
    coversKeyTargets process false = false := by cases process <;> rfl

example : (projectSelection true true && coversKeyTargets true true) = true := rfl
example : (projectSelection false true && coversKeyTargets true true) = false := rfl

example : ModernizationGoal.productionScale ∈ assignedModernizationGoals true true true := by decide
example : ModernizationGoal.productionScale ∉ assignedModernizationGoals false true true := by decide

/- 原文
第三十四条　各级人民政府和企事业单位应创造条件，提高科学技术工作者的社会地位，改善其工作、学习和生活条件，发挥其业务专长，保障其合法权益不受侵犯。
-/

/- 全条。各级政府、企业和事业单位应为科技工作者创造条文列举的条件并保障权益。 -/
inductive ResponsibleEntity where
  | governmentAtAnyLevel | enterprise | publicInstitution | other
  deriving DecidableEq

inductive WorkerSupport where
  | socialStatus | workStudyAndLifeConditions | useExpertise | protectLawfulRights
  deriving DecidableEq

def requiredSupport (entity : ResponsibleEntity) (scienceWorker : Bool) : List WorkerSupport :=
  match entity, scienceWorker with
  | .other, _ | _, false => []
  | _, true => [.socialStatus, .workStudyAndLifeConditions, .useExpertise, .protectLawfulRights]

theorem institutionMustProtectRights :
    WorkerSupport.protectLawfulRights ∈ requiredSupport .publicInstitution true := by decide

example : WorkerSupport.useExpertise ∈ requiredSupport .enterprise true := by decide
example : WorkerSupport.protectLawfulRights ∉ requiredSupport .governmentAtAnyLevel false := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市科学技术进步条例».Extra6
