import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第四十九条（节选）　任何单位和个人不得在禁止露天烧烤食品的区域内烧烤食品或者为露天烧烤食品提供场地。
并列主体禁令核对
-/
def check_326ad5b7b7fa_49 : Rule := ⟨"任何单位和个人不得", .unit, .ban, "在禁止露天烧烤食品的区域内烧烤食品或者为露天烧烤食品提供场地"⟩
theorem rule_326ad5b7b7fa_49 (e : Evidence) (p : Party) :
    review check_326ad5b7b7fa_49 e p = .excepted ↔ named check_326ad5b7b7fa_49 p ∧
      (e check_326ad5b7b7fa_49).scope = .yes ∧ (e check_326ad5b7b7fa_49).exception p = .yes :=
  exception_iff check_326ad5b7b7fa_49 e p
example : tests check_326ad5b7b7fa_49 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《营口市饮用水水源保护区污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983199e801983f8dd105539d
原文节选
第八条（节选）　任何单位和个人都有保护饮用水水源的义务，
并列主体义务核对
-/
def check_eb769f1df913_8 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护饮用水水源"⟩
theorem rule_eb769f1df913_8 (e : Evidence) (p : Party) :
    review check_eb769f1df913_8 e p = .excepted ↔ named check_eb769f1df913_8 p ∧
      (e check_eb769f1df913_8).scope = .yes ∧ (e check_eb769f1df913_8).exception p = .yes :=
  exception_iff check_eb769f1df913_8 e p
example : tests check_eb769f1df913_8 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
