import Std

/- 《武汉市禁止生产销售使用含磷洗涤用品规定》
武汉市人民代表大会常务委员会 · 索引公布日 2017-12-29，施行日 2018-02-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6155784201615685f4410217
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市禁止生产销售使用含磷洗涤用品规定»

/- 原文
第八条　在本市销售的无磷洗涤用品，应当在产品包装的显著位置标注"无磷"标识。
-/

/- 全文。本市销售无磷洗涤用品须在包装显著位置标注无磷。 -/
def detergentLabelCompliance8 (soldInCity phosphateFree packaging prominent labelPhosphateFree : Bool) : Bool := soldInCity && phosphateFree && packaging && prominent && labelPhosphateFree
theorem detergentLabelCompliance8Positive : detergentLabelCompliance8 true true true true true = true := rfl
example : detergentLabelCompliance8 true true true true true = true := rfl
example : detergentLabelCompliance8 true true true false true = false := rfl

end LocalLaw.«湖北省».«武汉市».«武汉市禁止生产销售使用含磷洗涤用品规定»
