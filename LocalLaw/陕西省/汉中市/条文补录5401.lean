import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第三十八条（节选）　任何单位和个人不得在当地人民政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地。
并列主体禁令核对
-/
def check_dec71b6852e1_38 : Rule := ⟨"任何单位和个人不得", .unit, .ban, "在当地人民政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地"⟩
theorem rule_dec71b6852e1_38 (e : Evidence) (p : Party) :
    review check_dec71b6852e1_38 e p = .excepted ↔ named check_dec71b6852e1_38 p ∧
      (e check_dec71b6852e1_38).scope = .yes ∧ (e check_dec71b6852e1_38).exception p = .yes :=
  exception_iff check_dec71b6852e1_38 e p
example : tests check_dec71b6852e1_38 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
