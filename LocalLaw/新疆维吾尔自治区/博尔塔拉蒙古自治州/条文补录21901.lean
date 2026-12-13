import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第二十三条（节选）　在赛里木湖范围内禁止实施下列行为：（一）开山、采石、采矿、采砂、开荒、修坟、立碑、取土等破坏地形地貌、景观设施的活动；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3f5eb158991d_23 : Rule :=
  ⟨"在赛里木湖范围内禁止实施下列行为", .includeItem, ["开山、采石、采矿、采砂、开荒、修坟、立碑、取土等破坏地形地貌、景观设施的活动"]⟩
theorem rule_3f5eb158991d_23 (e : Evidence) :
    review check_3f5eb158991d_23 1 e = positive check_3f5eb158991d_23.mode ↔
    e.scope check_3f5eb158991d_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3f5eb158991d_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3f5eb158991d_23 1 e
set_option maxRecDepth 4096 in
example : tests check_3f5eb158991d_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3f5eb158991d_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
