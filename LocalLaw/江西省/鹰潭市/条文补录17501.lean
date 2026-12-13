import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文节选
第十六条（节选）　在信江饮用水水源准保护区内除适用本条例第十五条规定外，还禁止下列行为：（一）新建、扩建对水体污染严重的建设项目，改建增加排污量的建设项目；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b61346a612a5_16 : Rule :=
  ⟨"在信江饮用水水源准保护区内除适用本条例第十五条规定外，还禁止下列行为", .ban, ["新建、扩建对水体污染严重的建设项目，改建增加排污量的建设项目"]⟩
theorem rule_b61346a612a5_16 (e : Evidence) :
    review check_b61346a612a5_16 1 e = positive check_b61346a612a5_16.mode ↔
    e.scope check_b61346a612a5_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b61346a612a5_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b61346a612a5_16 1 e
set_option maxRecDepth 4096 in
example : tests check_b61346a612a5_16 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b61346a612a5_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
