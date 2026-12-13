import Std

/- 《遵义市居家养老服务条例》
遵义市人民代表大会常务委员会 · 索引公布日 2026-10-08，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
-/

namespace LocalLaw.«贵州省».«遵义市».«遵义市居家养老服务条例»

/- 原文
第六条　村（居）民委员会应当发挥基层群众性自治组织作用，协助乡镇人民政府、街道办事处做好居家养老服务工作，定期探访独居、留守、失能、重残、退役军人、计划生育特殊家庭等居家老年人，掌握老年人基本情况，依法督促赡养人、扶养人履行赡养、扶养义务，反映居家老年人的服务需求，组织开展互助养老、志愿服务、文体娱乐等活动。
-/

/- 居家养老定期探访。村居民委员会对独居、留守、失能、重残、退役军人或计划生育特殊家庭等居家老年人承担定期探访。 -/
def elderVisitRequired (homeOlder alone leftBehind disabled severelyDisabled veteran specialFamily : Bool) : Bool := homeOlder && (alone || leftBehind || disabled || severelyDisabled || veteran || specialFamily)

theorem elderVisitRequiredTest : elderVisitRequired true true false false false false false = true := by decide

example : elderVisitRequired true true false false false false false = true := by decide
example : elderVisitRequired false true false false false false false = false := by decide

end LocalLaw.«贵州省».«遵义市».«遵义市居家养老服务条例»
