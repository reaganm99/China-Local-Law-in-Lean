import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第三十六条（节选）　经鉴定为危险房屋的，房屋安全责任人应当按照下列规定进行治理：（一）经适当安全技术措施处理后短期内可以继续使用的，可以观察使用；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c5fafa6f8ab2_36 : Rule :=
  ⟨"经鉴定为危险房屋的，房屋安全责任人应当按照下列规定进行治理", .includeItem, ["经适当安全技术措施处理后短期内可以继续使用的，可以观察使用"]⟩
theorem rule_c5fafa6f8ab2_36 (e : Evidence) :
    review check_c5fafa6f8ab2_36 1 e = positive check_c5fafa6f8ab2_36.mode ↔
    e.scope check_c5fafa6f8ab2_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c5fafa6f8ab2_36 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c5fafa6f8ab2_36 1 e
set_option maxRecDepth 4096 in
example : tests check_c5fafa6f8ab2_36 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c5fafa6f8ab2_36 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
