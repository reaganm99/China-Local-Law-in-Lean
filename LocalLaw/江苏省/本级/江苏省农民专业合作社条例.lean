import Std

/- 《江苏省农民专业合作社条例》
江苏省人民代表大会常务委员会 · 索引公布日 2021-03-31，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
-/

namespace LocalLaw.«江苏省».«本级».«江苏省农民专业合作社条例»

/- 原文
第十七条　农民专业合作社可分配盈余依法按照成员与本社的交易量（额）比例返还的，返还总额不得低于可分配盈余的百分之六十。
具体分配办法按照章程规定或者经成员大会决议确定。
-/

/- 可分配盈余按交易量（额）比例返还。返还总额至少为可分配盈余的百分之六十，具体分配办法由章程或成员大会决议确定。 -/
def surplusReturn (surplus returned : Nat) (inCharter byResolution : Bool) : Prop :=
  3 * surplus ≤ 5 * returned ∧ (inCharter = true ∨ byResolution = true)

theorem resolutionMeetsSurplusReturn (surplus returned : Nat)
    (minimum : 3 * surplus ≤ 5 * returned) :
    surplusReturn surplus returned false true :=
  ⟨minimum, Or.inr rfl⟩

example : surplusReturn 100 60 false true := by unfold surplusReturn; decide
example : ¬ surplusReturn 100 59 true true := by unfold surplusReturn; decide
example : ¬ surplusReturn 100 60 false false := by unfold surplusReturn; decide

/- 原文
第十八条　农民专业合作社接受财政直接补助和他人捐赠形成的财产，应当用于农民专业合作社的建设和发展。
财政直接补助和他人捐赠形成的财产应当按照成员数平均量化为每个成员的份额，分别记入成员账户；成员退社的，量化份额应当在会计年度终了时重新平均量化到本社其余成员，并记入成员账户。
农民专业合作社接受财政直接补助形成的财产，在解散、破产清算时，不得作为可分配剩余资产分配给成员，具体处置办法按照国家有关规定执行。
-/

/- 合作社解散或破产清算时的剩余资产分配。财政直接补助形成的财产不得作为可分配剩余资产分配给成员。 -/
def subsidyDistributionBarred
    (fromDirectFiscalSubsidy dissolving bankruptcyLiquidation : Bool) : Prop :=
  fromDirectFiscalSubsidy = true ∧ (dissolving = true ∨ bankruptcyLiquidation = true)

theorem dissolutionBarsSubsidyDistribution (bankruptcyLiquidation : Bool) :
    subsidyDistributionBarred true true bankruptcyLiquidation :=
  ⟨rfl, Or.inl rfl⟩

example : subsidyDistributionBarred true false true := by
  unfold subsidyDistributionBarred
  decide
example : ¬ subsidyDistributionBarred true false false := by
  unfold subsidyDistributionBarred
  decide

end LocalLaw.«江苏省».«本级».«江苏省农民专业合作社条例»
