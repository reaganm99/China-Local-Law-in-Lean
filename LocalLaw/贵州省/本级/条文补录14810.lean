import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第十三条（节选）　在职工（代表）大会闭会期间，企业工会可以组织召开职工代表团（组）长和专门委员会（小组）负责人联席会议，根据职工（代表）大会的授权，研究解决需要临时解决的重要问题以及职工（代表）大会通过的事项在实施过程中出现的问题，并向下一次职工（代表）大会报告。
活动期间的办理记录
-/
def check_4217b32fbe9f_13 : Rule :=
  ⟨"在职工（代表）大会闭会", "企业工会可以组织召开职工代表团（组）长和专门委员会（小组）负责人联席会议，根据职工（代表）大会的授权，研究解决需要临时解决的重要问题以及职工（代表）大会通过的事项在实施过程中出现的问题，并向下一次职工（代表）大会报告", .within⟩
theorem rule_4217b32fbe9f_13 (e : Evidence) :
    recordedInPhase check_4217b32fbe9f_13 e = true ↔ e.sameCase = true ∧
    e.context check_4217b32fbe9f_13.anchor = .yes ∧ e.occurrence check_4217b32fbe9f_13.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_4217b32fbe9f_13.mode e = true :=
  timing_iff check_4217b32fbe9f_13 e
example : tests check_4217b32fbe9f_13 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
