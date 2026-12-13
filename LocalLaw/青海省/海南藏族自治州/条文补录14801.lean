import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文节选
第八条（节选）　禁止、限制不可降解塑料制品目录的具体种类、实施时间和适用区域等内容，由自治州人民政府发展和改革部门会同有关部门依法拟定，报自治州人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_91f41f89ee51_8 : Rule := ⟨"禁止、限制不可降解塑料制品目录的具体种类、实施时间和适用区域等内容，由自治州人民政府发展和改革部门会同有关部门依法拟定，", "报", "自治州人民政府", .approval, .publicNotice, none⟩
theorem rule_91f41f89ee51_8 (e : Evidence) : review check_91f41f89ee51_8 e = .met ↔ inOrder check_91f41f89ee51_8 e :=
  ordered_iff check_91f41f89ee51_8 e
example : tests check_91f41f89ee51_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
