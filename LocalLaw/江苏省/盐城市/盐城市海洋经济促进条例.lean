import Std

/- 《盐城市海洋经济促进条例》
盐城市人民代表大会常务委员会 · 索引公布日 2024-12-09，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市海洋经济促进条例»

/- 原文
第六条　建立海洋经济发展情况报告制度，市、沿海县（市、区）人民代表大会常务委员会每届任期内至少听取和审议一次同级人民政府关于海洋经济发展情况的报告。
-/

/- 每届任期内听取和审议海洋经济发展情况报告。按一届任期计数，只计同级政府报告且已听取和审议的次数。 -/
def marineReportDutyMet (heardAndReviewedSameLevelReports : Nat) : Prop :=
  1 ≤ heardAndReviewedSameLevelReports

theorem marineReportMinimum (count : Nat) :
    marineReportDutyMet count ↔ 0 < count := by
  rfl

example : marineReportDutyMet 1 := by unfold marineReportDutyMet; decide
example : ¬ marineReportDutyMet 0 := by unfold marineReportDutyMet; decide

/- 原文
第二十二条　市、县（市、区）人民政府应当坚持科技创新驱动，推动构建企业为主体、市场为导向、产学研深度融合的海洋产业协同创新体系。
-/

/- 海洋产业协同创新体系的建设方向。市和县级政府推动构建的体系应以企业为主体、以市场为导向，并深度融合产学研。 -/
def marineInnovationAligned
    (enterpriseLed marketOriented integratedResearch : Bool) : Bool :=
  enterpriseLed && marketOriented && integratedResearch

theorem marineInnovationDirections (enterprise market integration : Bool) :
    marineInnovationAligned enterprise market integration = true ↔
      enterprise = true ∧ market = true ∧ integration = true := by
  cases enterprise <;> cases market <;> cases integration <;> decide

example : marineInnovationAligned true true true = true := by decide
example : marineInnovationAligned true true false = false := by decide

end LocalLaw.«江苏省».«盐城市».«盐城市海洋经济促进条例»


/- 《盐城市海洋经济促进条例》
盐城市人民代表大会常务委员会 · 索引公布日 2024-12-09，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市海洋经济促进条例».Extra16

/- 原文
第十六条　加强海洋牧场、渔港经济区建设，发展种苗繁育、设施渔业和水产品精深加工，扶持远洋渔业发展，支持建设水产品电商交易和服务平台、水产品冷链物流体系，打造高端水产品集散交易中心。
-/

/- 水产品流通。核查方案是否符合本条列出的电商交易服务平台或冷链物流体系建设支持方向。 -/
def supportsSeafoodDistribution (seafoodProject commercePlatform coldChain : Bool) : Bool :=
  seafoodProject && (commercePlatform || coldChain)

theorem supportsSeafoodDistributionCriterion (seafoodProject commercePlatform coldChain : Bool) : supportsSeafoodDistribution seafoodProject commercePlatform coldChain = true ↔ seafoodProject = true ∧ (commercePlatform = true ∨ coldChain = true) := by
  simp [supportsSeafoodDistribution, Bool.and_eq_true, Bool.or_eq_true]

example : supportsSeafoodDistribution true false true = true := by decide
example : supportsSeafoodDistribution false true true = false := by decide

end LocalLaw.«江苏省».«盐城市».«盐城市海洋经济促进条例».Extra16
