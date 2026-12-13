import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文节选
第九条（节选）　有下列情形之一的，不得设置户外广告：（一）利用交通信号设施、交通指路牌、交通标志牌、交通执勤岗设施、道路隔离栏、人行天桥护栏、高架轨道隔声窗（隔声墙）、道路及桥梁防撞墙与隔声窗（隔声墙）的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fc66f68e80e6_9 : Rule :=
  ⟨"有下列情形之一的，不得设置户外广告：", .includeItem, ["利用交通信号设施、交通指路牌、交通标志牌、交通执勤岗设施、道路隔离栏、人行天桥护栏、高架轨道隔声窗（隔声墙）、道路及桥梁防撞墙与隔声窗（隔声墙）的；"]⟩
theorem rule_fc66f68e80e6_9 (e : Evidence) :
    review check_fc66f68e80e6_9 1 e = positive check_fc66f68e80e6_9.mode ↔
    e.scope check_fc66f68e80e6_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fc66f68e80e6_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fc66f68e80e6_9 1 e
set_option maxRecDepth 4096 in
example : tests check_fc66f68e80e6_9 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fc66f68e80e6_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
