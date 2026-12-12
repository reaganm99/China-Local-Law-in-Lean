import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《张家界市农村村民住房规划建设管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a3b19ee7ce8
原文节选
第七条（节选）　编制的村庄规划经该村庄的村民会议或者村民代表会议讨论同意并公示后，提请乡（镇）人民代表大会审议，并报县（区）人民政府批准后公布实施。
报批后两项程序核对
-/
def check_0116f0dbdeb8_7 : Rule := ⟨"编制的村庄规划经该村庄的村民会议或者村民代表会议讨论同意并公示后，提请乡（镇）人民代表大会审议，并", "报", "县（区）人民政府", .approval, .publish, some .implement⟩
theorem rule_0116f0dbdeb8_7 (e : Evidence) : review check_0116f0dbdeb8_7 e = .met ↔ inOrder check_0116f0dbdeb8_7 e :=
  ordered_iff check_0116f0dbdeb8_7 e
example : tests check_0116f0dbdeb8_7 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
