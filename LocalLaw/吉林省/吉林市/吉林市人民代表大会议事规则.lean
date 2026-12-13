import Std

/- 《吉林市人民代表大会议事规则》
吉林市人民代表大会 · 索引公布日 2019-04-10，施行日 2019-04-10
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市人民代表大会议事规则»

/- 原文
第十条　市人民代表大会举行会议时，市人民代表大会代表应当出席，因病或者其他特殊原因不能出席的，必须向代表团召集人请假，并由代表团书面报告大会秘书处。
未经批准两次不出席会议的，其代表资格终止。
-/

/- 未经批准缺席会议。市人大代表未经批准两次不出席会议，其代表资格终止。 -/
def mandateEndsForUnapprovedAbsence (unapprovedAbsences : Nat) : Bool :=
  decide (2 ≤ unapprovedAbsences)

theorem mandateEndsAtTwoUnapprovedAbsences (unapprovedAbsences : Nat)
    (threshold : 2 ≤ unapprovedAbsences) :
    mandateEndsForUnapprovedAbsence unapprovedAbsences = true := by
  simp [mandateEndsForUnapprovedAbsence, threshold]

example : mandateEndsForUnapprovedAbsence 2 = true := by decide
example : mandateEndsForUnapprovedAbsence 1 = false := by decide

/- 原文
第三十二条　主席团、各政党组织、人民团体或者代表联合提名的全部候选人名单，应提交代表团酝酿协商，如果提名的候选人人数超过选举办法规定的差额数，由主席团提交代表酝酿、讨论后，进行预选，根据在预选中得票多少的顺序，按照选举办法规定的差额数，主席团确定正式候选人名单。
-/

/- 超过差额数的候选人预选。提名人数超过选举办法规定的差额数时，由主席团提交代表酝酿讨论后进行预选。 -/
def candidatePreselectionRequired (nominationCount prescribedCount : Nat) : Bool :=
  decide (prescribedCount < nominationCount)

theorem candidatePreselectionRequiresStrictExcess (nominationCount prescribedCount : Nat)
    (withinCount : nominationCount ≤ prescribedCount) :
    candidatePreselectionRequired nominationCount prescribedCount = false := by
  simp [candidatePreselectionRequired, Nat.not_lt.mpr withinCount]

example : candidatePreselectionRequired 6 5 = true := by decide
example : candidatePreselectionRequired 5 5 = false := by decide

end LocalLaw.«吉林省».«吉林市».«吉林市人民代表大会议事规则»
