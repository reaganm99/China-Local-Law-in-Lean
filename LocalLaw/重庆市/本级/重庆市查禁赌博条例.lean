import Std

/- 《重庆市查禁赌博条例》
重庆市人民代表大会常务委员会 · 索引公布日 2011-11-29
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ed6821e09
-/

namespace LocalLaw.«重庆市».«本级».«重庆市查禁赌博条例»

/- 原文
第二条　本条例查禁的赌博，是指以财物作注比输赢，依照本条例规定应受处罚的行为。
-/

/- 条例所查禁赌博的定义。以财物作注比输赢并依条例应予处罚。 -/
def prohibitedBet (propertyStaked comparesWinLoss punishableUnderRegulation : Bool) : Bool :=
  propertyStaked && comparesWinLoss && punishableUnderRegulation

theorem sanction_condition_required :
    prohibitedBet true true false = false := rfl

example : prohibitedBet true true true = true := rfl
example : prohibitedBet false true true = false := rfl

/- 原文
第五条　以营利为目的，聚众赌博、以赌博为业的，或者开设赌场的，依法追究刑事责任。
-/

/- 依法追究刑事责任的行为类型。以营利为目的聚众赌博或者以赌博为业，以及开设赌场，属于条文列明类型。 -/
def criminalReferralGround (forProfit gathersGamblers gamblingOccupation opensCasino : Bool) : Bool :=
  (forProfit && (gathersGamblers || gamblingOccupation)) || opensCasino

theorem casino_is_separate_ground (profit gathering occupation : Bool) :
    criminalReferralGround profit gathering occupation true = true := by
  cases profit <;> cases gathering <;> cases occupation <;> rfl

example : criminalReferralGround true false true false = true := rfl
example : criminalReferralGround true false false false = false := rfl

/- 原文
第十四条　赌具、赌资应予以收缴，赌博获得的财物应予以追缴。赌博者之间因赌博形成的债权、债务，一律无效。
明知是赌博而提供资金所形成的债权、债务不受法律保护。
-/

/- 赌具赌资、所得财物和债权债务的处理。赌具赌资收缴，所得财物追缴。赌博者之间因赌博形成的债权债务无效，明知赌博而提供资金形成的债权债务不受法律保护。 -/
inductive Subject where
  | implements | stakes | proceeds | gamblingDebts | knowingFinancingDebts
inductive Consequence where
  | confiscated | recovered | invalid | unprotected

def consequence : Subject → Consequence
  | .implements | .stakes => .confiscated
  | .proceeds => .recovered
  | .gamblingDebts => .invalid
  | .knowingFinancingDebts => .unprotected

theorem stakes_and_proceeds_differ :
    consequence .stakes ≠ consequence .proceeds := by
  intro h
  cases h

example : consequence .gamblingDebts = .invalid := rfl
example : consequence .knowingFinancingDebts ≠ .invalid := by
  intro h
  cases h

end LocalLaw.«重庆市».«本级».«重庆市查禁赌博条例»
