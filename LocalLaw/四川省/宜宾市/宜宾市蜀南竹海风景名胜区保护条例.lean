import Std

/- 《宜宾市蜀南竹海风景名胜区保护条例》
宜宾市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
-/

namespace LocalLaw.«四川省».«宜宾市».«宜宾市蜀南竹海风景名胜区保护条例»

/- 原文
第二十八条　蜀南竹海风景名胜区内禁止下列活动：
（一）在禁火区域内吸烟、生火、野外涉火祭祀、燃放烟花爆竹或者孔明灯；
（二）采伐、毁坏古树名木；
（三）攀折树、竹、花、草；
（四）猎捕、伤害各类野生动物，破坏野生动物栖息地；
（五）在游览线路以及线路两侧堆放或者吊挂物品影响风景名胜区风貌；
（六）乱扔废弃物；
（七）违反规定排放生活污水和生产废水；
（八）开山、采石、开矿、挖砂取土、开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
（九）在景观景物以及公共设施上擅自涂写刻画；
（十）敞放牲畜；
（十一）法律法规禁止的其他行为。
-/

/- 第二十八条第五、六、九项。景区内禁止在游览线路及两侧堆放或吊挂物品造成风貌影响、乱扔废弃物、在景观景物或公共设施上擅自涂写刻画。 -/
def scenicConductForbidden (inScenicArea onOrBesideRoute placedOrHung harmsAppearance
    littered markedLandscapeOrFacility unauthorized : Bool) : Bool :=
  inScenicArea && ((onOrBesideRoute && placedOrHung && harmsAppearance) ||
    littered || (markedLandscapeOrFacility && unauthorized))

theorem routeAppearanceAndLitter :
    scenicConductForbidden true true true false false false false = false ∧
    scenicConductForbidden true false false false true false false = true := by decide

example : scenicConductForbidden true true true true false false false = true := by decide
example : scenicConductForbidden true false false false false true true = true := by decide
example : scenicConductForbidden false true true true true true true = false := by decide

end LocalLaw.«四川省».«宜宾市».«宜宾市蜀南竹海风景名胜区保护条例»
