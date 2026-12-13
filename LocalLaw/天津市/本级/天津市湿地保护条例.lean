import Std

/- 《天津市湿地保护条例》
天津市人民代表大会常务委员会 · 索引公布日 2023-11-29，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
-/

namespace LocalLaw.«天津市».«本级».«天津市湿地保护条例»

/- 原文
第四十四条　湿地的保护、修复和管理情况，依法纳入领导干部自然资源资产离任审计。
-/

/- 离任自然资源审计纳入湿地事项。保护修复和管理情况依法纳入领导干部离任审计 -/
def wetlandOfficerExitAudit (officialNaturalResourceExitAudit wetlandProtection wetlandRestoration wetlandManagement : Bool) : Bool :=
  officialNaturalResourceExitAudit && (wetlandProtection || wetlandRestoration || wetlandManagement)

theorem wetlandOfficerExitAuditBoundary :
    wetlandOfficerExitAudit true true true true = true ∧ wetlandOfficerExitAudit false true true true = false := by decide

example : wetlandOfficerExitAudit true true true true = true := by decide
example : wetlandOfficerExitAudit false true true true = false := by decide

end LocalLaw.«天津市».«本级».«天津市湿地保护条例»
