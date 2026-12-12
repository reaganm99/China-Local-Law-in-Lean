import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文节选
第七条（节选）　任何单位和个人都有保护大气环境的义务，
并列主体义务核对
-/
def check_d3d6930a6fa9_7 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护大气环境"⟩
theorem rule_d3d6930a6fa9_7 (e : Evidence) (p : Party) :
    review check_d3d6930a6fa9_7 e p = .excepted ↔ named check_d3d6930a6fa9_7 p ∧
      (e check_d3d6930a6fa9_7).scope = .yes ∧ (e check_d3d6930a6fa9_7).exception p = .yes :=
  exception_iff check_d3d6930a6fa9_7 e p
example : tests check_d3d6930a6fa9_7 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
