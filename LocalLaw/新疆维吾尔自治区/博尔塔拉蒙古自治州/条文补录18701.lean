import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第十五条（节选）　在古城遗址保护范围内，禁止下列活动：（一）进行采砂、取土、引水、深翻土地、平整土丘等危害古城遗址安全的活动；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3c7bcf4807aa_15 : Rule :=
  ⟨"在古城遗址保护范围内，禁止下列活动：", .ban, ["进行采砂、取土、引水、深翻土地、平整土丘等危害古城遗址安全的活动；"]⟩
theorem rule_3c7bcf4807aa_15 (e : Evidence) :
    review check_3c7bcf4807aa_15 1 e = positive check_3c7bcf4807aa_15.mode ↔
    e.scope check_3c7bcf4807aa_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3c7bcf4807aa_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3c7bcf4807aa_15 1 e
set_option maxRecDepth 4096 in
example : tests check_3c7bcf4807aa_15 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3c7bcf4807aa_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
