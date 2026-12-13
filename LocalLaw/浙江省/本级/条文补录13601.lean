import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第二十条（节选）　在省人民代表大会闭会期间，根据省人大常委会主任会议提请，省人大常委会撤换省高级人民法院院长，并须报经最高人民法院提请全国人民代表大会常务委员会批准。
活动期间的办理记录
-/
def check_17a953c60732_20 : Rule :=
  ⟨"在省人民代表大会闭会", "根据省人大常委会主任会议提请，省人大常委会撤换省高级人民法院院长，并须报经最高人民法院提请全国人民代表大会常务委员会批准", .within⟩
theorem rule_17a953c60732_20 (e : Evidence) :
    recordedInPhase check_17a953c60732_20 e = true ↔ e.sameCase = true ∧
    e.context check_17a953c60732_20.anchor = .yes ∧ e.occurrence check_17a953c60732_20.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_17a953c60732_20.mode e = true :=
  timing_iff check_17a953c60732_20 e
example : tests check_17a953c60732_20 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第二十条（节选）　应当报废的机动车，其所有人在办理新购机动车注册登记前，应当先行办理报废机动车的注销登记手续。
指定事件之前的办理记录
-/
def check_8466f6c8c5a3_20 : Rule :=
  ⟨"应当报废的机动车，其所有人在办理新购机动车注册登记", "应当先行办理报废机动车的注销登记手续", .before⟩
theorem rule_8466f6c8c5a3_20 (e : Evidence) :
    recordedInPhase check_8466f6c8c5a3_20 e = true ↔ e.sameCase = true ∧
    e.context check_8466f6c8c5a3_20.anchor = .yes ∧ e.occurrence check_8466f6c8c5a3_20.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_8466f6c8c5a3_20.mode e = true :=
  timing_iff check_8466f6c8c5a3_20 e
example : tests check_8466f6c8c5a3_20 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
