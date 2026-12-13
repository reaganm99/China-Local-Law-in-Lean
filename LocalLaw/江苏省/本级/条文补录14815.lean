import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第四十一条（节选）　听证结束后，行政机关应当根据听证笔录，依法作出决定。
指定事件之后的办理记录
-/
def check_9058c6e11002_41 : Rule :=
  ⟨"听证结束", "行政机关应当根据听证笔录，依法作出决定", .after⟩
theorem rule_9058c6e11002_41 (e : Evidence) :
    recordedInPhase check_9058c6e11002_41 e = true ↔ e.sameCase = true ∧
    e.context check_9058c6e11002_41.anchor = .yes ∧ e.occurrence check_9058c6e11002_41.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_9058c6e11002_41.mode e = true :=
  timing_iff check_9058c6e11002_41 e
example : tests check_9058c6e11002_41 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
