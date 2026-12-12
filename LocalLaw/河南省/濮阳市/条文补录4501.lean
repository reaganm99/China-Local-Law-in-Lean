import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文节选
第十一条（节选）　公共资源交易目录由市公共资源交易综合监督管理部门会同有关部门，根据国家、省有关规定，拟订并适时调整，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_93f837e9c1b0_11 : Rule := ⟨"公共资源交易目录由市公共资源交易综合监督管理部门会同有关部门，根据国家、省有关规定，拟订并适时调整，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_93f837e9c1b0_11 (e : Evidence) : review check_93f837e9c1b0_11 e = .met ↔ inOrder check_93f837e9c1b0_11 e :=
  ordered_iff check_93f837e9c1b0_11 e
example : tests check_93f837e9c1b0_11 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
