import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第二十七条（节选）　在二级保护区内，禁止下列行为：（一）新建、改建、扩建影响水体环境的工业设施、旅游设施和其他建筑物、构筑物；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_edd8197f25fa_27 : Rule :=
  ⟨"在二级保护区内，禁止下列行为", .ban, ["新建、改建、扩建影响水体环境的工业设施、旅游设施和其他建筑物、构筑物"]⟩
theorem rule_edd8197f25fa_27 (e : Evidence) :
    review check_edd8197f25fa_27 1 e = positive check_edd8197f25fa_27.mode ↔
    e.scope check_edd8197f25fa_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_edd8197f25fa_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_edd8197f25fa_27 1 e
set_option maxRecDepth 4096 in
example : tests check_edd8197f25fa_27 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_edd8197f25fa_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第二十六条（节选）　有下列情形之一的，不得设置户外广告、招牌：（一）利用交通安全设施、交通标志；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e574ee3bd24c_26 : Rule :=
  ⟨"有下列情形之一的，不得设置户外广告、招牌", .includeItem, ["利用交通安全设施、交通标志"]⟩
theorem rule_e574ee3bd24c_26 (e : Evidence) :
    review check_e574ee3bd24c_26 1 e = positive check_e574ee3bd24c_26.mode ↔
    e.scope check_e574ee3bd24c_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e574ee3bd24c_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e574ee3bd24c_26 1 e
set_option maxRecDepth 4096 in
example : tests check_e574ee3bd24c_26 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e574ee3bd24c_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第三十四条（节选）　建设施工现场除遵守环境管理有关规定外，还应当符合下列要求：（一）设置硬质实体密闭围挡；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e574ee3bd24c_34 : Rule :=
  ⟨"建设施工现场除遵守环境管理有关规定外，还应当符合下列要求", .duty, ["设置硬质实体密闭围挡"]⟩
theorem rule_e574ee3bd24c_34 (e : Evidence) :
    review check_e574ee3bd24c_34 1 e = positive check_e574ee3bd24c_34.mode ↔
    e.scope check_e574ee3bd24c_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e574ee3bd24c_34 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e574ee3bd24c_34 1 e
set_option maxRecDepth 4096 in
example : tests check_e574ee3bd24c_34 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e574ee3bd24c_34 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
