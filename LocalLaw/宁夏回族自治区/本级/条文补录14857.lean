import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第三十二条（节选）　任何单位和个人都有保护测量标志的义务，
并列主体义务核对
-/
def check_2ddb56b6a1aa_32 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护测量标志"⟩
theorem rule_2ddb56b6a1aa_32 (e : Evidence) (p : Party) :
    review check_2ddb56b6a1aa_32 e p = .excepted ↔ named check_2ddb56b6a1aa_32 p ∧
      (e check_2ddb56b6a1aa_32).scope = .yes ∧ (e check_2ddb56b6a1aa_32).exception p = .yes :=
  exception_iff check_2ddb56b6a1aa_32 e p
example : tests check_2ddb56b6a1aa_32 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
