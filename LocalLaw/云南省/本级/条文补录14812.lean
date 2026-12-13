import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第十三条（节选）　村民委员会拟订的村民自治章程、村规民约应当提交村民会议讨论通过后，在村中张榜公布，并报乡级人民政府备案。
指定事件之后的办理记录
-/
def check_338b9f9fd12f_13 : Rule :=
  ⟨"村民委员会拟订的村民自治章程、村规民约应当提交村民会议讨论通过", "在村中张榜公布，并报乡级人民政府备案", .after⟩
theorem rule_338b9f9fd12f_13 (e : Evidence) :
    recordedInPhase check_338b9f9fd12f_13 e = true ↔ e.sameCase = true ∧
    e.context check_338b9f9fd12f_13.anchor = .yes ∧ e.occurrence check_338b9f9fd12f_13.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_338b9f9fd12f_13.mode e = true :=
  timing_iff check_338b9f9fd12f_13 e
example : tests check_338b9f9fd12f_13 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
