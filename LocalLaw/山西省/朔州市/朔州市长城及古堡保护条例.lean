import Std

/- 《朔州市长城及古堡保护条例》
朔州市人民代表大会常务委员会 · 索引公布日 2024-04-02，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市长城及古堡保护条例»

/- 原文
第十八条　对长城及古堡利用的，应当以保护为前提，遵循依法利用、合理适度、公益优先、可持续的原则，发挥长城及古堡在爱国主义教育、国防教育、传承和弘扬中华优秀传统文化中的作用。
-/

/- 长城及古堡利用的保护前提和四项原则。利用须以保护为前提，并遵循依法利用、合理适度、公益优先和可持续原则 -/
def heritageUseMeetsPrinciples (protectionSafeguarded lawful appropriate
    publicInterestPriority sustainable : Bool) : Bool :=
  protectionSafeguarded && lawful && appropriate && publicInterestPriority && sustainable

theorem useRequiresPublicInterestPriority (protectionSafeguarded lawful appropriate
    publicInterestPriority sustainable : Bool)
    (compliant : heritageUseMeetsPrinciples protectionSafeguarded lawful appropriate
      publicInterestPriority sustainable = true) : publicInterestPriority = true := by
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp compliant).1).2

example : heritageUseMeetsPrinciples true true true true true = true := by decide
example : heritageUseMeetsPrinciples true true true false true = false := by decide
example : heritageUseMeetsPrinciples false true true true true = false := by decide

end LocalLaw.«山西省».«朔州市».«朔州市长城及古堡保护条例»
