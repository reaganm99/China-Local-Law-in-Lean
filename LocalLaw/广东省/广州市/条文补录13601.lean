import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第二十条（节选）　自然资源行政主管部门应当在核准登记后，发给房地产权证书。
指定事件之后的办理记录
-/
def check_05334fdfe300_20 : Rule :=
  ⟨"自然资源行政主管部门应当在核准登记", "发给房地产权证书", .after⟩
theorem rule_05334fdfe300_20 (e : Evidence) :
    recordedInPhase check_05334fdfe300_20 e = true ↔ e.sameCase = true ∧
    e.context check_05334fdfe300_20.anchor = .yes ∧ e.occurrence check_05334fdfe300_20.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_05334fdfe300_20.mode e = true :=
  timing_iff check_05334fdfe300_20 e
example : tests check_05334fdfe300_20 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第二十二条（节选）　生产、销售殡仪丧葬用品的单位和个人，须经市民政部门审查批准并到工商行政管理部门登记注册后，方可经营。
指定事件之后的办理记录
-/
def check_32b2fa54186e_22 : Rule :=
  ⟨"生产、销售殡仪丧葬用品的单位和个人，须经市民政部门审查批准并到工商行政管理部门登记注册", "方可经营", .after⟩
theorem rule_32b2fa54186e_22 (e : Evidence) :
    recordedInPhase check_32b2fa54186e_22 e = true ↔ e.sameCase = true ∧
    e.context check_32b2fa54186e_22.anchor = .yes ∧ e.occurrence check_32b2fa54186e_22.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_32b2fa54186e_22.mode e = true :=
  timing_iff check_32b2fa54186e_22 e
example : tests check_32b2fa54186e_22 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
