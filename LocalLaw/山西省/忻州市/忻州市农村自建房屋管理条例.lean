import Std

/- 《忻州市农村自建房屋管理条例》
忻州市人民代表大会常务委员会 · 索引公布日 2022-04-06，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814765c09d2a34
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市农村自建房屋管理条例»

/- 原文
第八条　村民宅基地以户为单位计算，一户只能拥有一处宅基地。新申请的宅基地面积每户不得超过200平方米。
-/

/- 全条数量与面积限制。以户计算，持有宅基地最多一处，新申请面积每户最多二百平方米 -/
def meetsNewHomesteadLimits (sitesAfterApproval areaSquareMetres : Nat) : Bool :=
  decide (sitesAfterApproval ≤ 1) && decide (areaSquareMetres ≤ 200)

theorem secondSiteFailsEvenWithinAreaLimit (areaSquareMetres : Nat) :
    meetsNewHomesteadLimits 2 areaSquareMetres = false := rfl

example : meetsNewHomesteadLimits 1 200 = true := by decide
example : meetsNewHomesteadLimits 1 201 = false := by decide
example : meetsNewHomesteadLimits 2 100 = false := by decide

/- 原文
第十八条　施工单位或者个人应当按照设计图、国家规定的施工技术标准和操作规程施工。施工单位或者个人完成设计要求、施工合同约定的各项内容后，建房人应当组织设计、施工、监理等参建单位或者个人进行竣工验收，报乡（镇）人民政府、街道办事处备案。施工单位或者个人对承揽的农村自建房屋施工质量负责。
农村自建房屋通过验收后，建房人可以向不动产登记部门申请办理不动产登记。
-/

/- 第一款组织验收的触发条件。施工方完成设计要求和施工合同约定的各项内容后，建房人应组织竣工验收 -/
def dutyToOrganizeAcceptance (designComplete contractComplete : Bool) : Bool :=
  designComplete && contractComplete

theorem acceptanceRequiresBothCompletionConditions (designComplete contractComplete : Bool) :
    dutyToOrganizeAcceptance designComplete contractComplete = true ↔
      designComplete = true ∧ contractComplete = true := by
  cases designComplete <;> cases contractComplete <;> decide

example : dutyToOrganizeAcceptance true true = true := by decide
example : dutyToOrganizeAcceptance true false = false := by decide
example : dutyToOrganizeAcceptance false true = false := by decide

end LocalLaw.«山西省».«忻州市».«忻州市农村自建房屋管理条例»


/- 《忻州市农村自建房屋管理条例》
忻州市人民代表大会常务委员会 · 索引公布日 2022-04-06，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814765c09d2a34
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市农村自建房屋管理条例».Extra10

/- 原文
第十条　对生存条件恶劣、生态环境脆弱、自然灾害频发、重大项目建设以及人口流失特别严重，拟实施搬迁撤并的村庄，严格限制建房活动。
-/

/- 拟搬迁撤并村庄的建房限制。以条文所列情形和拟实施搬迁撤并为输入。 -/
def strictBuildingRestriction (listedCondition plannedRelocation : Bool) : Bool :=
  listedCondition && plannedRelocation

theorem plannedRelocationRestrictsConstruction :
    strictBuildingRestriction true true = true := rfl

example : strictBuildingRestriction true false = false := rfl
example : strictBuildingRestriction false true = false := rfl

/- 原文
第十二条　农村自建房屋建筑活动应当执行房屋建设相关标准、规范和操作规程等，确保工程质量和安全。
-/

/- 建设标准、规范和规程的遵守义务。按三类要求核查其中列举义务的符合情况。 -/
def followsListedConstructionRequirements (standards norms procedures : Bool) : Bool :=
  standards && norms && procedures

theorem missingStandardPrecludesCompliance (norms procedures : Bool) :
    followsListedConstructionRequirements false norms procedures = false := rfl

example : followsListedConstructionRequirements true true true = true := rfl
example : followsListedConstructionRequirements true false true = false := rfl

/- 原文
第二十条　农村自建房屋确需改变使用用途用于经营活动的，房屋所有权人应当对房屋质量安全是否符合用途改变后的要求进行技术鉴定，鉴定合格后方可办理相关经营手续。
-/

/- 改作经营用途的鉴定门槛。将房屋所有权人的鉴定义务与办理经营手续的鉴定条件分别表示。 -/
structure UseChange where
  neededForBusiness : Bool
  assessmentPassed : Bool

def ownerMustArrangeAssessment (change : UseChange) : Bool := change.neededForBusiness

def meetsBusinessAssessmentGate (change : UseChange) : Bool :=
  !change.neededForBusiness || change.assessmentPassed

theorem failedAssessmentBlocksBusinessProcedures :
    meetsBusinessAssessmentGate ⟨true, false⟩ = false := rfl

example : ownerMustArrangeAssessment ⟨true, false⟩ = true := rfl
example : meetsBusinessAssessmentGate ⟨true, true⟩ = true := rfl
example : ownerMustArrangeAssessment ⟨false, false⟩ = false := rfl

end LocalLaw.«山西省».«忻州市».«忻州市农村自建房屋管理条例».Extra10
