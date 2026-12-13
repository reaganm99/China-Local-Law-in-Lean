import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第三十六条（节选）　从事城市公共汽车客运的驾驶员除具备前条规定的条件外，还应当符合以下条件：（一）取得与准驾车型相符的机动车驾驶证且实习期满；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5d78b5f33c4b_36 : Rule :=
  ⟨"从事城市公共汽车客运的驾驶员除具备前条规定的条件外，还应当符合以下条件：", .duty, ["取得与准驾车型相符的机动车驾驶证且实习期满；"]⟩
theorem rule_5d78b5f33c4b_36 (e : Evidence) :
    review check_5d78b5f33c4b_36 1 e = positive check_5d78b5f33c4b_36.mode ↔
    e.scope check_5d78b5f33c4b_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5d78b5f33c4b_36 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5d78b5f33c4b_36 1 e
set_option maxRecDepth 4096 in
example : tests check_5d78b5f33c4b_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5d78b5f33c4b_36 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第十八条（节选）　在河道管理范围内进行下列活动，应当经行政审批部门会同有关部门批准。（一）采砂、采石、取土、淘金、弃置砂石或者淤泥；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_75e68386fdae_18 : Rule :=
  ⟨"在河道管理范围内进行下列活动，应当经行政审批部门会同有关部门批准。", .includeItem, ["采砂、采石、取土、淘金、弃置砂石或者淤泥；"]⟩
theorem rule_75e68386fdae_18 (e : Evidence) :
    review check_75e68386fdae_18 1 e = positive check_75e68386fdae_18.mode ↔
    e.scope check_75e68386fdae_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_75e68386fdae_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_75e68386fdae_18 1 e
set_option maxRecDepth 4096 in
example : tests check_75e68386fdae_18 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_75e68386fdae_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
