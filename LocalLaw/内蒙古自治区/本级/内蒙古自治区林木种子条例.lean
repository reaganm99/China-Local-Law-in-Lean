import Std

/- 《内蒙古自治区林木种子条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2021-11-16，施行日 2021-11-16
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区林木种子条例»

/- 原文
第五条　旗县级以上人民政府要按照国家和自治区规定设立林木种子专项资金，用于林木种质资源保护，林木良种选育、审定、使用和推广，林木新品种引进与试验示范、种子检验、种子信息网络建设等。
-/

/- 专项资金设立的行政职责。以旗县级为门槛，资金设立同时适用国家和自治区规定 -/
def mustEstablishSeedFund (isGovernment : Bool) (administrativeLevel : Nat) : Prop :=
  isGovernment = true ∧ administrativeLevel ≥ 1

def seedFundEstablishedAsRequired (isGovernment : Bool) (administrativeLevel : Nat)
    (followsNationalRules followsRegionalRules : Bool) : Prop :=
  mustEstablishSeedFund isGovernment administrativeLevel ∧
    followsNationalRules = true ∧ followsRegionalRules = true

theorem fundEstablishmentRequiresBothRules
    (isGovernment : Bool) (administrativeLevel : Nat)
    (followsNationalRules followsRegionalRules : Bool)
    (h : seedFundEstablishedAsRequired isGovernment administrativeLevel
      followsNationalRules followsRegionalRules) :
    followsNationalRules = true ∧ followsRegionalRules = true :=
  h.2

example : seedFundEstablishedAsRequired true 1 true true := by
  unfold seedFundEstablishedAsRequired mustEstablishSeedFund
  decide

example : ¬ seedFundEstablishedAsRequired true 1 true false := by
  unfold seedFundEstablishedAsRequired mustEstablishSeedFund
  decide

example : ¬ mustEstablishSeedFund true 0 := by
  unfold mustEstablishSeedFund
  decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区林木种子条例»
