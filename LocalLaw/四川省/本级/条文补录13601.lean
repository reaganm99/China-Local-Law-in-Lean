import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第三条（节选）　在省人民代表大会闭会期间，根据省人民代表大会常务委员会主任会议提名，省人民代表大会常务委员会任免省人民代表大会专门委员会的个别副主任委员、部分委员。
活动期间的办理记录
-/
def check_18882679a19f_3 : Rule :=
  ⟨"在省人民代表大会闭会", "根据省人民代表大会常务委员会主任会议提名，省人民代表大会常务委员会任免省人民代表大会专门委员会的个别副主任委员、部分委员", .within⟩
theorem rule_18882679a19f_3 (e : Evidence) :
    recordedInPhase check_18882679a19f_3 e = true ↔ e.sameCase = true ∧
    e.context check_18882679a19f_3.anchor = .yes ∧ e.occurrence check_18882679a19f_3.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_18882679a19f_3.mode e = true :=
  timing_iff check_18882679a19f_3 e
example : tests check_18882679a19f_3 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第三十二条（节选）　有审批权的古树名木主管部门受理移植或者砍伐的申请后，应当进行审查，必要时可以组织专家论证，保存相关资料，并进行公示，接受公众监督。
指定事件之后的办理记录
-/
def check_b4d576b45b1a_32 : Rule :=
  ⟨"有审批权的古树名木主管部门受理移植或者砍伐的申请", "应当进行审查，必要时可以组织专家论证，保存相关资料，并进行公示，接受公众监督", .after⟩
theorem rule_b4d576b45b1a_32 (e : Evidence) :
    recordedInPhase check_b4d576b45b1a_32 e = true ↔ e.sameCase = true ∧
    e.context check_b4d576b45b1a_32.anchor = .yes ∧ e.occurrence check_b4d576b45b1a_32.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b4d576b45b1a_32.mode e = true :=
  timing_iff check_b4d576b45b1a_32 e
example : tests check_b4d576b45b1a_32 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第四十二条（节选）　在城市、镇规划区内以划拨方式提供国有建设用地使用权的建设项目，经有关部门批准、核准后，建设单位应当持选址意见书、建设用地位置界限图，以及项目审批等有关文件资料，向城市、县人民政府城乡规划主管部门提出建设用地规划许可申请，由城市、县人民政府城乡规划主管部门依据控制性详细规划核定建设用地的位置、面积、允许建设的范围，核发建设用地规划许可证。
指定事件之后的办理记录
-/
def check_8797dac80494_42 : Rule :=
  ⟨"在城市、镇规划区内以划拨方式提供国有建设用地使用权的建设项目，经有关部门批准、核准", "建设单位应当持选址意见书、建设用地位置界限图，以及项目审批等有关文件资料，向城市、县人民政府城乡规划主管部门提出建设用地规划许可申请，由城市、县人民政府城乡规划主管部门依据控制性详细规划核定建设用地的位置、面积、允许建设的范围，核发建设用地规划许可证", .after⟩
theorem rule_8797dac80494_42 (e : Evidence) :
    recordedInPhase check_8797dac80494_42 e = true ↔ e.sameCase = true ∧
    e.context check_8797dac80494_42.anchor = .yes ∧ e.occurrence check_8797dac80494_42.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_8797dac80494_42.mode e = true :=
  timing_iff check_8797dac80494_42 e
example : tests check_8797dac80494_42 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第二十条（节选）　建设单位或个人依法办理用地手续后，应按本条例第二十五条规定提出开工申请。
指定事件之后的办理记录
-/
def check_2ae89507143a_20 : Rule :=
  ⟨"建设单位或个人依法办理用地手续", "应按本条例第二十五条规定提出开工申请", .after⟩
theorem rule_2ae89507143a_20 (e : Evidence) :
    recordedInPhase check_2ae89507143a_20 e = true ↔ e.sameCase = true ∧
    e.context check_2ae89507143a_20.anchor = .yes ∧ e.occurrence check_2ae89507143a_20.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_2ae89507143a_20.mode e = true :=
  timing_iff check_2ae89507143a_20 e
example : tests check_2ae89507143a_20 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
