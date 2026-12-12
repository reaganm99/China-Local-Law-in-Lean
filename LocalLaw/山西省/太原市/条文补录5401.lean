import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第九条（节选）　单位和个人有保护树木花草以及城市绿化设施的义务，
并列主体义务核对
-/
def check_c2ddfae5d921_9 : Rule := ⟨"单位和个人有", .unit, .duty, "保护树木花草以及城市绿化设施"⟩
theorem rule_c2ddfae5d921_9 (e : Evidence) (p : Party) :
    review check_c2ddfae5d921_9 e p = .excepted ↔ named check_c2ddfae5d921_9 p ∧
      (e check_c2ddfae5d921_9).scope = .yes ∧ (e check_c2ddfae5d921_9).exception p = .yes :=
  exception_iff check_c2ddfae5d921_9 e p
example : tests check_c2ddfae5d921_9 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《太原市晋祠保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2777e30d0eae
原文节选
第六条（节选）　单位和个人都有保护晋祠的义务，
并列主体义务核对
-/
def check_b1be7eda5f05_6 : Rule := ⟨"单位和个人都有", .unit, .duty, "保护晋祠"⟩
theorem rule_b1be7eda5f05_6 (e : Evidence) (p : Party) :
    review check_b1be7eda5f05_6 e p = .excepted ↔ named check_b1be7eda5f05_6 p ∧
      (e check_b1be7eda5f05_6).scope = .yes ∧ (e check_b1be7eda5f05_6).exception p = .yes :=
  exception_iff check_b1be7eda5f05_6 e p
example : tests check_b1be7eda5f05_6 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第二十条（节选）　任何单位和个人不准制作、销售丧葬迷信用品。
并列主体禁令核对
-/
def check_da2ff37411b1_20 : Rule := ⟨"任何单位和个人不准", .unit, .ban, "制作、销售丧葬迷信用品"⟩
theorem rule_da2ff37411b1_20 (e : Evidence) (p : Party) :
    review check_da2ff37411b1_20 e p = .excepted ↔ named check_da2ff37411b1_20 p ∧
      (e check_da2ff37411b1_20).scope = .yes ∧ (e check_da2ff37411b1_20).exception p = .yes :=
  exception_iff check_da2ff37411b1_20 e p
example : tests check_da2ff37411b1_20 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
