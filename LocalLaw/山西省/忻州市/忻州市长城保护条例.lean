import Std

/- 《忻州市长城保护条例》
忻州市人民代表大会常务委员会 · 索引公布日 2021-01-20，施行日 2021-01-20
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市长城保护条例»

/- 原文
第十七条　在长城保护范围和建设控制地带范围公布前，因采矿、采砂等原因破坏或者影响长城风貌的区域，长城所在地县（市、区）人民政府应当统筹规划和建设，采取有效措施，恢复区域原有风貌。
-/

/- 恢复原有风貌。范围公布前因采矿、采砂等破坏或影响长城风貌的区域触发所在地县级政府的恢复职责。 -/
def restorationRequired (beforePublication damaged affected : Bool) : Bool :=
  beforePublication && (damaged || affected)

theorem restoration_when_prepublication_damage_or_impact (damaged affected : Bool)
    (h : damaged = true ∨ affected = true) :
    restorationRequired true damaged affected = true := by
  rcases h with h | h
  · simp [restorationRequired, h]
  · simp [restorationRequired, h]

example : restorationRequired true false true = true := by decide
example : restorationRequired false true false = false := by decide

/- 原文
第二十六条　在长城保护范围和建设控制地带内，对已有的影响长城安全或者污染长城及其环境的设施，应当限期治理。
-/

/- 已有设施限期治理。保护范围或建设控制地带内，已有设施影响长城安全或污染长城及其环境的，应限期治理。 -/
def treatmentRequired (inProtectedRange inControlZone existing safetyImpact pollutes : Bool) : Bool :=
  (inProtectedRange || inControlZone) && existing && (safetyImpact || pollutes)

theorem existing_polluter_in_control_zone_requires_treatment
    (inProtectedRange safetyImpact : Bool) :
    treatmentRequired inProtectedRange true true safetyImpact true = true := by
  simp [treatmentRequired]

example : treatmentRequired true false true true false = true := by decide
example : treatmentRequired true false false true true = false := by decide

end LocalLaw.«山西省».«忻州市».«忻州市长城保护条例»
