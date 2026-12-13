import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《沈阳市故宫、福陵和昭陵保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd
原文节选
第十条（节选）　在建设控制地带内的建设控制高度为：（一）北墙外60米至120米之间为9米以下，120米至180米之间为12米以下，180米至中街路中心线之间为15米以下，中街路中心线以北60米以内为18米以下，中街路中心线以北60米至北中街路南边线之间为24米以下，北中街路北边线至北顺城路南边线之间为24---30米；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_61f5ef844891_10 : Rule :=
  ⟨"在建设控制地带内的建设控制高度为", .includeItem, ["北墙外60米至120米之间为9米以下，120米至180米之间为12米以下，180米至中街路中心线之间为15米以下，中街路中心线以北60米以内为18米以下，中街路中心线以北60米至北中街路南边线之间为24米以下，北中街路北边线至北顺城路南边线之间为24---30米"]⟩
theorem rule_61f5ef844891_10 (e : Evidence) :
    review check_61f5ef844891_10 1 e = positive check_61f5ef844891_10.mode ↔
    e.scope check_61f5ef844891_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_61f5ef844891_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_61f5ef844891_10 1 e
set_option maxRecDepth 4096 in
example : tests check_61f5ef844891_10 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_61f5ef844891_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
