import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《怀化市促进快递业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181907350630190820c7eee3fb3
原文节选
第七条（节选）　国家机关、企业事业单位、社会团体以及商业楼宇、园区等应当在适宜位置设置接收快件的场所，并且为快递从业人员的临时停车、派送等提供必要便利。
同案两步履行核对
-/
def check_9aa399e23cf7_7 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体以及商业楼宇、园区等应当", "在适宜位置设置接收快件的场所", "并且", "为快递从业人员的临时停车、派送等提供必要便利", .must⟩
theorem rule_9aa399e23cf7_7 (e : Evidence) :
    review check_9aa399e23cf7_7 e = .met ↔ complete check_9aa399e23cf7_7 e :=
  met_iff check_9aa399e23cf7_7 e
example : tests check_9aa399e23cf7_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
