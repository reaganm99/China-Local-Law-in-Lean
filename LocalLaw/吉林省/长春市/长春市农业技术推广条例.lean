import Std

/- 《长春市农业技术推广条例》
长春市人民代表大会常务委员会 · 索引公布日 1995-02-10
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
-/

namespace LocalLaw.«吉林省».«长春市».«长春市农业技术推广条例»

/- 原文
第三十四条　当事人对行政处罚不服的，可在接到处罚通知书之日起十五日内向作出处罚决定的上一级机关申请复议；对复议决定不服的，可在接到复议决定书之日起十五日内向人民法院起诉。当事人也可直接向人民法院起诉。逾期不申请复议，不起诉，又不履行处罚决定的，由作出处罚决定的机关，申请人民法院强制执行。
-/

/- 首句行政复议路径。对行政处罚不服可在接到通知书之日起十五日内向作出处罚决定的上一级机关申请复议 -/
def administrativeReviewRoute
    (contestsPenalty toNextHigherAuthority : Bool) (dayNumber : Nat) : Prop :=
  contestsPenalty = true ∧ toNextHigherAuthority = true ∧ 1 ≤ dayNumber ∧ dayNumber ≤ 15

theorem review_on_fifteenth_day (contestsPenalty toNextHigherAuthority : Bool)
    (hContest : contestsPenalty = true) (hAuthority : toNextHigherAuthority = true) :
    administrativeReviewRoute contestsPenalty toNextHigherAuthority 15 :=
  ⟨hContest, hAuthority, by decide, by decide⟩

example : administrativeReviewRoute true true 15 := by
  unfold administrativeReviewRoute
  decide

example : ¬ administrativeReviewRoute true true 16 := by
  unfold administrativeReviewRoute
  decide

end LocalLaw.«吉林省».«长春市».«长春市农业技术推广条例»
