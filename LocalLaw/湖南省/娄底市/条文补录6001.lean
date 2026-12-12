import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文节选
第二十二条（节选）　互联网租赁车辆经营企业向社会投放共享交通工具应当履行管理职责，及时规范车辆停放。
并列行动分别核对
-/
def check_b0d5e4261d63_22 : Rule :=
  ⟨"互联网租赁车辆经营企业向社会投放共享交通工具应当", "履行管理职责", "", "及时规范车辆停放", .must⟩
theorem rule_b0d5e4261d63_22 (e : Evidence) :
    review check_b0d5e4261d63_22 e = .met ↔ complete check_b0d5e4261d63_22 e :=
  met_iff check_b0d5e4261d63_22 e
example : tests check_b0d5e4261d63_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
