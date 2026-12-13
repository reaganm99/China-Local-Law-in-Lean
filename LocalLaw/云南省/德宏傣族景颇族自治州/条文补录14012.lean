import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第十七条（节选）　自治州、县（市）文化和旅游行政主管部门应当对境外组织或者个人按规定经批准后，在自治州境内开展的非物质文化遗产调查活动实施监督和管理。
指定事件之后的办理记录
-/
def check_1e943acc02a0_17 : Rule :=
  ⟨"自治州、县（市）文化和旅游行政主管部门应当对境外组织或者个人按规定经批准", "在自治州境内开展的非物质文化遗产调查活动实施监督和管理", .after⟩
theorem rule_1e943acc02a0_17 (e : Evidence) :
    recordedInPhase check_1e943acc02a0_17 e = true ↔ e.sameCase = true ∧
    e.context check_1e943acc02a0_17.anchor = .yes ∧ e.occurrence check_1e943acc02a0_17.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_1e943acc02a0_17.mode e = true :=
  timing_iff check_1e943acc02a0_17 e
example : tests check_1e943acc02a0_17 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
