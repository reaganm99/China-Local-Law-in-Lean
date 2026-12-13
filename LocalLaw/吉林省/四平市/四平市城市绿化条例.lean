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


/- 《四平市城市绿化条例》
四平市人民代表大会常务委员会 · 索引公布日 2018-12-06，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
-/

namespace LocalLaw.«吉林省».«四平市».«四平市城市绿化条例».Extra22

/- 原文
第二十二条　禁止使用未经检疫或者检疫不合格的异地苗木进行城市绿化。
-/

/- 以异地苗木进行城市绿化。未经检疫或检疫不合格的异地苗木不得用于城市绿化 -/
inductive NurseryQuarantineStatus where
  | notInspected | failed | passed

def article22_useProhibited (fromElsewhere forUrbanGreening : Bool)
    (status : NurseryQuarantineStatus) : Bool :=
  fromElsewhere && forUrbanGreening && (match status with
    | .passed => false
    | _ => true)

theorem article22_offsiteQuarantineFailuresProhibited :
    article22_useProhibited true true .notInspected = true ∧
    article22_useProhibited true true .failed = true := by decide

example : article22_useProhibited true true .passed = false := by decide
example : article22_useProhibited false true .notInspected = false := by decide
example : article22_useProhibited true false .failed = false := by decide

end LocalLaw.«吉林省».«四平市».«四平市城市绿化条例».Extra22
