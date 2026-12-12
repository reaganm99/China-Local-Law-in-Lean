import Std

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
江苏省人民代表大会常务委员会 · 索引公布日 2012-01-12
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
-/

namespace LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国反不正当竞争法》办法»

/- 原文
第六条　经营者不得擅自使用他人的企业名称或者姓名以及代表他人的企业名称或者姓名的文字、图形、代号，引人误认为是他人的商品。
-/

/- 经营者擅用他人名称、姓名或其标识。禁止擅用他人企业名称或姓名及其代表性文字、图形或代号，引人误认商品来源。 -/
def ProhibitedIdentifierUse
    (operator usedOthersNameOrIdentifier authorized misidentifiedGoods : Bool) : Prop :=
  operator = true ∧ usedOthersNameOrIdentifier = true ∧
    authorized = false ∧ misidentifiedGoods = true

theorem authorizedIdentifierUse (operator used misidentified : Bool) :
    ¬ ProhibitedIdentifierUse operator used true misidentified := by
  simp [ProhibitedIdentifierUse]

example : ProhibitedIdentifierUse true true false true := by
  simp [ProhibitedIdentifierUse]

example : ¬ ProhibitedIdentifierUse true true false false := by
  simp [ProhibitedIdentifierUse]

/- 原文
第十三条　经营者不得片面就商品的质量、性能、价格、交易条件等与其他经营者的同类商品作对比宣传，以损害竞争对手的商业信誉、商品声誉。
-/

/- 同类商品的片面对比宣传。经营者不得通过片面对比宣传损害竞争对手的商业信誉或商品声誉。 -/
def ProhibitedComparison
    (operator comparedSameKindInAdvertising oneSided
      businessReputationHarmed productReputationHarmed : Bool) : Prop :=
  operator = true ∧ comparedSameKindInAdvertising = true ∧ oneSided = true ∧
    (businessReputationHarmed = true ∨ productReputationHarmed = true)

theorem oneSidedComparisonHarm_iff (businessHarm productHarm : Bool) :
    ProhibitedComparison true true true businessHarm productHarm ↔
      (businessHarm || productHarm) = true := by
  cases businessHarm <;> cases productHarm <;> simp [ProhibitedComparison]

example : ProhibitedComparison true true true false true := by
  simp [ProhibitedComparison]

example : ¬ ProhibitedComparison true true false true true := by
  simp [ProhibitedComparison]

end LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国反不正当竞争法》办法»
