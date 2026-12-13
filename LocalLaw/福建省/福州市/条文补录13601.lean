import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第十三条（节选）　凡是新建、改建、扩建、维修温泉水井(含一级温泉保护区内冷水井)、铺设温泉管道，修建保温蓄水设施，以及进行与开采、取用温泉有关的施工活动的单位和个人，应提供有关部门的批准文件和设计技术资料，经市温泉主管部门批准，领取《施工许可证》后方可动工，竣工后，由市温泉主管部门会同其他批准机关进行审查验收。
指定事件之后的办理记录
-/
def check_dd06532b5e90_13 : Rule :=
  ⟨"凡是新建、改建、扩建、维修温泉水井(含一级温泉保护区内冷水井)、铺设温泉管道，修建保温蓄水设施，以及进行与开采、取用温泉有关的施工活动的单位和个人，应提供有关部门的批准文件和设计技术资料，经市温泉主管部门批准，领取《施工许可证》后方可动工，竣工", "由市温泉主管部门会同其他批准机关进行审查验收", .after⟩
theorem rule_dd06532b5e90_13 (e : Evidence) :
    recordedInPhase check_dd06532b5e90_13 e = true ↔ e.sameCase = true ∧
    e.context check_dd06532b5e90_13.anchor = .yes ∧ e.occurrence check_dd06532b5e90_13.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_dd06532b5e90_13.mode e = true :=
  timing_iff check_dd06532b5e90_13 e
example : tests check_dd06532b5e90_13 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
