import Std

/- 《徐州市市容和环境卫生管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市市容和环境卫生管理条例»

/- 原文
第六条　市、县（市）、铜山区、贾汪区市容环卫部门应当根据国土空间规划，会同有关部门组织编制户外广告设施、景观照明设施、停（洗）车场设施、环境卫生设施等市容和环境卫生专项规划，制定市容和环境卫生标准，报同级人民政府批准后实施。
-/

/- 第六条专项规划的报批与实施。以所列市容环卫部门编制的专项规划为前提，实施须经同级人民政府批准 -/
def specialPlanImplementationCleared (submittedToPeerGovernment approvedByPeerGovernment : Bool) : Bool :=
  submittedToPeerGovernment && approvedByPeerGovernment

theorem submissionWithoutApprovalInsufficient :
    specialPlanImplementationCleared true false = false := by
  decide

example : specialPlanImplementationCleared true true = true := by decide
example : specialPlanImplementationCleared false false = false := by decide

/- 原文
第三十五条　各类建设项目，应当按照环境卫生设施专项规划和设置标准配套建设环境卫生设施。
环境卫生设施应当与主体工程同时设计、同时施工、同时验收、同时投入使用，所需经费纳入建设工程造价。
环境卫生设施经验收合格后，方可交付使用。
-/

/- 第三十五条环境卫生设施配套建设与交付。配套设施按专项规划和标准建设，四个阶段与主体工程同时进行，经费计入造价，验收合格方可交付 -/
structure SanitationFacilityWorks where
  followsSpecialPlan : Bool
  meetsPlacementStandards : Bool
  designedTogether : Bool
  builtTogether : Bool
  inspectedTogether : Bool
  putIntoUseTogether : Bool
  costIncludedInProject : Bool
  passedAcceptance : Bool

def facilityWorkAndDeliveryCompliant (works : SanitationFacilityWorks) : Bool :=
  works.followsSpecialPlan && works.meetsPlacementStandards &&
    works.designedTogether && works.builtTogether && works.inspectedTogether &&
    works.putIntoUseTogether && works.costIncludedInProject && works.passedAcceptance

theorem failedAcceptancePreventsFullCompliance (works : SanitationFacilityWorks)
    (failed : works.passedAcceptance = false) :
    facilityWorkAndDeliveryCompliant works = false := by
  simp [facilityWorkAndDeliveryCompliant, failed]

example : facilityWorkAndDeliveryCompliant ⟨true, true, true, true, true, true, true, true⟩ = true := by
  decide
example : facilityWorkAndDeliveryCompliant ⟨true, true, true, true, true, true, true, false⟩ = false := by
  decide

end LocalLaw.«江苏省».«徐州市».«徐州市市容和环境卫生管理条例»


/- 《徐州市市容和环境卫生管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市市容和环境卫生管理条例».Extra3

/- 原文
第三条　市容和环境卫生管理工作实行统一领导、分级负责、属地管理、公众参与、社会监督的原则。
-/

/- 市容和环境卫生管理原则。管理工作实行统一领导、分级负责、属地管理、公众参与、社会监督 -/
structure SanitationGovernance where
  unifiedLeadership : Bool
  tieredResponsibility : Bool
  territorialManagement : Bool
  publicParticipation : Bool
  socialOversight : Bool

def followsManagementPrinciples (work : SanitationGovernance) : Bool :=
  work.unifiedLeadership && work.tieredResponsibility && work.territorialManagement &&
    work.publicParticipation && work.socialOversight

theorem publicParticipationRequired (leadership tiers territorial oversight : Bool) :
    followsManagementPrinciples ⟨leadership, tiers, territorial, false, oversight⟩ = false := by
  cases leadership <;> cases tiers <;> cases territorial <;> rfl

example : followsManagementPrinciples ⟨true, true, true, true, true⟩ = true := by decide
example : followsManagementPrinciples ⟨true, true, true, true, false⟩ = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市市容和环境卫生管理条例».Extra3
