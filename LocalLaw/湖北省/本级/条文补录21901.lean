import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第四十一条（节选）　禁止实施下列破坏铁路管理秩序、危害铁路安全的行为：（一）强占座位、铺位，殴打、谩骂、侮辱车站和列车工作人员、旅客；
原列首项的适用要件与按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_de1fa597a792_41 : Rule :=
  ⟨"禁止实施下列破坏铁路管理秩序、危害铁路安全的行为", .ban, ["强占座位、铺位，殴打、谩骂、侮辱车站和列车工作人员、旅客"]⟩
theorem rule_de1fa597a792_41 (e : Evidence) :
    review check_de1fa597a792_41 1 e = positive check_de1fa597a792_41.mode ↔
    e.scope check_de1fa597a792_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_de1fa597a792_41 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_de1fa597a792_41 1 e
set_option maxRecDepth 4096 in
example : tests check_de1fa597a792_41 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_de1fa597a792_41 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第二十条（节选）　在风景名胜区内禁止从事下列活动：（一）开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
原列首项的适用要件与按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bb41621a16cb_20 : Rule :=
  ⟨"在风景名胜区内禁止从事下列活动", .ban, ["开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动"]⟩
theorem rule_bb41621a16cb_20 (e : Evidence) :
    review check_bb41621a16cb_20 1 e = positive check_bb41621a16cb_20.mode ↔
    e.scope check_bb41621a16cb_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bb41621a16cb_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bb41621a16cb_20 1 e
set_option maxRecDepth 4096 in
example : tests check_bb41621a16cb_20 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bb41621a16cb_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
