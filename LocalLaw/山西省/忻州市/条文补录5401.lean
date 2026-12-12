import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《忻州市代县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913
原文节选
第八条（节选）　任何单位和个人都有保护代县历史文化名城的义务，
并列主体义务核对
-/
def check_726f3aaf580b_8 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护代县历史文化名城"⟩
theorem rule_726f3aaf580b_8 (e : Evidence) (p : Party) :
    review check_726f3aaf580b_8 e p = .excepted ↔ named check_726f3aaf580b_8 p ∧
      (e check_726f3aaf580b_8).scope = .yes ∧ (e check_726f3aaf580b_8).exception p = .yes :=
  exception_iff check_726f3aaf580b_8 e p
example : tests check_726f3aaf580b_8 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第二十五条（节选）　任何单位或者个人不得在长城保护总体规划禁止工程建设的保护范围内进行工程建设。
并列主体禁令核对
-/
def check_b2f38f12b7e2_25 : Rule := ⟨"任何单位或者个人不得", .unit, .ban, "在长城保护总体规划禁止工程建设的保护范围内进行工程建设"⟩
theorem rule_b2f38f12b7e2_25 (e : Evidence) (p : Party) :
    review check_b2f38f12b7e2_25 e p = .excepted ↔ named check_b2f38f12b7e2_25 p ∧
      (e check_b2f38f12b7e2_25).scope = .yes ∧ (e check_b2f38f12b7e2_25).exception p = .yes :=
  exception_iff check_b2f38f12b7e2_25 e p
example : tests check_b2f38f12b7e2_25 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
