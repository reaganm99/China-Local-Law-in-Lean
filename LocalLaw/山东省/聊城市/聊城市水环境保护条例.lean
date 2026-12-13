import Std

/- 《聊城市水环境保护条例》
聊城市人民代表大会常务委员会 · 索引公布日 2026-07-27，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
-/

namespace LocalLaw.«山东省».«聊城市».«聊城市水环境保护条例»

/- 原文
第三条　水生态环境保护坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，防治水污染，保护水资源，保障水安全，修复水生态，全面提升水生态环境质量。
-/

/- 水生态环境保护原则。水生态环境保护依照条文列举的六项原则开展。 -/
def meetsWaterProtectionPrinciples
    (prevention systemicGovernance ecologicalPriority greenDevelopment publicParticipation
      damageAccountability : Bool) : Bool :=
  prevention && systemicGovernance && ecologicalPriority && greenDevelopment &&
    publicParticipation && damageAccountability

theorem damageAccountabilityRequired :
    meetsWaterProtectionPrinciples true true true true true false = false := rfl

example : meetsWaterProtectionPrinciples true true true true true true = true := rfl
example : meetsWaterProtectionPrinciples false true true true true true = false := rfl

end LocalLaw.«山东省».«聊城市».«聊城市水环境保护条例»
