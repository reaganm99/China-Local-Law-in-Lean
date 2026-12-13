import Std

/- 《贵阳市青岩古镇保护条例》
贵阳市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市青岩古镇保护条例»

/- 原文
第二十九条　青岩古镇消防设施的建设和维护经费，由市和花溪区的财政拨款予以足额保障。
-/

/- 全文。市及花溪区财政足额保障青岩古镇消防设施建设维护。 -/
def qingyanFireFacilityFunding29 (qingyanFireFacility construction maintenance cityFiscal huaxiFiscal fullyFunded : Bool) : Bool := qingyanFireFacility && (construction || maintenance) && cityFiscal && huaxiFiscal && fullyFunded
theorem qingyanFireFacilityFunding29Positive : qingyanFireFacilityFunding29 true false true true true true = true := rfl
example : qingyanFireFacilityFunding29 true false true true true true = true := rfl
example : qingyanFireFacilityFunding29 true false true true true false = false := rfl

end LocalLaw.«贵州省».«贵阳市».«贵阳市青岩古镇保护条例»
