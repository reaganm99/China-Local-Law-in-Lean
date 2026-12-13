import Std

/- 《银川市建筑垃圾管理条例》
银川市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市建筑垃圾管理条例»

/- 原文
第二十二条　建筑垃圾消纳场不得消纳工业垃圾、生活垃圾、易燃易爆和有毒有害垃圾或者其他危险废弃物。
-/

/- 全文。建筑垃圾消纳场不得接收所列工业、生活、易燃易爆、有毒有害及其他危险废弃物。 -/
def constructionSiteWasteBan22 (constructionDisposalSite industrial household inflammableExplosive toxicHarmful otherHazardous : Bool) : Bool := constructionDisposalSite && (industrial || household || inflammableExplosive || toxicHarmful || otherHazardous)
theorem constructionSiteWasteBan22Positive : constructionSiteWasteBan22 true false false true false false = true := rfl
example : constructionSiteWasteBan22 true false false true false false = true := rfl
example : constructionSiteWasteBan22 false true true true true true = false := rfl

end LocalLaw.«宁夏回族自治区».«银川市».«银川市建筑垃圾管理条例»
