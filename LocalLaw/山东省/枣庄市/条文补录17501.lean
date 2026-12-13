import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第四十七条（节选）　农村公路建设、养护的资金来源包括：（一）各级人民政府安排的财政资金，包括土地出让收益、地方政府债券等资金；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_896bd4a8338d_47 : Rule :=
  ⟨"农村公路建设、养护的资金来源包括", .includeItem, ["各级人民政府安排的财政资金，包括土地出让收益、地方政府债券等资金"]⟩
theorem rule_896bd4a8338d_47 (e : Evidence) :
    review check_896bd4a8338d_47 1 e = positive check_896bd4a8338d_47.mode ↔
    e.scope check_896bd4a8338d_47.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_896bd4a8338d_47 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_896bd4a8338d_47 1 e
set_option maxRecDepth 4096 in
example : tests check_896bd4a8338d_47 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_896bd4a8338d_47 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第十七条（节选）　任何单位或者个人不得实施下列危害大运河物质文化遗产的行为：（一）刻划、涂污、损毁或者擅自迁移、修缮、拆除不可移动文物、历史建筑；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fbddfb168f8a_17 : Rule :=
  ⟨"任何单位或者个人不得实施下列危害大运河物质文化遗产的行为", .ban, ["刻划、涂污、损毁或者擅自迁移、修缮、拆除不可移动文物、历史建筑"]⟩
theorem rule_fbddfb168f8a_17 (e : Evidence) :
    review check_fbddfb168f8a_17 1 e = positive check_fbddfb168f8a_17.mode ↔
    e.scope check_fbddfb168f8a_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fbddfb168f8a_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fbddfb168f8a_17 1 e
set_option maxRecDepth 4096 in
example : tests check_fbddfb168f8a_17 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fbddfb168f8a_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第十六条（节选）　在饮用水水源准保护区内，禁止下列行为：（一）新建、扩建对水体污染严重的建设项目，改建增加排污量的建设项目;
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c4070f56d359_16 : Rule :=
  ⟨"在饮用水水源准保护区内，禁止下列行为", .ban, ["新建、扩建对水体污染严重的建设项目，改建增加排污量的建设项目"]⟩
theorem rule_c4070f56d359_16 (e : Evidence) :
    review check_c4070f56d359_16 1 e = positive check_c4070f56d359_16.mode ↔
    e.scope check_c4070f56d359_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c4070f56d359_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c4070f56d359_16 1 e
set_option maxRecDepth 4096 in
example : tests check_c4070f56d359_16 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c4070f56d359_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
