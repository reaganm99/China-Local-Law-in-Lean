import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《滨州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245e85586b3c
原文节选
第四条（节选）　任何单位和个人都有防治扬尘污染、保护环境的义务；
并列主体义务核对
-/
def check_1135f33da792_4 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "防治扬尘污染、保护环境"⟩
theorem rule_1135f33da792_4 (e : Evidence) (p : Party) :
    review check_1135f33da792_4 e p = .excepted ↔ named check_1135f33da792_4 p ∧
      (e check_1135f33da792_4).scope = .yes ∧ (e check_1135f33da792_4).exception p = .yes :=
  exception_iff check_1135f33da792_4 e p
example : tests check_1135f33da792_4 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第七条（节选）　任何单位和个人都有保护海岸带生态环境的义务，
并列主体义务核对
-/
def check_f21cdff5701b_7 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护海岸带生态环境"⟩
theorem rule_f21cdff5701b_7 (e : Evidence) (p : Party) :
    review check_f21cdff5701b_7 e p = .excepted ↔ named check_f21cdff5701b_7 p ∧
      (e check_f21cdff5701b_7).scope = .yes ∧ (e check_f21cdff5701b_7).exception p = .yes :=
  exception_iff check_f21cdff5701b_7 e p
example : tests check_f21cdff5701b_7 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
