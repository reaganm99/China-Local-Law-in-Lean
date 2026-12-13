import Std

/- 《天津市人民代表大会议事规则》
天津市人民代表大会 · 索引公布日 2022-02-14，施行日 2022-02-14
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
-/

namespace LocalLaw.«天津市».«天津市人民代表大会议事规则»

/- 原文
第十四条　主席团主持市人民代表大会会议。主席团人数最多不超过市人民代表大会代表总数的十分之一。主席团的决定，由主席团全体成员的过半数通过。
-/

/- 主席团规模与决定的票数门槛。主席团人数至多为代表总数的十分之一，决定须经主席团全体成员过半数通过 -/
def presidiumRule (delegates members yesVotes : Nat) : Prop :=
  10 * members ≤ delegates ∧ 2 * yesVotes > members

theorem halfVotesInsufficient {delegates members yesVotes : Nat}
    (half : 2 * yesVotes = members) :
    ¬ presidiumRule delegates members yesVotes := by
  intro compliance
  exact (Nat.ne_of_gt compliance.2) half

example : presidiumRule 100 10 6 := by unfold presidiumRule; decide
example : ¬ presidiumRule 100 11 11 := by unfold presidiumRule; decide

end LocalLaw.«天津市».«天津市人民代表大会议事规则»


/- 《天津市人民代表大会议事规则》
天津市人民代表大会 · 索引公布日 2022-02-14，施行日 2022-02-14
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
-/

namespace LocalLaw.«天津市».«本级».«天津市人民代表大会议事规则».Extra73

/- 原文
第七十三条　市人民代表大会通过的地方性法规，以市人民代表大会公告予以公布。
-/

/- 市人大地方性法规的公布方式。市人大通过的地方性法规由大会公告公布 -/
def peopleCongressPromulgationForm (localRegulation adoptedByMunicipalPeopleCongress congressAnnouncement : Bool) : Bool :=
  localRegulation && adoptedByMunicipalPeopleCongress && congressAnnouncement

theorem peopleCongressPromulgationFormBoundary :
    peopleCongressPromulgationForm true true true = true ∧ peopleCongressPromulgationForm true true false = false := by decide

example : peopleCongressPromulgationForm true true true = true := by decide
example : peopleCongressPromulgationForm true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市人民代表大会议事规则».Extra73
