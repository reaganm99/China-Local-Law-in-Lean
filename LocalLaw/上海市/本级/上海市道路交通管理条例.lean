import Std

/- 《上海市道路交通管理条例》
上海市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612852dc7f1285
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
-/

namespace LocalLaw.«上海市».«本级».«上海市道路交通管理条例»

/- 原文
第三十九条　本市外环线以内以及公安机关规定的其他区域为机动车禁鸣喇叭区域。
-/

/- 全文。外环线内与公安规定的其他区域禁鸣机动车喇叭。 -/
def hornRestrictionArea39 (insideOuterRing policeDesignatedOtherArea : Bool) : Bool := insideOuterRing || policeDesignatedOtherArea
theorem hornRestrictionArea39Positive : hornRestrictionArea39 false true = true := rfl
example : hornRestrictionArea39 false true = true := rfl
example : hornRestrictionArea39 false false = false := rfl

end LocalLaw.«上海市».«本级».«上海市道路交通管理条例»
