import Std

/- 《海南藏族自治州水库库区管理条例》
海南藏族自治州人民代表大会 · 索引公布日 2026-08-20，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f
-/

namespace LocalLaw.«青海省».«海南藏族自治州».«海南藏族自治州水库库区管理条例»

/- 原文
第一条　为了加强水库库区管理和保护，保障人民生命财产安全，维护水库库区生态环境，合理开发利用水库库区资源，推动经济社会高质量、可持续发展，根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国黄河保护法》等法律、法规，结合自治州实际，制定本条例。
-/

/- 立法目的。条例同时涵盖安全保障与库区生态维护目的。 -/
def reservoirPurposes (protectSafety protectEcology : Bool) : Bool :=
  protectSafety && protectEcology

theorem reservoirPurposesNeedEcologicalProtection (safety : Bool) :
    reservoirPurposes safety false = false := by
  cases safety <;> rfl

example : reservoirPurposes true true = true := rfl
example : reservoirPurposes true false = false := rfl

/- 原文
第十六条　水库集水区域所在地的县、乡（镇）人民政府应当推广使用绿色、高效农业生产技术，科学合理施用化肥、农药，提高农业废弃物综合利用率，防治农业面源污染。
-/

/- 库区集水区域农业治理。集水区域所在地的县政府和乡镇政府均承担推广绿色高效农业技术的职责。 -/
def greenAgriculturePromotionDuty (inCatchment county township : Bool) : Bool :=
  inCatchment && (county || township)

theorem localCountyPromotesGreenAgriculture (township : Bool) :
    greenAgriculturePromotionDuty true true township = true := rfl

example : greenAgriculturePromotionDuty true false true = true := rfl
example : greenAgriculturePromotionDuty false true false = false := rfl

end LocalLaw.«青海省».«海南藏族自治州».«海南藏族自治州水库库区管理条例»
