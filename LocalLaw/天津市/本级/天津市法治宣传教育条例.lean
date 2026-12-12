import Std

/- 《天津市法治宣传教育条例》
天津市人民代表大会常务委员会 · 索引公布日 2023-07-27，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
-/

namespace LocalLaw.«天津市».«天津市法治宣传教育条例»

/- 原文
第九条　市和区法治宣传教育主管部门应当会同有关部门拟订本行政区域的法治宣传教育规划，按照有关规定报请批准后组织实施，并向社会公开。
拟订法治宣传教育规划应当深入开展调查研究，通过多种途径和方式广泛听取各方面的意见和建议，明确法治宣传教育的重点对象和主要内容，提升法治宣传教育规划的科学化、法治化、规范化水平。
法治宣传教育主管部门应当会同有关部门按照法治宣传教育规划制定年度法治宣传教育计划，并组织实施。
-/

/- 市和区法治宣传教育主管部门组织实施和公开规划的程序。本模型检验主管部门与有关部门共同拟订规划，开展调查研究并广泛听取意见和建议，经报请批准后组织实施并向社会公开的要求。 -/
def planningProcedureMet (jointDraft researched broadConsultation : Bool)
    (approvalStep implementationStep : Nat) (madePublic : Bool) : Bool :=
  jointDraft && researched && broadConsultation &&
    decide (approvalStep < implementationStep) && madePublic

theorem approvalMustPrecedeImplementation (approvalStep implementationStep : Nat)
    (h : implementationStep ≤ approvalStep) :
    planningProcedureMet true true true approvalStep implementationStep true = false := by
  simp [planningProcedureMet, Nat.not_lt.mpr h]

example : planningProcedureMet true true true 1 2 true = true := by decide
example : planningProcedureMet true true true 2 2 true = false := by decide
example : planningProcedureMet true true false 1 2 true = false := by decide

end LocalLaw.«天津市».«天津市法治宣传教育条例»
