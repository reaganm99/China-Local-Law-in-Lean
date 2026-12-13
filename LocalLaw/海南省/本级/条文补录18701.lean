import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《海南省农产品质量安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192742ed76300e4
原文节选
第二十一条（节选）　单位或者个人在农产品生产经营过程中实施下列违法行为，性质恶劣、情节严重、社会危害较大，受到较重行政处罚的，由县级以上农业农村、市场监督管理部门列入农产品质量安全严重失信主体名单：（一）在农产品生产经营过程中使用国家和本省禁止使用的农业投入品以及其他有毒有害物质；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bd1d39290ad4_21 : Rule :=
  ⟨"单位或者个人在农产品生产经营过程中实施下列违法行为，性质恶劣、情节严重、社会危害较大，受到较重行政处罚的，由县级以上农业农村、市场监督管理部门列入农产品质量安全严重失信主体名单：", .includeItem, ["在农产品生产经营过程中使用国家和本省禁止使用的农业投入品以及其他有毒有害物质；"]⟩
theorem rule_bd1d39290ad4_21 (e : Evidence) :
    review check_bd1d39290ad4_21 1 e = positive check_bd1d39290ad4_21.mode ↔
    e.scope check_bd1d39290ad4_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bd1d39290ad4_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bd1d39290ad4_21 1 e
set_option maxRecDepth 4096 in
example : tests check_bd1d39290ad4_21 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bd1d39290ad4_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第三十条（节选）　村民委员会、居民委员会的主要责任：(一)宣传宪法、法律、法规和国家的政策，教育村民、居民履行依法应尽的义务；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_87004d71769d_30 : Rule :=
  ⟨"村民委员会、居民委员会的主要责任：", .includeItem, ["宣传宪法、法律、法规和国家的政策，教育村民、居民履行依法应尽的义务；"]⟩
theorem rule_87004d71769d_30 (e : Evidence) :
    review check_87004d71769d_30 1 e = positive check_87004d71769d_30.mode ↔
    e.scope check_87004d71769d_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_87004d71769d_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_87004d71769d_30 1 e
set_option maxRecDepth 4096 in
example : tests check_87004d71769d_30 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_87004d71769d_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第九条（节选）　禁止在铁路线路安全保护区内实施以下危及铁路安全的行为：（一）排污、倾倒垃圾、堆放弃土或者放置其他危害铁路安全的物质；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bdadb3aadfc6_9 : Rule :=
  ⟨"禁止在铁路线路安全保护区内实施以下危及铁路安全的行为：", .ban, ["排污、倾倒垃圾、堆放弃土或者放置其他危害铁路安全的物质；"]⟩
theorem rule_bdadb3aadfc6_9 (e : Evidence) :
    review check_bdadb3aadfc6_9 1 e = positive check_bdadb3aadfc6_9.mode ↔
    e.scope check_bdadb3aadfc6_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bdadb3aadfc6_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bdadb3aadfc6_9 1 e
set_option maxRecDepth 4096 in
example : tests check_bdadb3aadfc6_9 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bdadb3aadfc6_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第二十条（节选）　禁止实施下列危害列车、铁路车站、铁路港口、火车轮渡和铁路线路安全的行为：（一）非紧急情况下擅自使用车上、船上应急设备设施；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bdadb3aadfc6_20 : Rule :=
  ⟨"禁止实施下列危害列车、铁路车站、铁路港口、火车轮渡和铁路线路安全的行为：", .ban, ["非紧急情况下擅自使用车上、船上应急设备设施；"]⟩
theorem rule_bdadb3aadfc6_20 (e : Evidence) :
    review check_bdadb3aadfc6_20 1 e = positive check_bdadb3aadfc6_20.mode ↔
    e.scope check_bdadb3aadfc6_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bdadb3aadfc6_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bdadb3aadfc6_20 1 e
set_option maxRecDepth 4096 in
example : tests check_bdadb3aadfc6_20 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bdadb3aadfc6_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
