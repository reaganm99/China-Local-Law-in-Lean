import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第四十三条（节选）　任何单位和个人都有依法保护历史建筑和传统风貌建筑的义务，
并列主体义务核对
-/
def check_be1e75f810e4_43 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "依法保护历史建筑和传统风貌建筑"⟩
theorem rule_be1e75f810e4_43 (e : Evidence) (p : Party) :
    review check_be1e75f810e4_43 e p = .excepted ↔ named check_be1e75f810e4_43 p ∧
      (e check_be1e75f810e4_43).scope = .yes ∧ (e check_be1e75f810e4_43).exception p = .yes :=
  exception_iff check_be1e75f810e4_43 e p
example : tests check_be1e75f810e4_43 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
