import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第三十五条（节选）　任何组织和个人不得在市、旗县级人民政府禁止的区域内露天烧烤食品或者为露天烧烤食品提供场地。
并列主体禁令核对
-/
def check_a49dbf7bc2f6_35 : Rule := ⟨"任何组织和个人不得", .organization, .ban, "在市、旗县级人民政府禁止的区域内露天烧烤食品或者为露天烧烤食品提供场地"⟩
theorem rule_a49dbf7bc2f6_35 (e : Evidence) (p : Party) :
    review check_a49dbf7bc2f6_35 e p = .excepted ↔ named check_a49dbf7bc2f6_35 p ∧
      (e check_a49dbf7bc2f6_35).scope = .yes ∧ (e check_a49dbf7bc2f6_35).exception p = .yes :=
  exception_iff check_a49dbf7bc2f6_35 e p
example : tests check_a49dbf7bc2f6_35 =
    [.forbidden, .differentParty, .avoided, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
