import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《绥化市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e
原文节选
第十五条（节选）　下列企业事业单位和其他生产经营者应当取得排污许可证，并按照排污许可证的规定和要求排放水污染物：（一）直接或者间接向安肇新河流域水体排放工业废水、医疗污水的企业事业单位和其他生产经营者；（二）城镇污水集中处理设施的运营单位；（三）其他依照法律、行政法规规定实行排污许可管理的企业事业单位和其他生产经营者。
连续编号分项核对·列举事项的分项归属
-/
def check_3807ba8aef1f_15 : Rule :=
  ⟨"下列企业事业单位和其他生产经营者应当取得排污许可证，并按照排污许可证的规定和要求排放水污染物：", .candidate, ["直接或者间接向安肇新河流域水体排放工业废水、医疗污水的企业事业单位和其他生产经营者", "城镇污水集中处理设施的运营单位", "其他依照法律、行政法规规定实行排污许可管理的企业事业单位和其他生产经营者"]⟩
theorem rule_3807ba8aef1f_15 (e : Evidence) :
    confirmed check_3807ba8aef1f_15 e = true ↔ e.sameCase = true ∧ e.common check_3807ba8aef1f_15.head = .yes ∧
      (∃ s ∈ check_3807ba8aef1f_15.items, matched check_3807ba8aef1f_15 e s = true) ∧
      (requiresAll check_3807ba8aef1f_15.mode = true → ∀ s ∈ check_3807ba8aef1f_15.items, accounted check_3807ba8aef1f_15 e s = true) :=
  confirmed_iff check_3807ba8aef1f_15 e
set_option maxRecDepth 4096 in
example : tests check_3807ba8aef1f_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
