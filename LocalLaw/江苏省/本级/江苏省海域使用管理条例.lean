import Std

/- 《江苏省海域使用管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2020-11-27
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
-/

namespace LocalLaw.«江苏省».«本级».«江苏省海域使用管理条例»

/- 原文
第二十二条　对依法应当实行有偿使用的项目用海，同一宗海域有两个以上的单位或者个人申请海域使用权的，可以采用招标、拍卖等方式出让海域使用权。
-/

/- 同一宗海域的项目用海出让。依法有偿使用的项目用海有两个以上申请人时，可以采用招标、拍卖等方式。 -/
def competitiveGrantPermitted (paidUse : Bool) (applicantCount : Nat) : Prop :=
  paidUse = true ∧ 2 ≤ applicantCount

theorem auctionPermittedForTwoApplicants : competitiveGrantPermitted true 2 := by
  unfold competitiveGrantPermitted
  decide

example : competitiveGrantPermitted true 5 := by
  unfold competitiveGrantPermitted
  decide

example : ¬ competitiveGrantPermitted true 1 := by
  unfold competitiveGrantPermitted
  decide

example : ¬ competitiveGrantPermitted false 3 := by
  unfold competitiveGrantPermitted
  decide

/- 原文
第二十六条　已批准使用的海域，海域使用权人一年以上未开发利用的，由自然资源行政主管部门责令开发利用；连续二年未开发利用的，由批准该海域使用权的人民政府收回海域使用权。
-/

/- 已批准使用海域的连续闲置期限。满一个周年未开发利用触发责令开发利用，连续满两个周年触发收回海域使用权。 -/
def developmentOrderDue (approved : Prop) (completedUnusedYears : Nat) : Prop :=
  approved ∧ 1 ≤ completedUnusedYears

def revocationDue (approved : Prop) (completedUnusedYears : Nat) : Prop :=
  approved ∧ 2 ≤ completedUnusedYears

theorem revocationAtTwoYears (approved : Prop) (h : approved) :
    revocationDue approved 2 := ⟨h, Nat.le_refl 2⟩

example : developmentOrderDue True 1 ∧ ¬ revocationDue True 1 := by
  unfold developmentOrderDue revocationDue
  decide

example : ¬ developmentOrderDue True 0 ∧ revocationDue True 3 := by
  unfold developmentOrderDue revocationDue
  decide

end LocalLaw.«江苏省».«本级».«江苏省海域使用管理条例»
