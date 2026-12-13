import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第十七条（节选）　拆除工程施工除符合本办法第十二条至第十四条的规定外，还应当符合下列扬尘污染防治要求：（一）全程采取边拆边喷淋、洒水等防尘措施，未完全拆除前使用密闭防尘网围挡建筑物；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_11e05a88ce23_17 : Rule :=
  ⟨"拆除工程施工除符合本办法第十二条至第十四条的规定外，还应当符合下列扬尘污染防治要求", .duty, ["全程采取边拆边喷淋、洒水等防尘措施，未完全拆除前使用密闭防尘网围挡建筑物"]⟩
theorem rule_11e05a88ce23_17 (e : Evidence) :
    review check_11e05a88ce23_17 1 e = positive check_11e05a88ce23_17.mode ↔
    e.scope check_11e05a88ce23_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_11e05a88ce23_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_11e05a88ce23_17 1 e
set_option maxRecDepth 4096 in
example : tests check_11e05a88ce23_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_11e05a88ce23_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
