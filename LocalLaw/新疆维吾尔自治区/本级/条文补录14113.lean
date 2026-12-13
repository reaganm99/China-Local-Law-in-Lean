import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第八条（节选）　一切单位和个人都有保护河道堤防安全和参加防汛抢险的义务。
并列主体义务核对
-/
def check_4345d7e6c99b_8 : Rule := ⟨"一切单位和个人都有", .unit, .duty, "保护河道堤防安全和参加防汛抢险"⟩
theorem rule_4345d7e6c99b_8 (e : Evidence) (p : Party) :
    review check_4345d7e6c99b_8 e p = .excepted ↔ named check_4345d7e6c99b_8 p ∧
      (e check_4345d7e6c99b_8).scope = .yes ∧ (e check_4345d7e6c99b_8).exception p = .yes :=
  exception_iff check_4345d7e6c99b_8 e p
example : tests check_4345d7e6c99b_8 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第二十四条（节选）　任何单位和个人都有保护野生植物资源的义务，
并列主体义务核对
-/
def check_e2f21b789202_24 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护野生植物资源"⟩
theorem rule_e2f21b789202_24 (e : Evidence) (p : Party) :
    review check_e2f21b789202_24 e p = .excepted ↔ named check_e2f21b789202_24 p ∧
      (e check_e2f21b789202_24).scope = .yes ∧ (e check_e2f21b789202_24).exception p = .yes :=
  exception_iff check_e2f21b789202_24 e p
example : tests check_e2f21b789202_24 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
