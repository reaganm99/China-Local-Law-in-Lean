import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第二十七条（节选）　任何单位和个人不得为生产、销售法律和法规明令禁止的产品提供场地、设施和运输等便利条件。
并列主体禁令核对
-/
def check_c211ec5f449d_27 : Rule := ⟨"任何单位和个人不得", .unit, .ban, "为生产、销售法律和法规明令禁止的产品提供场地、设施和运输等便利条件"⟩
theorem rule_c211ec5f449d_27 (e : Evidence) (p : Party) :
    review check_c211ec5f449d_27 e p = .excepted ↔ named check_c211ec5f449d_27 p ∧
      (e check_c211ec5f449d_27).scope = .yes ∧ (e check_c211ec5f449d_27).exception p = .yes :=
  exception_iff check_c211ec5f449d_27 e p
example : tests check_c211ec5f449d_27 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
