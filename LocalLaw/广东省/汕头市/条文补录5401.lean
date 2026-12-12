import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《汕头市旅游资源保护和开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3
原文节选
第二十四条（节选）　任何单位和个人都有保护旅游资源的义务，
并列主体义务核对
-/
def check_80080adb45c9_24 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护旅游资源"⟩
theorem rule_80080adb45c9_24 (e : Evidence) (p : Party) :
    review check_80080adb45c9_24 e p = .excepted ↔ named check_80080adb45c9_24 p ∧
      (e check_80080adb45c9_24).scope = .yes ∧ (e check_80080adb45c9_24).exception p = .yes :=
  exception_iff check_80080adb45c9_24 e p
example : tests check_80080adb45c9_24 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
