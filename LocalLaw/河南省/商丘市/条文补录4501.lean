import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文节选
第七条（节选）　因城乡规划调整、自然环境改变或者取水发生变化，需要调整市区饮用水水源保护区范围的，市人民政府、市区饮用水水源所在地县（区）人民政府提出方案，由市人民政府报省人民政府批准后实施。
报批后单项程序核对
-/
def check_da10778a139f_7 : Rule := ⟨"因城乡规划调整、自然环境改变或者取水发生变化，需要调整市区饮用水水源保护区范围的，市人民政府、市区饮用水水源所在地县（区）人民政府提出方案，由市人民政府", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_da10778a139f_7 (e : Evidence) : review check_da10778a139f_7 e = .met ↔ inOrder check_da10778a139f_7 e :=
  ordered_iff check_da10778a139f_7 e
example : tests check_da10778a139f_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
