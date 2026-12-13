import Std

/- 《鞍山高新技术产业开发区管理条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2002-11-29，施行日 2002-12-16
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山高新技术产业开发区管理条例»

/- 原文
第十三条　高新区管委会和市政府有关行政管理部门应当简化行政审批手续，有关行政审批条件、标准、时限和程序应当公开。
-/

/- 行政审批事项公开。管委会及市政府有关行政管理部门应当公开审批条件、标准、时限和程序。 -/
def approvalDisclosureComplete (conditions standards deadlines procedures : Bool) : Bool :=
  conditions && standards && deadlines && procedures

theorem missingProcedurePreventsFullDisclosure (conditions standards deadlines : Bool) :
    approvalDisclosureComplete conditions standards deadlines false = false := by
  simp [approvalDisclosureComplete]

example : approvalDisclosureComplete true true true true = true := by decide
example : approvalDisclosureComplete true true true false = false := by decide

end LocalLaw.«辽宁省».«鞍山市».«鞍山高新技术产业开发区管理条例»
