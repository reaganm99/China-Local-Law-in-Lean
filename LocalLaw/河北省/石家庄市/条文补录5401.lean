import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第五十六条（节选）　任何单位和个人不得在所在地人民政府划定的禁止区域内露天烧烤食品。
并列主体禁令核对
-/
def check_685506ab50f3_56 : Rule := ⟨"任何单位和个人不得", .unit, .ban, "在所在地人民政府划定的禁止区域内露天烧烤食品"⟩
theorem rule_685506ab50f3_56 (e : Evidence) (p : Party) :
    review check_685506ab50f3_56 e p = .excepted ↔ named check_685506ab50f3_56 p ∧
      (e check_685506ab50f3_56).scope = .yes ∧ (e check_685506ab50f3_56).exception p = .yes :=
  exception_iff check_685506ab50f3_56 e p
example : tests check_685506ab50f3_56 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
