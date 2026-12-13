import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文节选
第十七条（节选）　拆除房屋或者其他建（构）筑物时，除符合本条例第十四条的规定外，还应当符合下列扬尘污染防治要求：（一）拆除作业时采取持续加压洒水或者喷淋等措施；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a2f3a4273e43_17 : Rule :=
  ⟨"拆除房屋或者其他建（构）筑物时，除符合本条例第十四条的规定外，还应当符合下列扬尘污染防治要求", .duty, ["拆除作业时采取持续加压洒水或者喷淋等措施"]⟩
theorem rule_a2f3a4273e43_17 (e : Evidence) :
    review check_a2f3a4273e43_17 1 e = positive check_a2f3a4273e43_17.mode ↔
    e.scope check_a2f3a4273e43_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a2f3a4273e43_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a2f3a4273e43_17 1 e
set_option maxRecDepth 4096 in
example : tests check_a2f3a4273e43_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a2f3a4273e43_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
