import Std

/- 《青岛市河道管理条例》
青岛市人民代表大会常务委员会 · 索引公布日 2026-07-23，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市河道管理条例»

/- 原文
第二十五条　在堤防安全保护区和供水工程或者设施安全保护区，禁止打井、钻探、爆破、挖筑养殖池（塘）、采砂、采石、取土等危害堤防和供水工程或者设施安全的活动。
-/

/- 行政禁令。堤防和供水设施安全保护区禁止列举危及安全活动。 -/
def dikeWaterSafetyZone25 (leveeSafetyZone waterworksSafetyZone listedActivity threatensSafety : Bool) : Bool := (leveeSafetyZone || waterworksSafetyZone) && listedActivity && threatensSafety
theorem dikeWaterSafetyZone25Positive : dikeWaterSafetyZone25 false true true true = true := rfl
example : dikeWaterSafetyZone25 false true true true = true := rfl
example : dikeWaterSafetyZone25 false false true true = false := rfl

end LocalLaw.«山东省».«青岛市».«青岛市河道管理条例»
