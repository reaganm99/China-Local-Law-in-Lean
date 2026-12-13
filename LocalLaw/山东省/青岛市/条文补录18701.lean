import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第三十四条（节选）　禁止下列危害城市绿化以及绿化设施的行为：（一）在绿地内焚烧物品，倾倒废水或者有毒有害物质；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_12abdb80a507_34 : Rule :=
  ⟨"禁止下列危害城市绿化以及绿化设施的行为：", .ban, ["在绿地内焚烧物品，倾倒废水或者有毒有害物质；"]⟩
theorem rule_12abdb80a507_34 (e : Evidence) :
    review check_12abdb80a507_34 1 e = positive check_12abdb80a507_34.mode ↔
    e.scope check_12abdb80a507_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_12abdb80a507_34 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_12abdb80a507_34 1 e
set_option maxRecDepth 4096 in
example : tests check_12abdb80a507_34 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_12abdb80a507_34 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
原文节选
第二十九条（节选）　逾期不改正或不补办有关手续的,予以核减或取消用水计划指标:(一)未经节水行政主管部门审核同意,取用城市规划区地下水的;
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4d2331ec7b76_29 : Rule :=
  ⟨"逾期不改正或不补办有关手续的,予以核减或取消用水计划指标:", .includeItem, ["未经节水行政主管部门审核同意,取用城市规划区地下水的;"]⟩
theorem rule_4d2331ec7b76_29 (e : Evidence) :
    review check_4d2331ec7b76_29 1 e = positive check_4d2331ec7b76_29.mode ↔
    e.scope check_4d2331ec7b76_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4d2331ec7b76_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4d2331ec7b76_29 1 e
set_option maxRecDepth 4096 in
example : tests check_4d2331ec7b76_29 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4d2331ec7b76_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
