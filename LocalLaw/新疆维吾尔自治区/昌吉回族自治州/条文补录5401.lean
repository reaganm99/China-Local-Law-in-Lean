import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《昌吉回族自治州北庭故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a
原文节选
第二十三条（节选）　任何单位和个人都有保护北庭故城遗址的义务。
并列主体义务核对
-/
def check_557ac8777303_23 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护北庭故城遗址"⟩
theorem rule_557ac8777303_23 (e : Evidence) (p : Party) :
    review check_557ac8777303_23 e p = .excepted ↔ named check_557ac8777303_23 p ∧
      (e check_557ac8777303_23).scope = .yes ∧ (e check_557ac8777303_23).exception p = .yes :=
  exception_iff check_557ac8777303_23 e p
example : tests check_557ac8777303_23 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
