import Std

/- 《临沂商城国际化促进条例》
临沂市人民代表大会常务委员会 · 索引公布日 2026-09-23，施行日 2026-11-25
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
-/

namespace LocalLaw.«山东省».«临沂市».«临沂商城国际化促进条例»

/- 原文
第四十三条　市、县（区）人民政府及其有关部门应当按照鼓励创新的原则，对临沂商城国际化发展中的新技术、新产业、新业态、新模式等实行包容审慎监管，针对其性质、特点分类制定和实行相应的监管规则和标准，留足发展空间，同时确保质量和安全，不得简单化予以禁止或者不予监管。
-/

/- 国际化发展中新领域的分类监管程序。市、县（区）政府及其有关部门须按性质和特点分类制定并实行监管规则和标准，不得简单禁止或放任不管 -/
def classifiedOversightProcedureMet
    (coveredAuthorityAndSubject adoptedClassifiedRulesAndStandards
      appliedClassifiedRulesAndStandards simplyBans leavesUnregulated : Bool) : Bool :=
  !coveredAuthorityAndSubject ||
    (adoptedClassifiedRulesAndStandards && appliedClassifiedRulesAndStandards &&
      !simplyBans && !leavesUnregulated)

theorem prohibitionOrOmissionFailsReview
    (adopted applied bans unregulated : Bool)
    (h : bans = true ∨ unregulated = true) :
    classifiedOversightProcedureMet true adopted applied bans unregulated = false := by
  rcases h with h | h
  · simp [classifiedOversightProcedureMet, h]
  · simp [classifiedOversightProcedureMet, h]

example : classifiedOversightProcedureMet true true true false false = true := by decide
example : classifiedOversightProcedureMet true true false false false = false := by decide
example : classifiedOversightProcedureMet true true true true false = false := by decide

end LocalLaw.«山东省».«临沂市».«临沂商城国际化促进条例»
