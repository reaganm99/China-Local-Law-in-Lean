import Std

/- 《长春市供水条例》
长春市人民代表大会常务委员会 · 索引公布日 2021-12-03，施行日 2021-12-03
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
-/

namespace LocalLaw.«吉林省».«长春市».«长春市供水条例»

/- 原文
第二十九条　新建、扩建、改建的二次供水贮水箱（池）必须采取防腐措施并严格清洗消毒，注水后应当由具有资质的水质检测机构进行全项水质化验，检验合格后，方可投入使用。
-/

/- 全文。二次供水贮水箱池防腐清洗后，须经资质机构全项检测合格才投入使用。 -/
def secondaryWaterTankRelease29 (newTank expandedTank alteredTank protectedAndCleaned qualifiedInspection fullWaterTestsPassed : Bool) : Bool := (newTank || expandedTank || alteredTank) && protectedAndCleaned && qualifiedInspection && fullWaterTestsPassed
theorem secondaryWaterTankRelease29Positive : secondaryWaterTankRelease29 false false true true true true = true := rfl
example : secondaryWaterTankRelease29 false false true true true true = true := rfl
example : secondaryWaterTankRelease29 false false true true true false = false := rfl

end LocalLaw.«吉林省».«长春市».«长春市供水条例»
