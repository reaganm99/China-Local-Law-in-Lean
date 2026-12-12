import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《海口市革命历史文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a
原文节选
第十四条（节选）　任何单位和个人都有依法保护革命历史文化以及革命历史文化遗存的义务，
并列主体义务核对
-/
def check_b695aa2c037e_14 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "依法保护革命历史文化以及革命历史文化遗存"⟩
theorem rule_b695aa2c037e_14 (e : Evidence) (p : Party) :
    review check_b695aa2c037e_14 e p = .excepted ↔ named check_b695aa2c037e_14 p ∧
      (e check_b695aa2c037e_14).scope = .yes ∧ (e check_b695aa2c037e_14).exception p = .yes :=
  exception_iff check_b695aa2c037e_14 e p
example : tests check_b695aa2c037e_14 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
