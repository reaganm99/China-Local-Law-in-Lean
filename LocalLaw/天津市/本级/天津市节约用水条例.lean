import Std

/- 《天津市节约用水条例》
天津市人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-07-30
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
-/

namespace LocalLaw.«天津市».«本级».«天津市节约用水条例»

/- 原文
第三十三条　取用地热水的单位，有条件的应当对地热水进行梯级开发利用，地热水利用后必须进行回灌，回灌水质应当符合回灌标准。
-/

/- 地热水的利用后回灌合规义务。单位利用地热水后必须依法回灌并满足回灌水质标准 -/
def geothermalWaterReinjectionDuty (geothermalWaterUser utilizedGeothermalWater reinjected meetsReinjectionWaterStandard : Bool) : Bool :=
  geothermalWaterUser && utilizedGeothermalWater && reinjected && meetsReinjectionWaterStandard

theorem geothermalWaterReinjectionDutyBoundary :
    geothermalWaterReinjectionDuty true true true true = true ∧ geothermalWaterReinjectionDuty true true true false = false := by decide

example : geothermalWaterReinjectionDuty true true true true = true := by decide
example : geothermalWaterReinjectionDuty true true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市节约用水条例»
