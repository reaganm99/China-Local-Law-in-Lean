import Std

/- 《泸州市白酒历史文化遗产保护和发展条例》
泸州市人民代表大会常务委员会 · 索引公布日 2018-10-12，施行日 2018-12-01
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
-/

namespace LocalLaw.«四川省».«泸州市».«泸州市白酒历史文化遗产保护和发展条例»

/- 原文
第三条　本条例所称白酒历史文化遗产是指与泸州白酒传统酿造技艺相关，具有历史、文学、艺术和科学价值，能够反映和体现泸州特色的各类物质和非物质文化表现形式。
-/

/- 白酒历史文化遗产定义。以传统技艺关联、价值和地方特色为认定条件。 -/
def isBaijiuHeritage (related recognizedValue showsLocalCharacter : Bool) : Bool :=
  related && recognizedValue && showsLocalCharacter

theorem unrelated_not_baijiu_heritage (v c : Bool) : isBaijiuHeritage false v c = false := by
  simp [isBaijiuHeritage, *]

example : isBaijiuHeritage true true true = true := by decide
example : isBaijiuHeritage false true true = false := by decide

end LocalLaw.«四川省».«泸州市».«泸州市白酒历史文化遗产保护和发展条例»
