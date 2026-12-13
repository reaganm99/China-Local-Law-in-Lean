import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第五十二条（节选）　建设工程交付使用后，所有权人及其委托的物业管理单位应当按照设计功能和使用说明使用，并按照规定建立健全检查制度，定期组织检查维护、安全评估等活动。
指定事件之后的办理记录
-/
def check_baea46f1855e_52 : Rule :=
  ⟨"建设工程交付使用", "所有权人及其委托的物业管理单位应当按照设计功能和使用说明使用，并按照规定建立健全检查制度，定期组织检查维护、安全评估等活动", .after⟩
theorem rule_baea46f1855e_52 (e : Evidence) :
    recordedInPhase check_baea46f1855e_52 e = true ↔ e.sameCase = true ∧
    e.context check_baea46f1855e_52.anchor = .yes ∧ e.occurrence check_baea46f1855e_52.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_baea46f1855e_52.mode e = true :=
  timing_iff check_baea46f1855e_52 e
example : tests check_baea46f1855e_52 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
