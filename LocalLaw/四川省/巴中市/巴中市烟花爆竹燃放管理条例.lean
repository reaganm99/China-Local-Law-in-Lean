import Std

/- 《巴中市烟花爆竹燃放管理条例》
巴中市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047817a3e3731
-/

namespace LocalLaw.«四川省».«巴中市».«巴中市烟花爆竹燃放管理条例»

/- 原文
第一条　为了加强烟花爆竹燃放管理，减少空气污染和噪声扰民，保障公共安全和人身安全、财产安全，根据《中华人民共和国生态环境法典》、《烟花爆竹安全管理条例》等法律法规，结合巴中市实际，制定本条例。
-/

/- 立法目的。立法目的涵盖减少污染、扰民和保障安全。 -/
def addressesStatutoryAimRule (airPollution noise publicSafety personalSafety propertySafety : Bool) : Bool := airPollution || noise || publicSafety || personalSafety || propertySafety

theorem addressesStatutoryAim : addressesStatutoryAimRule false true false false false = true := by decide
example : addressesStatutoryAimRule false true false false false = true := by decide
example : addressesStatutoryAimRule false false false false false = false := by decide

/- 原文
第十二条　任何单位和个人发现有违反本条例禁止行为的，有权向公安机关或者其他监督管理部门举报。有关部门接到举报后应当对相关举报及时查处，将查处结果答复举报人，并对举报人的信息予以保密。
-/

/- 举报处理。有关部门收到相关举报后履行查处、答复、保密义务。 -/
def properlyHandlesReportRule (received timely reply confidential : Bool) : Bool := received && timely && reply && confidential

theorem properlyHandlesReport : properlyHandlesReportRule true true true true = true := by decide
example : properlyHandlesReportRule true true true true = true := by decide
example : properlyHandlesReportRule true true true false = false := by decide

/- 原文
第十九条　本条例自2022年1月1日起施行。
-/

/- 说明：原文施行日期。用原文日期比较，不判断现行效力。 -/
def reachesStart (ymd : Nat) : Bool := decide (20220101 ≤ ymd)

theorem onStartDate : reachesStart 20220101 = true := by decide
example : reachesStart 20220101 = true := by decide
example : reachesStart 20211231 = false := by decide

end LocalLaw.«四川省».«巴中市».«巴中市烟花爆竹燃放管理条例»
