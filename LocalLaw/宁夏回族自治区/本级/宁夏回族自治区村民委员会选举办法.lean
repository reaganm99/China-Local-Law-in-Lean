import Std

/- 《宁夏回族自治区村民委员会选举办法》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2019-03-26，施行日 2019-03-26
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区村民委员会选举办法»

/- 原文
第二十三条　村民委员会成员实行差额选举。村民委员会主任、副主任正式候选人名额应当分别比应选名额多一人；委员正式候选人名额应当比应选名额多一至二人。
-/

/- 差额选举正式候选人名额。主任、副主任分别多一人，委员多一至二人。 -/
def candidateCountsValid (director deputy members directorCandidates deputyCandidates memberCandidates : Nat) : Prop :=
  directorCandidates = director + 1 ∧ deputyCandidates = deputy + 1 ∧
  (memberCandidates = members + 1 ∨ memberCandidates = members + 2)

theorem twoExtraMembersAllowed (director deputy members : Nat) :
    candidateCountsValid director deputy members (director + 1) (deputy + 1) (members + 2) :=
  ⟨rfl, rfl, Or.inr rfl⟩

example : candidateCountsValid 1 1 3 2 2 5 := by unfold candidateCountsValid; decide
example : ¬ candidateCountsValid 1 1 3 2 2 6 := by unfold candidateCountsValid; decide

/- 原文
第三十条　收回选票等于或者少于发出选票数的，选举有效；收回选票数多于发出选票数的选举无效。
每一选票所选的人数，等于或者少于应选人数的有效，多于应选人数的无效。选票书写模糊无法辩认的部分或者不按规定填写的部分无效。选举工作人员对选票有争议的，应当提交村民选举委员会认定。
有效票、无效票，都应计算为参加投票的村民人数。
-/

/- 回收选票总数与发出总数。回收数超过发出数时，为计数超额导致的选举无效。 -/
def returnCountValid (issued returned : Nat) : Prop :=
  returned ≤ issued

def selectionCountValid (seats selected : Nat) : Prop :=
  selected ≤ seats

theorem overReturnFailsCountCheck (issued returned : Nat) (h : issued < returned) :
    ¬ returnCountValid issued returned :=
  Nat.not_le.mpr h

example : returnCountValid 85 85 ∧ selectionCountValid 3 3 := by
  unfold returnCountValid selectionCountValid
  decide
example : ¬ returnCountValid 85 86 ∧ selectionCountValid 3 2 := by
  unfold returnCountValid selectionCountValid
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区村民委员会选举办法»
