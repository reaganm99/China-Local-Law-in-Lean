import Std

/- 《贵阳市环城林带建设保护办法》
贵阳市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655c2e181d7f
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市环城林带建设保护办法»

/- 原文
第十六条　发现森林病虫害应当向当地森林植物检疫机构报告，林权所有者、使用者应当及时除治，防止蔓延。
-/

/- 报告和行政义务。发现病虫害须报告当地检疫机构，林权所有者或使用者及时治理。 -/
def forestPestNotification16 (pestDiscovered reportedToLocalQuarantine forestOwner forestUser timelyRemediation : Bool) : Bool := pestDiscovered && reportedToLocalQuarantine && (forestOwner || forestUser) && timelyRemediation
theorem forestPestNotification16Positive : forestPestNotification16 true true false true true = true := rfl
example : forestPestNotification16 true true false true true = true := rfl
example : forestPestNotification16 true false false true true = false := rfl

end LocalLaw.«贵州省».«贵阳市».«贵阳市环城林带建设保护办法»
