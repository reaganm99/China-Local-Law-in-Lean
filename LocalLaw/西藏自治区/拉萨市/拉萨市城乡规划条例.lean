import Std

/- 《拉萨市城乡规划条例》
拉萨市人民代表大会常务委员会 · 索引公布日 2025-04-02，施行日 2025-04-02
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
-/

namespace LocalLaw.«西藏自治区».«拉萨市».«拉萨市城乡规划条例»

/- 原文
第五条　经依法批准的城乡规划，是城乡建设和规划管理的依据。
组织编制机关应当在城乡规划批准后一个月内，向社会公布，法律、行政法规规定不得公开的内容除外。
-/

/- 规划依据与批准后的公布义务。依法批准的城乡规划作为城乡建设和规划管理依据，组织编制机关对依法可公开内容应在批准后一个月内公布。日期输入为相对已确定法定截止日的比较结果。 -/
inductive PlanningUse where
  | urbanRuralConstruction | planningAdministration | other

def servesAsPlanningBasis (lawfullyApproved : Bool) : PlanningUse → Bool
  | .urbanRuralConstruction | .planningAdministration => lawfullyApproved
  | .other => false

def publicationDutySatisfied
    (approved legallyNonpublic publishedByOrganization withinOneMonth : Bool) : Bool :=
  !approved || legallyNonpublic || (publishedByOrganization && withinOneMonth)

theorem confidentialContentExemptFromPublication (published timely : Bool) :
    publicationDutySatisfied true true published timely = true := rfl

example : (servesAsPlanningBasis true .planningAdministration && publicationDutySatisfied true false true true) = true := rfl
example : servesAsPlanningBasis false .urbanRuralConstruction = false := rfl
example : publicationDutySatisfied true false true false = false := rfl

/- 原文
第十条　规划区内建设用地规模、基础设施和公共服务设施用地、水源地和水系、基本农田和绿化用地、环境保护、自然与历史文化遗产保护、军事设施保护以及防灾减灾等内容，应当作为城市总体规划、镇总体规划的强制性内容。
-/

/- 城市与镇总体规划中的民用强制性内容。核对城市与镇总体规划中明列的民用强制性事项。 -/
def listedCivilPlanningRequirements
    (constructionLand publicFacilityLand water farmlandAndGreens environment heritage disaster : Bool) : Bool :=
  constructionLand && publicFacilityLand && water && farmlandAndGreens && environment && heritage && disaster

theorem waterSourcesAndSystemsRequired (land facilities farmland environment heritage disaster : Bool) :
    listedCivilPlanningRequirements land facilities false farmland environment heritage disaster = false := by
  simp [listedCivilPlanningRequirements]

example : listedCivilPlanningRequirements true true true true true true true = true := rfl
example : listedCivilPlanningRequirements true true true true true false true = false := rfl

/- 原文
第十三条　按照总体规划要求编制各行业专项规划。专项规划由自然资源行政主管部门组织编制的，报市、县人民政府审批；由相关部门组织编制的，经自然资源行政主管部门组织审查后，报市、县人民政府审批。
-/

/- 行业专项规划编制与报批。各行业专项规划编制须符合总体规划要求并报市、县人民政府审批，其他相关部门组织编制时须先由自然资源行政主管部门组织审查。 -/
def sectorPlanningProcedure
    (followsOverallPlan organizedByNaturalResources reviewedBeforeSubmission submittedForGovernmentApproval : Bool) : Bool :=
  followsOverallPlan && (organizedByNaturalResources || reviewedBeforeSubmission) && submittedForGovernmentApproval

theorem otherDepartmentNeedsPriorReview (follows submitted : Bool) :
    sectorPlanningProcedure follows false false submitted = false := by
  simp [sectorPlanningProcedure]

example : sectorPlanningProcedure true true false true = true := rfl
example : sectorPlanningProcedure true false true false = false := rfl

end LocalLaw.«西藏自治区».«拉萨市».«拉萨市城乡规划条例»
