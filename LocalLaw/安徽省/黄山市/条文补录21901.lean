import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《黄山市太平湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
原文节选
第十三条（节选）　太平湖风景区范围内禁止下列活动：（一）开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_11481a4da9fc_13 : Rule :=
  ⟨"太平湖风景区范围内禁止下列活动", .includeItem, ["开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动"]⟩
theorem rule_11481a4da9fc_13 (e : Evidence) :
    review check_11481a4da9fc_13 1 e = positive check_11481a4da9fc_13.mode ↔
    e.scope check_11481a4da9fc_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_11481a4da9fc_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_11481a4da9fc_13 1 e
set_option maxRecDepth 4096 in
example : tests check_11481a4da9fc_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_11481a4da9fc_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
