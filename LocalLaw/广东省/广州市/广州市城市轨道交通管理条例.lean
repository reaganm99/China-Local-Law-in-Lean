import Std

/- 《广州市城市轨道交通管理条例》
广州市人民代表大会常务委员会 · 索引公布日 2023-12-08，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
-/

namespace LocalLaw.«广东省».«广州市».«广州市城市轨道交通管理条例»

/- 原文
第三十二条　跨市城市轨道交通线路建设模式实行属地建设，项目建设技术标准全线统一。
-/

/- 全文。跨市轨道属地建设，全线统一技术标准。 -/
def crossCityRailBuilding32 (crossCityRail locallyConstructed standardUniformThroughout : Bool) : Bool := crossCityRail && locallyConstructed && standardUniformThroughout
theorem crossCityRailBuilding32Positive : crossCityRailBuilding32 true true true = true := rfl
example : crossCityRailBuilding32 true true true = true := rfl
example : crossCityRailBuilding32 true true false = false := rfl

end LocalLaw.«广东省».«广州市».«广州市城市轨道交通管理条例»
