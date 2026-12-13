import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第三条（节选）　在省人民代表大会闭会期间，省人民代表大会常务委员会决定省人民政府副省长的个别任免。
活动期间的办理记录
-/
def check_71f958398023_3 : Rule :=
  ⟨"在省人民代表大会闭会", "省人民代表大会常务委员会决定省人民政府副省长的个别任免", .within⟩
theorem rule_71f958398023_3 (e : Evidence) :
    recordedInPhase check_71f958398023_3 e = true ↔ e.sameCase = true ∧
    e.context check_71f958398023_3.anchor = .yes ∧ e.occurrence check_71f958398023_3.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_71f958398023_3.mode e = true :=
  timing_iff check_71f958398023_3 e
example : tests check_71f958398023_3 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第二十条（节选）　应当报废的机动车，机动车所有人在办理新增机动车注册登记前，应当办理报废的机动车注销登记手续。
指定事件之前的办理记录
-/
def check_aef7a980b8d3_20 : Rule :=
  ⟨"应当报废的机动车，机动车所有人在办理新增机动车注册登记", "应当办理报废的机动车注销登记手续", .before⟩
theorem rule_aef7a980b8d3_20 (e : Evidence) :
    recordedInPhase check_aef7a980b8d3_20 e = true ↔ e.sameCase = true ∧
    e.context check_aef7a980b8d3_20.anchor = .yes ∧ e.occurrence check_aef7a980b8d3_20.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_aef7a980b8d3_20.mode e = true :=
  timing_iff check_aef7a980b8d3_20 e
example : tests check_aef7a980b8d3_20 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第十一条（节选）　未成年人的父母或者其他监护人应当尊重未成年人的知情权，根据未成年人的年龄和智力发展状况，在作出与未成年人权益有关的决定前，听取未成年人的意见，充分考虑其真实意愿。
指定事件之前的办理记录
-/
def check_c64f875be52e_11 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当尊重未成年人的知情权，根据未成年人的年龄和智力发展状况，在作出与未成年人权益有关的决定", "听取未成年人的意见，充分考虑其真实意愿", .before⟩
theorem rule_c64f875be52e_11 (e : Evidence) :
    recordedInPhase check_c64f875be52e_11 e = true ↔ e.sameCase = true ∧
    e.context check_c64f875be52e_11.anchor = .yes ∧ e.occurrence check_c64f875be52e_11.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_c64f875be52e_11.mode e = true :=
  timing_iff check_c64f875be52e_11 e
example : tests check_c64f875be52e_11 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
