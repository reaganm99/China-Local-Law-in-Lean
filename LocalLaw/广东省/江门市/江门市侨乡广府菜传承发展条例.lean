import Std

/- 《江门市侨乡广府菜传承发展条例》
江门市人民代表大会常务委员会 · 索引公布日 2023-04-11，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f9005ab601eb
-/

namespace LocalLaw.«广东省».«江门市».«江门市侨乡广府菜传承发展条例»

/- 原文
第三条　侨乡广府菜传承发展坚持政府引导、市场主导、公众参与、融合发展的原则。
-/

/- 传承发展原则。坚持政府引导、市场主导、公众参与、融合发展。 -/
def cuisineDevelopmentPrinciplesRule (governmentGuidance marketLeadership publicParticipation integratedDevelopment : Bool) : Bool :=
  governmentGuidance && marketLeadership && publicParticipation && integratedDevelopment

theorem cuisineDevelopmentPrinciples : cuisineDevelopmentPrinciplesRule true true true true = true := by decide

example : cuisineDevelopmentPrinciplesRule true true true true = true := by decide
example : cuisineDevelopmentPrinciplesRule true true true false = false := by decide

end LocalLaw.«广东省».«江门市».«江门市侨乡广府菜传承发展条例»
