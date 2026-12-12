import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第二十二条（节选）　市、县级市容和环境卫生主管部门应当会同发展改革、自然资源、住房城乡建设、生态环境等部门，依据省生活垃圾处理专项规划，结合生活垃圾产生和处理情况，编制本行政区域城乡生活垃圾处理专项规划，报本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_6bcbf1f710e4_22 : Rule := ⟨"市、县级市容和环境卫生主管部门应当会同发展改革、自然资源、住房城乡建设、生态环境等部门，依据省生活垃圾处理专项规划，结合生活垃圾产生和处理情况，编制本行政区域城乡生活垃圾处理专项规划，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_6bcbf1f710e4_22 (e : Evidence) : review check_6bcbf1f710e4_22 e = .met ↔ inOrder check_6bcbf1f710e4_22 e :=
  ordered_iff check_6bcbf1f710e4_22 e
example : tests check_6bcbf1f710e4_22 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
