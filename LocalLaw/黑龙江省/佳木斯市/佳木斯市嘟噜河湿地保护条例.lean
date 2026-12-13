import Std

/- 《佳木斯市嘟噜河湿地保护条例》
佳木斯市人民代表大会常务委员会 · 索引公布日 2023-11-03，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf098b6407284
-/

namespace LocalLaw.«黑龙江省».«佳木斯市».«佳木斯市嘟噜河湿地保护条例»

/- 原文
第十条　开展符合湿地保护要求的生态旅游、生态教育、自然体验等活动，应当符合湿地保护规划，不得改变湿地生态系统基本功能，不得超出资源的再生能力或者给野生动植物物种造成永久性损害，不得破坏野生动物的栖息环境。
湿地主管部门应当采取措施保护和营造鸟类繁殖、栖息环境。
-/

/- 第一款中生态旅游、生态教育、自然体验等活动的规划要求。属于本款所列范围且符合湿地保护要求的活动，应当符合湿地保护规划。 -/
def satisfiesArticle10PlanningRule
    (coveredActivity meetsProtectionRequirements conformsToPlan : Bool) : Bool :=
  !(coveredActivity && meetsProtectionRequirements) || conformsToPlan

theorem requiresPlanConformity
    (coveredActivity meetsProtectionRequirements conformsToPlan : Bool)
    (hCovered : coveredActivity = true)
    (hProtection : meetsProtectionRequirements = true) :
    satisfiesArticle10PlanningRule coveredActivity meetsProtectionRequirements conformsToPlan =
      conformsToPlan := by
  simp [satisfiesArticle10PlanningRule, hCovered, hProtection]

example : satisfiesArticle10PlanningRule true true true = true := by decide
example : satisfiesArticle10PlanningRule true true false = false := by decide
example : satisfiesArticle10PlanningRule false true false = true := by decide

end LocalLaw.«黑龙江省».«佳木斯市».«佳木斯市嘟噜河湿地保护条例»
