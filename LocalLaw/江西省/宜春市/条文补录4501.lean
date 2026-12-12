import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文节选
第二十三条（节选）　温汤地热水价格由明月山管委会价格主管部门依照价格决策程序，分别制定分类水价、阶梯水价、季节水价、峰谷水价，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_5d64c4002b64_23 : Rule := ⟨"温汤地热水价格由明月山管委会价格主管部门依照价格决策程序，分别制定分类水价、阶梯水价、季节水价、峰谷水价，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_5d64c4002b64_23 (e : Evidence) : review check_5d64c4002b64_23 e = .met ↔ inOrder check_5d64c4002b64_23 e :=
  ordered_iff check_5d64c4002b64_23 e
example : tests check_5d64c4002b64_23 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
