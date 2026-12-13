import Std

/- 《亳州市湿地保护条例》
亳州市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08508259d3791
-/

namespace LocalLaw.«安徽省».«亳州市».«亳州市湿地保护条例»

/- 原文
第二条　本条例适用于本市行政区域内湿地保护、利用、修复以及相关管理活动。
本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，但是水田以及用于养殖的人工的水域和滩涂除外。
河道、水库、饮用水水源保护区等湿地保护、利用及相关管理活动，还应当适用有关法律法规的规定。
-/

/- 第一款的地域及活动适用范围，预设对象依法属于湿地。本市行政区域内的湿地保护、利用、修复及相关管理活动适用本条例。 -/
def withinWetlandOrdinanceScope
    (withinCity protection use restoration relatedManagement : Bool) : Bool :=
  withinCity && (protection || use || restoration || relatedManagement)

theorem outsideCityNotCoveredByFirstParagraph (protection use restoration relatedManagement : Bool) :
    withinWetlandOrdinanceScope false protection use restoration relatedManagement = false := by
  rfl

example : withinWetlandOrdinanceScope true false false false true = true := by decide
example : withinWetlandOrdinanceScope true false false false false = false := by decide

end LocalLaw.«安徽省».«亳州市».«亳州市湿地保护条例»
