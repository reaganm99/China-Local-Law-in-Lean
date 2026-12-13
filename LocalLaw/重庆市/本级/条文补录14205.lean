import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文节选
第四十二条（节选）　本条例生效前已取得燃气经营许可证的液化气经营者，燃气经营许可证有效期满后，应当依照本条例规定重新申办燃气经营许可证。
指定事件之后的办理记录
-/
def check_cd55c1200222_42 : Rule :=
  ⟨"本条例生效前已取得燃气经营许可证的液化气经营者，燃气经营许可证有效期满", "应当依照本条例规定重新申办燃气经营许可证", .after⟩
theorem rule_cd55c1200222_42 (e : Evidence) :
    recordedInPhase check_cd55c1200222_42 e = true ↔ e.sameCase = true ∧
    e.context check_cd55c1200222_42.anchor = .yes ∧ e.occurrence check_cd55c1200222_42.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_cd55c1200222_42.mode e = true :=
  timing_iff check_cd55c1200222_42 e
example : tests check_cd55c1200222_42 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
