import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第二十七条（节选）　水费的收取标准和管理由市人民政府制定具体实施办法，报自治区人民政府批准后实施。
报批后单项程序核对
-/
def check_f6f1d07f3e52_27 : Rule := ⟨"水费的收取标准和管理由市人民政府制定具体实施办法，", "报", "自治区人民政府", .approval, .implement, none⟩
theorem rule_f6f1d07f3e52_27 (e : Evidence) : review check_f6f1d07f3e52_27 e = .met ↔ inOrder check_f6f1d07f3e52_27 e :=
  ordered_iff check_f6f1d07f3e52_27 e
example : tests check_f6f1d07f3e52_27 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
