import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第四条（节选）　平安建设的主要任务是：（一）维护国家政治安全；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f6c8d4063a37_4 : Rule :=
  ⟨"平安建设的主要任务是", .includeItem, ["维护国家政治安全"]⟩
theorem rule_f6c8d4063a37_4 (e : Evidence) :
    review check_f6c8d4063a37_4 1 e = positive check_f6c8d4063a37_4.mode ↔
    e.scope check_f6c8d4063a37_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f6c8d4063a37_4 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f6c8d4063a37_4 1 e
set_option maxRecDepth 4096 in
example : tests check_f6c8d4063a37_4 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f6c8d4063a37_4 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
