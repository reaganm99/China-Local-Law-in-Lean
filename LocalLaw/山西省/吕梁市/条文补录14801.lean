import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《吕梁市碛口古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc
原文节选
第十条（节选）　挂牌保护的建筑物、构筑物的修缮方案由产权人申报，经县人民政府确定的古镇保护和管理机构审核后，依照有关法律法规的规定报有关部门审批同意。
指定事件之后的办理记录
-/
def check_f835dac31e6c_10 : Rule :=
  ⟨"挂牌保护的建筑物、构筑物的修缮方案由产权人申报，经县人民政府确定的古镇保护和管理机构审核", "依照有关法律法规的规定报有关部门审批同意", .after⟩
theorem rule_f835dac31e6c_10 (e : Evidence) :
    recordedInPhase check_f835dac31e6c_10 e = true ↔ e.sameCase = true ∧
    e.context check_f835dac31e6c_10.anchor = .yes ∧ e.occurrence check_f835dac31e6c_10.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_f835dac31e6c_10.mode e = true :=
  timing_iff check_f835dac31e6c_10 e
example : tests check_f835dac31e6c_10 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
