import Std

/- 《江苏省企业民主管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2020-07-31，施行日 2020-07-31
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
-/

namespace LocalLaw.«江苏省».«本级».«江苏省企业民主管理条例»

/- 原文
第十一条　职工代表大会每届任期与企业工会相同，为三年或者五年。
经上一级工会同意，职工代表大会可以提前或者延期换届，但提前或者延期换届时间不得超过半年。
-/

/- 职工代表大会的任期和提前、延期换届。任期须与企业工会相同且为三年或者五年。提前或延期换届须经上一级工会同意，幅度最多六个月。 -/
def validCongressTerm (congressYears unionYears : Nat) : Bool :=
  decide (congressYears = unionYears ∧ (congressYears = 3 ∨ congressYears = 5))

def permitsElectionAdjustment (unionApproval : Bool) (months : Nat) : Bool :=
  unionApproval && decide (months ≤ 6)

theorem approved_election_adjustment_within_limit {months : Nat}
    (withinLimit : months ≤ 6) :
    permitsElectionAdjustment true months = true := by
  simp [permitsElectionAdjustment, withinLimit]

example : validCongressTerm 5 5 = true := by decide
example : validCongressTerm 3 5 = false := by decide
example : permitsElectionAdjustment true 6 = true := by decide
example : permitsElectionAdjustment true 7 = false := by decide
example : permitsElectionAdjustment false 3 = false := by decide

/- 原文
第十二条　职工代表大会每年至少召开一次，会议议题由企业工会听取职工意见后与企业经营者协商确定。
经三分之一以上职工代表大会代表或者企业工会、企业经营者提议，可以临时召集职工代表大会。
-/

/- 职工代表大会最低召开频次和临时召集的提议条件。每年召开至少一次。临时召集可由至少三分之一的代表提议，或者由企业工会或企业经营者提议。代表人数按有效人数输入。 -/
def meetsAnnualCongressFrequency (annualMeetings : Nat) : Bool :=
  decide (1 ≤ annualMeetings)

def permitsExtraCongress (delegates proposing : Nat) (unionProposal operatorProposal : Bool) :
    Bool :=
  decide (0 < delegates ∧ delegates ≤ 3 * proposing) || unionProposal || operatorProposal

theorem representative_third_suffices {delegates proposing : Nat}
    (positive : 0 < delegates) (threshold : delegates ≤ 3 * proposing) :
    permitsExtraCongress delegates proposing false false = true := by
  simp [permitsExtraCongress, positive, threshold]

example : permitsExtraCongress 12 4 false false = true := by decide
example : permitsExtraCongress 13 4 false false = false := by decide
example : permitsExtraCongress 13 0 true false = true := by decide
example : meetsAnnualCongressFrequency 0 = false := by decide
example : meetsAnnualCongressFrequency 1 = true := by decide

end LocalLaw.«江苏省».«本级».«江苏省企业民主管理条例»
