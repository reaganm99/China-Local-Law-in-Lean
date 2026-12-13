import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第十八条（节选）　在浦市历史文化名镇保护范围内，以划拨方式提供国有土地使用权的建设项目，建设单位在报送有关部门批准或者核准前，应当申请核发选址意见书。
指定事件之前的办理记录
-/
def check_e88c8f675ce4_18 : Rule :=
  ⟨"在浦市历史文化名镇保护范围内，以划拨方式提供国有土地使用权的建设项目，建设单位在报送有关部门批准或者核准", "应当申请核发选址意见书", .before⟩
theorem rule_e88c8f675ce4_18 (e : Evidence) :
    recordedInPhase check_e88c8f675ce4_18 e = true ↔ e.sameCase = true ∧
    e.context check_e88c8f675ce4_18.anchor = .yes ∧ e.occurrence check_e88c8f675ce4_18.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_e88c8f675ce4_18.mode e = true :=
  timing_iff check_e88c8f675ce4_18 e
example : tests check_e88c8f675ce4_18 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《湘西土家族苗族自治州物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4181157f358c
原文节选
第六条（节选）　合同在签订之前，应当向全体业主进行公示。
指定事件之前的办理记录
-/
def check_e38925bb941b_6 : Rule :=
  ⟨"合同在签订", "应当向全体业主进行公示", .before⟩
theorem rule_e38925bb941b_6 (e : Evidence) :
    recordedInPhase check_e38925bb941b_6 e = true ↔ e.sameCase = true ∧
    e.context check_e38925bb941b_6.anchor = .yes ∧ e.occurrence check_e38925bb941b_6.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_e38925bb941b_6.mode e = true :=
  timing_iff check_e38925bb941b_6 e
example : tests check_e38925bb941b_6 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
