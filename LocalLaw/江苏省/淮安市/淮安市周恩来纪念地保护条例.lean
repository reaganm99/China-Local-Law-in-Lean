import Std

/- 《淮安市周恩来纪念地保护条例》
淮安市人民代表大会常务委员会 · 索引公布日 2025-10-13，施行日 2025-10-13
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市周恩来纪念地保护条例»

/- 原文
第七条　纪念地的保护区域分为保护范围、建设控制地带和风貌协调区。
市人民政府应当将纪念地保护范围、建设控制地带、风貌协调区作为城市总体规划的强制性内容。
-/

/- 城市总体规划的强制性内容。市人民政府应将纪念地保护范围、建设控制地带和风貌协调区作为城市总体规划的强制性内容。 -/
def includesMandatoryAreas (protectionArea constructionControlBelt landscapeCoordinationArea : Bool) : Bool :=
  protectionArea && constructionControlBelt && landscapeCoordinationArea

theorem mandatoryPlanRequiresCoordinationArea (protectionArea constructionControlBelt : Bool) :
    includesMandatoryAreas protectionArea constructionControlBelt false = false := by
  simp [includesMandatoryAreas]

example : includesMandatoryAreas true true true = true := by decide
example : includesMandatoryAreas true true false = false := by decide

/- 原文
第二十六条　佩戴、张贴、悬挂周恩来肖像或者开展纪念周恩来的活动应当庄重，利用周恩来形象开发文化创意产品应当合法、得体。
-/

/- 以周恩来形象开发文化创意产品。开发文化创意产品时，使用周恩来形象应当同时合法、得体。 -/
def culturalProductUseComplies (lawful appropriate : Bool) : Bool :=
  lawful && appropriate

theorem lawfulnessDoesNotSatisfyProductRuleWithoutDecorum (lawful : Bool) :
    culturalProductUseComplies lawful false = false := by
  simp [culturalProductUseComplies]

example : culturalProductUseComplies true true = true := by decide
example : culturalProductUseComplies true false = false := by decide

end LocalLaw.«江苏省».«淮安市».«淮安市周恩来纪念地保护条例»
