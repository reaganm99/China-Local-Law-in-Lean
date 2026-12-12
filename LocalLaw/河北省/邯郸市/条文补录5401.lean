import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第八条（节选）　单位和个人都有依法使用市政设施的权利和爱护市政设施的义务，
并列主体义务核对
-/
def check_5357dddde63f_8 : Rule := ⟨"单位和个人都有", .unit, .duty, "依法使用市政设施的权利和爱护市政设施"⟩
theorem rule_5357dddde63f_8 (e : Evidence) (p : Party) :
    review check_5357dddde63f_8 e p = .excepted ↔ named check_5357dddde63f_8 p ∧
      (e check_5357dddde63f_8).scope = .yes ∧ (e check_5357dddde63f_8).exception p = .yes :=
  exception_iff check_5357dddde63f_8 e p
example : tests check_5357dddde63f_8 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
