import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第十一条（节选）　公民应当维护公共环境卫生，遵守下列规定：（一）不在公共场所、工作场所的室内区域、公共交通工具内和其他禁烟场所吸烟（含电子烟）；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_eb4b1286092b_11 : Rule :=
  ⟨"公民应当维护公共环境卫生，遵守下列规定", .duty, ["不在公共场所、工作场所的室内区域、公共交通工具内和其他禁烟场所吸烟（含电子烟）"]⟩
theorem rule_eb4b1286092b_11 (e : Evidence) :
    review check_eb4b1286092b_11 1 e = positive check_eb4b1286092b_11.mode ↔
    e.scope check_eb4b1286092b_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eb4b1286092b_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_eb4b1286092b_11 1 e
set_option maxRecDepth 4096 in
example : tests check_eb4b1286092b_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_eb4b1286092b_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第十五条（节选）　公民应当文明饲养犬只，遵守下列规定：（一）不在城市建成区内饲养烈性犬和大型犬；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_eb4b1286092b_15 : Rule :=
  ⟨"公民应当文明饲养犬只，遵守下列规定", .duty, ["不在城市建成区内饲养烈性犬和大型犬"]⟩
theorem rule_eb4b1286092b_15 (e : Evidence) :
    review check_eb4b1286092b_15 1 e = positive check_eb4b1286092b_15.mode ↔
    e.scope check_eb4b1286092b_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eb4b1286092b_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_eb4b1286092b_15 1 e
set_option maxRecDepth 4096 in
example : tests check_eb4b1286092b_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_eb4b1286092b_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
