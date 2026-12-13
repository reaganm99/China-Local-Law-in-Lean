import Std

/- 《郑州市城市园林绿化条例》
郑州市人民代表大会常务委员会 · 索引公布日 2024-10-16，施行日 2024-10-16
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市城市园林绿化条例»

/- 原文
第十三条　在城市国有土地上建设道路防护绿地和居住区以外的公园绿地，建设用地由市、县（市）、上街区人民政府采取划拨方式供应。
-/

/- 全文。城市国有土地建道路防护绿地或居住区外公园时，由法定地方政府划拨。 -/
def greenLandAllocation13 (stateOwnedUrban landForRoadProtection parkOutsideResidential cityCountyOrShangjie allocation : Bool) : Bool := stateOwnedUrban && (landForRoadProtection || parkOutsideResidential) && cityCountyOrShangjie && allocation
theorem greenLandAllocation13Positive : greenLandAllocation13 true false true true true = true := rfl
example : greenLandAllocation13 true false true true true = true := rfl
example : greenLandAllocation13 true false true true false = false := rfl

/- 原文
第三十四条　加强绿化植物的病虫害防治，推广生物防治技术，建立虫情、病情、疫情测报、防治制度。
严格执行苗木、种子检疫制度。引进的种子、苗木应当按规定经植物检疫部门检疫，未经检疫或者检疫不合格的，不得引进、种植。
-/

/- 第二款行政准入。引进种子苗木须由植物检疫部门检疫，未经或不合格不得引进种植。 -/
def plantQuarantineGate34 (introducedSeedsOrSaplings competentAgency checked passed : Bool) : Bool := introducedSeedsOrSaplings && competentAgency && checked && passed
theorem plantQuarantineGate34Positive : plantQuarantineGate34 true true true true = true := rfl
example : plantQuarantineGate34 true true true true = true := rfl
example : plantQuarantineGate34 true true true false = false := rfl

end LocalLaw.«河南省».«郑州市».«郑州市城市园林绿化条例»
