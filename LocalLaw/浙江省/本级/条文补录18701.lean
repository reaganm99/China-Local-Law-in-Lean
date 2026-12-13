import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文节选
第十二条（节选）　房地产广告应当符合下列规定：（一）销售（预售）广告应当标明开发企业名称、预售许可证号，中介服务机构代理销售（预售）的，应当标明该机构名称，广告中仅介绍房地产项目名称的，可以不标明上述事项；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f88a3c505d39_12 : Rule :=
  ⟨"房地产广告应当符合下列规定：", .includeItem, ["销售（预售）广告应当标明开发企业名称、预售许可证号，中介服务机构代理销售（预售）的，应当标明该机构名称，广告中仅介绍房地产项目名称的，可以不标明上述事项；"]⟩
theorem rule_f88a3c505d39_12 (e : Evidence) :
    review check_f88a3c505d39_12 1 e = positive check_f88a3c505d39_12.mode ↔
    e.scope check_f88a3c505d39_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f88a3c505d39_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f88a3c505d39_12 1 e
set_option maxRecDepth 4096 in
example : tests check_f88a3c505d39_12 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f88a3c505d39_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第七十三条（节选）　任何单位和个人不得从事下列危害电力线路以及其他电力设施安全的行为:（一）在架空电力线路导线两侧各三百米范围内，放飞风筝或者其他空中飘移物，或者未采取固定措施敷设塑料薄膜、彩钢瓦等遮盖物；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_db3c70e51283_73 : Rule :=
  ⟨"任何单位和个人不得从事下列危害电力线路以及其他电力设施安全的行为:", .ban, ["在架空电力线路导线两侧各三百米范围内，放飞风筝或者其他空中飘移物，或者未采取固定措施敷设塑料薄膜、彩钢瓦等遮盖物；"]⟩
theorem rule_db3c70e51283_73 (e : Evidence) :
    review check_db3c70e51283_73 1 e = positive check_db3c70e51283_73.mode ↔
    e.scope check_db3c70e51283_73.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_db3c70e51283_73 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_db3c70e51283_73 1 e
set_option maxRecDepth 4096 in
example : tests check_db3c70e51283_73 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_db3c70e51283_73 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
