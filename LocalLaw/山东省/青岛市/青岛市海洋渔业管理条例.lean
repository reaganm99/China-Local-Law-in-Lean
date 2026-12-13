import Std

/- 《青岛市海洋渔业管理条例》
青岛市人民代表大会常务委员会 · 索引公布日 2020-03-26，施行日 2020-03-26
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市海洋渔业管理条例»

/- 原文
第二十九条　禁止经营含有违禁药物或者有毒、有害物质超标的水产品。
-/

/- 全文。禁止经营含违禁药或毒害物超标的水产品。 -/
def aquaticProductTradeBar29 (aquaticProduct trading prohibitedDrug harmfulAboveLimit : Bool) : Bool := aquaticProduct && trading && (prohibitedDrug || harmfulAboveLimit)
theorem aquaticProductTradeBar29Positive : aquaticProductTradeBar29 true true false true = true := rfl
example : aquaticProductTradeBar29 true true false true = true := rfl
example : aquaticProductTradeBar29 true true false false = false := rfl

end LocalLaw.«山东省».«青岛市».«青岛市海洋渔业管理条例»
