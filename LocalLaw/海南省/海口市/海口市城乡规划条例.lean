import Std

/- 《海口市城乡规划条例》
海口市人民代表大会常务委员会 · 索引公布日 2011-06-08
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
-/

namespace LocalLaw.«海南省».«海口市».«海口市城乡规划条例»

/- 原文
第十五条　海口市城市总体规划和主城区以外的镇总体规划的强制性内容应当包括：规划区范围，规划区内建设用地规模，基础设施和公共服务设施用地，水源地、水系、基本农田和绿化用地，环境保护、自然与历史文化遗产保护以及综合防灾减灾设施用地等。
-/

/- 总体规划强制性内容。城市总体规划及主城区外镇总体规划至少涵盖条文明列的内容。 -/
structure GeneralPlanContents where
  zone : Bool
  constructionScale : Bool
  infrastructureLand : Bool
  publicServicesLand : Bool
  waterSources : Bool
  waterSystems : Bool
  basicFarmland : Bool
  greenLand : Bool
  environmentalProtection : Bool
  naturalHeritage : Bool
  culturalHeritage : Bool
  disasterFacilityLand : Bool

def hasRequiredGeneralPlanContents (p : GeneralPlanContents) : Bool :=
  p.zone && p.constructionScale && p.infrastructureLand && p.publicServicesLand &&
  p.waterSources && p.waterSystems && p.basicFarmland && p.greenLand &&
  p.environmentalProtection && p.naturalHeritage && p.culturalHeritage && p.disasterFacilityLand

theorem missing_farmland_incomplete (p : GeneralPlanContents) (h : p.basicFarmland = false) :
    hasRequiredGeneralPlanContents p = false := by
  simp [hasRequiredGeneralPlanContents, h]

example : hasRequiredGeneralPlanContents
    ⟨true,true,true,true,true,true,true,true,true,true,true,true⟩ = true := rfl
example : hasRequiredGeneralPlanContents
    ⟨true,true,true,true,true,true,true,true,true,true,true,false⟩ = false := rfl

/- 原文
第二十一条　修建性详细规划应当包括以下内容：建设条件分析及综合技术论证；建筑、道路和绿地等的空间布局和景观规划设计，布置总平面图；根据交通影响分析，提出交通组织方案和设计；市政工程管线规划设计和管线综合；竖向规划设计；估算工程量、搬迁量和总造价，分析投资效益。
-/

/- 修建性详细规划内容。依条例明列事项检查详细规划文件的内容齐备性。 -/
structure DetailedPlanContents where
  conditions : Bool
  technicalAssessment : Bool
  layoutAndLandscape : Bool
  siteDrawing : Bool
  trafficBasedDesign : Bool
  utilityPlanAndCoordination : Bool
  verticalDesign : Bool
  workEstimate : Bool
  relocationEstimate : Bool
  costEstimate : Bool
  benefitAnalysis : Bool

def hasRequiredDetailedPlanContents (p : DetailedPlanContents) : Bool :=
  p.conditions && p.technicalAssessment && p.layoutAndLandscape && p.siteDrawing &&
  p.trafficBasedDesign && p.utilityPlanAndCoordination && p.verticalDesign &&
  p.workEstimate && p.relocationEstimate && p.costEstimate && p.benefitAnalysis

theorem missing_site_drawing_incomplete (p : DetailedPlanContents) (h : p.siteDrawing = false) :
    hasRequiredDetailedPlanContents p = false := by
  simp [hasRequiredDetailedPlanContents, h]

example : hasRequiredDetailedPlanContents
    ⟨true,true,true,true,true,true,true,true,true,true,true⟩ = true := rfl
example : hasRequiredDetailedPlanContents
    ⟨true,true,true,true,true,true,true,true,false,true,true⟩ = false := rfl

end LocalLaw.«海南省».«海口市».«海口市城乡规划条例»
