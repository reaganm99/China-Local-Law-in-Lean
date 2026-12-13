import Std

/- 《青岛市养犬管理条例》
青岛市人民代表大会常务委员会 · 索引公布日 2016-05-26
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市养犬管理条例»

/- 原文
第八条　犬只出生满三个月或者免疫间隔期满的，养犬人应当携犬只到兽医主管部门确定的狂犬病定点免疫单位接种狂犬病疫苗。
狂犬病定点免疫单位应当对达到免疫条件的犬只注射狂犬病疫苗，发放免疫登记卡并加施免疫电子标识。
犬用狂犬病疫苗实行免费。犬只免疫注射以及免疫登记卡、电子标识等费用由养犬人承担。
-/

/- 免费项目和养犬人费用责任。犬用狂犬病疫苗免费，注射、登记卡和电子标识等费用由养犬人承担 -/
def dogImmunizationCosts (dogKeeper administrationFee registrationCardFee electronicIdentificationFee vaccinePrice : Bool) : Bool :=
  dogKeeper && (administrationFee || registrationCardFee || electronicIdentificationFee) && !vaccinePrice

theorem dogImmunizationCostsBoundary :
    dogImmunizationCosts true true true true false = true ∧ dogImmunizationCosts true true true true true = false := by decide

example : dogImmunizationCosts true true true true false = true := by decide
example : dogImmunizationCosts true true true true true = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市养犬管理条例»
