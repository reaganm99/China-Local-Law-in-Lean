import Std

/- 《西安市开发区条例》
西安市人民代表大会常务委员会 · 索引公布日 2017-05-09，施行日 2017-05-09
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
-/

namespace LocalLaw.«陕西省».«西安市».«西安市开发区条例»

/- 原文
第七条　投资者在开发区投资的资产、收益等财产权利以及其他合法权益，受法律、法规和本条例的保护。
-/

/- 开发区投资者合法权益。对开发区投资者的资产、收益等财产权利和其他合法权益适用条文规定的保护。 -/
inductive InvestorInterest where
  | investmentAsset
  | investmentReturn
  | otherPropertyRight
  | otherLawfulInterest
  | outsideListedScope

def protectedInterest (developmentZoneInvestor : Bool) (interest : InvestorInterest) : Bool :=
  developmentZoneInvestor && match interest with
    | .investmentAsset | .investmentReturn | .otherPropertyRight | .otherLawfulInterest => true
    | .outsideListedScope => false

theorem investmentReturnsCovered : protectedInterest true .investmentReturn = true := rfl

example : protectedInterest true .otherLawfulInterest = true := rfl
example : protectedInterest false .investmentAsset = false := rfl

end LocalLaw.«陕西省».«西安市».«西安市开发区条例»
