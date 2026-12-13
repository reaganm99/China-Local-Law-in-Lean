import Std

/- 《蚌埠市城市管理执法条例》
蚌埠市人民代表大会常务委员会 · 索引公布日 2017-12-25，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016
-/

namespace LocalLaw.«安徽省».«蚌埠市».«蚌埠市城市管理执法条例»

/- 原文
第六条　市、县区城市管理行政执法部门集中行使住房城乡建设领域法律、法规规定的全部行政处罚权以及相应的行政强制权，有关行政管理部门划转的行政处罚权以及相应的行政强制权。
城市管理行政执法部门集中行使的行政处罚权以及相应的行政强制权，原有关行政管理部门不再行使；但相应事项的行政管理职责未一并划转的，原有关行政管理部门应当继续履行。
-/

/- 集中执法与原部门管理职责。采用第二款，集中行使处罚及相应强制权后，原部门停止行使这些权力，管理职责未划转的仍须继续履行。 -/
def originalDepartmentMustContinueManagement
    (enforcementCentralized managementTransferred : Bool) : Bool :=
  enforcementCentralized && !managementTransferred

theorem concentrationPreservesUntransferredManagement
    (enforcementCentralized : Bool) :
    originalDepartmentMustContinueManagement enforcementCentralized false =
      enforcementCentralized := by
  cases enforcementCentralized <;> rfl

example : originalDepartmentMustContinueManagement true false = true := by decide
example : originalDepartmentMustContinueManagement true true = false := by decide

/- 原文
第十四条　调查终结，应当根据不同情况，分别作出如下决定:
（一）确有应受行政处罚的违法行为的，根据情节轻重以及具体情况，作出行政处罚决定；
（二）违法行为轻微，依法可以不予行政处罚的，不予行政处罚；
（三）违法事实不能成立的，不得给予行政处罚；
（四）违法行为已构成犯罪的，移送司法机关。
-/

/- 调查终结决定。按条文四种调查结论选择相应的处理决定。 -/
inductive InvestigationFinding where
  | punishableViolation
  | minorViolationEligibleForNoPenalty
  | factsNotEstablished
  | crime
  deriving DecidableEq

inductive InvestigationDecision where
  | imposePenalty
  | withholdPenalty
  | noPenaltyPermitted
  | transferToJudiciary
  deriving DecidableEq

def decideAfterInvestigation : InvestigationFinding → InvestigationDecision
  | .punishableViolation => .imposePenalty
  | .minorViolationEligibleForNoPenalty => .withholdPenalty
  | .factsNotEstablished => .noPenaltyPermitted
  | .crime => .transferToJudiciary

theorem nonPenaltyOutcomes (finding : InvestigationFinding)
    (h : finding = .minorViolationEligibleForNoPenalty ∨ finding = .factsNotEstablished) :
    decideAfterInvestigation finding ≠ .imposePenalty := by
  rcases h with h | h <;> subst finding <;> decide

example : decideAfterInvestigation .crime = .transferToJudiciary := by decide
example : decideAfterInvestigation .factsNotEstablished ≠ .imposePenalty := by decide

end LocalLaw.«安徽省».«蚌埠市».«蚌埠市城市管理执法条例»
