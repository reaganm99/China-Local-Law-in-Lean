import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第八条（节选）　任何单位和个人有享受良好的市容环境的权利和维护城市容貌的义务，
并列主体义务核对
-/
def check_14f988fc7124_8 : Rule := ⟨"任何单位和个人有", .unit, .duty, "享受良好的市容环境的权利和维护城市容貌"⟩
theorem rule_14f988fc7124_8 (e : Evidence) (p : Party) :
    review check_14f988fc7124_8 e p = .excepted ↔ named check_14f988fc7124_8 p ∧
      (e check_14f988fc7124_8).scope = .yes ∧ (e check_14f988fc7124_8).exception p = .yes :=
  exception_iff check_14f988fc7124_8 e p
example : tests check_14f988fc7124_8 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
