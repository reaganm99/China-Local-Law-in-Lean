import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第五条（节选）　任何组织和个人都有保护土壤、防止土壤污染的义务。
并列主体义务核对
-/
def check_a3f3f8843a0e_5 : Rule := ⟨"任何组织和个人都有", .organization, .duty, "保护土壤、防止土壤污染"⟩
theorem rule_a3f3f8843a0e_5 (e : Evidence) (p : Party) :
    review check_a3f3f8843a0e_5 e p = .excepted ↔ named check_a3f3f8843a0e_5 p ∧
      (e check_a3f3f8843a0e_5).scope = .yes ∧ (e check_a3f3f8843a0e_5).exception p = .yes :=
  exception_iff check_a3f3f8843a0e_5 e p
example : tests check_a3f3f8843a0e_5 =
    [.performed, .differentParty, .missing, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
