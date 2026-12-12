import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《江西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875
原文节选
第七条（节选）　任何单位和个人都有保护古树名木的义务，
并列主体义务核对
-/
def check_eebe8a9883e1_7 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护古树名木"⟩
theorem rule_eebe8a9883e1_7 (e : Evidence) (p : Party) :
    review check_eebe8a9883e1_7 e p = .excepted ↔ named check_eebe8a9883e1_7 p ∧
      (e check_eebe8a9883e1_7).scope = .yes ∧ (e check_eebe8a9883e1_7).exception p = .yes :=
  exception_iff check_eebe8a9883e1_7 e p
example : tests check_eebe8a9883e1_7 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第七条（节选）　单位和个人都有保护鄱阳湖生态经济区环境的义务，
并列主体义务核对
-/
def check_ec50cc93b5b7_7 : Rule := ⟨"单位和个人都有", .unit, .duty, "保护鄱阳湖生态经济区环境"⟩
theorem rule_ec50cc93b5b7_7 (e : Evidence) (p : Party) :
    review check_ec50cc93b5b7_7 e p = .excepted ↔ named check_ec50cc93b5b7_7 p ∧
      (e check_ec50cc93b5b7_7).scope = .yes ∧ (e check_ec50cc93b5b7_7).exception p = .yes :=
  exception_iff check_ec50cc93b5b7_7 e p
example : tests check_ec50cc93b5b7_7 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
