import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第十九条（节选）　从事考察等活动结束后，应向保护区管理机构提交一份考察资料。
指定事件之后的办理记录
-/
def check_8c2a5e439b99_19 : Rule :=
  ⟨"从事考察等活动结束", "应向保护区管理机构提交一份考察资料", .after⟩
theorem rule_8c2a5e439b99_19 (e : Evidence) :
    recordedInPhase check_8c2a5e439b99_19 e = true ↔ e.sameCase = true ∧
    e.context check_8c2a5e439b99_19.anchor = .yes ∧ e.occurrence check_8c2a5e439b99_19.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_8c2a5e439b99_19.mode e = true :=
  timing_iff check_8c2a5e439b99_19 e
example : tests check_8c2a5e439b99_19 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
