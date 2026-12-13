import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第六条（节选）　任何单位和个人都有保护渔业资源的义务，
并列主体义务核对
-/
def check_44a28eeead2a_6 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护渔业资源"⟩
theorem rule_44a28eeead2a_6 (e : Evidence) (p : Party) :
    review check_44a28eeead2a_6 e p = .excepted ↔ named check_44a28eeead2a_6 p ∧
      (e check_44a28eeead2a_6).scope = .yes ∧ (e check_44a28eeead2a_6).exception p = .yes :=
  exception_iff check_44a28eeead2a_6 e p
example : tests check_44a28eeead2a_6 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《伊犁哈萨克自治州野生果林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e186383341
原文节选
第二十一条（节选）　任何单位和个人都有保护野生果林资源的义务，
并列主体义务核对
-/
def check_11aac358acc0_21 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护野生果林资源"⟩
theorem rule_11aac358acc0_21 (e : Evidence) (p : Party) :
    review check_11aac358acc0_21 e p = .excepted ↔ named check_11aac358acc0_21 p ∧
      (e check_11aac358acc0_21).scope = .yes ∧ (e check_11aac358acc0_21).exception p = .yes :=
  exception_iff check_11aac358acc0_21 e p
example : tests check_11aac358acc0_21 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
