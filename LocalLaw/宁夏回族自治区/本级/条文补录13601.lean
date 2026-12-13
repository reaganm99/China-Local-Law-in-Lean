import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第三十五条（节选）　申请住房救助，可以向户籍所在地或者经常居住地乡镇人民政府、街道办事处提出申请，也可以向住房和城乡建设部门提出申请，经审核、公示后，对符合条件的申请人优先给予住房救助。
指定事件之后的办理记录
-/
def check_719fa6e5c2d3_35 : Rule :=
  ⟨"申请住房救助，可以向户籍所在地或者经常居住地乡镇人民政府、街道办事处提出申请，也可以向住房和城乡建设部门提出申请，经审核、公示", "对符合条件的申请人优先给予住房救助", .after⟩
theorem rule_719fa6e5c2d3_35 (e : Evidence) :
    recordedInPhase check_719fa6e5c2d3_35 e = true ↔ e.sameCase = true ∧
    e.context check_719fa6e5c2d3_35.anchor = .yes ∧ e.occurrence check_719fa6e5c2d3_35.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_719fa6e5c2d3_35.mode e = true :=
  timing_iff check_719fa6e5c2d3_35 e
example : tests check_719fa6e5c2d3_35 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
