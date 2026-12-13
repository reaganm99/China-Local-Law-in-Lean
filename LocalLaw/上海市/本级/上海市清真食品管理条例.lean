import Std

/- 《上海市清真食品管理条例》
上海市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285bb6e51b05
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
-/

namespace LocalLaw.«上海市».«本级».«上海市清真食品管理条例»

/- 原文
第十八条　生产、经营清真食品的，应当在其字号、招牌和食品的名称、包装上显著标明"清真"两字，并可以标有清真含义的符号。
未取得清真标志牌的，不得在其字号、招牌和食品的名称、包装上使用"清真"两字或者标有清真含义的符号。
-/

/- 第二款。无标志牌不得在字号招牌和名称包装使用清真字样或符号。 -/
def halalMarkRestriction18 (commercialFoodLabel obtainedHalalPlaque halalWords halalSymbol : Bool) : Bool := commercialFoodLabel && !obtainedHalalPlaque && (halalWords || halalSymbol)
theorem halalMarkRestriction18Positive : halalMarkRestriction18 true false false true = true := rfl
example : halalMarkRestriction18 true false false true = true := rfl
example : halalMarkRestriction18 true true false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市清真食品管理条例»
