import Std

/- 《青岛市房屋使用安全条例》
青岛市人民代表大会常务委员会 · 索引公布日 2014-11-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市房屋使用安全条例»

/- 原文
第十三条　房屋装修不得破坏房屋的抗震功能和结构安全,并应当符合防火、防水、隔音、卫生、保温等建筑功能的要求,不得影响相邻房屋的正常使用。
-/

/- 全文。装修不得损害抗震结构或相邻使用并满足建筑功能。 -/
def renovationCompliance13 (renovation seismicPreserved structuralSafety buildingFunctions neighborNormalUse : Bool) : Bool := renovation && seismicPreserved && structuralSafety && buildingFunctions && neighborNormalUse
theorem renovationCompliance13Positive : renovationCompliance13 true true true true true = true := rfl
example : renovationCompliance13 true true true true true = true := rfl
example : renovationCompliance13 true false true true true = false := rfl

/- 原文
第四十九条　军队房屋、文物保护单位、历史建筑、农村居民自建的低层房屋管理不适用本条例。
-/

/- 全文。所列军队、文保、历史建筑及农村自建低层房屋不适用。 -/
def houseSafetyExclusion49 (militaryHouse protectedRelic historicBuilding ruralSelfBuiltLowRise : Bool) : Bool := militaryHouse || protectedRelic || historicBuilding || ruralSelfBuiltLowRise
theorem houseSafetyExclusion49Positive : houseSafetyExclusion49 false false false true = true := rfl
example : houseSafetyExclusion49 false false false true = true := rfl
example : houseSafetyExclusion49 false false false false = false := rfl

end LocalLaw.«山东省».«青岛市».«青岛市房屋使用安全条例»
