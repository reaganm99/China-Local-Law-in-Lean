import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《重庆市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4ac2e73e0669
原文节选
第十二条（节选）　任何单位和个人不得对市人民政府规定禁止免疫的病种实施免疫。
并列主体禁令核对
-/
def check_366746c519ba_12 : Rule := ⟨"任何单位和个人不得", .unit, .ban, "对市人民政府规定禁止免疫的病种实施免疫"⟩
theorem rule_366746c519ba_12 (e : Evidence) (p : Party) :
    review check_366746c519ba_12 e p = .excepted ↔ named check_366746c519ba_12 p ∧
      (e check_366746c519ba_12).scope = .yes ∧ (e check_366746c519ba_12).exception p = .yes :=
  exception_iff check_366746c519ba_12 e p
example : tests check_366746c519ba_12 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第六条（节选）　任何单位和个人都有保护防汛抗旱设施和依法参与防汛抗旱与抢险救灾工作的义务。
并列主体义务核对
-/
def check_fc6ab9ce9327_6 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护防汛抗旱设施和依法参与防汛抗旱与抢险救灾工作"⟩
theorem rule_fc6ab9ce9327_6 (e : Evidence) (p : Party) :
    review check_fc6ab9ce9327_6 e p = .excepted ↔ named check_fc6ab9ce9327_6 p ∧
      (e check_fc6ab9ce9327_6).scope = .yes ∧ (e check_fc6ab9ce9327_6).exception p = .yes :=
  exception_iff check_fc6ab9ce9327_6 e p
example : tests check_fc6ab9ce9327_6 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
