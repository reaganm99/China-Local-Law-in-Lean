import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第三十六条（节选）　任何组织和个人不得私自携运禁止出境的档案或者复制件出境。
并列主体禁令核对
-/
def check_9ee2f44c6a15_36 : Rule := ⟨"任何组织和个人不得", .organization, .ban, "私自携运禁止出境的档案或者复制件出境"⟩
theorem rule_9ee2f44c6a15_36 (e : Evidence) (p : Party) :
    review check_9ee2f44c6a15_36 e p = .excepted ↔ named check_9ee2f44c6a15_36 p ∧
      (e check_9ee2f44c6a15_36).scope = .yes ∧ (e check_9ee2f44c6a15_36).exception p = .yes :=
  exception_iff check_9ee2f44c6a15_36 e p
example : tests check_9ee2f44c6a15_36 =
    [.forbidden, .differentParty, .avoided, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
