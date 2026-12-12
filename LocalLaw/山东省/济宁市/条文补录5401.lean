import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文节选
第九条（节选）　任何单位和个人都有保护古树名木的义务，
并列主体义务核对
-/
def check_e692d64eda79_9 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护古树名木"⟩
theorem rule_e692d64eda79_9 (e : Evidence) (p : Party) :
    review check_e692d64eda79_9 e p = .excepted ↔ named check_e692d64eda79_9 p ∧
      (e check_e692d64eda79_9).scope = .yes ∧ (e check_e692d64eda79_9).exception p = .yes :=
  exception_iff check_e692d64eda79_9 e p
example : tests check_e692d64eda79_9 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《济宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36
原文节选
第二十三条（节选）　任何单位和个人不得在当地人民政府禁止的区域和时段露天烧烤食品或者为露天烧烤食品提供场地。
并列主体禁令核对
-/
def check_66b0fbec1776_23 : Rule := ⟨"任何单位和个人不得", .unit, .ban, "在当地人民政府禁止的区域和时段露天烧烤食品或者为露天烧烤食品提供场地"⟩
theorem rule_66b0fbec1776_23 (e : Evidence) (p : Party) :
    review check_66b0fbec1776_23 e p = .excepted ↔ named check_66b0fbec1776_23 p ∧
      (e check_66b0fbec1776_23).scope = .yes ∧ (e check_66b0fbec1776_23).exception p = .yes :=
  exception_iff check_66b0fbec1776_23 e p
example : tests check_66b0fbec1776_23 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
