import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第四十五条（节选）　禁止从事下列危及城市排水设施安全的行为：（一）穿凿、堵塞、损毁、盗窃排水设施；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2d08586e9de8_45 : Rule :=
  ⟨"禁止从事下列危及城市排水设施安全的行为", .ban, ["穿凿、堵塞、损毁、盗窃排水设施"]⟩
theorem rule_2d08586e9de8_45 (e : Evidence) :
    review check_2d08586e9de8_45 1 e = positive check_2d08586e9de8_45.mode ↔
    e.scope check_2d08586e9de8_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2d08586e9de8_45 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2d08586e9de8_45 1 e
set_option maxRecDepth 4096 in
example : tests check_2d08586e9de8_45 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2d08586e9de8_45 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第四十二条（节选）　重点治理影响公共安全、损害公共利益和他人合法权益的下列行为：（一）高空抛物、高空坠物；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_24ab4220355f_42 : Rule :=
  ⟨"重点治理影响公共安全、损害公共利益和他人合法权益的下列行为", .includeItem, ["高空抛物、高空坠物"]⟩
theorem rule_24ab4220355f_42 (e : Evidence) :
    review check_24ab4220355f_42 1 e = positive check_24ab4220355f_42.mode ↔
    e.scope check_24ab4220355f_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_24ab4220355f_42 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_24ab4220355f_42 1 e
set_option maxRecDepth 4096 in
example : tests check_24ab4220355f_42 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_24ab4220355f_42 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第四十一条（节选）　科学技术专项资金的使用范围：（一）科技创新基础设施及科技重大项目建设；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7e245bdd920b_41 : Rule :=
  ⟨"科学技术专项资金的使用范围", .includeItem, ["科技创新基础设施及科技重大项目建设"]⟩
theorem rule_7e245bdd920b_41 (e : Evidence) :
    review check_7e245bdd920b_41 1 e = positive check_7e245bdd920b_41.mode ↔
    e.scope check_7e245bdd920b_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7e245bdd920b_41 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7e245bdd920b_41 1 e
set_option maxRecDepth 4096 in
example : tests check_7e245bdd920b_41 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7e245bdd920b_41 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第四十条（节选）　轨道交通建设单位、运营单位应当履行下列安全职责：（一）建立健全安全生产责任制度；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2472ad7ec116_40 : Rule :=
  ⟨"轨道交通建设单位、运营单位应当履行下列安全职责", .duty, ["建立健全安全生产责任制度"]⟩
theorem rule_2472ad7ec116_40 (e : Evidence) :
    review check_2472ad7ec116_40 1 e = positive check_2472ad7ec116_40.mode ↔
    e.scope check_2472ad7ec116_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2472ad7ec116_40 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2472ad7ec116_40 1 e
set_option maxRecDepth 4096 in
example : tests check_2472ad7ec116_40 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2472ad7ec116_40 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
