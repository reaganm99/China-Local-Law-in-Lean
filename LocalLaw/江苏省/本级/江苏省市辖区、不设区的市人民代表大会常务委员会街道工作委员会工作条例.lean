import Std

/- 《江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
江苏省人民代表大会常务委员会 · 索引公布日 2022-07-29，施行日 2022-07-29
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd897593ac4
-/

namespace LocalLaw.«江苏省».«本级».«江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例»

/- 原文
第六条　人大街道工委设主任，并可以设副主任一人至二人，设委员三人至七人。主任、副主任、委员由常务委员会主任会议提名，常务委员会任免。
人大街道工委组成人员中应当有一定比例的市辖区、不设区的市人民代表大会代表，其中主任应当为市辖区、不设区的市人民代表大会代表。
-/

/- 人数和主任代表身份。副主任可不设，设立时为一至二人，委员为三至七人，且主任是本级人大代表。 -/
def compositionConditions (deputies members : Nat) (chairIsRepresentative : Bool) : Prop :=
  deputies ≤ 2 ∧ 3 ≤ members ∧ members ≤ 7 ∧ chairIsRepresentative = true

theorem memberCountLowerBound {deputies members : Nat} {chairIsRepresentative : Bool}
    (h : compositionConditions deputies members chairIsRepresentative) : 3 ≤ members :=
  h.2.1

example : compositionConditions 0 3 true := by unfold compositionConditions; decide
example : ¬ compositionConditions 1 8 true := by unfold compositionConditions; decide

/- 原文
第九条　人大街道工委会议一般每两个月召开一次，也可以根据实际情况组织召开。会议由人大街道工委主任召集，主任因故不能召集会议时可以委托副主任或者委员召集。
-/

/- 受托召集。主任因故不能召集时，可以委托副主任或者委员召集。 -/
def canConveneByDelegation (chairUnavailable delegated eligibleRole : Bool) : Bool :=
  chairUnavailable && delegated && eligibleRole

theorem delegationRequiresChairUnavailable (delegated eligibleRole : Bool) :
    canConveneByDelegation false delegated eligibleRole = false := rfl

example : canConveneByDelegation true true true = true := rfl
example : canConveneByDelegation true true false = false := rfl

/- 原文
第十六条　常务委员会召开会议时，不是常务委员会组成人员的人大街道工委主任列席会议。
街道召开的重要会议，应当通知人大街道工委主任、副主任参加；人大街道工委主任、副主任可以对有关工作提出意见建议。
-/

/- 主任列席常委会会议。常委会召开会议时，主任若非常委会组成人员，则列席会议。 -/
def chairRequiredToAttend (committeeMeeting chairIsMember : Bool) : Bool :=
  committeeMeeting && !chairIsMember

theorem memberDoesNotTriggerAttendance (committeeMeeting : Bool) :
    chairRequiredToAttend committeeMeeting true = false := by
  cases committeeMeeting <;> rfl

example : chairRequiredToAttend true false = true := rfl
example : chairRequiredToAttend false false = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例»
