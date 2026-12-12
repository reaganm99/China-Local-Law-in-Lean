import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第四十七条（节选）　任何单位和个人不得在县级以上人民政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地。
并列主体禁令核对
-/
def check_b173d151d448_47 : Rule := ⟨"任何单位和个人不得", .unit, .ban, "在县级以上人民政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地"⟩
theorem rule_b173d151d448_47 (e : Evidence) (p : Party) :
    review check_b173d151d448_47 e p = .excepted ↔ named check_b173d151d448_47 p ∧
      (e check_b173d151d448_47).scope = .yes ∧ (e check_b173d151d448_47).exception p = .yes :=
  exception_iff check_b173d151d448_47 e p
example : tests check_b173d151d448_47 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
