import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《乐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab
原文节选
第二十五条（节选）　市、县级精神文明建设工作机构应当根据文明行为促进工作的目标和现状，组织制定并动态调整不文明行为重点治理清单和重点治理工作方案，公开征求社会公众意见，报本级人民政府批准后向社会公布实施。
报批后两项程序核对
-/
def check_c7e8ba34d264_25 : Rule := ⟨"市、县级精神文明建设工作机构应当根据文明行为促进工作的目标和现状，组织制定并动态调整不文明行为重点治理清单和重点治理工作方案，公开征求社会公众意见，", "报", "本级人民政府", .approval, .publicNotice, some .implement⟩
theorem rule_c7e8ba34d264_25 (e : Evidence) : review check_c7e8ba34d264_25 e = .met ↔ inOrder check_c7e8ba34d264_25 e :=
  ordered_iff check_c7e8ba34d264_25 e
example : tests check_c7e8ba34d264_25 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
