import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第六条（节选）　赣南客家围屋所在地的村（居）民委员会具体做好以下工作：（一）协助做好赣南客家围屋保护发展规划的编制；（二）配合做好赣南客家围屋保护的宣传工作；（三）协助开展赣南客家围屋的灾害、白蚁防治工作；（四）制定村规民约，规范村（居）民保护利用赣南客家围屋的行为；（五）劝阻、制止、报告违反赣南客家围屋保护规定的行为。
连续编号分项核对·列举事项的分项归属
-/
def check_c6344acd3aa4_6 : Rule :=
  ⟨"赣南客家围屋所在地的村（居）民委员会具体做好以下工作：", .candidate, ["协助做好赣南客家围屋保护发展规划的编制", "配合做好赣南客家围屋保护的宣传工作", "协助开展赣南客家围屋的灾害、白蚁防治工作", "制定村规民约，规范村（居）民保护利用赣南客家围屋的行为", "劝阻、制止、报告违反赣南客家围屋保护规定的行为"]⟩
theorem rule_c6344acd3aa4_6 (e : Evidence) :
    confirmed check_c6344acd3aa4_6 e = true ↔ e.sameCase = true ∧ e.common check_c6344acd3aa4_6.head = .yes ∧
      (∃ s ∈ check_c6344acd3aa4_6.items, matched check_c6344acd3aa4_6 e s = true) ∧
      (requiresAll check_c6344acd3aa4_6.mode = true → ∀ s ∈ check_c6344acd3aa4_6.items, accounted check_c6344acd3aa4_6 e s = true) :=
  confirmed_iff check_c6344acd3aa4_6 e
set_option maxRecDepth 4096 in
example : tests check_c6344acd3aa4_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第十四条（节选）　文明出行，遵守下列规范：（一）遵守交规，安全驾驶，按照规定戴安全头盔、使用安全带；（二）停放车辆规范有序，服从管理；（三）礼让行人，遇执行紧急任务的警车、消防车、救护车、工程救险车等车辆时主动让行；（四）行人通过路口、横过道路时，走人行横道或者过街设施，不在车行道内停留、嬉闹；（五）乘坐公共交通工具时，主动为老弱病残孕等需要帮助的乘客让座；（六）爱护共享车辆，文明用车，不损坏、不丢弃；（七）其他文明出行的行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_f0eecf66679a_14 : Rule :=
  ⟨"文明出行，遵守下列规范：", .candidate, ["遵守交规，安全驾驶，按照规定戴安全头盔、使用安全带", "停放车辆规范有序，服从管理", "礼让行人，遇执行紧急任务的警车、消防车、救护车、工程救险车等车辆时主动让行", "行人通过路口、横过道路时，走人行横道或者过街设施，不在车行道内停留、嬉闹", "乘坐公共交通工具时，主动为老弱病残孕等需要帮助的乘客让座", "爱护共享车辆，文明用车，不损坏、不丢弃", "其他文明出行的行为规范"]⟩
theorem rule_f0eecf66679a_14 (e : Evidence) :
    confirmed check_f0eecf66679a_14 e = true ↔ e.sameCase = true ∧ e.common check_f0eecf66679a_14.head = .yes ∧
      (∃ s ∈ check_f0eecf66679a_14.items, matched check_f0eecf66679a_14 e s = true) ∧
      (requiresAll check_f0eecf66679a_14.mode = true → ∀ s ∈ check_f0eecf66679a_14.items, accounted check_f0eecf66679a_14 e s = true) :=
  confirmed_iff check_f0eecf66679a_14 e
set_option maxRecDepth 4096 in
example : tests check_f0eecf66679a_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第二十条（节选）　文明就医，遵守下列规范：（一）遵守医疗机构正常秩序；（二）尊重医务人员，按照规定配合诊疗活动；（三）通过合法途径解决医疗纠纷；（四）其他文明就医的行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_f0eecf66679a_20 : Rule :=
  ⟨"文明就医，遵守下列规范：", .candidate, ["遵守医疗机构正常秩序", "尊重医务人员，按照规定配合诊疗活动", "通过合法途径解决医疗纠纷", "其他文明就医的行为规范"]⟩
theorem rule_f0eecf66679a_20 (e : Evidence) :
    confirmed check_f0eecf66679a_20 e = true ↔ e.sameCase = true ∧ e.common check_f0eecf66679a_20.head = .yes ∧
      (∃ s ∈ check_f0eecf66679a_20.items, matched check_f0eecf66679a_20 e s = true) ∧
      (requiresAll check_f0eecf66679a_20.mode = true → ∀ s ∈ check_f0eecf66679a_20.items, accounted check_f0eecf66679a_20 e s = true) :=
  confirmed_iff check_f0eecf66679a_20 e
set_option maxRecDepth 4096 in
example : tests check_f0eecf66679a_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
