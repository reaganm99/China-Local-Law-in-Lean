import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文节选
第四条（节选）　任何单位和个人都负有保护大气环境的义务，
并列主体义务核对
-/
def check_7b82deb6ddfb_4 : Rule := ⟨"任何单位和个人都负有", .unit, .duty, "保护大气环境"⟩
theorem rule_7b82deb6ddfb_4 (e : Evidence) (p : Party) :
    review check_7b82deb6ddfb_4 e p = .excepted ↔ named check_7b82deb6ddfb_4 p ∧
      (e check_7b82deb6ddfb_4).scope = .yes ∧ (e check_7b82deb6ddfb_4).exception p = .yes :=
  exception_iff check_7b82deb6ddfb_4 e p
example : tests check_7b82deb6ddfb_4 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
