import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《铁岭莲花湖国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c6c975708f9
原文节选
第九条（节选）　任何单位和个人都有保护湿地公园自然生态环境、人文历史风貌和湿地公园设施的义务。
并列主体义务核对
-/
def check_09a088c37066_9 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护湿地公园自然生态环境、人文历史风貌和湿地公园设施"⟩
theorem rule_09a088c37066_9 (e : Evidence) (p : Party) :
    review check_09a088c37066_9 e p = .excepted ↔ named check_09a088c37066_9 p ∧
      (e check_09a088c37066_9).scope = .yes ∧ (e check_09a088c37066_9).exception p = .yes :=
  exception_iff check_09a088c37066_9 e p
example : tests check_09a088c37066_9 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
