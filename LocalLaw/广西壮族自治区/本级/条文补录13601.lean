import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第六十五条（节选）　自治区或者自治县的自治条例、单行条例报经批准后，分别由自治区或者自治县人民代表大会常务委员会发布公告予以公布。
指定事件之后的办理记录
-/
def check_0c4bde179be1_65 : Rule :=
  ⟨"自治区或者自治县的自治条例、单行条例报经批准", "分别由自治区或者自治县人民代表大会常务委员会发布公告予以公布", .after⟩
theorem rule_0c4bde179be1_65 (e : Evidence) :
    recordedInPhase check_0c4bde179be1_65 e = true ↔ e.sameCase = true ∧
    e.context check_0c4bde179be1_65.anchor = .yes ∧ e.occurrence check_0c4bde179be1_65.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0c4bde179be1_65.mode e = true :=
  timing_iff check_0c4bde179be1_65 e
example : tests check_0c4bde179be1_65 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
