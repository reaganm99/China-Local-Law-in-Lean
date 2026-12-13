import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文节选
第三十四条（节选）　本条例经湖南省人民代表大会常务委员会批准后，由衡阳市人民代表大会常务委员会公布，自2017年3月1日起施行。
指定事件之后的办理记录
-/
def check_9713ae27cae4_34 : Rule :=
  ⟨"本条例经湖南省人民代表大会常务委员会批准", "由衡阳市人民代表大会常务委员会公布，自2017年3月1日起施行", .after⟩
theorem rule_9713ae27cae4_34 (e : Evidence) :
    recordedInPhase check_9713ae27cae4_34 e = true ↔ e.sameCase = true ∧
    e.context check_9713ae27cae4_34.anchor = .yes ∧ e.occurrence check_9713ae27cae4_34.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_9713ae27cae4_34.mode e = true :=
  timing_iff check_9713ae27cae4_34 e
example : tests check_9713ae27cae4_34 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
