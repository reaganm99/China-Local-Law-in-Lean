import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第八条（节选）　一切单位和个人都有保护白洋淀上游生态环境的义务，
并列主体义务核对
-/
def check_78435a9a53f3_8 : Rule := ⟨"一切单位和个人都有", .unit, .duty, "保护白洋淀上游生态环境"⟩
theorem rule_78435a9a53f3_8 (e : Evidence) (p : Party) :
    review check_78435a9a53f3_8 e p = .excepted ↔ named check_78435a9a53f3_8 p ∧
      (e check_78435a9a53f3_8).scope = .yes ∧ (e check_78435a9a53f3_8).exception p = .yes :=
  exception_iff check_78435a9a53f3_8 e p
example : tests check_78435a9a53f3_8 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
