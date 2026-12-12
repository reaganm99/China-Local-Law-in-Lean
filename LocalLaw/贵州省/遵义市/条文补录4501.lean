import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文节选
第十六条（节选）　因城市规划调整、自然环境改变或者取水发生变化，市辖区集中式饮用水水源保护区范围需要作出调整或者取消的，由市人民政府提出方案，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_45ea263bbe27_16 : Rule := ⟨"因城市规划调整、自然环境改变或者取水发生变化，市辖区集中式饮用水水源保护区范围需要作出调整或者取消的，由市人民政府提出方案，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_45ea263bbe27_16 (e : Evidence) : review check_45ea263bbe27_16 e = .met ↔ inOrder check_45ea263bbe27_16 e :=
  ordered_iff check_45ea263bbe27_16 e
example : tests check_45ea263bbe27_16 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
