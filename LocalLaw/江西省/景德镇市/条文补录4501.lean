import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第八条（节选）　专家委员会的组织形式和工作规程由市人民政府文化旅游主管部门会同相关主管部门拟定，报市人民政府批准后公布实施。
报批后两项程序核对
-/
def check_1b8a3df69929_8 : Rule := ⟨"专家委员会的组织形式和工作规程由市人民政府文化旅游主管部门会同相关主管部门拟定，", "报", "市人民政府", .approval, .publish, some .implement⟩
theorem rule_1b8a3df69929_8 (e : Evidence) : review check_1b8a3df69929_8 e = .met ↔ inOrder check_1b8a3df69929_8 e :=
  ordered_iff check_1b8a3df69929_8 e
example : tests check_1b8a3df69929_8 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
