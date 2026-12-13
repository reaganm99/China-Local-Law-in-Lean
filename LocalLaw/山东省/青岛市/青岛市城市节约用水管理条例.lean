import Std

/- 《青岛市城市节约用水管理条例》
青岛市人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2018-11-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市城市节约用水管理条例»

/- 原文
第十一条　对用水单位用水计划的考核,以供水单位和用水单位双方确认的实际用水量为准。
-/

/- 全文。实际用水量须供用双方确认才作考核依据。 -/
def waterUseAssessment11 (unitWaterPlan actualWaterVolume supplierConfirmed userConfirmed : Bool) : Bool := unitWaterPlan && actualWaterVolume && supplierConfirmed && userConfirmed
theorem waterUseAssessment11Positive : waterUseAssessment11 true true true true = true := rfl
example : waterUseAssessment11 true true true true = true := rfl
example : waterUseAssessment11 true true true false = false := rfl

end LocalLaw.«山东省».«青岛市».«青岛市城市节约用水管理条例»
