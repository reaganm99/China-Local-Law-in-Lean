import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第四十七条（节选）　市人民代表大会常务委员会通过的地方性法规解释报经省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。
指定事件之后的办理记录
-/
def check_8cc1596624e5_47 : Rule :=
  ⟨"市人民代表大会常务委员会通过的地方性法规解释报经省人民代表大会常务委员会批准", "由常务委员会发布公告予以公布", .after⟩
theorem rule_8cc1596624e5_47 (e : Evidence) :
    recordedInPhase check_8cc1596624e5_47 e = true ↔ e.sameCase = true ∧
    e.context check_8cc1596624e5_47.anchor = .yes ∧ e.occurrence check_8cc1596624e5_47.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_8cc1596624e5_47.mode e = true :=
  timing_iff check_8cc1596624e5_47 e
example : tests check_8cc1596624e5_47 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
