import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第三十三条（节选）　建设单位应当在办理房屋所有权初始登记之前，将首次业主大会会议筹备经费交至物业所在地的镇人民政府或者街道办事处，由业主大会筹备组使用。
指定事件之前的办理记录
-/
def check_fce4f4cb8ec2_33 : Rule :=
  ⟨"建设单位应当在办理房屋所有权初始登记", "将首次业主大会会议筹备经费交至物业所在地的镇人民政府或者街道办事处，由业主大会筹备组使用", .before⟩
theorem rule_fce4f4cb8ec2_33 (e : Evidence) :
    recordedInPhase check_fce4f4cb8ec2_33 e = true ↔ e.sameCase = true ∧
    e.context check_fce4f4cb8ec2_33.anchor = .yes ∧ e.occurrence check_fce4f4cb8ec2_33.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_fce4f4cb8ec2_33.mode e = true :=
  timing_iff check_fce4f4cb8ec2_33 e
example : tests check_fce4f4cb8ec2_33 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
