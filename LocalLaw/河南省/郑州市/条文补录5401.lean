import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第五十条（节选）　任何单位和个人不得在当地人民政府禁止的时段和区域露天烧烤食品或者为露天烧烤食品提供场地。
并列主体禁令核对
-/
def check_9879d3c21ec6_50 : Rule := ⟨"任何单位和个人不得", .unit, .ban, "在当地人民政府禁止的时段和区域露天烧烤食品或者为露天烧烤食品提供场地"⟩
theorem rule_9879d3c21ec6_50 (e : Evidence) (p : Party) :
    review check_9879d3c21ec6_50 e p = .excepted ↔ named check_9879d3c21ec6_50 p ∧
      (e check_9879d3c21ec6_50).scope = .yes ∧ (e check_9879d3c21ec6_50).exception p = .yes :=
  exception_iff check_9879d3c21ec6_50 e p
example : tests check_9879d3c21ec6_50 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
