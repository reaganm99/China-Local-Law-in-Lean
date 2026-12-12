import Std

/- 《珠海市妇女权益保障条例》
珠海市人民代表大会常务委员会 · 索引公布日 2021-12-08，施行日 2021-12-08
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
-/

namespace LocalLaw.«广东省».«珠海市».«珠海市妇女权益保障条例»

/- 原文
第十条　  各级人民代表大会的代表中，应当有适当数量的妇女代表。市人民代表大会的代表候选人中妇女的比例应当占百分之三十以上。 
-/

/- 市人大代表候选人。妇女比例至少百分之三十，且候选人总数为正。 -/
def womenCandidateQuota (women total : Nat) : Prop :=
  0 < total ∧ 3 * total ≤ 10 * women

theorem womenQuotaAtBoundary (women total : Nat)
    (positive : 0 < total) (boundary : 3 * total = 10 * women) :
    womenCandidateQuota women total :=
  ⟨positive, Nat.le_of_eq boundary⟩

example : womenCandidateQuota 3 10 := by
  unfold womenCandidateQuota
  decide

example : ¬ womenCandidateQuota 2 10 := by
  unfold womenCandidateQuota
  decide

/- 原文
第二十三条　  公共场所的公共厕所以及公共设施新建、改建厕所的，应当增加女厕的建筑面积和厕位数量。女性厕位的数量应当不低于男性厕位数量的一点五倍。 
-/

/- 公共厕所及公共设施厕所的新建或改建。适用项目的女性厕位至少为男性厕位的一点五倍。 -/
def toiletQuota (coveredProject : Bool) (women men : Nat) : Prop :=
  coveredProject = true → 3 * men ≤ 2 * women

theorem toiletQuotaBelowThreshold (women men : Nat)
    (below : 2 * women < 3 * men) : ¬ toiletQuota true women men := by
  intro meetsQuota
  exact (Nat.not_le_of_gt below) (meetsQuota rfl)

example : toiletQuota true 6 4 := by
  unfold toiletQuota
  decide

example : ¬ toiletQuota true 5 4 := by
  unfold toiletQuota
  decide

end LocalLaw.«广东省».«珠海市».«珠海市妇女权益保障条例»
