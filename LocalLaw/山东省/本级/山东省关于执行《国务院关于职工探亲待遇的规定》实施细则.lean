import Std

/- 《山东省关于执行《国务院关于职工探亲待遇的规定》实施细则》
山东省人民代表大会常务委员会 · 索引公布日 1981-06-03
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f48ae434a7
-/

namespace LocalLaw.«山东省».«本级».«山东省关于执行《国务院关于职工探亲待遇的规定》实施细则»

/- 原文
第四条　学徒工、熟练工、见习生，在学习、见习期间不享受探亲假待遇。学习、见习在上半年期满的，下半年可以享受探亲假；下半年期满的，从下一年度开始享受探亲假。\
-/

/- 学徒工、熟练工和见习生的探亲假起算。学习、见习期间不享受探亲假；上半年期满者下半年可享受，下半年期满者下一年度起可享受。 -/
inductive TrainingCompletion where
  | ongoing
  | firstHalf
  | secondHalf

def eligibleInCompletionYearSecondHalf : TrainingCompletion → Bool
  | .ongoing => false
  | .firstHalf => true
  | .secondHalf => false

theorem secondHalfEligibilityDependsOnCompletion :
    eligibleInCompletionYearSecondHalf .firstHalf = true ∧
      eligibleInCompletionYearSecondHalf .secondHalf = false := by decide

example : eligibleInCompletionYearSecondHalf .ongoing = false := by decide
example : eligibleInCompletionYearSecondHalf .firstHalf = true := by decide

/- 原文
第十三条　职工在探亲往返旅途中，遇到意外交通事故，例如坍方、洪水冲毁道路等，造成交通停顿，以致不能按期返回工作岗位的，在持有当地交通机关证明，向所在单位行政领导提出申请并经批准后，其超过日期可作为探亲的路程假处理。\
-/

/- 探亲往返途中意外造成逾期的路程假处理。意外交通事故导致交通停顿及逾期返工，持当地交通机关证明，向单位行政领导申请并获批准，可将超出日期按路程假处理。 -/
def mayTreatOverrunAsTravelLeave
    (accidentStopsTrafficCausingLateReturn hasLocalTrafficCertificate
      appliedToUnitLeadership approved : Bool) : Bool :=
  accidentStopsTrafficCausingLateReturn && hasLocalTrafficCertificate &&
    appliedToUnitLeadership && approved

theorem travelLeaveRequiresApproval (accident certificate application : Bool) :
    mayTreatOverrunAsTravelLeave accident certificate application false = false := by
  simp [mayTreatOverrunAsTravelLeave]

example : mayTreatOverrunAsTravelLeave true true true true = true := by decide
example : mayTreatOverrunAsTravelLeave true false true true = false := by decide

/- 原文
第十四条　职工在一年内因请事假与亲属团聚累计超过探亲规定天数的，可以报销一次往返路费，不再享受当年探亲假待遇。旷工在家与亲属团聚累计超过探亲规定天数的，取消其当年享受探亲假的待遇。\
-/

/- 因事假或旷工与亲属团聚超过规定天数。事假团聚累计严格超过规定天数时，可报销一次往返路费并停止当年探亲假待遇；旷工在家团聚累计严格超过规定天数时，取消当年探亲假待遇。 -/
def article14Consequences (personalLeaveReunionDays absenceAtHomeReunionDays prescribedDays : Nat) :
    Bool × Bool :=
  let personalLeaveExceeded := decide (prescribedDays < personalLeaveReunionDays)
  let absenceExceeded := decide (prescribedDays < absenceAtHomeReunionDays)
  (personalLeaveExceeded, personalLeaveExceeded || absenceExceeded)

theorem equalDaysDoNotTriggerArticle14 (prescribedDays : Nat) :
    article14Consequences prescribedDays prescribedDays prescribedDays = (false, false) := by
  simp [article14Consequences]

example : article14Consequences 31 0 30 = (true, true) := by decide
example : article14Consequences 0 31 30 = (false, true) := by decide
example : article14Consequences 30 30 30 = (false, false) := by decide

end LocalLaw.«山东省».«本级».«山东省关于执行《国务院关于职工探亲待遇的规定》实施细则»
