import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第十七条（节选）　在太湖风景名胜区内禁止进行下列活动：（一）开山、采石、开矿、开荒、填湖、修坟立碑等破坏景观、植被和地形地貌的活动；
原列首项的适用要件与按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7cb34833cf75_17 : Rule :=
  ⟨"在太湖风景名胜区内禁止进行下列活动", .ban, ["开山、采石、开矿、开荒、填湖、修坟立碑等破坏景观、植被和地形地貌的活动"]⟩
theorem rule_7cb34833cf75_17 (e : Evidence) :
    review check_7cb34833cf75_17 1 e = positive check_7cb34833cf75_17.mode ↔
    e.scope check_7cb34833cf75_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7cb34833cf75_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7cb34833cf75_17 1 e
set_option maxRecDepth 4096 in
example : tests check_7cb34833cf75_17 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7cb34833cf75_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文节选
第二十一条（节选）　在风景名胜区内禁止进行下列活动：（一）开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
原列首项的适用要件与按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2f536304f663_21 : Rule :=
  ⟨"在风景名胜区内禁止进行下列活动", .ban, ["开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动"]⟩
theorem rule_2f536304f663_21 (e : Evidence) :
    review check_2f536304f663_21 1 e = positive check_2f536304f663_21.mode ↔
    e.scope check_2f536304f663_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2f536304f663_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2f536304f663_21 1 e
set_option maxRecDepth 4096 in
example : tests check_2f536304f663_21 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2f536304f663_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
