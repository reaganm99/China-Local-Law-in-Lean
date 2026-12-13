import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第七条（节选）　任何单位和个人有保护自然环境和自然资源的义务，
并列主体义务核对
-/
def check_8c2a5e439b99_7 : Rule := ⟨"任何单位和个人有", .unit, .duty, "保护自然环境和自然资源"⟩
theorem rule_8c2a5e439b99_7 (e : Evidence) (p : Party) :
    review check_8c2a5e439b99_7 e p = .excepted ↔ named check_8c2a5e439b99_7 p ∧
      (e check_8c2a5e439b99_7).scope = .yes ∧ (e check_8c2a5e439b99_7).exception p = .yes :=
  exception_iff check_8c2a5e439b99_7 e p
example : tests check_8c2a5e439b99_7 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
