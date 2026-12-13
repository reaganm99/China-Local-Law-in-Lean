import Std

/- 《包头市城乡规划条例》
包头市人民代表大会常务委员会 · 索引公布日 2024-06-06，施行日 2024-06-06
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市城乡规划条例»

/- 原文
第二十四条　修建性详细规划的内容应当包括：建设条件分析、空间布局、日照分析、景观规划设计、道路系统规划设计、绿地系统规划设计、工程管线规划设计和竖向规划设计等。
-/

/- 修建性详细规划的列举内容。逐项核查本条明确列举的八类内容。 -/
def includesDetailedPlanItems (conditions layout sunlight landscape road green lines vertical : Bool) :
    Bool :=
  conditions && layout && sunlight && landscape && road && green && lines && vertical

theorem sunlight_analysis_required (conditions layout landscape road green lines vertical : Bool) :
    includesDetailedPlanItems conditions layout false landscape road green lines vertical = false := by
  simp [includesDetailedPlanItems]

example : includesDetailedPlanItems true true true true true true true true = true := by decide
example : includesDetailedPlanItems true true false true true true true true = false := by decide

/- 原文
第五十条　规划要求配置绿地、幼儿园、停车场、公共交通站场、消防设施、环卫设施、物业管理用房、社区办公服务用房、健康水站、商业网点等配套设施的城镇住宅建设项目，配套设施应当与主体工程统一设计、同步建设、同时交付使用。
-/

/- 规划要求配置的住宅配套设施。规划要求配置的情况下，三项要求分别为统一设计、同步建设、同时交付。 -/
def satisfiesResidentialFacilityTiming (required unifiedDesign synchronousBuild simultaneousUse : Bool) :
    Bool :=
  !required || (unifiedDesign && synchronousBuild && simultaneousUse)

theorem required_facilities_need_synchronous_construction (unifiedDesign simultaneousUse : Bool) :
    satisfiesResidentialFacilityTiming true unifiedDesign false simultaneousUse = false := by
  simp [satisfiesResidentialFacilityTiming]

example : satisfiesResidentialFacilityTiming true true true true = true := by decide
example : satisfiesResidentialFacilityTiming true true false true = false := by decide
example : satisfiesResidentialFacilityTiming false false false false = true := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市城乡规划条例»


/- 《包头市城乡规划条例》
包头市人民代表大会常务委员会 · 索引公布日 2024-06-06，施行日 2024-06-06
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市城乡规划条例».Extra42

/- 原文
第四十二条　规划条件应当包括：出让地块的位置、界限、面积、使用性质、容积率、建筑密度、建筑高度、日照要求、绿地率、停车位指标、主要出入口方位、道路控制点标高、各类规划控制线、必须配置的基础设施、公共服务设施等内容。
-/

/- 全文。规划条件必须载明位置界限面积、用途强度、建筑日照、绿地停车、出入口标高、控制线及配套。 -/
def parcelPlanningConditions42 (parcelPositionBoundaryArea useAndIntensity heightAndSunlight greenAndParking accessAndRoadLevels controlLines requiredInfrastructureServices : Bool) : Bool := parcelPositionBoundaryArea && useAndIntensity && heightAndSunlight && greenAndParking && accessAndRoadLevels && controlLines && requiredInfrastructureServices
theorem parcelPlanningConditions42Positive : parcelPlanningConditions42 true true true true true true true = true := rfl
example : parcelPlanningConditions42 true true true true true true true = true := rfl
example : parcelPlanningConditions42 true true true true true false true = false := rfl

end LocalLaw.«内蒙古自治区».«包头市».«包头市城乡规划条例».Extra42
