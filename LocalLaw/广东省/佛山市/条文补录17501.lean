import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第三十九条（节选）　行政机关及其工作人员有下列行为之一的，由其所在单位、上级主管部门或者监察机关对直接负责的主管人员和其他直接责任人员给予通报批评或者依法给予处分；构成犯罪的，依法追究刑事责任：（一）城市管理和综合执法部门及其工作人员无正当理由不予办理或者未在规定的期限内办理犬只备案、变更、注销等手续的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f5c7de060190_39 : Rule :=
  ⟨"行政机关及其工作人员有下列行为之一的，由其所在单位、上级主管部门或者监察机关对直接负责的主管人员和其他直接责任人员给予通报批评或者依法给予处分；构成犯罪的，依法追究刑事责任", .includeItem, ["城市管理和综合执法部门及其工作人员无正当理由不予办理或者未在规定的期限内办理犬只备案、变更、注销等手续的"]⟩
theorem rule_f5c7de060190_39 (e : Evidence) :
    review check_f5c7de060190_39 1 e = positive check_f5c7de060190_39.mode ↔
    e.scope check_f5c7de060190_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f5c7de060190_39 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f5c7de060190_39 1 e
set_option maxRecDepth 4096 in
example : tests check_f5c7de060190_39 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f5c7de060190_39 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文节选
第三十三条（节选）　任何单位和个人不得从事下列危害排水设施的活动：（一）损毁、盗窃排水设施；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a285240b510d_33 : Rule :=
  ⟨"任何单位和个人不得从事下列危害排水设施的活动", .ban, ["损毁、盗窃排水设施"]⟩
theorem rule_a285240b510d_33 (e : Evidence) :
    review check_a285240b510d_33 1 e = positive check_a285240b510d_33.mode ↔
    e.scope check_a285240b510d_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a285240b510d_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a285240b510d_33 1 e
set_option maxRecDepth 4096 in
example : tests check_a285240b510d_33 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a285240b510d_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第二十四条（节选）　支持和鼓励实施下列弘扬社会正气的文明行为：（一）采取适当、有效、安全方式制止违法犯罪行为、参加抢险救灾救人等见义勇为行为；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8449a2a20fc1_24 : Rule :=
  ⟨"支持和鼓励实施下列弘扬社会正气的文明行为", .support, ["采取适当、有效、安全方式制止违法犯罪行为、参加抢险救灾救人等见义勇为行为"]⟩
theorem rule_8449a2a20fc1_24 (e : Evidence) :
    review check_8449a2a20fc1_24 1 e = positive check_8449a2a20fc1_24.mode ↔
    e.scope check_8449a2a20fc1_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8449a2a20fc1_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8449a2a20fc1_24 1 e
set_option maxRecDepth 4096 in
example : tests check_8449a2a20fc1_24 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8449a2a20fc1_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文节选
第三十条（节选）　安全责任人违反本条例第十八条第一款规定的，由住房城乡建设部门按照如下规定处理：（一）未按照第一项规定将房屋加固工程发包给具有相应资质的单位的，依照《建设工程质量管理条例》的有关规定进行处罚；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e9b4d559a1b3_30 : Rule :=
  ⟨"安全责任人违反本条例第十八条第一款规定的，由住房城乡建设部门按照如下规定处理", .includeItem, ["未按照第一项规定将房屋加固工程发包给具有相应资质的单位的，依照《建设工程质量管理条例》的有关规定进行处罚"]⟩
theorem rule_e9b4d559a1b3_30 (e : Evidence) :
    review check_e9b4d559a1b3_30 1 e = positive check_e9b4d559a1b3_30.mode ↔
    e.scope check_e9b4d559a1b3_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e9b4d559a1b3_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e9b4d559a1b3_30 1 e
set_option maxRecDepth 4096 in
example : tests check_e9b4d559a1b3_30 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e9b4d559a1b3_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
