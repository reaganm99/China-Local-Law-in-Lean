import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第五条（节选）　在国家制定的法律、行政法规或者本省人民代表大会及其常务委员会制定的地方性法规生效后，市地方性法规同法律、行政法规、本省人民代表大会及其常务委员会制定的地方性法规相抵触的规定无效，市人民代表大会或者市人民代表大会常务委员会应当予以修改或者废止。
指定事件之后的办理记录
-/
def check_9b09218cc756_5 : Rule :=
  ⟨"在国家制定的法律、行政法规或者本省人民代表大会及其常务委员会制定的地方性法规生效", "市地方性法规同法律、行政法规、本省人民代表大会及其常务委员会制定的地方性法规相抵触的规定无效，市人民代表大会或者市人民代表大会常务委员会应当予以修改或者废止", .after⟩
theorem rule_9b09218cc756_5 (e : Evidence) :
    recordedInPhase check_9b09218cc756_5 e = true ↔ e.sameCase = true ∧
    e.context check_9b09218cc756_5.anchor = .yes ∧ e.occurrence check_9b09218cc756_5.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_9b09218cc756_5.mode e = true :=
  timing_iff check_9b09218cc756_5 e
example : tests check_9b09218cc756_5 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
