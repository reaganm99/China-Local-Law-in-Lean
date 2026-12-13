import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第九条（节选）　城市供水单位依法登记注册后，方可从事经营活动。
指定事件之后的办理记录
-/
def check_f00cbfab531b_9 : Rule :=
  ⟨"城市供水单位依法登记注册", "方可从事经营活动", .after⟩
theorem rule_f00cbfab531b_9 (e : Evidence) :
    recordedInPhase check_f00cbfab531b_9 e = true ↔ e.sameCase = true ∧
    e.context check_f00cbfab531b_9.anchor = .yes ∧ e.occurrence check_f00cbfab531b_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_f00cbfab531b_9.mode e = true :=
  timing_iff check_f00cbfab531b_9 e
example : tests check_f00cbfab531b_9 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
