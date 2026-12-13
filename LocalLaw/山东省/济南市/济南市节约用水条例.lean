import Std

/- 《济南市节约用水条例》
济南市人民代表大会常务委员会 · 索引公布日 2020-09-25，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
-/

namespace LocalLaw.«山东省».«济南市».«济南市节约用水条例»

/- 原文
第三十三条　有下列情形之一的，应当优先使用再生水：
1.  城镇绿化、环卫保洁、建筑施工等市政用水；
2.  景观水体、生态湿地、河道生态补水等环境用水；
3.  冷却用水、洗涤用水、工艺用水等工业生产用水。
-/

/- 全文。市政、环境及工业生产等所列用水优先使用再生水。 -/
def reclaimedWaterPriority33 (municipalUse environmentalUse industrialProcessUse : Bool) : Bool := municipalUse || environmentalUse || industrialProcessUse
theorem reclaimedWaterPriority33Positive : reclaimedWaterPriority33 false false true = true := rfl
example : reclaimedWaterPriority33 false false true = true := rfl
example : reclaimedWaterPriority33 false false false = false := rfl

end LocalLaw.«山东省».«济南市».«济南市节约用水条例»
