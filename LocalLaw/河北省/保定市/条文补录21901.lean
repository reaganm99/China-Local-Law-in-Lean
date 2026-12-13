import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第二十二条（节选）　市、县级人民政府及其有关部门应当根据国家和省、市有关规划，建设公共体育设施：（一）市、县（市、区）应当建有公共体育场、体育馆、滑冰馆、游泳馆、全民健身中心、体育公园、球类场地、健身广场等体育场地；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1191758c33a3_22 : Rule :=
  ⟨"市、县级人民政府及其有关部门应当根据国家和省、市有关规划，建设公共体育设施", .duty, ["市、县（市、区）应当建有公共体育场、体育馆、滑冰馆、游泳馆、全民健身中心、体育公园、球类场地、健身广场等体育场地"]⟩
theorem rule_1191758c33a3_22 (e : Evidence) :
    review check_1191758c33a3_22 1 e = positive check_1191758c33a3_22.mode ↔
    e.scope check_1191758c33a3_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1191758c33a3_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1191758c33a3_22 1 e
set_option maxRecDepth 4096 in
example : tests check_1191758c33a3_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1191758c33a3_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
