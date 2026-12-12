import Std

/- 《徐州市矛盾纠纷预防化解条例》
徐州市人民代表大会常务委员会 · 索引公布日 2023-10-10，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市矛盾纠纷预防化解条例»

/- 原文
第二十六条　当事人经人民调解、行政调解、商事调解等依法设立的调解组织调解，自愿依法达成的民事调解协议，可以向人民法院申请司法确认。经人民法院司法确认后，一方当事人不履行或者不完全履行的，对方当事人可以向人民法院申请执行。
未达成调解协议的，经当事人同意，调解组织可以在调解笔录上记载当事人没有争议的事实，由当事人签字或者盖章确认。
-/

/- 第一款的申请执行。经法院司法确认的民事调解协议，一方不履行或仅部分履行时，对方可以申请执行。 -/
inductive SettlementPerformance where
  | none | incomplete | full

def mayApplyForExecution (judiciallyConfirmed : Bool) (performance : SettlementPerformance) : Bool :=
  judiciallyConfirmed && (match performance with
    | .none | .incomplete => true
    | .full => false)

theorem confirmedAgreementExecution (confirmed : Bool) (performance : SettlementPerformance) :
    mayApplyForExecution confirmed performance = true ↔
      confirmed = true ∧ (performance = .none ∨ performance = .incomplete) := by
  cases confirmed <;> cases performance <;> simp [mayApplyForExecution]

example : mayApplyForExecution true .incomplete = true := rfl
example : mayApplyForExecution false .none = false := rfl
example : mayApplyForExecution true .full = false := rfl

/- 原文
第二十七条　公证机构对于具有给付内容并载明债务人愿意接受强制执行承诺的和解协议、调解协议，经当事人申请可以依法办理具有强制执行效力的债权文书公证。
-/

/- 和解协议及调解协议的债权文书公证。具有给付内容、载明债务人接受强制执行承诺并经当事人申请的和解协议或调解协议，可以依法办理具有强制执行效力的债权文书公证。 -/
def eligibleForEnforceableNotarization
    (hasPaymentOrPerformance recordsDebtorCommitment partiesApplied : Bool) : Bool :=
  hasPaymentOrPerformance && (recordsDebtorCommitment && partiesApplied)

theorem enforceableNotarizationConditions
    (hasPaymentOrPerformance recordsDebtorCommitment partiesApplied : Bool) :
    eligibleForEnforceableNotarization hasPaymentOrPerformance recordsDebtorCommitment partiesApplied = true ↔
      hasPaymentOrPerformance = true ∧ recordsDebtorCommitment = true ∧ partiesApplied = true := by
  simp [eligibleForEnforceableNotarization, Bool.and_eq_true]

example : eligibleForEnforceableNotarization true true true = true := rfl
example : eligibleForEnforceableNotarization true false true = false := rfl

end LocalLaw.«江苏省».«徐州市».«徐州市矛盾纠纷预防化解条例»
