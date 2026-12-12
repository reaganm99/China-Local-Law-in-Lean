import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第七条（节选）　单位和个人都有保护大气环境的义务，
并列主体义务核对
-/
def check_3a96df763123_7 : Rule := ⟨"单位和个人都有", .unit, .duty, "保护大气环境"⟩
theorem rule_3a96df763123_7 (e : Evidence) (p : Party) :
    review check_3a96df763123_7 e p = .excepted ↔ named check_3a96df763123_7 p ∧
      (e check_3a96df763123_7).scope = .yes ∧ (e check_3a96df763123_7).exception p = .yes :=
  exception_iff check_3a96df763123_7 e p
example : tests check_3a96df763123_7 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第十条（节选）　任何单位和个人都有保护湿地的义务，
并列主体义务核对
-/
def check_e416b85a7b66_10 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护湿地"⟩
theorem rule_e416b85a7b66_10 (e : Evidence) (p : Party) :
    review check_e416b85a7b66_10 e p = .excepted ↔ named check_e416b85a7b66_10 p ∧
      (e check_e416b85a7b66_10).scope = .yes ∧ (e check_e416b85a7b66_10).exception p = .yes :=
  exception_iff check_e416b85a7b66_10 e p
example : tests check_e416b85a7b66_10 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第六条（节选）　任何单位和个人都有依法参加防震减灾活动的义务。
并列主体义务核对
-/
def check_b9015641e74c_6 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "依法参加防震减灾活动"⟩
theorem rule_b9015641e74c_6 (e : Evidence) (p : Party) :
    review check_b9015641e74c_6 e p = .excepted ↔ named check_b9015641e74c_6 p ∧
      (e check_b9015641e74c_6).scope = .yes ∧ (e check_b9015641e74c_6).exception p = .yes :=
  exception_iff check_b9015641e74c_6 e p
example : tests check_b9015641e74c_6 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第六条（节选）　任何单位和个人都有依法参加黄河防汛抗洪和保护黄河防洪设施的义务。
并列主体义务核对
-/
def check_cf0311615987_6 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "依法参加黄河防汛抗洪和保护黄河防洪设施"⟩
theorem rule_cf0311615987_6 (e : Evidence) (p : Party) :
    review check_cf0311615987_6 e p = .excepted ↔ named check_cf0311615987_6 p ∧
      (e check_cf0311615987_6).scope = .yes ∧ (e check_cf0311615987_6).exception p = .yes :=
  exception_iff check_cf0311615987_6 e p
example : tests check_cf0311615987_6 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
