import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《新乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213e87ca22778
原文节选
第十条（节选）　公民应当文明饲养宠物，不得影响他人正常生活，自觉遵守下列规定：（一）不在公共楼道、楼顶、绿地、地下室等公共区域饲养宠物，不遗弃、虐待宠物；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7455332e5ef5_10 : Rule :=
  ⟨"公民应当文明饲养宠物，不得影响他人正常生活，自觉遵守下列规定", .includeItem, ["不在公共楼道、楼顶、绿地、地下室等公共区域饲养宠物，不遗弃、虐待宠物"]⟩
theorem rule_7455332e5ef5_10 (e : Evidence) :
    review check_7455332e5ef5_10 1 e = positive check_7455332e5ef5_10.mode ↔
    e.scope check_7455332e5ef5_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7455332e5ef5_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7455332e5ef5_10 1 e
set_option maxRecDepth 4096 in
example : tests check_7455332e5ef5_10 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7455332e5ef5_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
