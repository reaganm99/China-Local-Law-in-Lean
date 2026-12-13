import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第五十八条（节选）　地方性法规公布后，及时在烟台市人民代表大会常务委员会公报和烟台人大信息网以及《烟台日报》上刊载。
指定事件之后的办理记录
-/
def check_77fa3048e858_58 : Rule :=
  ⟨"地方性法规公布", "及时在烟台市人民代表大会常务委员会公报和烟台人大信息网以及《烟台日报》上刊载", .after⟩
theorem rule_77fa3048e858_58 (e : Evidence) :
    recordedInPhase check_77fa3048e858_58 e = true ↔ e.sameCase = true ∧
    e.context check_77fa3048e858_58.anchor = .yes ∧ e.occurrence check_77fa3048e858_58.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_77fa3048e858_58.mode e = true :=
  timing_iff check_77fa3048e858_58 e
example : tests check_77fa3048e858_58 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
