import Std

/- 《珠海市前山河流域协同保护规定》
珠海市人民代表大会常务委员会 · 索引公布日 2024-12-01，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429bf869218d7
-/

namespace LocalLaw.«广东省».«珠海市».«珠海市前山河流域协同保护规定»

/- 原文
第一条　前山河流经珠海市和中山市，为了加强前山河流域的跨区域协同保护，保护水资源，防治水污染，改善水生态，保障水安全，促进生态文明建设和经济社会可持续发展，根据有关法律、法规，结合本市实际，制定本规定。
-/

/- 立法目的中的跨区域协同保护。将前山河流域作为跨区域协同保护的对象 -/
def qianshanBasinWithinPurposeRule (isQianshanBasin isCrossRegional : Bool) : Bool :=
  isQianshanBasin && isCrossRegional
theorem qianshanBasinWithinPurpose : qianshanBasinWithinPurposeRule true true = true := by decide
example : qianshanBasinWithinPurposeRule true true = true := by decide
example : qianshanBasinWithinPurposeRule false true = false := by decide

end LocalLaw.«广东省».«珠海市».«珠海市前山河流域协同保护规定»
