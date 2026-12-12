import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第七条（节选）　一切单位和个人都有保护河道堤防安全和参加防汛抢险的义务。
并列主体义务核对
-/
def check_1730cf77969b_7 : Rule := ⟨"一切单位和个人都有", .unit, .duty, "保护河道堤防安全和参加防汛抢险"⟩
theorem rule_1730cf77969b_7 (e : Evidence) (p : Party) :
    review check_1730cf77969b_7 e p = .excepted ↔ named check_1730cf77969b_7 p ∧
      (e check_1730cf77969b_7).scope = .yes ∧ (e check_1730cf77969b_7).exception p = .yes :=
  exception_iff check_1730cf77969b_7 e p
example : tests check_1730cf77969b_7 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《吉林市防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7
原文节选
第四条（节选）　任何单位和个人都有保护防洪工程设施和依法参加防汛抗洪的义务。
并列主体义务核对
-/
def check_79a6d7b4b86b_4 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护防洪工程设施和依法参加防汛抗洪"⟩
theorem rule_79a6d7b4b86b_4 (e : Evidence) (p : Party) :
    review check_79a6d7b4b86b_4 e p = .excepted ↔ named check_79a6d7b4b86b_4 p ∧
      (e check_79a6d7b4b86b_4).scope = .yes ∧ (e check_79a6d7b4b86b_4).exception p = .yes :=
  exception_iff check_79a6d7b4b86b_4 e p
example : tests check_79a6d7b4b86b_4 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
