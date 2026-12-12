import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文节选
第二十八条（节选）　任何单位和个人都有保护地名标志的义务。
并列主体义务核对
-/
def check_1deeda4d6617_28 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护地名标志"⟩
theorem rule_1deeda4d6617_28 (e : Evidence) (p : Party) :
    review check_1deeda4d6617_28 e p = .excepted ↔ named check_1deeda4d6617_28 p ∧
      (e check_1deeda4d6617_28).scope = .yes ∧ (e check_1deeda4d6617_28).exception p = .yes :=
  exception_iff check_1deeda4d6617_28 e p
example : tests check_1deeda4d6617_28 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《天津市植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc03683931ac
原文节选
第二十五条（节选）　任何组织和个人不得推广、销售、使用国家和本市明令禁止使用的植物保护技术和产品。
并列主体禁令核对
-/
def check_ecb1b01eda90_25 : Rule := ⟨"任何组织和个人不得", .organization, .ban, "推广、销售、使用国家和本市明令禁止使用的植物保护技术和产品"⟩
theorem rule_ecb1b01eda90_25 (e : Evidence) (p : Party) :
    review check_ecb1b01eda90_25 e p = .excepted ↔ named check_ecb1b01eda90_25 p ∧
      (e check_ecb1b01eda90_25).scope = .yes ∧ (e check_ecb1b01eda90_25).exception p = .yes :=
  exception_iff check_ecb1b01eda90_25 e p
example : tests check_ecb1b01eda90_25 =
    [.forbidden, .differentParty, .avoided, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第七条（节选）　任何单位和个人都有保护河道安全、维护河道水环境和参加防汛抢险的义务；
并列主体义务核对
-/
def check_f3f9cd133403_7 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护河道安全、维护河道水环境和参加防汛抢险"⟩
theorem rule_f3f9cd133403_7 (e : Evidence) (p : Party) :
    review check_f3f9cd133403_7 e p = .excepted ↔ named check_f3f9cd133403_7 p ∧
      (e check_f3f9cd133403_7).scope = .yes ∧ (e check_f3f9cd133403_7).exception p = .yes :=
  exception_iff check_f3f9cd133403_7 e p
example : tests check_f3f9cd133403_7 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第八条（节选）　任何单位和个人都有保护湿地的义务，
并列主体义务核对
-/
def check_39ebd596ca3b_8 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护湿地"⟩
theorem rule_39ebd596ca3b_8 (e : Evidence) (p : Party) :
    review check_39ebd596ca3b_8 e p = .excepted ↔ named check_39ebd596ca3b_8 p ∧
      (e check_39ebd596ca3b_8).scope = .yes ∧ (e check_39ebd596ca3b_8).exception p = .yes :=
  exception_iff check_39ebd596ca3b_8 e p
example : tests check_39ebd596ca3b_8 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
