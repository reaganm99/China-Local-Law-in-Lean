import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第九条（节选）　单位和个人有保护古树名木的义务，
并列主体义务核对
-/
def check_b4d576b45b1a_9 : Rule := ⟨"单位和个人有", .unit, .duty, "保护古树名木"⟩
theorem rule_b4d576b45b1a_9 (e : Evidence) (p : Party) :
    review check_b4d576b45b1a_9 e p = .excepted ↔ named check_b4d576b45b1a_9 p ∧
      (e check_b4d576b45b1a_9).scope = .yes ∧ (e check_b4d576b45b1a_9).exception p = .yes :=
  exception_iff check_b4d576b45b1a_9 e p
example : tests check_b4d576b45b1a_9 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第九条（节选）　任何单位和个人都有保护土壤、防止土壤污染的义务。
并列主体义务核对
-/
def check_bc2c28dcaf05_9 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护土壤、防止土壤污染"⟩
theorem rule_bc2c28dcaf05_9 (e : Evidence) (p : Party) :
    review check_bc2c28dcaf05_9 e p = .excepted ↔ named check_bc2c28dcaf05_9 p ∧
      (e check_bc2c28dcaf05_9).scope = .yes ∧ (e check_bc2c28dcaf05_9).exception p = .yes :=
  exception_iff check_bc2c28dcaf05_9 e p
example : tests check_bc2c28dcaf05_9 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
