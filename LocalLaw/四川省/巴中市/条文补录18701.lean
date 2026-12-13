import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第三十一条（节选）　鼓励村（居）民委员会依法将下列维护乡村清洁的事项纳入村规民约（居民公约），引导践行节约适度、绿色低碳、文明健康的生产生活方式。（一）生活垃圾和其他废弃物分类处理的行为规范；
列举首项与共同条件之按项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d3b3ec594ca7_31 : Rule :=
  ⟨"鼓励村（居）民委员会依法将下列维护乡村清洁的事项纳入村规民约（居民公约），引导践行节约适度、绿色低碳、文明健康的生产生活方式。", .support, ["生活垃圾和其他废弃物分类处理的行为规范；"]⟩
theorem rule_d3b3ec594ca7_31 (e : Evidence) :
    review check_d3b3ec594ca7_31 1 e = positive check_d3b3ec594ca7_31.mode ↔
    e.scope check_d3b3ec594ca7_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d3b3ec594ca7_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d3b3ec594ca7_31 1 e
set_option maxRecDepth 4096 in
example : tests check_d3b3ec594ca7_31 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d3b3ec594ca7_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
