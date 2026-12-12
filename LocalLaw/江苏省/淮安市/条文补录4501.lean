import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第十五条（节选）　文物行政部门根据文物普查情况，会同国土资源、城乡规划、交通运输、水利等行政部门依法划定地下、水下文物埋藏区，报本级人民政府批准后公布。
报批后单项程序核对
-/
def check_0cf3cf18efbb_15 : Rule := ⟨"文物行政部门根据文物普查情况，会同国土资源、城乡规划、交通运输、水利等行政部门依法划定地下、水下文物埋藏区，", "报", "本级人民政府", .approval, .publish, none⟩
theorem rule_0cf3cf18efbb_15 (e : Evidence) : review check_0cf3cf18efbb_15 e = .met ↔ inOrder check_0cf3cf18efbb_15 e :=
  ordered_iff check_0cf3cf18efbb_15 e
example : tests check_0cf3cf18efbb_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
