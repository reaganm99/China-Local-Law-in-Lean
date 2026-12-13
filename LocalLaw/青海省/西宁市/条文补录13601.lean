import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第八条（节选）　严格控制在南北山绿化规划区域内占用绿化用地的建设项目，确需占用绿化用地的建设项目，应当征求南北山绿化主管部门意见后，由林草、自然资源规划等主管部门按程序办理相关审批手续。
指定事件之后的办理记录
-/
def check_313ea1f1c963_8 : Rule :=
  ⟨"严格控制在南北山绿化规划区域内占用绿化用地的建设项目，确需占用绿化用地的建设项目，应当征求南北山绿化主管部门意见", "由林草、自然资源规划等主管部门按程序办理相关审批手续", .after⟩
theorem rule_313ea1f1c963_8 (e : Evidence) :
    recordedInPhase check_313ea1f1c963_8 e = true ↔ e.sameCase = true ∧
    e.context check_313ea1f1c963_8.anchor = .yes ∧ e.occurrence check_313ea1f1c963_8.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_313ea1f1c963_8.mode e = true :=
  timing_iff check_313ea1f1c963_8 e
example : tests check_313ea1f1c963_8 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
