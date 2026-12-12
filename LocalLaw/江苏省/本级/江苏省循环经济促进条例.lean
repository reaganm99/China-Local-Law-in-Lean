import Std

/- 《江苏省循环经济促进条例》
江苏省人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2021-09-29
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
-/

namespace LocalLaw.«江苏省».«本级».«江苏省循环经济促进条例»

/- 原文
第五十四条　县级以上地方人民政府有关主管部门及其工作人员违反本条例规定，有下列行为之一的，由本级人民政府或者上一级人民政府有关主管部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分:
（一）发现违反本条例的行为或者接到对违法行为的举报后不予查处的；
（二）违法审批、核准项目的；
（三）其他不依法履行职责的行为。
-/

/- 本条例第五十四条列举情形。发现违法或接报后不查处、违法审批或核准项目、其他不依法履职，任一情形触发责令限期改正和依法处分。 -/
def article54RequiresCorrectionAndDiscipline
    (discoveredViolation receivedReport investigated unlawfulApproval otherFailure : Bool) : Bool :=
  ((discoveredViolation || receivedReport) && !investigated) || unlawfulApproval || otherFailure

theorem discoveredViolationLeftUninvestigated
    (receivedReport unlawfulApproval otherFailure : Bool) :
    article54RequiresCorrectionAndDiscipline true receivedReport false unlawfulApproval otherFailure = true := by
  rfl

example : article54RequiresCorrectionAndDiscipline false true false false false = true := by decide
example : article54RequiresCorrectionAndDiscipline true true true false false = false := by decide

/- 原文
第五十七条　违反本条例第十二条第二款规定，生产单位超过单位产品能耗限额标准用能，情节严重，经限期治理逾期不治理或者没有达到治理要求的，由县级以上地方人民政府有关部门提出意见，报经有批准权的人民政府批准，责令停业整顿或者关闭。
-/

/- 超过单位产品能耗限额的生产单位，部门已提出处置意见。严重超限且逾期未治理或未达到治理要求，经有批准权的政府批准，责令停业整顿或关闭。 -/
def article57RequiresSuspensionOrClosure
    (exceedsLimit serious missedDeadline missedRemediationTarget authorizedApproval : Bool) : Bool :=
  exceedsLimit && serious && (missedDeadline || missedRemediationTarget) && authorizedApproval

theorem article57ApprovalRequired (exceedsLimit serious missedDeadline missedRemediationTarget : Bool) :
    article57RequiresSuspensionOrClosure exceedsLimit serious missedDeadline missedRemediationTarget false = false := by
  simp [article57RequiresSuspensionOrClosure]

example : article57RequiresSuspensionOrClosure true true false true true = true := by decide
example : article57RequiresSuspensionOrClosure true true false false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省循环经济促进条例»
