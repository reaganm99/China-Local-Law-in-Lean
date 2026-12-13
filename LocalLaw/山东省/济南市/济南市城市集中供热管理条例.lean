import Std

/- 《济南市城市集中供热管理条例》
济南市人民代表大会常务委员会 · 索引公布日 2010-11-25
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
-/

namespace LocalLaw.«山东省».«济南市».«济南市城市集中供热管理条例»

/- 原文
第三十一条　热用户的采暖价格和蒸汽价格按照"成本+税金+微利"的原则实行分类定价，由物价部门依据《中华人民共和国价格法》的有关规定核定并公布执行。
-/

/- 全文。热价汽价按成本税金微利分类定价，物价部门依法核定公布。 -/
def heatPriceProcess31 (heatingPrice steamPrice costTaxSmallProfit classification competentPriceAuthority announced : Bool) : Bool := (heatingPrice || steamPrice) && costTaxSmallProfit && classification && competentPriceAuthority && announced
theorem heatPriceProcess31Positive : heatPriceProcess31 false true true true true true = true := rfl
example : heatPriceProcess31 false true true true true true = true := rfl
example : heatPriceProcess31 false true true true true false = false := rfl

end LocalLaw.«山东省».«济南市».«济南市城市集中供热管理条例»
