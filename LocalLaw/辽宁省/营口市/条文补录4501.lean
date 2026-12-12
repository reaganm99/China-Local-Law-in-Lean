import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第二十二条（节选）　供热价格和计费办法由市发展改革部门会同供热行政主管部门等制定，报市人民政府批准后公布实施。
报批后两项程序核对
-/
def check_1c75d3640d9e_22 : Rule := ⟨"供热价格和计费办法由市发展改革部门会同供热行政主管部门等制定，", "报", "市人民政府", .approval, .publish, some .implement⟩
theorem rule_1c75d3640d9e_22 (e : Evidence) : review check_1c75d3640d9e_22 e = .met ↔ inOrder check_1c75d3640d9e_22 e :=
  ordered_iff check_1c75d3640d9e_22 e
example : tests check_1c75d3640d9e_22 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
