import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文节选
第十八条（节选）　已缴纳供热质量保证金的供热单位发生下列情形之一的，所发生费用从其缴纳的供热质量保证金中支付：（一）因供热质量不达标，应退还热用户采暖费而未及时支付的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d01c37a854c2_18 : Rule :=
  ⟨"已缴纳供热质量保证金的供热单位发生下列情形之一的，所发生费用从其缴纳的供热质量保证金中支付", .includeItem, ["因供热质量不达标，应退还热用户采暖费而未及时支付的"]⟩
theorem rule_d01c37a854c2_18 (e : Evidence) :
    review check_d01c37a854c2_18 1 e = positive check_d01c37a854c2_18.mode ↔
    e.scope check_d01c37a854c2_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d01c37a854c2_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d01c37a854c2_18 1 e
set_option maxRecDepth 4096 in
example : tests check_d01c37a854c2_18 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d01c37a854c2_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第八条（节选）　开展生产经营活动的单位应当符合下列安全生产要求：（一）生产经营场所和设备、设施、工艺符合有关安全生产法律、法规的规定，符合国家标准、行业标准或者地方标准的要求；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_65ffe5cd980a_8 : Rule :=
  ⟨"开展生产经营活动的单位应当符合下列安全生产要求", .duty, ["生产经营场所和设备、设施、工艺符合有关安全生产法律、法规的规定，符合国家标准、行业标准或者地方标准的要求"]⟩
theorem rule_65ffe5cd980a_8 (e : Evidence) :
    review check_65ffe5cd980a_8 1 e = positive check_65ffe5cd980a_8.mode ↔
    e.scope check_65ffe5cd980a_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_65ffe5cd980a_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_65ffe5cd980a_8 1 e
set_option maxRecDepth 4096 in
example : tests check_65ffe5cd980a_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_65ffe5cd980a_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第二十条（节选）　生产经营单位的生产经营场所规划、布局、设计应当符合相关法律法规规定，并符合以下要求：（一）安全出口、疏散通道、应急避难场所等符合国家标准或者行业标准的规定；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_65ffe5cd980a_20 : Rule :=
  ⟨"生产经营单位的生产经营场所规划、布局、设计应当符合相关法律法规规定，并符合以下要求", .duty, ["安全出口、疏散通道、应急避难场所等符合国家标准或者行业标准的规定"]⟩
theorem rule_65ffe5cd980a_20 (e : Evidence) :
    review check_65ffe5cd980a_20 1 e = positive check_65ffe5cd980a_20.mode ↔
    e.scope check_65ffe5cd980a_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_65ffe5cd980a_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_65ffe5cd980a_20 1 e
set_option maxRecDepth 4096 in
example : tests check_65ffe5cd980a_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_65ffe5cd980a_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
原文节选
第九条（节选）　鼓励和支持下列文明行为：（一）见义勇为，参加抢险救灾救人，依法制止违法犯罪行为；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_757fea11c5aa_9 : Rule :=
  ⟨"鼓励和支持下列文明行为", .support, ["见义勇为，参加抢险救灾救人，依法制止违法犯罪行为"]⟩
theorem rule_757fea11c5aa_9 (e : Evidence) :
    review check_757fea11c5aa_9 1 e = positive check_757fea11c5aa_9.mode ↔
    e.scope check_757fea11c5aa_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_757fea11c5aa_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_757fea11c5aa_9 1 e
set_option maxRecDepth 4096 in
example : tests check_757fea11c5aa_9 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_757fea11c5aa_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
