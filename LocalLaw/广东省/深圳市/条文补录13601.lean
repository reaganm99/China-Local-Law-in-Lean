import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第十七条（节选）　涉及建筑主体或者承重结构变动的装修工程，建设单位应当委托原设计单位或者具有相应资质等级的设计单位提出设计文件，经原审查批准的部门审查批准后，方可组织施工。
指定事件之后的办理记录
-/
def check_0fff5969e256_17 : Rule :=
  ⟨"涉及建筑主体或者承重结构变动的装修工程，建设单位应当委托原设计单位或者具有相应资质等级的设计单位提出设计文件，经原审查批准的部门审查批准", "方可组织施工", .after⟩
theorem rule_0fff5969e256_17 (e : Evidence) :
    recordedInPhase check_0fff5969e256_17 e = true ↔ e.sameCase = true ∧
    e.context check_0fff5969e256_17.anchor = .yes ∧ e.occurrence check_0fff5969e256_17.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0fff5969e256_17.mode e = true :=
  timing_iff check_0fff5969e256_17 e
example : tests check_0fff5969e256_17 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
