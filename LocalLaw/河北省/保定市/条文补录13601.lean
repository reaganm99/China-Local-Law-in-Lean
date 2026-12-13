import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第十六条（节选）　永久性绿地的确定、变更，由市、县（市、区）人民政府提出，经本级人民代表大会常务委员会审议通过后，向社会公布。
指定事件之后的办理记录
-/
def check_c0c1300d0bb2_16 : Rule :=
  ⟨"永久性绿地的确定、变更，由市、县（市、区）人民政府提出，经本级人民代表大会常务委员会审议通过", "向社会公布", .after⟩
theorem rule_c0c1300d0bb2_16 (e : Evidence) :
    recordedInPhase check_c0c1300d0bb2_16 e = true ↔ e.sameCase = true ∧
    e.context check_c0c1300d0bb2_16.anchor = .yes ∧ e.occurrence check_c0c1300d0bb2_16.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_c0c1300d0bb2_16.mode e = true :=
  timing_iff check_c0c1300d0bb2_16 e
example : tests check_c0c1300d0bb2_16 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
