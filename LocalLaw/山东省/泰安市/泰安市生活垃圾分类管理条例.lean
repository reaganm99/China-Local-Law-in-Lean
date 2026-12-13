import Std

/- 《泰安市生活垃圾分类管理条例》
泰安市人民代表大会常务委员会 · 索引公布日 2026-07-27，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
-/

namespace LocalLaw.«山东省».«泰安市».«泰安市生活垃圾分类管理条例»

/- 原文
第三条　生活垃圾分类管理工作遵循政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则。
-/

/- 生活垃圾分类管理原则。核对分类管理工作是否遵循五项原则。 -/
def followsClassificationPrinciples (government publicParticipation urbanRural localFit simple : Bool) : Bool :=
  government && publicParticipation && urbanRural && localFit && simple

theorem missingPublicParticipation (government urbanRural localFit simple : Bool) :
    followsClassificationPrinciples government false urbanRural localFit simple = false := by
  cases government <;> rfl

example : followsClassificationPrinciples true true true true true = true := rfl
example : followsClassificationPrinciples true true true false true = false := rfl

end LocalLaw.«山东省».«泰安市».«泰安市生活垃圾分类管理条例»
