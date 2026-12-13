import Std

/- 《青岛市胶州湾保护条例》
青岛市人民代表大会常务委员会 · 索引公布日 2026-07-23，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市胶州湾保护条例»

/- 原文
第三十四条　胶州湾沿岸陆域范围内生产、储存危险化学品的单位，应当根据其生产、储存的危险化学品的种类和危险特性，按照国家标准、行业标准或者国家有关规定在作业场所设置相应的安全设施、设备，并进行经常性维护、保养，保证安全设施、设备的正常使用。
-/

/- 行政义务。胶州湾沿岸危险化学品生产储存单位须按适用标准设置并维护设施。 -/
def baySafetyEquipmentDuty34 (withinJiaozhouBayShore hazardousProduction hazardousStorage relevantStandard equipmentInstalled maintained : Bool) : Bool := withinJiaozhouBayShore && (hazardousProduction || hazardousStorage) && relevantStandard && equipmentInstalled && maintained
theorem baySafetyEquipmentDuty34Positive : baySafetyEquipmentDuty34 true false true true true true = true := rfl
example : baySafetyEquipmentDuty34 true false true true true true = true := rfl
example : baySafetyEquipmentDuty34 false false true true true true = false := rfl

end LocalLaw.«山东省».«青岛市».«青岛市胶州湾保护条例»
