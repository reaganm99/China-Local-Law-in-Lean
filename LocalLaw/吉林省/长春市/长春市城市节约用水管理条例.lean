import Std

/- 《长春市城市节约用水管理条例》
长春市人民代表大会常务委员会 · 索引公布日 2011-05-09
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
-/

namespace LocalLaw.«吉林省».«长春市».«长春市城市节约用水管理条例»

/- 原文
第三十四条　严重浪费用水的，除对单位予以处罚外，对单位负责人、直接责任人同时处罚。
-/

/- 全文。严重浪费用水同时处罚单位、负责人及直接责任人。 -/
def seriousWasteWaterSanctions34 (seriousWaste unit unitHead directlyResponsible : Bool) : Bool := seriousWaste && (unit || unitHead || directlyResponsible)
theorem seriousWasteWaterSanctions34Positive : seriousWasteWaterSanctions34 true false false true = true := rfl
example : seriousWasteWaterSanctions34 true false false true = true := rfl
example : seriousWasteWaterSanctions34 false false false true = false := rfl

end LocalLaw.«吉林省».«长春市».«长春市城市节约用水管理条例»
