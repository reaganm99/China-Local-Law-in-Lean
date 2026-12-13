import Std

/- 《哈尔滨市农村环境卫生条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2023-06-29，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894950beeb2296
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市农村环境卫生条例»

/- 原文
第三条　农村环境卫生工作坚持党委领导、政府主导、部门联动、村民自主、社会参与的方针，遵循分类指导、因地制宜、示范引领、建管并重的原则。
-/

/- 农村环境卫生工作原则。遵循分类指导、因地制宜、示范引领、建管并重 -/
def ruralSanitationPrinciples (classifiedGuidance localAdaptation demonstration
    constructionAndManagement : Bool) : Bool :=
  classifiedGuidance && localAdaptation && demonstration && constructionAndManagement

theorem ruralSanitation_requiresLocalAdaptation (guidance demonstration balanced : Bool) :
    ruralSanitationPrinciples guidance false demonstration balanced = false := by
  simp [ruralSanitationPrinciples]

example : ruralSanitationPrinciples true true true true = true := by decide
example : ruralSanitationPrinciples true true false true = false := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市农村环境卫生条例»
