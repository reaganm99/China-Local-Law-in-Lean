import Std

/- 《南宁市西津国家湿地公园保护条例》
南宁市人民代表大会常务委员会 · 索引公布日 2021-08-06，施行日 2021-08-06
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市西津国家湿地公园保护条例»

/- 原文
第二十六条　在保护范围内开展农业生产活动，应当使用高效低毒的药剂，采取自然生态的综合防治措施。
-/

/- 范围与合规条件。保护范围内农业生产须合乎高效低毒及自然生态综合防治两项要求。 -/
def wetlandAgricultureRequirement26 (insideProtectedPark agriculturalProduction highEfficiencyLowToxicity integratedEcologicalMeasures : Bool) : Bool := insideProtectedPark && agriculturalProduction && highEfficiencyLowToxicity && integratedEcologicalMeasures
theorem wetlandAgricultureRequirement26Positive : wetlandAgricultureRequirement26 true true true true = true := rfl
example : wetlandAgricultureRequirement26 true true true true = true := rfl
example : wetlandAgricultureRequirement26 true true false true = false := rfl

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市西津国家湿地公园保护条例»
