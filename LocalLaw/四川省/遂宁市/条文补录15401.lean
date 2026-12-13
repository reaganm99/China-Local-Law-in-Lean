import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第三十四条（节选）　城市管理综合行政执法部门可以对在建的违法建（构）筑物采取下列措施：（一）书面责令停止建设；（二）拒不停止建设的，依法扣押施工工具、查封施工现场；仍不停止建设的，立即依法拆除；（三）将违法建设行为书面告知供水、供电、供气等相关企业，并抄告建设单位或者个人；（四）在违法建设行为发生地公示违法建设基本信息。
连续编号分项核对·列举事项的分项归属
-/
def check_7a4e2b8569ae_34 : Rule :=
  ⟨"城市管理综合行政执法部门可以对在建的违法建（构）筑物采取下列措施：", .candidate, ["书面责令停止建设", "拒不停止建设的，依法扣押施工工具、查封施工现场；仍不停止建设的，立即依法拆除", "将违法建设行为书面告知供水、供电、供气等相关企业，并抄告建设单位或者个人", "在违法建设行为发生地公示违法建设基本信息"]⟩
theorem rule_7a4e2b8569ae_34 (e : Evidence) :
    confirmed check_7a4e2b8569ae_34 e = true ↔ e.sameCase = true ∧ e.common check_7a4e2b8569ae_34.head = .yes ∧
      (∃ s ∈ check_7a4e2b8569ae_34.items, matched check_7a4e2b8569ae_34 e s = true) ∧
      (requiresAll check_7a4e2b8569ae_34.mode = true → ∀ s ∈ check_7a4e2b8569ae_34.items, accounted check_7a4e2b8569ae_34 e s = true) :=
  confirmed_iff check_7a4e2b8569ae_34 e
set_option maxRecDepth 4096 in
example : tests check_7a4e2b8569ae_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第十二条（节选）　维护交通安全秩序，遵守下列规范：（一）机动车、非机动车、行人各行其道，普通车辆主动避让执行紧急任务的警车、消防车、救护车、工程抢险车；（二）车辆在出入口和拥堵缓行路段互相礼让、有序通行；（三）车辆通过积水、泥泞和易产生扬尘路段时减速慢行，避免妨碍他人；（四）车辆上下乘客时规范停靠，乘客从右侧上下车；（五）公交车、出租车、网约车文明待客、规范服务，不甩客、欺客和拒载；（六）乘坐公共交通工具时遵守乘车秩序，维护驾驶人员安全驾驶，主动为需要帮助的乘客让座；（七）行人横过道路时，及时安全通过人行横道或者过街设施，不闯红灯，不翻越护栏；（八）爱护共享交通工具，规范有序使用和停放；（九）其他维护交通安全秩序的文明行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_5414b83900be_12 : Rule :=
  ⟨"维护交通安全秩序，遵守下列规范：", .candidate, ["机动车、非机动车、行人各行其道，普通车辆主动避让执行紧急任务的警车、消防车、救护车、工程抢险车", "车辆在出入口和拥堵缓行路段互相礼让、有序通行", "车辆通过积水、泥泞和易产生扬尘路段时减速慢行，避免妨碍他人", "车辆上下乘客时规范停靠，乘客从右侧上下车", "公交车、出租车、网约车文明待客、规范服务，不甩客、欺客和拒载", "乘坐公共交通工具时遵守乘车秩序，维护驾驶人员安全驾驶，主动为需要帮助的乘客让座", "行人横过道路时，及时安全通过人行横道或者过街设施，不闯红灯，不翻越护栏", "爱护共享交通工具，规范有序使用和停放", "其他维护交通安全秩序的文明行为规范"]⟩
theorem rule_5414b83900be_12 (e : Evidence) :
    confirmed check_5414b83900be_12 e = true ↔ e.sameCase = true ∧ e.common check_5414b83900be_12.head = .yes ∧
      (∃ s ∈ check_5414b83900be_12.items, matched check_5414b83900be_12 e s = true) ∧
      (requiresAll check_5414b83900be_12.mode = true → ∀ s ∈ check_5414b83900be_12.items, accounted check_5414b83900be_12 e s = true) :=
  confirmed_iff check_5414b83900be_12 e
set_option maxRecDepth 4096 in
example : tests check_5414b83900be_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
