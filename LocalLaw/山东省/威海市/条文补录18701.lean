import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第十二条（节选）　文登西洋参生产经营者不得在种植过程中实施下列行为：（一）使用禁用的农业投入品或者其他有毒有害物质；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f1b72052fde5_12 : Rule :=
  ⟨"文登西洋参生产经营者不得在种植过程中实施下列行为：", .ban, ["使用禁用的农业投入品或者其他有毒有害物质；"]⟩
theorem rule_f1b72052fde5_12 (e : Evidence) :
    review check_f1b72052fde5_12 1 e = positive check_f1b72052fde5_12.mode ↔
    e.scope check_f1b72052fde5_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f1b72052fde5_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f1b72052fde5_12 1 e
set_option maxRecDepth 4096 in
example : tests check_f1b72052fde5_12 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f1b72052fde5_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
