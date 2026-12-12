import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第十二条（节选）　分散式饮用水水源保护范围划分方案由所在地乡镇人民政府提出，报县（市、区）人民政府批准后，向社会公告。
报批后单项程序核对
-/
def check_0d34ae0a35ec_12 : Rule := ⟨"分散式饮用水水源保护范围划分方案由所在地乡镇人民政府提出，", "报", "县（市、区）人民政府", .approval, .announce, none⟩
theorem rule_0d34ae0a35ec_12 (e : Evidence) : review check_0d34ae0a35ec_12 e = .met ↔ inOrder check_0d34ae0a35ec_12 e :=
  ordered_iff check_0d34ae0a35ec_12 e
example : tests check_0d34ae0a35ec_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
