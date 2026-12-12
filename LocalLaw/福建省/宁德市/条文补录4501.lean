import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《宁德市木拱廊桥保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
原文节选
第十三条（节选）　县（市、区）文化和旅游主管部门应当会同自然资源、住房和城乡建设、水行政、林业等有关部门，对纳入名录的木拱廊桥逐一划定保护范围、建设控制地带、环境协调区，组织有关部门、专家进行论证，报同级人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_1f7454a102f4_13 : Rule := ⟨"县（市、区）文化和旅游主管部门应当会同自然资源、住房和城乡建设、水行政、林业等有关部门，对纳入名录的木拱廊桥逐一划定保护范围、建设控制地带、环境协调区，组织有关部门、专家进行论证，", "报", "同级人民政府", .approval, .publicNotice, none⟩
theorem rule_1f7454a102f4_13 (e : Evidence) : review check_1f7454a102f4_13 e = .met ↔ inOrder check_1f7454a102f4_13 e :=
  ordered_iff check_1f7454a102f4_13 e
example : tests check_1f7454a102f4_13 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
