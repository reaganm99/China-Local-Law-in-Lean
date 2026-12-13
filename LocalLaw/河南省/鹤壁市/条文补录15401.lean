import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第三十六条（节选）　下列场所不得进行雨水入渗利用，不进行雨水控制与利用工程建设：（一）可能造成陡坡坍塌、滑坡灾害的场所；（二）自重湿陷性黄土、膨胀土和高含盐土等特殊土壤地质场所；（三）岩石等不利于雨水下渗的地质场所；（四）可能造成地下水或者土壤污染的工业项目以及对地质条件要求较高的其他项目；（五）法律、法规规定的其他情形。
连续编号分项核对·列举禁令的行为命中
-/
def check_815670e9a2aa_36 : Rule :=
  ⟨"下列场所不得进行雨水入渗利用，不进行雨水控制与利用工程建设：", .prohibited, ["可能造成陡坡坍塌、滑坡灾害的场所", "自重湿陷性黄土、膨胀土和高含盐土等特殊土壤地质场所", "岩石等不利于雨水下渗的地质场所", "可能造成地下水或者土壤污染的工业项目以及对地质条件要求较高的其他项目", "法律、法规规定的其他情形"]⟩
theorem rule_815670e9a2aa_36 (e : Evidence) :
    confirmed check_815670e9a2aa_36 e = true ↔ e.sameCase = true ∧ e.common check_815670e9a2aa_36.head = .yes ∧
      (∃ s ∈ check_815670e9a2aa_36.items, matched check_815670e9a2aa_36 e s = true) ∧
      (requiresAll check_815670e9a2aa_36.mode = true → ∀ s ∈ check_815670e9a2aa_36.items, accounted check_815670e9a2aa_36 e s = true) :=
  confirmed_iff check_815670e9a2aa_36 e
set_option maxRecDepth 4096 in
example : tests check_815670e9a2aa_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
