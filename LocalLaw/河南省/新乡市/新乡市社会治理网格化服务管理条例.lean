import Std

/- 《新乡市社会治理网格化服务管理条例》
新乡市人民代表大会常务委员会 · 索引公布日 2025-10-20，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b5cbb0b6413
-/

namespace LocalLaw.«河南省».«新乡市».«新乡市社会治理网格化服务管理条例»

/- 原文
第四条　网格化服务管理坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则。
-/

/- 网格化服务管理。七项原则须同时体现。 -/
def gridPrinciples (partyLeadership governmentResponsibility democraticConsultation
    socialCoordination publicParticipation ruleOfLaw technologySupport : Bool) : Bool :=
  partyLeadership && governmentResponsibility && democraticConsultation &&
    socialCoordination && publicParticipation && ruleOfLaw && technologySupport

theorem missingPublicParticipation (a b c d e f : Bool) :
    gridPrinciples a b c d false e f = false := by
  simp [gridPrinciples]

example : gridPrinciples true true true true true true true = true := by decide
example : gridPrinciples true true false true true true true = false := by decide

end LocalLaw.«河南省».«新乡市».«新乡市社会治理网格化服务管理条例»
