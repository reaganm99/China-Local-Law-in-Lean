import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文节选
第十二条（节选）　任何单位和个人都有保护水库水质的义务，
并列主体义务核对
-/
def check_1f6e60c8bd0c_12 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护水库水质"⟩
theorem rule_1f6e60c8bd0c_12 (e : Evidence) (p : Party) :
    review check_1f6e60c8bd0c_12 e p = .excepted ↔ named check_1f6e60c8bd0c_12 p ∧
      (e check_1f6e60c8bd0c_12).scope = .yes ∧ (e check_1f6e60c8bd0c_12).exception p = .yes :=
  exception_iff check_1f6e60c8bd0c_12 e p
example : tests check_1f6e60c8bd0c_12 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
