import Std

/- 《呼和浩特市城市绿化条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2024-04-12，施行日 2024-04-12
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市城市绿化条例»

/- 原文
第四十四条　违反本条例第十六条规定，未经批准或者未按照批准的绿化工程设计方案进行施工的，责令停止施工，限期改正或者采取其他补救措施；竣工验收不合格或者绿化工程未在主体工程竣工后的第一个绿化季节内完成的，责令限期改正，处绿化工程造价百分之五以上百分之十以下的罚款。
-/

/- 验收及完工罚款。验收不合格或未在首个绿化季节完工时，罚款比例为工程造价的百分之五至百分之十 -/
def completionFine (passed finished : Bool) (cost fine : Nat) : Prop :=
  (passed = false ∨ finished = false) ∧ 5 * cost ≤ 100 * fine ∧ 100 * fine ≤ 10 * cost

theorem fineWhenAcceptancePassed (finished : Bool) (cost fine : Nat) :
    completionFine true finished cost fine ↔
      finished = false ∧ 5 * cost ≤ 100 * fine ∧ 100 * fine ≤ 10 * cost := by
  simp [completionFine]

example : completionFine true false 200 10 := by unfold completionFine; decide
example : ¬ completionFine false true 200 21 := by unfold completionFine; decide

/- 原文
第五十九条　本条例所称城市绿地包括：
（一）公园绿地，指城市中向公众开放，以游憩为主要功能，兼具生态、景观、文教和应急避险等功能，有一定游憩和服务设施的绿地，包括综合公园、社区公园、专类公园等；
（二）防护绿地，指用地独立，具有卫生、隔离、安全、生态防护功能，游人不宜进入的绿地。主要包括卫生隔离防护绿地、道路及铁路防护绿地、高压走廊防护绿地、公用设施防护绿地等；
（三）广场用地，指以游憩、纪念、集会和避险等功能为主的城市公共活动场地。绿化占地比例宜大于或等于百分之三十五；绿化占地比例大于或等于百分之六十五的广场用地计入公园绿地；
（四）附属绿地，指附属于各类城市建设用地（除“绿地与广场用地”）的绿化用地。包括居住用地、公共管理与公共服务用地、商业服务业设施用地、工业用地、物流仓储用地、道路与交通设施用地、公用设施用地等用地中的绿地。
本条例所称绿地率，指绿地面积占建设用地总面积的比例。
本条例所称城市绿线，指本市中心城区城镇开发边界内各类绿地范围的控制线。包括已建成绿地范围的控制线和规划预留绿地范围的控制线，以及中心城区城镇开发边界内的各类风景名胜和水源地等生态区域的控制线。
本条例所称城市绿化主管部门，是指市人民政府绿化行政主管部门、区人民政府绿化行政主管部门和市经济技术开发区管委会绿化行政主管部门。
-/

/- 广场用地分类。广场用地绿化占地比例达到百分之六十五时计入公园绿地 -/
def squareCountsAsPark (green total : Nat) : Prop :=
  0 < total ∧ 65 * total ≤ 100 * green

theorem belowParkThreshold (green total : Nat) (h : 100 * green < 65 * total) :
    ¬ squareCountsAsPark green total := by
  intro qualifies
  exact (Nat.not_lt_of_ge qualifies.2) h

example : squareCountsAsPark 13 20 := by unfold squareCountsAsPark; decide
example : ¬ squareCountsAsPark 12 20 := by unfold squareCountsAsPark; decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市城市绿化条例»


/- 《呼和浩特市城市绿化条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2024-04-12，施行日 2024-04-12
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市城市绿化条例».Extra10

/- 原文
第十条　编制城市绿地系统规划，按照均衡发展的原则确定绿化目标和布局，规定各类绿地的保护原则，按照规定的标准确定绿化用地面积，分层次合理布局，按照普遍绿化与重点绿化相结合的要求，形成完整的城市绿化体系。
-/

/- 绿地规划原则。绿地规划须均衡设目标布局，确立各类绿地保护原则，依标准定面积并分层布局，衔接普遍和重点绿化。 -/
def urbanGreenSpacePlanningPrinciples (balancedGoalsAndLayout protectionByGreenSpaceType areaMeetsPrescribedStandard layeredLayout combinesGeneralAndPriorityGreening completeUrbanSystem : Bool) : Bool :=
  balancedGoalsAndLayout && protectionByGreenSpaceType && areaMeetsPrescribedStandard && layeredLayout && combinesGeneralAndPriorityGreening && completeUrbanSystem

theorem urbanGreenSpacePlanningPrinciplesIff (balancedGoalsAndLayout protectionByGreenSpaceType areaMeetsPrescribedStandard layeredLayout combinesGeneralAndPriorityGreening completeUrbanSystem : Bool) :
    urbanGreenSpacePlanningPrinciples balancedGoalsAndLayout protectionByGreenSpaceType areaMeetsPrescribedStandard layeredLayout combinesGeneralAndPriorityGreening completeUrbanSystem = true ↔ balancedGoalsAndLayout = true ∧ protectionByGreenSpaceType = true ∧ areaMeetsPrescribedStandard = true ∧ layeredLayout = true ∧ combinesGeneralAndPriorityGreening = true ∧ completeUrbanSystem = true := by
  simp [urbanGreenSpacePlanningPrinciples, Bool.and_eq_true, and_assoc]

example : urbanGreenSpacePlanningPrinciples true true true true true true = true := by decide
example : urbanGreenSpacePlanningPrinciples false true true true true true = false := by decide
example : urbanGreenSpacePlanningPrinciples true false true true true true = false := by decide
example : urbanGreenSpacePlanningPrinciples true true false true true true = false := by decide
example : urbanGreenSpacePlanningPrinciples true true true false true true = false := by decide
example : urbanGreenSpacePlanningPrinciples true true true true false true = false := by decide
example : urbanGreenSpacePlanningPrinciples true true true true true false = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市城市绿化条例».Extra10
