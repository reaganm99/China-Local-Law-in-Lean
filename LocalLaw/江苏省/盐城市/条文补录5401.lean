import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第九条（节选）　任何组织和个人都有保护革命遗址和纪念设施的义务，
并列主体义务核对
-/
def check_5af94f86c7f5_9 : Rule := ⟨"任何组织和个人都有", .organization, .duty, "保护革命遗址和纪念设施"⟩
theorem rule_5af94f86c7f5_9 (e : Evidence) (p : Party) :
    review check_5af94f86c7f5_9 e p = .excepted ↔ named check_5af94f86c7f5_9 p ∧
      (e check_5af94f86c7f5_9).scope = .yes ∧ (e check_5af94f86c7f5_9).exception p = .yes :=
  exception_iff check_5af94f86c7f5_9 e p
example : tests check_5af94f86c7f5_9 =
    [.performed, .differentParty, .missing, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
