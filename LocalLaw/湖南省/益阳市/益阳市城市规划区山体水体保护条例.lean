import Std

/- 《益阳市城市规划区山体水体保护条例》
益阳市人民代表大会常务委员会 · 索引公布日 2016-12-23，施行日 2017-07-01
https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f
-/

namespace LocalLaw.«湖南省».«益阳市».«益阳市城市规划区山体水体保护条例»

/- 原文
第三条　山体水体保护坚持政府主导、科学规划、保护优先、综合治理、公众参与、损害担责的原则。
-/

/- 保护原则。保护方案以六项原则为依据。 -/
def mountainWaterPrinciples (governmentLed scienceBasedPlanning protectionFirst integratedManagement publicParticipation damageAccountability : Bool) : Bool :=
  governmentLed && scienceBasedPlanning && protectionFirst && integratedManagement && publicParticipation && damageAccountability

theorem mountainWaterPrinciplesRequiresPublicParticipation (governmentLed scienceBasedPlanning protectionFirst integratedManagement publicParticipation damageAccountability : Bool)
    (h : mountainWaterPrinciples governmentLed scienceBasedPlanning protectionFirst integratedManagement publicParticipation damageAccountability = true) : publicParticipation = true := by
  cases publicParticipation <;> simp_all [mountainWaterPrinciples]

example : mountainWaterPrinciples true true true true true true = true := by decide
example : mountainWaterPrinciples true true true true false true = false := by decide

end LocalLaw.«湖南省».«益阳市».«益阳市城市规划区山体水体保护条例»
