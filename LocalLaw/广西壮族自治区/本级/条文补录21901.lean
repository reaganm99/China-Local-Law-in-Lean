import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第五条（节选）　地方气象事业项目主要包括：（一）为当地经济和社会发展服务所需要建设的气象监测站点及其气象探测情报、天气警报、传输网络系统；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9444dac13ef7_5 : Rule :=
  ⟨"地方气象事业项目主要包括", .includeItem, ["为当地经济和社会发展服务所需要建设的气象监测站点及其气象探测情报、天气警报、传输网络系统"]⟩
theorem rule_9444dac13ef7_5 (e : Evidence) :
    review check_9444dac13ef7_5 1 e = positive check_9444dac13ef7_5.mode ↔
    e.scope check_9444dac13ef7_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9444dac13ef7_5 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9444dac13ef7_5 1 e
set_option maxRecDepth 4096 in
example : tests check_9444dac13ef7_5 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9444dac13ef7_5 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第二十八条（节选）　禁止在水利工程管理范围内从事下列活动：（一）破坏、侵占、毁损堤坝、水电站、提水站、灌溉渠系及附属设施、观测设施、变电站、防汛道路；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2a70b631d5a6_28 : Rule :=
  ⟨"禁止在水利工程管理范围内从事下列活动", .includeItem, ["破坏、侵占、毁损堤坝、水电站、提水站、灌溉渠系及附属设施、观测设施、变电站、防汛道路"]⟩
theorem rule_2a70b631d5a6_28 (e : Evidence) :
    review check_2a70b631d5a6_28 1 e = positive check_2a70b631d5a6_28.mode ↔
    e.scope check_2a70b631d5a6_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2a70b631d5a6_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2a70b631d5a6_28 1 e
set_option maxRecDepth 4096 in
example : tests check_2a70b631d5a6_28 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2a70b631d5a6_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
