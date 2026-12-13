import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第二十二条（节选）　设置户外广告与标识设施，不得有下列情形：（一）利用交通安全设施、交通标志、行道树或者损毁绿地的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_61f000019b6e_22 : Rule :=
  ⟨"设置户外广告与标识设施，不得有下列情形", .includeItem, ["利用交通安全设施、交通标志、行道树或者损毁绿地的"]⟩
theorem rule_61f000019b6e_22 (e : Evidence) :
    review check_61f000019b6e_22 1 e = positive check_61f000019b6e_22.mode ↔
    e.scope check_61f000019b6e_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_61f000019b6e_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_61f000019b6e_22 1 e
set_option maxRecDepth 4096 in
example : tests check_61f000019b6e_22 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_61f000019b6e_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第十七条（节选）　倡导健康生活，遵守下列行为规范：（一）文明用餐，适量点餐，推行分餐制，使用公筷公勺，不强迫性劝酒；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d3719e2a9378_17 : Rule :=
  ⟨"倡导健康生活，遵守下列行为规范", .support, ["文明用餐，适量点餐，推行分餐制，使用公筷公勺，不强迫性劝酒"]⟩
theorem rule_d3719e2a9378_17 (e : Evidence) :
    review check_d3719e2a9378_17 1 e = positive check_d3719e2a9378_17.mode ↔
    e.scope check_d3719e2a9378_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d3719e2a9378_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d3719e2a9378_17 1 e
set_option maxRecDepth 4096 in
example : tests check_d3719e2a9378_17 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d3719e2a9378_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
