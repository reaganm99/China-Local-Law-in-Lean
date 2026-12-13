import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第八条（节选）　在公共场所，遵守下列文明行为规范：（一）文明用语，不讲粗话、脏话；（二）不高声喧哗，轻声接打电话，使用音频视频设备时避免外放声音干扰他人；（三）着装干净整洁，不赤裸身体，遵守相关场所对着装的要求；（四）等候服务依次排队，服从“一米线”标识要求，礼让老、弱、病、残、孕及携带婴幼儿的人员；（五）爱护公共设施，合理使用公共设施，在指定位置发布信息，不随意涂写、刻画、张贴，不霸占、躺卧公共座椅；（六）开展广场舞、打陀螺、甩响鞭等活动时，不得影响他人正常生活、工作和学习。
连续编号分项核对·列举事项的分项归属
-/
def check_a28afd057b94_8 : Rule :=
  ⟨"在公共场所，遵守下列文明行为规范：", .candidate, ["文明用语，不讲粗话、脏话", "不高声喧哗，轻声接打电话，使用音频视频设备时避免外放声音干扰他人", "着装干净整洁，不赤裸身体，遵守相关场所对着装的要求", "等候服务依次排队，服从“一米线”标识要求，礼让老、弱、病、残、孕及携带婴幼儿的人员", "爱护公共设施，合理使用公共设施，在指定位置发布信息，不随意涂写、刻画、张贴，不霸占、躺卧公共座椅", "开展广场舞、打陀螺、甩响鞭等活动时，不得影响他人正常生活、工作和学习"]⟩
theorem rule_a28afd057b94_8 (e : Evidence) :
    confirmed check_a28afd057b94_8 e = true ↔ e.sameCase = true ∧ e.common check_a28afd057b94_8.head = .yes ∧
      (∃ s ∈ check_a28afd057b94_8.items, matched check_a28afd057b94_8 e s = true) ∧
      (requiresAll check_a28afd057b94_8.mode = true → ∀ s ∈ check_a28afd057b94_8.items, accounted check_a28afd057b94_8 e s = true) :=
  confirmed_iff check_a28afd057b94_8 e
set_option maxRecDepth 4096 in
example : tests check_a28afd057b94_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第十条（节选）　文明出行，遵守下列文明行为规范：（一）按照道路标志、标线、交通信号灯指示通行，行人通过路口或者横过道路应当走人行横道或者过街设施，通过有交通信号灯的人行横道应当按照交通信号指示通行，帮助行走不便的行人及时安全通过；（二）公交车和出租车驾驶人应当文明待客、规范服务，保持车辆干净整洁，上下客时有序停靠，不甩客、欺客和拒载；（三）乘坐公共交通工具应当自觉排队，前上后下，遵守乘车规定，主动为有需要的乘客让座，维护驾驶员安全驾驶；（四）驾驶机动车行经人行横道时礼让行人，行人安全迅速通过。
连续编号分项核对·列举事项的分项归属
-/
def check_a28afd057b94_10 : Rule :=
  ⟨"文明出行，遵守下列文明行为规范：", .candidate, ["按照道路标志、标线、交通信号灯指示通行，行人通过路口或者横过道路应当走人行横道或者过街设施，通过有交通信号灯的人行横道应当按照交通信号指示通行，帮助行走不便的行人及时安全通过", "公交车和出租车驾驶人应当文明待客、规范服务，保持车辆干净整洁，上下客时有序停靠，不甩客、欺客和拒载", "乘坐公共交通工具应当自觉排队，前上后下，遵守乘车规定，主动为有需要的乘客让座，维护驾驶员安全驾驶", "驾驶机动车行经人行横道时礼让行人，行人安全迅速通过"]⟩
theorem rule_a28afd057b94_10 (e : Evidence) :
    confirmed check_a28afd057b94_10 e = true ↔ e.sameCase = true ∧ e.common check_a28afd057b94_10.head = .yes ∧
      (∃ s ∈ check_a28afd057b94_10.items, matched check_a28afd057b94_10 e s = true) ∧
      (requiresAll check_a28afd057b94_10.mode = true → ∀ s ∈ check_a28afd057b94_10.items, accounted check_a28afd057b94_10 e s = true) :=
  confirmed_iff check_a28afd057b94_10 e
set_option maxRecDepth 4096 in
example : tests check_a28afd057b94_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第十四条（节选）　维护良好医疗秩序，遵守下列文明行为规范：（一）遵守各项诊疗服务制度；（二）尊重医护人员，不侮辱、谩骂、威胁医护人员；（三）通过合法途径解决医疗纠纷；（四）其他维护医疗秩序的文明行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_a28afd057b94_14 : Rule :=
  ⟨"维护良好医疗秩序，遵守下列文明行为规范：", .candidate, ["遵守各项诊疗服务制度", "尊重医护人员，不侮辱、谩骂、威胁医护人员", "通过合法途径解决医疗纠纷", "其他维护医疗秩序的文明行为规范"]⟩
theorem rule_a28afd057b94_14 (e : Evidence) :
    confirmed check_a28afd057b94_14 e = true ↔ e.sameCase = true ∧ e.common check_a28afd057b94_14.head = .yes ∧
      (∃ s ∈ check_a28afd057b94_14.items, matched check_a28afd057b94_14 e s = true) ∧
      (requiresAll check_a28afd057b94_14.mode = true → ∀ s ∈ check_a28afd057b94_14.items, accounted check_a28afd057b94_14 e s = true) :=
  confirmed_iff check_a28afd057b94_14 e
set_option maxRecDepth 4096 in
example : tests check_a28afd057b94_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
