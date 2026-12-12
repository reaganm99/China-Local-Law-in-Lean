import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文节选
第六条（节选）　任何单位和个人有预防森林火灾、报告森林火情的义务。
并列主体义务核对
-/
def check_0fb1064fbee3_6 : Rule := ⟨"任何单位和个人有", .unit, .duty, "预防森林火灾、报告森林火情"⟩
theorem rule_0fb1064fbee3_6 (e : Evidence) (p : Party) :
    review check_0fb1064fbee3_6 e p = .excepted ↔ named check_0fb1064fbee3_6 p ∧
      (e check_0fb1064fbee3_6).scope = .yes ∧ (e check_0fb1064fbee3_6).exception p = .yes :=
  exception_iff check_0fb1064fbee3_6 e p
example : tests check_0fb1064fbee3_6 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
