import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第十三条（节选）　倡导下列文明旅游行为：（一）弘扬本土优秀历史文化，保护和传承盘王大歌、瑶族长鼓舞、祁剧、祁阳小调、女书习俗、舜帝祭典、端午节（道州龙船习俗）等非物质文化遗产；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3ac8cd2d41a5_13 : Rule :=
  ⟨"倡导下列文明旅游行为", .support, ["弘扬本土优秀历史文化，保护和传承盘王大歌、瑶族长鼓舞、祁剧、祁阳小调、女书习俗、舜帝祭典、端午节（道州龙船习俗）等非物质文化遗产"]⟩
theorem rule_3ac8cd2d41a5_13 (e : Evidence) :
    review check_3ac8cd2d41a5_13 1 e = positive check_3ac8cd2d41a5_13.mode ↔
    e.scope check_3ac8cd2d41a5_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3ac8cd2d41a5_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3ac8cd2d41a5_13 1 e
set_option maxRecDepth 4096 in
example : tests check_3ac8cd2d41a5_13 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3ac8cd2d41a5_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
