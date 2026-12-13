import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文节选
第二十六条（节选）　孙水河流域禁止从事下列活动：（一）向水体排放、倾倒工业废渣、城镇垃圾或者其他废弃物，或者向河流、渠道、水库及其最高水位线以下的滩地、岸坡以及法律法规规定的其他地点倾倒、堆放、贮存固体废物或者其他污染物；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_eda45f650239_26 : Rule :=
  ⟨"孙水河流域禁止从事下列活动", .ban, ["向水体排放、倾倒工业废渣、城镇垃圾或者其他废弃物，或者向河流、渠道、水库及其最高水位线以下的滩地、岸坡以及法律法规规定的其他地点倾倒、堆放、贮存固体废物或者其他污染物"]⟩
theorem rule_eda45f650239_26 (e : Evidence) :
    review check_eda45f650239_26 1 e = positive check_eda45f650239_26.mode ↔
    e.scope check_eda45f650239_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eda45f650239_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_eda45f650239_26 1 e
set_option maxRecDepth 4096 in
example : tests check_eda45f650239_26 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_eda45f650239_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
