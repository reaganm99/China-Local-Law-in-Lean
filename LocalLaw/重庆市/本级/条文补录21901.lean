import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第三十二条（节选）　各级人民政府和民政部门应当对生活困难的残疾人提供基本生活保障:（一）对纳入最低生活保障的智力残疾、精神残疾、其他一级二级残疾、老残一体、一户多残等生活困难家庭中的残疾人本人给予重点照顾；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f2bf49c1e2d0_32 : Rule :=
  ⟨"各级人民政府和民政部门应当对生活困难的残疾人提供基本生活保障", .includeItem, ["对纳入最低生活保障的智力残疾、精神残疾、其他一级二级残疾、老残一体、一户多残等生活困难家庭中的残疾人本人给予重点照顾"]⟩
theorem rule_f2bf49c1e2d0_32 (e : Evidence) :
    review check_f2bf49c1e2d0_32 1 e = positive check_f2bf49c1e2d0_32.mode ↔
    e.scope check_f2bf49c1e2d0_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f2bf49c1e2d0_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f2bf49c1e2d0_32 1 e
set_option maxRecDepth 4096 in
example : tests check_f2bf49c1e2d0_32 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f2bf49c1e2d0_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
