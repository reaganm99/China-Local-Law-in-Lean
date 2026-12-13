import Std

/-
《北京国际科技创新中心建设条例》 · 2024年1月25日通过，2024年3月1日起施行
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
-/

namespace LocalLaw.«北京市».«国际科技创新中心»

/- 原文
第五十条　市科学技术部门会同有关部门建立科技项目综合管理平台，对财政性资金设立的科技项目加强统筹管理；合理设置科技项目申报条件，不得将职称、论文、奖项等作为申报的限制性条件。

市科学技术、财政等部门应当健全财政性资金设立的科技项目经费管理使用制度，推行经费包干制、预算加负面清单等方式，扩大经费管理使用自主权，完善经费跨境使用和管理机制。

对市财政性资金设立的科技项目，市财政部门、审计机关以及项目管理部门、单位主管部门应当创新经费管理和审计监督方式，避免重复性检查和评估。
-/

-- 只判断第一款所列三类申报限制，其他限制和管理职责不在模型范围内。
@[reducible]
def avoidsListedApplicationBars (requiresTitle requiresPaper requiresAward : Bool) : Prop :=
  requiresTitle = false ∧ requiresPaper = false ∧ requiresAward = false

theorem listedApplicationBarIsForbidden (title paper award : Bool)
    (h : title = true ∨ paper = true ∨ award = true) :
    ¬ avoidsListedApplicationBars title paper award := by
  rintro ⟨noTitle, noPaper, noAward⟩
  rcases h with h | h | h
  · simp_all
  · simp_all
  · simp_all

example : avoidsListedApplicationBars false false false := by decide
example : ¬ avoidsListedApplicationBars false true false := by decide
example : ¬ avoidsListedApplicationBars true false false := by decide
example : ¬ avoidsListedApplicationBars false false true := by decide

end LocalLaw.«北京市».«国际科技创新中心»


/- 《北京国际科技创新中心建设条例》
北京市人民代表大会 · 索引公布日 2024-01-25，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
-/

namespace LocalLaw.«北京市».«本级».«北京国际科技创新中心建设条例».Extra13

/- 原文
第十三条　北京国际科技创新中心建设以中关村国家自主创新示范区、中关村科学城、怀柔科学城、未来科学城、创新型产业集群示范区为主要平台，坚持与国家服务业扩大开放综合示范区和中国（北京）自由贸易试验区建设、数字经济标杆城市建设、供给侧结构性改革、京津冀协同发展相互促进、联动发展。
-/

/- 科技创新中心的主要平台及联动政策。以中关村示范区、三科学城和产业集群示范区等为主要平台并同条列政策联动 -/
def innovationCenterPlanningPlatforms (listedPrincipalInnovationPlatform coordinatedWithLinkedDevelopment : Bool) : Bool :=
  listedPrincipalInnovationPlatform && coordinatedWithLinkedDevelopment

theorem innovationCenterPlanningPlatformsBoundary :
    innovationCenterPlanningPlatforms true true = true ∧ innovationCenterPlanningPlatforms true false = false := by decide

example : innovationCenterPlanningPlatforms true true = true := by decide
example : innovationCenterPlanningPlatforms true false = false := by decide

/- 原文
第十八条　支持和服务保障在京国家实验室、全国重点实验室建设，布局北京市重点实验室，构建以国家实验室、全国重点实验室、北京市重点实验室等为骨干的实验室体系。
-/

/- 实验室建设及支持职责。支持在京国家及全国重点实验室，布局北京市重点实验室 -/
def beijingLaboratorySystemPlanning (locatedInBeijing nationalLaboratorySupport nationalKeyLaboratorySupport municipalKeyLaboratoryPlanning : Bool) : Bool :=
  locatedInBeijing && nationalLaboratorySupport && nationalKeyLaboratorySupport && municipalKeyLaboratoryPlanning

theorem beijingLaboratorySystemPlanningBoundary :
    beijingLaboratorySystemPlanning true true true true = true ∧ beijingLaboratorySystemPlanning true true true false = false := by decide

example : beijingLaboratorySystemPlanning true true true true = true := by decide
example : beijingLaboratorySystemPlanning true true true false = false := by decide

/- 原文
第二十四条　北京市重点实验室应当创新管理体制和运行机制，开展基础前沿技术、共性关键技术、前沿交叉技术研究，集聚和培养优秀创新人才。
-/

/- 市级重点实验室职责。创新管理运行体制、开展列举技术研究并培养集聚创新人才 -/
def beijingKeyLaboratoryGovernance (municipalKeyLaboratory innovativeGovernance listedResearchActivity talentDevelopment : Bool) : Bool :=
  municipalKeyLaboratory && innovativeGovernance && listedResearchActivity && talentDevelopment

theorem beijingKeyLaboratoryGovernanceBoundary :
    beijingKeyLaboratoryGovernance true true true true = true ∧ beijingKeyLaboratoryGovernance true true true false = false := by decide

example : beijingKeyLaboratoryGovernance true true true true = true := by decide
example : beijingKeyLaboratoryGovernance true true true false = false := by decide

/- 原文
第四十四条　本市依托国家实验室、全国重点实验室、国家科研机构、新型研发机构、高水平研究型大学、科技领军企业培养引进战略科学家、科技领军人才、卓越工程师及其创新团队。
本市建立战略科学家负责制，赋予科技领军人才充分的人财物支配权和技术路线决定权。
-/

/- 战略科学家负责制及领军人才权限。实行战略科学家负责制，赋予科技领军人才人财物支配及技术路线决定权 -/
def strategicResearchLeadershipAutonomy (strategicScientistResponsibilitySystem leadingTechnologyExpert controlsPersonnelFundsAssets decidesResearchDirection : Bool) : Bool :=
  strategicScientistResponsibilitySystem && leadingTechnologyExpert && controlsPersonnelFundsAssets && decidesResearchDirection

theorem strategicResearchLeadershipAutonomyBoundary :
    strategicResearchLeadershipAutonomy true true true true = true ∧ strategicResearchLeadershipAutonomy true true true false = false := by decide

example : strategicResearchLeadershipAutonomy true true true true = true := by decide
example : strategicResearchLeadershipAutonomy true true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京国际科技创新中心建设条例».Extra13
