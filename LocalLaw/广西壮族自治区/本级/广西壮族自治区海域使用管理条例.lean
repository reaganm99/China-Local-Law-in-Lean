import Std

/- 《广西壮族自治区海域使用管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区海域使用管理条例»

/- 原文
第十二条　海域属于国家所有，单位和个人使用海域，应当依法取得海域使用权。海域使用权可以通过申请批准或者招标、拍卖、挂牌方式取得。
工业、商业、渔业、旅游、娱乐和其他经营性项目用海或者同一海域有两个以上相同海域使用方式的意向用海人的，应当通过招标、拍卖、挂牌方式取得海域使用权，但传统赶海区、海洋保护区、有争议的海域或者涉及公共利益的海域除外。
海域使用权招标、拍卖、挂牌出让的具体办法由自治区人民政府另行规定。
-/

/- 第二款竞争性出让路径及其四类例外。经营性项目用海或者同一海域同一使用方式有两个以上意向用海人的，原则上应当通过招标、拍卖、挂牌取得海域使用权，四类海域除外。 -/
def requiresCompetitiveGrant (commercial : Bool) (matchingApplicants : Nat)
    (traditionalGathering conservation disputed publicInterest : Bool) : Prop :=
  (commercial = true ∨ 2 ≤ matchingApplicants) ∧
    traditionalGathering = false ∧ conservation = false ∧ disputed = false ∧
    publicInterest = false

theorem competitiveGrantForMultipleApplicants (n : Nat) (h : 2 ≤ n) :
    requiresCompetitiveGrant false n false false false false :=
  ⟨Or.inr h, rfl, rfl, rfl, rfl⟩

example : requiresCompetitiveGrant false 2 false false false false := by
  unfold requiresCompetitiveGrant
  decide

example : ¬ requiresCompetitiveGrant true 2 true false false false := by
  unfold requiresCompetitiveGrant
  decide

/- 原文
第三十四条　填海形成土地的使用权期限为海域使用权期限的剩余期限。剩余期限超过法律、法规规定的土地使用权最高期限的，填海形成土地的使用权期限按照法律、法规规定的土地使用权最高期限确定。
-/

/- 填海形成土地的使用权期限。期限取海域使用权剩余期限与法定土地使用权最高期限中的较小值，两项期限使用同一单位。 -/
def reclaimedLandTerm (remaining statutoryMaximum : Nat) : Nat :=
  min remaining statutoryMaximum

theorem reclaimedLandTermWhenCapped (remaining statutoryMaximum : Nat)
    (h : statutoryMaximum ≤ remaining) :
    reclaimedLandTerm remaining statutoryMaximum = statutoryMaximum :=
  Nat.min_eq_right h

example : reclaimedLandTerm 35 30 = 30 := by decide

example : reclaimedLandTerm 29 30 ≠ 30 := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区海域使用管理条例»
