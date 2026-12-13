import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文节选
第十一条（节选）　村（居）民委员会所在地的名称，由申请设立村（居）民委员会的镇（乡）人民政府或者街道办事处提出，征求区（县、市）地名行政主管部门意见后，报区（县、市）人民政府在依法批准设立村（居）民委员会时一并确定。
指定事件之后的办理记录
-/
def check_f0863ea7d5ca_11 : Rule :=
  ⟨"村（居）民委员会所在地的名称，由申请设立村（居）民委员会的镇（乡）人民政府或者街道办事处提出，征求区（县、市）地名行政主管部门意见", "报区（县、市）人民政府在依法批准设立村（居）民委员会时一并确定", .after⟩
theorem rule_f0863ea7d5ca_11 (e : Evidence) :
    recordedInPhase check_f0863ea7d5ca_11 e = true ↔ e.sameCase = true ∧
    e.context check_f0863ea7d5ca_11.anchor = .yes ∧ e.occurrence check_f0863ea7d5ca_11.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_f0863ea7d5ca_11.mode e = true :=
  timing_iff check_f0863ea7d5ca_11 e
example : tests check_f0863ea7d5ca_11 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
