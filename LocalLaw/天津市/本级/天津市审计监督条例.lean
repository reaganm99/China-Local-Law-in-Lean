import Std

/- 《天津市审计监督条例》
天津市人民代表大会常务委员会 · 索引公布日 2009-11-19
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
-/

namespace LocalLaw.«天津市».«本级».«天津市审计监督条例»

/- 原文
第七条　审计机关接受干部管理部门的委托，对国家机关和依法属于审计监督对象的其他单位的主要负责人任职期间应负经济责任的履行情况，进行经济责任审计。
-/

/- 审计委托和任期事项。受干部管理部门委托，审计监督对象主要负责人任内经济责任履行情况 -/
def economicResponsibilityAudit (auditAuthority entrustedByCadreManagement auditedUnit principalOfficer economicResponsibilityDuringTenure : Bool) : Bool :=
  auditAuthority && entrustedByCadreManagement && auditedUnit && principalOfficer && economicResponsibilityDuringTenure

theorem economicResponsibilityAuditBoundary :
    economicResponsibilityAudit true true true true true = true ∧ economicResponsibilityAudit true true true true false = false := by decide

example : economicResponsibilityAudit true true true true true = true := by decide
example : economicResponsibilityAudit true true true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市审计监督条例»
