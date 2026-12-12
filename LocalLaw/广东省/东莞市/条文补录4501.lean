import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第十一条（节选）　市自然资源部门会同市住房城乡建设部门制定城中村改造拆除新建、整治提升、拆整结合工作导则，确定各类型改造项目的适用条件、改造内容、工作流程等内容，报市人民政府审定后向社会公布。
报批后单项程序核对
-/
def check_6f9e7ad19338_11 : Rule := ⟨"市自然资源部门会同市住房城乡建设部门制定城中村改造拆除新建、整治提升、拆整结合工作导则，确定各类型改造项目的适用条件、改造内容、工作流程等内容，", "报", "市人民政府", .decision, .publicNotice, none⟩
theorem rule_6f9e7ad19338_11 (e : Evidence) : review check_6f9e7ad19338_11 e = .met ↔ inOrder check_6f9e7ad19338_11 e :=
  ordered_iff check_6f9e7ad19338_11 e
example : tests check_6f9e7ad19338_11 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
