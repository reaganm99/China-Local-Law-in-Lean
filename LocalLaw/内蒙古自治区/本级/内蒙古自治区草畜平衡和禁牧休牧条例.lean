import Std

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-05-29，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区草畜平衡和禁牧休牧条例»

/- 原文
第二十三条　具备种养结合和舍饲养殖条件的半农半牧区，在保证草畜平衡的前提下，可以根据人工饲草料供给情况，适当增加牲畜饲养量。
-/

/- 半农半牧区增加饲养量。半农半牧区具备种养结合与舍饲条件，并保证草畜平衡时，可根据人工饲草料供给适当增加饲养量。 -/
def mayIncreaseHerd
    (mixedArea cropLivestockIntegration stallFeeding balanced suitableForageSupply : Bool) : Bool :=
  mixedArea && cropLivestockIntegration && stallFeeding && balanced && suitableForageSupply

theorem balanceNeededForIncrease (area integrated stalls supply : Bool) :
    mayIncreaseHerd area integrated stalls false supply = false := by
  simp [mayIncreaseHerd]

example : mayIncreaseHerd true true true true true = true := by decide
example : mayIncreaseHerd true true false true true = false := by decide
example : mayIncreaseHerd true true true true false = false := by decide

/- 原文
第二十八条　草原生态保护补助奖励资金应当按照国家和自治区有关规定及时足额向落实草畜平衡、禁牧制度的草原使用者、草原承包经营者发放，任何组织和个人不得截留、挪用。
草原生态保护补助奖励资金发放情况应当以嘎查村为单位进行公示。
-/

/- 草原生态保护补助奖励资金。按有关规定向落实制度的草原使用者、草原承包经营者及时足额发放，资金不得截留或挪用，并以嘎查村为单位公示发放情况。 -/
def compliantDistribution
    (regulatedRecipient timely full withheld diverted villageDisclosure : Bool) : Bool :=
  regulatedRecipient && timely && full && !withheld && !diverted && villageDisclosure

theorem diversionFailsDistributionRules (recipient timely full withheld disclosure : Bool) :
    compliantDistribution recipient timely full withheld true disclosure = false := by
  simp [compliantDistribution]

example : compliantDistribution true true true false false true = true := by decide
example : compliantDistribution true true true false false false = false := by decide
example : compliantDistribution true true false false false true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区草畜平衡和禁牧休牧条例»
