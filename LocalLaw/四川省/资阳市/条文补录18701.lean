import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文节选
第二十五条（节选）　属于下列情形之一的，可以不办理建筑垃圾处置许可手续，但应当将建筑垃圾交由经核准从事建筑垃圾运输的运输企业。（一）依法不需要办理施工许可证的限额以下单位零星工程、个人自建房、小型建筑工程、小型装饰装修工程；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5652cb56fbaf_25 : Rule :=
  ⟨"属于下列情形之一的，可以不办理建筑垃圾处置许可手续，但应当将建筑垃圾交由经核准从事建筑垃圾运输的运输企业。", .includeItem, ["依法不需要办理施工许可证的限额以下单位零星工程、个人自建房、小型建筑工程、小型装饰装修工程；"]⟩
theorem rule_5652cb56fbaf_25 (e : Evidence) :
    review check_5652cb56fbaf_25 1 e = positive check_5652cb56fbaf_25.mode ↔
    e.scope check_5652cb56fbaf_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5652cb56fbaf_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5652cb56fbaf_25 1 e
set_option maxRecDepth 4096 in
example : tests check_5652cb56fbaf_25 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5652cb56fbaf_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
