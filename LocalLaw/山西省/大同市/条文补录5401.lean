import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第三十六条（节选）　任何单位和个人都有爱护农村公路、公路用地及公路附属设施的义务，
并列主体义务核对
-/
def check_fdc9dd0261d6_36 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "爱护农村公路、公路用地及公路附属设施"⟩
theorem rule_fdc9dd0261d6_36 (e : Evidence) (p : Party) :
    review check_fdc9dd0261d6_36 e p = .excepted ↔ named check_fdc9dd0261d6_36 p ∧
      (e check_fdc9dd0261d6_36).scope = .yes ∧ (e check_fdc9dd0261d6_36).exception p = .yes :=
  exception_iff check_fdc9dd0261d6_36 e p
example : tests check_fdc9dd0261d6_36 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文节选
第六条（节选）　任何单位和个人都有保护树木花草和绿化设施的义务，
并列主体义务核对
-/
def check_5b060620975d_6 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护树木花草和绿化设施"⟩
theorem rule_5b060620975d_6 (e : Evidence) (p : Party) :
    review check_5b060620975d_6 e p = .excepted ↔ named check_5b060620975d_6 p ∧
      (e check_5b060620975d_6).scope = .yes ∧ (e check_5b060620975d_6).exception p = .yes :=
  exception_iff check_5b060620975d_6 e p
example : tests check_5b060620975d_6 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《大同市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
原文节选
第七条（节选）　任何单位和个人都有节约、保护水资源的义务。
并列主体义务核对
-/
def check_479b0ee48358_7 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "节约、保护水资源"⟩
theorem rule_479b0ee48358_7 (e : Evidence) (p : Party) :
    review check_479b0ee48358_7 e p = .excepted ↔ named check_479b0ee48358_7 p ∧
      (e check_479b0ee48358_7).scope = .yes ∧ (e check_479b0ee48358_7).exception p = .yes :=
  exception_iff check_479b0ee48358_7 e p
example : tests check_479b0ee48358_7 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文节选
第七条（节选）　任何单位和个人均有保护河道和参加防汛、抗洪、抢险的义务。
并列主体义务核对
-/
def check_3d83fec97de0_7 : Rule := ⟨"任何单位和个人均有", .unit, .duty, "保护河道和参加防汛、抗洪、抢险"⟩
theorem rule_3d83fec97de0_7 (e : Evidence) (p : Party) :
    review check_3d83fec97de0_7 e p = .excepted ↔ named check_3d83fec97de0_7 p ∧
      (e check_3d83fec97de0_7).scope = .yes ∧ (e check_3d83fec97de0_7).exception p = .yes :=
  exception_iff check_3d83fec97de0_7 e p
example : tests check_3d83fec97de0_7 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《大同火山群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017968b38732595c
原文节选
第八条（节选）　任何单位和个人都有保护火山群地质遗迹和生态环境的义务，
并列主体义务核对
-/
def check_1fa4be074cf1_8 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护火山群地质遗迹和生态环境"⟩
theorem rule_1fa4be074cf1_8 (e : Evidence) (p : Party) :
    review check_1fa4be074cf1_8 e p = .excepted ↔ named check_1fa4be074cf1_8 p ∧
      (e check_1fa4be074cf1_8).scope = .yes ∧ (e check_1fa4be074cf1_8).exception p = .yes :=
  exception_iff check_1fa4be074cf1_8 e p
example : tests check_1fa4be074cf1_8 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
