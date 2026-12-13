import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第十三条（节选）　具体停车路段和时段在听取周边单位和居民意见后，现场公示停车时段、范围和违规处理方式。
指定事件之后的办理记录
-/
def check_32af51031136_13 : Rule :=
  ⟨"具体停车路段和时段在听取周边单位和居民意见", "现场公示停车时段、范围和违规处理方式", .after⟩
theorem rule_32af51031136_13 (e : Evidence) :
    recordedInPhase check_32af51031136_13 e = true ↔ e.sameCase = true ∧
    e.context check_32af51031136_13.anchor = .yes ∧ e.occurrence check_32af51031136_13.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_32af51031136_13.mode e = true :=
  timing_iff check_32af51031136_13 e
example : tests check_32af51031136_13 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
