import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第二十六条（节选）　任何单位和个人都有垃圾分类投放和参与治理的义务，
并列主体义务核对
-/
def check_6f3bf14badb0_26 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "垃圾分类投放和参与治理"⟩
theorem rule_6f3bf14badb0_26 (e : Evidence) (p : Party) :
    review check_6f3bf14badb0_26 e p = .excepted ↔ named check_6f3bf14badb0_26 p ∧
      (e check_6f3bf14badb0_26).scope = .yes ∧ (e check_6f3bf14badb0_26).exception p = .yes :=
  exception_iff check_6f3bf14badb0_26 e p
example : tests check_6f3bf14badb0_26 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第七条（节选）　任何单位和个人都有保护防洪工程设施和依法参加防汛抗洪的义务，
并列主体义务核对
-/
def check_0fe6b905fee2_7 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护防洪工程设施和依法参加防汛抗洪"⟩
theorem rule_0fe6b905fee2_7 (e : Evidence) (p : Party) :
    review check_0fe6b905fee2_7 e p = .excepted ↔ named check_0fe6b905fee2_7 p ∧
      (e check_0fe6b905fee2_7).scope = .yes ∧ (e check_0fe6b905fee2_7).exception p = .yes :=
  exception_iff check_0fe6b905fee2_7 e p
example : tests check_0fe6b905fee2_7 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第十条（节选）　任何单位和个人都有保护湿地的义务，
并列主体义务核对
-/
def check_ec8e9484c4d5_10 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护湿地"⟩
theorem rule_ec8e9484c4d5_10 (e : Evidence) (p : Party) :
    review check_ec8e9484c4d5_10 e p = .excepted ↔ named check_ec8e9484c4d5_10 p ∧
      (e check_ec8e9484c4d5_10).scope = .yes ∧ (e check_ec8e9484c4d5_10).exception p = .yes :=
  exception_iff check_ec8e9484c4d5_10 e p
example : tests check_ec8e9484c4d5_10 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第十三条（节选）　一切单位和个人都有维护社会卫生的义务。
并列主体义务核对
-/
def check_ac633ebc2004_13 : Rule := ⟨"一切单位和个人都有", .unit, .duty, "维护社会卫生"⟩
theorem rule_ac633ebc2004_13 (e : Evidence) (p : Party) :
    review check_ac633ebc2004_13 e p = .excepted ↔ named check_ac633ebc2004_13 p ∧
      (e check_ac633ebc2004_13).scope = .yes ∧ (e check_ac633ebc2004_13).exception p = .yes :=
  exception_iff check_ac633ebc2004_13 e p
example : tests check_ac633ebc2004_13 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第十条（节选）　任何组织和个人都有保护秦始皇陵的义务，
并列主体义务核对
-/
def check_b8971c3d0208_10 : Rule := ⟨"任何组织和个人都有", .organization, .duty, "保护秦始皇陵"⟩
theorem rule_b8971c3d0208_10 (e : Evidence) (p : Party) :
    review check_b8971c3d0208_10 e p = .excepted ↔ named check_b8971c3d0208_10 p ∧
      (e check_b8971c3d0208_10).scope = .yes ∧ (e check_b8971c3d0208_10).exception p = .yes :=
  exception_iff check_b8971c3d0208_10 e p
example : tests check_b8971c3d0208_10 =
    [.performed, .differentParty, .missing, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
