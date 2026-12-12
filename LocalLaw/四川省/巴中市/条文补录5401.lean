import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第六条（节选）　任何单位和个人都负有保护大气环境的义务，
并列主体义务核对
-/
def check_8e7a61b3b04c_6 : Rule := ⟨"任何单位和个人都负有", .unit, .duty, "保护大气环境"⟩
theorem rule_8e7a61b3b04c_6 (e : Evidence) (p : Party) :
    review check_8e7a61b3b04c_6 e p = .excepted ↔ named check_8e7a61b3b04c_6 p ∧
      (e check_8e7a61b3b04c_6).scope = .yes ∧ (e check_8e7a61b3b04c_6).exception p = .yes :=
  exception_iff check_8e7a61b3b04c_6 e p
example : tests check_8e7a61b3b04c_6 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第八条（节选）　一切单位和个人都有依法保护红军文物的义务，
并列主体义务核对
-/
def check_05d6aa0fa83f_8 : Rule := ⟨"一切单位和个人都有", .unit, .duty, "依法保护红军文物"⟩
theorem rule_05d6aa0fa83f_8 (e : Evidence) (p : Party) :
    review check_05d6aa0fa83f_8 e p = .excepted ↔ named check_05d6aa0fa83f_8 p ∧
      (e check_05d6aa0fa83f_8).scope = .yes ∧ (e check_05d6aa0fa83f_8).exception p = .yes :=
  exception_iff check_05d6aa0fa83f_8 e p
example : tests check_05d6aa0fa83f_8 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
