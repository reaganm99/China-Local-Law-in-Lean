import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
原文节选
第六条（节选）　体育活动的经营者取得工商行政部门的营业执照后，应向体育行政主管部门备案。
指定事件之后的办理记录
-/
def check_70f79fc066e5_6 : Rule :=
  ⟨"体育活动的经营者取得工商行政部门的营业执照", "应向体育行政主管部门备案", .after⟩
theorem rule_70f79fc066e5_6 (e : Evidence) :
    recordedInPhase check_70f79fc066e5_6 e = true ↔ e.sameCase = true ∧
    e.context check_70f79fc066e5_6.anchor = .yes ∧ e.occurrence check_70f79fc066e5_6.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_70f79fc066e5_6.mode e = true :=
  timing_iff check_70f79fc066e5_6 e
example : tests check_70f79fc066e5_6 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文节选
第六条（节选）　经纪人开业应向工商行政管理部门申请登记注册，并领取营业执照后，方可从事经纪活动。
指定事件之后的办理记录
-/
def check_4aaf1f404228_6 : Rule :=
  ⟨"经纪人开业应向工商行政管理部门申请登记注册，并领取营业执照", "方可从事经纪活动", .after⟩
theorem rule_4aaf1f404228_6 (e : Evidence) :
    recordedInPhase check_4aaf1f404228_6 e = true ↔ e.sameCase = true ∧
    e.context check_4aaf1f404228_6.anchor = .yes ∧ e.occurrence check_4aaf1f404228_6.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_4aaf1f404228_6.mode e = true :=
  timing_iff check_4aaf1f404228_6 e
example : tests check_4aaf1f404228_6 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
