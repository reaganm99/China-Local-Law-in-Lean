import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第五条（节选）　任何单位和个人都有遵守土地管理法律、法规的义务，
并列主体义务核对
-/
def check_1495b88b4382_5 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "遵守土地管理法律、法规"⟩
theorem rule_1495b88b4382_5 (e : Evidence) (p : Party) :
    review check_1495b88b4382_5 e p = .excepted ↔ named check_1495b88b4382_5 p ∧
      (e check_1495b88b4382_5).scope = .yes ∧ (e check_1495b88b4382_5).exception p = .yes :=
  exception_iff check_1495b88b4382_5 e p
example : tests check_1495b88b4382_5 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第五条（节选）　任何单位和个人不得利用文化设施从事法律、法规禁止的活动。
并列主体禁令核对
-/
def check_296539ecca20_5 : Rule := ⟨"任何单位和个人不得", .unit, .ban, "利用文化设施从事法律、法规禁止的活动"⟩
theorem rule_296539ecca20_5 (e : Evidence) (p : Party) :
    review check_296539ecca20_5 e p = .excepted ↔ named check_296539ecca20_5 p ∧
      (e check_296539ecca20_5).scope = .yes ∧ (e check_296539ecca20_5).exception p = .yes :=
  exception_iff check_296539ecca20_5 e p
example : tests check_296539ecca20_5 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第十二条（节选）　任何单位和个人均有预防森林火灾、报告森林火情的义务。
并列主体义务核对
-/
def check_c93d9065b1c4_12 : Rule := ⟨"任何单位和个人均有", .unit, .duty, "预防森林火灾、报告森林火情"⟩
theorem rule_c93d9065b1c4_12 (e : Evidence) (p : Party) :
    review check_c93d9065b1c4_12 e p = .excepted ↔ named check_c93d9065b1c4_12 p ∧
      (e check_c93d9065b1c4_12).scope = .yes ∧ (e check_c93d9065b1c4_12).exception p = .yes :=
  exception_iff check_c93d9065b1c4_12 e p
example : tests check_c93d9065b1c4_12 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文节选
第十条（节选）　任何组织和个人都有权举报并制止破坏、损毁、亵渎革命遗址的行为。
并列主体权利核对
-/
def check_7bb08f1a1c01_10 : Rule := ⟨"任何组织和个人都有权", .organization, .right, "举报并制止破坏、损毁、亵渎革命遗址的行为"⟩
theorem rule_7bb08f1a1c01_10 (e : Evidence) (p : Party) :
    review check_7bb08f1a1c01_10 e p = .excepted ↔ named check_7bb08f1a1c01_10 p ∧
      (e check_7bb08f1a1c01_10).scope = .yes ∧ (e check_7bb08f1a1c01_10).exception p = .yes :=
  exception_iff check_7bb08f1a1c01_10 e p
example : tests check_7bb08f1a1c01_10 =
    [.right, .differentParty, .right, .right, .right, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
