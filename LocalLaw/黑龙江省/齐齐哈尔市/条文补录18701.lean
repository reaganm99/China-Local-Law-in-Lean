import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《齐齐哈尔市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08
原文节选
第十八条（节选）　有下列行为之一的，由限制养犬工作办公室对责任人处以200元罚款，情节严重的没收其犬，吊销养犬许可证。（一）携犬进入公共场所或乘坐公共交通工具的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4db21f02bdcc_18 : Rule :=
  ⟨"有下列行为之一的，由限制养犬工作办公室对责任人处以200元罚款，情节严重的没收其犬，吊销养犬许可证。", .includeItem, ["携犬进入公共场所或乘坐公共交通工具的；"]⟩
theorem rule_4db21f02bdcc_18 (e : Evidence) :
    review check_4db21f02bdcc_18 1 e = positive check_4db21f02bdcc_18.mode ↔
    e.scope check_4db21f02bdcc_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4db21f02bdcc_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4db21f02bdcc_18 1 e
set_option maxRecDepth 4096 in
example : tests check_4db21f02bdcc_18 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4db21f02bdcc_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
