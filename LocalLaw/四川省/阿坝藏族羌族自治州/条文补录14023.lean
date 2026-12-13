import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第九条（节选）　一切单位和个人都有依法保护文物的义务，
并列主体义务核对
-/
def check_af0ef165764b_9 : Rule := ⟨"一切单位和个人都有", .unit, .duty, "依法保护文物"⟩
theorem rule_af0ef165764b_9 (e : Evidence) (p : Party) :
    review check_af0ef165764b_9 e p = .excepted ↔ named check_af0ef165764b_9 p ∧
      (e check_af0ef165764b_9).scope = .yes ∧ (e check_af0ef165764b_9).exception p = .yes :=
  exception_iff check_af0ef165764b_9 e p
example : tests check_af0ef165764b_9 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
