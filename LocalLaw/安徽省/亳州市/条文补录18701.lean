import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第十条（节选）　市容和环境卫生责任区责任要求：（一）保持市容整洁，无乱摆摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放、乱圈占、乱停放等情形；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ba2e2f132241_10 : Rule :=
  ⟨"市容和环境卫生责任区责任要求：", .includeItem, ["保持市容整洁，无乱摆摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放、乱圈占、乱停放等情形；"]⟩
theorem rule_ba2e2f132241_10 (e : Evidence) :
    review check_ba2e2f132241_10 1 e = positive check_ba2e2f132241_10.mode ↔
    e.scope check_ba2e2f132241_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ba2e2f132241_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ba2e2f132241_10 1 e
set_option maxRecDepth 4096 in
example : tests check_ba2e2f132241_10 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ba2e2f132241_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
