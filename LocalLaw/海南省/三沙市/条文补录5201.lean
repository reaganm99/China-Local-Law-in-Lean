import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第五十六条（节选）　地方性法规的解释，依照国家有关规定报送备案。
单类引用要求核对
-/
def check_31c058ae6067_56 : Rule :=
  ⟨"地方性法规的解释，", "依照国家有关规定", .national, none, "报送备案"⟩
theorem rule_31c058ae6067_56 (e : Evidence) :
    review check_31c058ae6067_56 e = .conforms ↔ aligned check_31c058ae6067_56 e :=
  aligned_iff check_31c058ae6067_56 e
example : tests check_31c058ae6067_56 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第十九条（节选）　对于应当纳入排污许可管理的企业事业单位和其他生产经营者，市人民政府及其有关部门应当按照国家有关规定开展排污许可管理。
单类引用要求核对
-/
def check_461eca087b79_19 : Rule :=
  ⟨"对于应当纳入排污许可管理的企业事业单位和其他生产经营者，市人民政府及其有关部门应当", "按照国家有关规定", .national, none, "开展排污许可管理"⟩
theorem rule_461eca087b79_19 (e : Evidence) :
    review check_461eca087b79_19 e = .conforms ↔ aligned check_461eca087b79_19 e :=
  aligned_iff check_461eca087b79_19 e
example : tests check_461eca087b79_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
