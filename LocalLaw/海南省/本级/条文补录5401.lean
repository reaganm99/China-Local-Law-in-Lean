import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文节选
第八条（节选）　任何单位和个人都有保护古树名木的义务，
并列主体义务核对
-/
def check_615757c8efba_8 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护古树名木"⟩
theorem rule_615757c8efba_8 (e : Evidence) (p : Party) :
    review check_615757c8efba_8 e p = .excepted ↔ named check_615757c8efba_8 p ∧
      (e check_615757c8efba_8).scope = .yes ∧ (e check_615757c8efba_8).exception p = .yes :=
  exception_iff check_615757c8efba_8 e p
example : tests check_615757c8efba_8 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第三条（节选）　任何单位和个人均有义务参加爱国卫生活动。
并列主体义务核对
-/
def check_1e8dbf9f5a46_3 : Rule := ⟨"任何单位和个人均有义务", .unit, .duty, "参加爱国卫生活动"⟩
theorem rule_1e8dbf9f5a46_3 (e : Evidence) (p : Party) :
    review check_1e8dbf9f5a46_3 e p = .excepted ↔ named check_1e8dbf9f5a46_3 p ∧
      (e check_1e8dbf9f5a46_3).scope = .yes ∧ (e check_1e8dbf9f5a46_3).exception p = .yes :=
  exception_iff check_1e8dbf9f5a46_3 e p
example : tests check_1e8dbf9f5a46_3 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
