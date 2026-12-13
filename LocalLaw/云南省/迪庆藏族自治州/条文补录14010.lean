import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第三十四条（节选）　施工结束后，建设单位应当及时恢复绿地原状。
指定事件之后的办理记录
-/
def check_1d9ccb0f1607_34 : Rule :=
  ⟨"施工结束", "建设单位应当及时恢复绿地原状", .after⟩
theorem rule_1d9ccb0f1607_34 (e : Evidence) :
    recordedInPhase check_1d9ccb0f1607_34 e = true ↔ e.sameCase = true ∧
    e.context check_1d9ccb0f1607_34.anchor = .yes ∧ e.occurrence check_1d9ccb0f1607_34.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_1d9ccb0f1607_34.mode e = true :=
  timing_iff check_1d9ccb0f1607_34 e
example : tests check_1d9ccb0f1607_34 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
