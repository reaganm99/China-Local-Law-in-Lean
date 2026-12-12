import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第六条（节选）　任何单位和个人有保护水利工程的义务，
并列主体义务核对
-/
def check_f40b13485c62_6 : Rule := ⟨"任何单位和个人有", .unit, .duty, "保护水利工程"⟩
theorem rule_f40b13485c62_6 (e : Evidence) (p : Party) :
    review check_f40b13485c62_6 e p = .excepted ↔ named check_f40b13485c62_6 p ∧
      (e check_f40b13485c62_6).scope = .yes ∧ (e check_f40b13485c62_6).exception p = .yes :=
  exception_iff check_f40b13485c62_6 e p
example : tests check_f40b13485c62_6 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第九条（节选）　单位和个人有保护邮政设施、维护邮政通信安全畅通的义务，
并列主体义务核对
-/
def check_0d2d1d5d9e34_9 : Rule := ⟨"单位和个人有", .unit, .duty, "保护邮政设施、维护邮政通信安全畅通"⟩
theorem rule_0d2d1d5d9e34_9 (e : Evidence) (p : Party) :
    review check_0d2d1d5d9e34_9 e p = .excepted ↔ named check_0d2d1d5d9e34_9 p ∧
      (e check_0d2d1d5d9e34_9).scope = .yes ∧ (e check_0d2d1d5d9e34_9).exception p = .yes :=
  exception_iff check_0d2d1d5d9e34_9 e p
example : tests check_0d2d1d5d9e34_9 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
