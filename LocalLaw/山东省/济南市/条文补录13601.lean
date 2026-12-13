import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《济南市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f042173005
原文节选
第十七条（节选）　专职督学和兼职督学随访督导结束后，应向教育督导机构作出书面报告。
指定事件之后的办理记录
-/
def check_193bb6ef1ee3_17 : Rule :=
  ⟨"专职督学和兼职督学随访督导结束", "应向教育督导机构作出书面报告", .after⟩
theorem rule_193bb6ef1ee3_17 (e : Evidence) :
    recordedInPhase check_193bb6ef1ee3_17 e = true ↔ e.sameCase = true ∧
    e.context check_193bb6ef1ee3_17.anchor = .yes ∧ e.occurrence check_193bb6ef1ee3_17.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_193bb6ef1ee3_17.mode e = true :=
  timing_iff check_193bb6ef1ee3_17 e
example : tests check_193bb6ef1ee3_17 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
