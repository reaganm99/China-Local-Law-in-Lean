import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第五条（节选）　任何单位和个人都有保护地质公园自然资源和生态环境的义务，
并列主体义务核对
-/
def check_c8471662bcb3_5 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护地质公园自然资源和生态环境"⟩
theorem rule_c8471662bcb3_5 (e : Evidence) (p : Party) :
    review check_c8471662bcb3_5 e p = .excepted ↔ named check_c8471662bcb3_5 p ∧
      (e check_c8471662bcb3_5).scope = .yes ∧ (e check_c8471662bcb3_5).exception p = .yes :=
  exception_iff check_c8471662bcb3_5 e p
example : tests check_c8471662bcb3_5 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
