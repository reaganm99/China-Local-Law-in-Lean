import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文节选
第二十二条（节选）　民宿经营者可以向经营场所所在地的县（区）市场监督管理部门提出注册登记和经营许可“证照联办”申请，相关部门分类登记和审批完成后，由市场监督管理部门“证照联办”综合受理窗口统一发放证照。
指定事件之后的办理记录
-/
def check_2b9aee0fd7bf_22 : Rule :=
  ⟨"民宿经营者可以向经营场所所在地的县（区）市场监督管理部门提出注册登记和经营许可“证照联办”申请，相关部门分类登记和审批完成", "由市场监督管理部门“证照联办”综合受理窗口统一发放证照", .after⟩
theorem rule_2b9aee0fd7bf_22 (e : Evidence) :
    recordedInPhase check_2b9aee0fd7bf_22 e = true ↔ e.sameCase = true ∧
    e.context check_2b9aee0fd7bf_22.anchor = .yes ∧ e.occurrence check_2b9aee0fd7bf_22.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_2b9aee0fd7bf_22.mode e = true :=
  timing_iff check_2b9aee0fd7bf_22 e
example : tests check_2b9aee0fd7bf_22 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
