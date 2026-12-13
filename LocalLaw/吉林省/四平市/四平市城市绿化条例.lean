import Std

/- 《四平市城市绿化条例》
四平市人民代表大会常务委员会 · 索引公布日 2018-12-06，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
-/

namespace LocalLaw.«吉林省».«四平市».«四平市城市绿化条例»

/- 原文
第二十三条　 禁止在城市绿化带内堆放含有影响植物生长的融雪剂等化学产品的积雪，避免对植物造成损害。
-/

/- 在城市绿化带内堆放积雪的行政禁止。对堆放积雪的行为，模型按堆放地点与积雪是否含有影响植物生长的化学产品判断本条禁止是否适用。 -/
def prohibitsSnowPiling (inUrbanGreenBelt containsCoveredChemical : Bool) : Bool :=
  inUrbanGreenBelt && containsCoveredChemical

theorem affectedSnowProhibitionDependsOnLocation (inUrbanGreenBelt : Bool) :
    prohibitsSnowPiling inUrbanGreenBelt true = inUrbanGreenBelt := by
  simp [prohibitsSnowPiling]

example : prohibitsSnowPiling true true = true := by decide

example : prohibitsSnowPiling false true = false := by decide

example : prohibitsSnowPiling true false = false := by decide

end LocalLaw.«吉林省».«四平市».«四平市城市绿化条例»
