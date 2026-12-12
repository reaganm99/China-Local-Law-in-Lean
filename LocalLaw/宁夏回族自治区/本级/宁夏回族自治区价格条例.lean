import Std

/- 《宁夏回族自治区价格条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2017-07-26，施行日 2017-09-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区价格条例»

/- 原文
第十一条　经营者开展商品或者服务优惠促销活动的，应当在经营场所的显著位置明示优惠促销方式、规则、期限、范围，以及相关限制性条件等内容。
未明示或者隐蔽标识、标识不清的，应当视为无限制性条件。
-/

/- 优惠促销限制条件。未明示、隐蔽标识或者标识不清的限制条件视为无限制。 -/
def promotionRestrictionApplies (disclosed hidden clear : Bool) : Bool :=
  disclosed && !hidden && clear

theorem promotionRestrictionRequiresClearDisplay (disclosed hidden clear : Bool)
    (h : promotionRestrictionApplies disclosed hidden clear = true) :
    disclosed = true ∧ hidden = false ∧ clear = true := by
  cases disclosed <;> cases hidden <;> cases clear <;> simp_all [promotionRestrictionApplies]

example : promotionRestrictionApplies true false true = true := rfl
example : promotionRestrictionApplies true true true = false := rfl
example : promotionRestrictionApplies true false false = false := rfl
example : promotionRestrictionApplies false false true = false := rfl

/- 原文
第十八条　制定、调整政府指导价或者政府定价进行成本监审的，应当核定定价成本，并向社会公开成本监审结论。暂时不具备成本监审条件的项目，可以制定试行价格，试行价格的期限不得超过两年。
成本监审由政府定价机构组织实施，也可以委托第三方实施。
-/

/- 政府指导价或者政府定价的试行价格。暂不具备成本监审条件的项目可制定不超过两年的试行价格。 -/
def trialPriceAllowed (temporarilyCannotReview : Bool) (termYears : Nat) : Prop :=
  temporarilyCannotReview = true ∧ termYears ≤ 2

theorem trialPriceTermAtMostTwoYears (temporarilyCannotReview : Bool) (termYears : Nat)
    (h : trialPriceAllowed temporarilyCannotReview termYears) : termYears ≤ 2 :=
  h.2

example : trialPriceAllowed true 2 := by unfold trialPriceAllowed; decide
example : ¬ trialPriceAllowed true 3 := by unfold trialPriceAllowed; decide
example : ¬ trialPriceAllowed false 2 := by unfold trialPriceAllowed; decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区价格条例»
