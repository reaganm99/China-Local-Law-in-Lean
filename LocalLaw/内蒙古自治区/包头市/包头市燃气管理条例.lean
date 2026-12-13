import Std

/- 《包头市燃气管理条例》
包头市人民代表大会常务委员会 · 索引公布日 2025-12-09，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市燃气管理条例»

/- 原文
第二十五条　管道燃气用户需要改动、拆除固定燃气设施的，应当按照国家技术规范，经燃气企业同意后，由具有燃气施工资质的企业组织施工，所需费用由用户承担。
-/

/- 固定燃气设施改动拆除的同意和费用。管道燃气用户提出改动或拆除固定设施的需求时，有义务取得燃气企业的事前同意。 -/
def supplierConsentDuty (pipelineUser fixedFacility changing removing : Bool) : Bool :=
  pipelineUser && fixedFacility && (changing || removing)

theorem supplierConsentDuty_iff (a b c d : Bool) :
    supplierConsentDuty a b c d = true ↔
      a = true ∧ b = true ∧ (c = true ∨ d = true) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

example : supplierConsentDuty true true false true = true := by decide
example : supplierConsentDuty true false true false = false := by decide

/- 原文
第二十九条　燃气用户有权就燃气经营的收费和服务向燃气经营单位查询，认为不符合收费或者服务标准的，可以向有关行政主管部门投诉，有关部门应当及时处理。
-/

/- 燃气收费和服务投诉。燃气用户认为收费或服务不符合标准，可向有关行政主管部门投诉。 -/
def administrativeComplaintAllowed (gasUser disputesCharge disputesService : Bool) : Bool :=
  gasUser && (disputesCharge || disputesService)

theorem administrativeComplaintAllowed_iff (a b c : Bool) :
    administrativeComplaintAllowed a b c = true ↔
      a = true ∧ (b = true ∨ c = true) := by
  cases a <;> cases b <;> cases c <;> decide

example : administrativeComplaintAllowed true false true = true := by decide
example : administrativeComplaintAllowed true false false = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市燃气管理条例»
