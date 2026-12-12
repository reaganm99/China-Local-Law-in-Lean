import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第二十七条（节选）　实行政府定价、政府指导价停车服务的收费标准，由发展改革部门会同有关部门和单位，根据不同区域、不同时段，科学制定差别化机动车停车服务收费标准，报本级人民政府批准后公布并执行。
报批后两项程序核对
-/
def check_32af51031136_27 : Rule := ⟨"实行政府定价、政府指导价停车服务的收费标准，由发展改革部门会同有关部门和单位，根据不同区域、不同时段，科学制定差别化机动车停车服务收费标准，", "报", "本级人民政府", .approval, .publish, some .execute⟩
theorem rule_32af51031136_27 (e : Evidence) : review check_32af51031136_27 e = .met ↔ inOrder check_32af51031136_27 e :=
  ordered_iff check_32af51031136_27 e
example : tests check_32af51031136_27 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
