import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第三十三条（节选）　任何单位和个人不得在当地人民政府禁止的区域内露天烧烤食品或者为露天烧烤食品提供场地。
并列主体禁令核对
-/
def check_45e070625b82_33 : Rule := ⟨"任何单位和个人不得", .unit, .ban, "在当地人民政府禁止的区域内露天烧烤食品或者为露天烧烤食品提供场地"⟩
theorem rule_45e070625b82_33 (e : Evidence) (p : Party) :
    review check_45e070625b82_33 e p = .excepted ↔ named check_45e070625b82_33 p ∧
      (e check_45e070625b82_33).scope = .yes ∧ (e check_45e070625b82_33).exception p = .yes :=
  exception_iff check_45e070625b82_33 e p
example : tests check_45e070625b82_33 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
