import Std

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
江苏省人民代表大会常务委员会 · 索引公布日 2002-12-19
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
-/

namespace LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国归侨侨眷权益保护法》办法»

/- 原文
第四条　归侨、侨眷的身份，由户籍所在地县级或者县级以上人民政府侨务部门审核认定。必要时，可以由我国驻外国的代表机关、领事机关或者归国华侨联合会提供协助。
华侨、归侨死亡后，其国内眷属依法确认的侨眷身份不变。
同华侨、归侨有五年以上扶养关系的其他亲属，在申请认定侨眷身份时仍保持扶养关系的，其侨眷身份，经公证机关出具扶养公证后审核认定。
-/

/- 其他亲属依据扶养关系申请侨眷身份认定。与华侨或归侨有五年以上扶养关系、申请时仍保持该关系且取得扶养公证的其他亲属，可依本款进入审核认定。 -/
def kinshipSupportReview (years : Nat) (stillSupported notarized : Bool) : Prop :=
  5 ≤ years ∧ stillSupported = true ∧ notarized = true

theorem kinshipReviewRequiresContinuingNotarizedSupport (years : Nat)
    (stillSupported notarized : Bool)
    (h : kinshipSupportReview years stillSupported notarized) :
    notarized = true ∧ stillSupported = true ∧ 5 ≤ years :=
  ⟨h.2.2, h.2.1, h.1⟩

example : kinshipSupportReview 5 true true := by
  unfold kinshipSupportReview
  decide
example : ¬ kinshipSupportReview 4 true true := by
  unfold kinshipSupportReview
  decide
example : ¬ kinshipSupportReview 8 false true := by
  unfold kinshipSupportReview
  decide

/- 原文
第十二条　归侨、侨眷职工依照本省规定享受住房租金补贴和住房补贴。用人单位应当在同等条件下优先帮助归侨、侨眷职工解决住房困难。
归侨、侨眷职工出境定居，原在本省购买的房产权属不变；在职期间个人账户的住房公积金和未领取的住房补贴本息余额，应当准予一次性提取；租住公有住房的，其配偶及直系亲属凡同住一年以上者，可以继续承租，并在实行房改出售时，按照当地房改政策购买。
-/

/- 出境定居的归侨、侨眷职工家庭续租公有住房。职工租住公有住房并出境定居时，与其同住一年以上的配偶或直系亲属可以继续承租。 -/
inductive HouseholdRelation where
  | spouse
  | directRelative
  | otherRelative

def canContinuePublicTenancy (publicRental settledAbroad : Bool) (cohabitationMonths : Nat)
    (relation : HouseholdRelation) : Prop :=
  publicRental = true ∧ settledAbroad = true ∧ 12 ≤ cohabitationMonths ∧
    match relation with
    | .spouse | .directRelative => True
    | .otherRelative => False

theorem continuedTenancyRequiresQualifyingRelative (publicRental settledAbroad : Bool)
    (cohabitationMonths : Nat) (relation : HouseholdRelation)
    (h : canContinuePublicTenancy publicRental settledAbroad cohabitationMonths relation) :
    publicRental = true ∧ settledAbroad = true ∧ 12 ≤ cohabitationMonths ∧
      (relation = .spouse ∨ relation = .directRelative) := by
  refine ⟨h.1, h.2.1, h.2.2.1, ?_⟩
  cases relation
  · exact Or.inl rfl
  · exact Or.inr rfl
  · exact False.elim h.2.2.2

example : canContinuePublicTenancy true true 12 .spouse := by
  unfold canContinuePublicTenancy
  decide
example : ¬ canContinuePublicTenancy true true 11 .directRelative := by
  unfold canContinuePublicTenancy
  decide
example : ¬ canContinuePublicTenancy true true 24 .otherRelative := by
  unfold canContinuePublicTenancy
  decide

end LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国归侨侨眷权益保护法》办法»
