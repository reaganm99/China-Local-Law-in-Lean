import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第二条（节选）　具体范围由市水行政主管部门划定，报经市人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_8eb83104e554_2 : Rule := ⟨"具体范围由市水行政主管部门划定，", "报经", "市人民政府", .approval, .publicNotice, none⟩
theorem rule_8eb83104e554_2 (e : Evidence) : review check_8eb83104e554_2 e = .met ↔ inOrder check_8eb83104e554_2 e :=
  ordered_iff check_8eb83104e554_2 e
example : tests check_8eb83104e554_2 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第二十八条（节选）　在城镇规划区内未实施截污纳管或者雨水、污水分流的区域，城镇排水主管部门应当组织制定改造计划，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_8eb83104e554_28 : Rule := ⟨"在城镇规划区内未实施截污纳管或者雨水、污水分流的区域，城镇排水主管部门应当组织制定改造计划，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_8eb83104e554_28 (e : Evidence) : review check_8eb83104e554_28 e = .met ↔ inOrder check_8eb83104e554_28 e :=
  ordered_iff check_8eb83104e554_28 e
example : tests check_8eb83104e554_28 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
