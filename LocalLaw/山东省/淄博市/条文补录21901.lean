import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第二十六条（节选）　卫生健康部门应当增强医疗卫生机构为老年人服务能力：（一）加强医疗卫生机构老年医学科、康复科和治未病科建设；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_027ede070cb1_26 : Rule :=
  ⟨"卫生健康部门应当增强医疗卫生机构为老年人服务能力", .duty, ["加强医疗卫生机构老年医学科、康复科和治未病科建设"]⟩
theorem rule_027ede070cb1_26 (e : Evidence) :
    review check_027ede070cb1_26 1 e = positive check_027ede070cb1_26.mode ↔
    e.scope check_027ede070cb1_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_027ede070cb1_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_027ede070cb1_26 1 e
set_option maxRecDepth 4096 in
example : tests check_027ede070cb1_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_027ede070cb1_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
