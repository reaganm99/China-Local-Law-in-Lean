import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《吉林市人民防空工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
原文节选
第二十条（节选）　对危及安全，不宜使用的人防工程设施，管理单位应提出报废申请，经市人防主管部门审查同意，报省人防主管部门批准后，方可报废。
指定事件之后的办理记录
-/
def check_905357760079_20 : Rule :=
  ⟨"对危及安全，不宜使用的人防工程设施，管理单位应提出报废申请，经市人防主管部门审查同意，报省人防主管部门批准", "方可报废", .after⟩
theorem rule_905357760079_20 (e : Evidence) :
    recordedInPhase check_905357760079_20 e = true ↔ e.sameCase = true ∧
    e.context check_905357760079_20.anchor = .yes ∧ e.occurrence check_905357760079_20.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_905357760079_20.mode e = true :=
  timing_iff check_905357760079_20 e
example : tests check_905357760079_20 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文节选
第十五条（节选）　住宅电梯保修期满后，经所有权人同意，电梯需要更新、改造、重大修理的费用，按照相关规定可以申请使用住宅专项维修资金。
指定事件之后的办理记录
-/
def check_757531087719_15 : Rule :=
  ⟨"住宅电梯保修期满", "经所有权人同意，电梯需要更新、改造、重大修理的费用，按照相关规定可以申请使用住宅专项维修资金", .after⟩
theorem rule_757531087719_15 (e : Evidence) :
    recordedInPhase check_757531087719_15 e = true ↔ e.sameCase = true ∧
    e.context check_757531087719_15.anchor = .yes ∧ e.occurrence check_757531087719_15.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_757531087719_15.mode e = true :=
  timing_iff check_757531087719_15 e
example : tests check_757531087719_15 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
