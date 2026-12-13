import Std

/- 《青岛市教育督导条例》
青岛市人民代表大会常务委员会 · 索引公布日 2023-05-30，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市教育督导条例»

/- 原文
第十五条　符合条件的督学，按照相应专业技术职称管理规定晋升职称，其承担的教育督导工作计入教育教学工作量。
-/

/- 全文。符合条件的督学依职称规则晋升，督导工作计入教学工作量。 -/
def inspectorPromotion15 (qualifiedInspector professionalTitleRules supervisionHoursCounted : Bool) : Bool := qualifiedInspector && professionalTitleRules && supervisionHoursCounted
theorem inspectorPromotion15Positive : inspectorPromotion15 true true true = true := rfl
example : inspectorPromotion15 true true true = true := rfl
example : inspectorPromotion15 true true false = false := rfl

end LocalLaw.«山东省».«青岛市».«青岛市教育督导条例»
