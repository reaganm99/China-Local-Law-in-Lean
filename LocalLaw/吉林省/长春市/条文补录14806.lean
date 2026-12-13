import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第二十二条（节选）　轨道交通建设工程竣工后，应当按照国家有关规定组织试运行、试运营。
指定事件之后的办理记录
-/
def check_2ed894ca30c5_22 : Rule :=
  ⟨"轨道交通建设工程竣工", "应当按照国家有关规定组织试运行、试运营", .after⟩
theorem rule_2ed894ca30c5_22 (e : Evidence) :
    recordedInPhase check_2ed894ca30c5_22 e = true ↔ e.sameCase = true ∧
    e.context check_2ed894ca30c5_22.anchor = .yes ∧ e.occurrence check_2ed894ca30c5_22.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_2ed894ca30c5_22.mode e = true :=
  timing_iff check_2ed894ca30c5_22 e
example : tests check_2ed894ca30c5_22 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
