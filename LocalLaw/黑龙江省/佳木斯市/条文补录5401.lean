import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《佳木斯市嘟噜河湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf098b6407284
原文节选
第十二条（节选）　任何单位和个人都有保护湿地的义务，
并列主体义务核对
-/
def check_238ce48a37bd_12 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护湿地"⟩
theorem rule_238ce48a37bd_12 (e : Evidence) (p : Party) :
    review check_238ce48a37bd_12 e p = .excepted ↔ named check_238ce48a37bd_12 p ∧
      (e check_238ce48a37bd_12).scope = .yes ∧ (e check_238ce48a37bd_12).exception p = .yes :=
  exception_iff check_238ce48a37bd_12 e p
example : tests check_238ce48a37bd_12 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
