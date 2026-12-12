import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《深圳市生态公益林条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112
原文节选
第五条（节选）　任何组织和个人都有保护生态公益林的义务。
并列主体义务核对
-/
def check_19e478816fca_5 : Rule := ⟨"任何组织和个人都有", .organization, .duty, "保护生态公益林"⟩
theorem rule_19e478816fca_5 (e : Evidence) (p : Party) :
    review check_19e478816fca_5 e p = .excepted ↔ named check_19e478816fca_5 p ∧
      (e check_19e478816fca_5).scope = .yes ∧ (e check_19e478816fca_5).exception p = .yes :=
  exception_iff check_19e478816fca_5 e p
example : tests check_19e478816fca_5 =
    [.performed, .differentParty, .missing, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
