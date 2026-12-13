import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第十一条（节选）　选举工作结束后，选举工作机构即行撤销。
指定事件之后的办理记录
-/
def check_b609e7393bec_11 : Rule :=
  ⟨"选举工作结束", "选举工作机构即行撤销", .after⟩
theorem rule_b609e7393bec_11 (e : Evidence) :
    recordedInPhase check_b609e7393bec_11 e = true ↔ e.sameCase = true ∧
    e.context check_b609e7393bec_11.anchor = .yes ∧ e.occurrence check_b609e7393bec_11.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b609e7393bec_11.mode e = true :=
  timing_iff check_b609e7393bec_11 e
example : tests check_b609e7393bec_11 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
