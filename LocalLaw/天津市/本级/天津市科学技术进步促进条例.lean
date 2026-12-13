import Std

/- 《天津市科学技术进步促进条例》
天津市人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
-/

namespace LocalLaw.«天津市».«本级».«天津市科学技术进步促进条例»

/- 原文
第三条　本市完善高效、协同、开放的科技创新体系，积极融入国家和京津冀创新战略布局，培育壮大以全国重点实验室、海河实验室、科学技术研究开发机构、高等学校、科技领军企业为骨干的战略科技力量，在关键领域和重点方向上发挥战略支撑引领作用和重大原始创新效能。
-/

/- 科技创新体系建设。完善高效协同开放体系并融入国家和京津冀创新布局 -/
def regionalInnovationSystem (efficient coordinated openInnovation integratedNationally regionalStrategy : Bool) : Bool :=
  efficient && coordinated && openInnovation && integratedNationally && regionalStrategy

theorem regionalInnovationSystemBoundary :
    regionalInnovationSystem true true true true true = true ∧ regionalInnovationSystem true true true true false = false := by decide

example : regionalInnovationSystem true true true true true = true := by decide
example : regionalInnovationSystem true true true true false = false := by decide

/- 原文
第六条　本市围绕加快构建“津城”“滨城”双城发展格局，发挥滨海新区创新引领、资源集聚和辐射带动作用，优化科技创新空间布局，提升全市自主创新能力。
-/

/- 津城滨城创新布局。发挥滨海新区引领和资源集聚带动作用并优化全市科技创新空间布局 -/
def bilingualCityInnovation (reflectsDualCityDevelopment integratesBinhaiInnovation optimizesSpatialLayout : Bool) : Bool :=
  reflectsDualCityDevelopment && integratesBinhaiInnovation && optimizesSpatialLayout

theorem bilingualCityInnovationBoundary :
    bilingualCityInnovation true true true = true ∧ bilingualCityInnovation true true false = false := by decide

example : bilingualCityInnovation true true true = true := by decide
example : bilingualCityInnovation true true false = false := by decide

/- 原文
第十八条　本市完善基础研究和应用研究的基础条件建设，推动建设实验室体系等重大科研设施和创新平台，创新管理体制和运营机制，推进开放共享。
-/

/- 基础应用研究平台治理。完善基础和应用研究条件，创新管理运营并促进开放共享 -/
def researchInfrastructureGovernance (supportsBasicAndAppliedResearch improvesGovernance sharesFacilities : Bool) : Bool :=
  supportsBasicAndAppliedResearch && improvesGovernance && sharesFacilities

theorem researchInfrastructureGovernanceBoundary :
    researchInfrastructureGovernance true true true = true ∧ researchInfrastructureGovernance true true false = false := by decide

example : researchInfrastructureGovernance true true true = true := by decide
example : researchInfrastructureGovernance true true false = false := by decide

/- 原文
第四十八条　科研诚信记录作为对科学技术人员聘任专业技术职务或者职称、审批科学技术人员申请科学技术研究开发项目、授予科学技术奖励等的重要依据。
-/

/- 科研诚信记录应用场合。将诚信记录作为职务或职称聘任、研发申请审批及科技奖励的重要依据 -/
def researchIntegrityRecordRelevant (researcher professionalAppointment projectApproval scienceAward : Bool) : Bool :=
  researcher && (professionalAppointment || projectApproval || scienceAward)

theorem researchIntegrityRecordRelevantBoundary :
    researchIntegrityRecordRelevant true true true true = true ∧ researchIntegrityRecordRelevant false true true true = false := by decide

example : researchIntegrityRecordRelevant true true true true = true := by decide
example : researchIntegrityRecordRelevant false true true true = false := by decide

/- 原文
第五十条　本市深入推进京津冀协同创新共同体建设，积极融入北京国际科技创新中心建设和雄安新区创新发展，共建国家创新基础设施和国家级科技创新基地，打造自主创新的重要源头和原始创新的主要策源地，建设具有全国影响力的区域创新中心。
-/

/- 京津冀创新共同体建设。促进北京和雄安协同发展并共建国家级基础设施和创新基地 -/
def regionalInnovationCooperation (cooperationWithBeijing cooperationWithXiongan sharedInfrastructure sharedInnovationBases : Bool) : Bool :=
  cooperationWithBeijing && cooperationWithXiongan && sharedInfrastructure && sharedInnovationBases

theorem regionalInnovationCooperationBoundary :
    regionalInnovationCooperation true true true true = true ∧ regionalInnovationCooperation true true true false = false := by decide

example : regionalInnovationCooperation true true true true = true := by decide
example : regionalInnovationCooperation true true true false = false := by decide

/- 原文
第六十三条　本市严格落实科学技术保密制度，依法对重要的生物种质资源、遗传资源、数据资源等科学技术资源和关键核心技术出境实行监管。
-/

/- 科技资源与关键技术出境监管。重要科技资源和关键核心技术出境受依法监管 -/
def lawfulOutboundOversight (outbound importantScienceResource criticalTechnology : Bool) : Bool :=
  outbound && (importantScienceResource || criticalTechnology)

theorem lawfulOutboundOversightBoundary :
    lawfulOutboundOversight true true true = true ∧ lawfulOutboundOversight false true true = false := by decide

example : lawfulOutboundOversight true true true = true := by decide
example : lawfulOutboundOversight false true true = false := by decide

end LocalLaw.«天津市».«本级».«天津市科学技术进步促进条例»
