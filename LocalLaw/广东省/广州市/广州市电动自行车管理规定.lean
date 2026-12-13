import Std

/- 《广州市电动自行车管理规定》
广州市人民代表大会常务委员会 · 索引公布日 2024-12-05，施行日 2024-12-30
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
-/

namespace LocalLaw.«广东省».«广州市».«广州市电动自行车管理规定»

/- 原文
第五十二条　本规定所称电动自行车根据强制性国家标准予以认定。
-/

/- 全文。电动自行车依强制国家标准认定。 -/
def electricBicycleRecognition52 (vehicle assessedAgainstMandatoryNationalStandard complies : Bool) : Bool := vehicle && assessedAgainstMandatoryNationalStandard && complies
theorem electricBicycleRecognition52Positive : electricBicycleRecognition52 true true true = true := rfl
example : electricBicycleRecognition52 true true true = true := rfl
example : electricBicycleRecognition52 true false true = false := rfl

end LocalLaw.«广东省».«广州市».«广州市电动自行车管理规定»
