import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第十七条（节选）　有关专门委员会、常务委员会工作机构以及有关方面应当提前参与法规草案起草工作，
行动时效性核对
-/
def check_8d26e9c8970b_17 : Rule := ⟨"有关专门委员会、常务委员会工作机构以及有关方面", .timing, "提前", "参与法规草案起草工作"⟩
theorem rule_8d26e9c8970b_17 (e : Evidence) :
    review check_8d26e9c8970b_17 e = .met ↔ fulfilled check_8d26e9c8970b_17 e :=
  met_iff check_8d26e9c8970b_17 e
example : tests check_8d26e9c8970b_17 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第十五条（节选）　市和县（市、区）人民政府应当充分考虑老年人接受服务的便利性和服务半径等因素，
办理程度核对
-/
def check_2fd93f15a258_15 : Rule := ⟨"市和县（市、区）人民政府", .quality, "充分", "考虑老年人接受服务的便利性和服务半径等因素"⟩
theorem rule_2fd93f15a258_15 (e : Evidence) :
    review check_2fd93f15a258_15 e = .met ↔ fulfilled check_2fd93f15a258_15 e :=
  met_iff check_2fd93f15a258_15 e
example : tests check_2fd93f15a258_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文节选
第二十三条（节选）　施工单位及建筑垃圾消纳场所、中转场所应当按照规定设置遮挡围栏和车辆清洗设施，
行动与明示依据核对
-/
def check_4a8c5ce4c918_23 : Rule := ⟨"施工单位及建筑垃圾消纳场所、中转场所", .reference, "按照规定", "设置遮挡围栏和车辆清洗设施"⟩
theorem rule_4a8c5ce4c918_23 (e : Evidence) :
    review check_4a8c5ce4c918_23 e = .met ↔ fulfilled check_4a8c5ce4c918_23 e :=
  met_iff check_4a8c5ce4c918_23 e
example : tests check_4a8c5ce4c918_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黄冈市白莲河库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb
原文节选
第二十七条（节选）　市和涉库的县司法机关、行政执法机关应当严格执行行政执法和刑事司法衔接规定，
办理程度核对
-/
def check_4d5783b3d225_27 : Rule := ⟨"市和涉库的县司法机关、行政执法机关", .quality, "严格", "执行行政执法和刑事司法衔接规定"⟩
theorem rule_4d5783b3d225_27 (e : Evidence) :
    review check_4d5783b3d225_27 e = .met ↔ fulfilled check_4d5783b3d225_27 e :=
  met_iff check_4d5783b3d225_27 e
example : tests check_4d5783b3d225_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
