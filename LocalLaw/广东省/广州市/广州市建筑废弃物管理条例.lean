import Std

/- 《广州市建筑废弃物管理条例》
广州市人民代表大会常务委员会 · 索引公布日 2025-08-20，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
-/

namespace LocalLaw.«广东省».«广州市».«广州市建筑废弃物管理条例»

/- 原文
第二十三条　非许可类装饰装修废弃物除适用本条例运输、消纳、综合利用等规定外，还应当遵守本章规定。
-/

/- 全文。非许可装饰装修废弃物同时适用一般运输消纳综合利用规定及本章。 -/
def nonPermitRenovationWaste23 (renovationWaste nonPermitClass generalApplicableRules chapterSpecificRules : Bool) : Bool := renovationWaste && nonPermitClass && generalApplicableRules && chapterSpecificRules
theorem nonPermitRenovationWaste23Positive : nonPermitRenovationWaste23 true true true true = true := rfl
example : nonPermitRenovationWaste23 true true true true = true := rfl
example : nonPermitRenovationWaste23 true true true false = false := rfl

end LocalLaw.«广东省».«广州市».«广州市建筑废弃物管理条例»
