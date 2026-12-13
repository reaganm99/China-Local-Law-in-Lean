import Std

/- 《沈阳市水污染防治条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市水污染防治条例»

/- 原文
第三十六条　向水体排放含热废水，应当采取有效措施，保证水体的水温符合水生态环境质量标准，避免对珍稀濒危水生生物、水产资源造成危害。
-/

/- 向水体排放含热废水时的水温保护要求。以有效措施、水温达标和避免危害为三个独立事实。 -/
def ThermalRequirements (effective temperatureMeetsStandard harmAvoided : Prop) : Prop :=
  effective ∧ temperatureMeetsStandard ∧ harmAvoided

theorem thermalDischargeFailsIfHarmNotAvoided
    (effective temperatureMeetsStandard harmAvoided : Prop)
    (h : ¬ harmAvoided) :
    ¬ ThermalRequirements effective temperatureMeetsStandard harmAvoided :=
  fun meets => h meets.2.2

example : ThermalRequirements True True True := ⟨trivial, trivial, trivial⟩
example : ¬ ThermalRequirements True True False :=
  thermalDischargeFailsIfHarmNotAvoided True True False id

end LocalLaw.«辽宁省».«沈阳市».«沈阳市水污染防治条例»
