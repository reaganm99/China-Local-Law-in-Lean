import Std

/- 《福州市寿山石雕刻技艺保护规定》
福州市人民代表大会常务委员会 · 索引公布日 2021-12-22，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08b162961bd3
-/

namespace LocalLaw.«福建省».«福州市».«福州市寿山石雕刻技艺保护规定»

/- 原文
第十七条　市市场监督管理行政主管部门应当依法开展"寿山石雕"地理标志证明商标专用权保护工作。
-/

/- 全文。市市场监管部门依法保护寿山石雕地理标志证明商标专用权。 -/
def shoushanMarkProtection17 (cityMarketRegulator shoushanStoneCarving certificationGeographicalMark exclusiveRight : Bool) : Bool := cityMarketRegulator && shoushanStoneCarving && certificationGeographicalMark && exclusiveRight
theorem shoushanMarkProtection17Positive : shoushanMarkProtection17 true true true true = true := rfl
example : shoushanMarkProtection17 true true true true = true := rfl
example : shoushanMarkProtection17 true false true true = false := rfl

end LocalLaw.«福建省».«福州市».«福州市寿山石雕刻技艺保护规定»
