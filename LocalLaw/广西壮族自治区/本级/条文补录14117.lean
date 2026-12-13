import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第五条（节选）　任何单位和个人都有保护农业环境的义务，
并列主体义务核对
-/
def check_38c2bb4ab0e1_5 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护农业环境"⟩
theorem rule_38c2bb4ab0e1_5 (e : Evidence) (p : Party) :
    review check_38c2bb4ab0e1_5 e p = .excepted ↔ named check_38c2bb4ab0e1_5 p ∧
      (e check_38c2bb4ab0e1_5).scope = .yes ∧ (e check_38c2bb4ab0e1_5).exception p = .yes :=
  exception_iff check_38c2bb4ab0e1_5 e p
example : tests check_38c2bb4ab0e1_5 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第八条（节选）　任何单位和个人都有保护古树名木的义务，
并列主体义务核对
-/
def check_84cb87b14cc1_8 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护古树名木"⟩
theorem rule_84cb87b14cc1_8 (e : Evidence) (p : Party) :
    review check_84cb87b14cc1_8 e p = .excepted ↔ named check_84cb87b14cc1_8 p ∧
      (e check_84cb87b14cc1_8).scope = .yes ∧ (e check_84cb87b14cc1_8).exception p = .yes :=
  exception_iff check_84cb87b14cc1_8 e p
example : tests check_84cb87b14cc1_8 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
