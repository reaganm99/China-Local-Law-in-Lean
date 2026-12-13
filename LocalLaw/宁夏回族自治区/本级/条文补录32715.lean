import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第九条（节选）　地名的命名、更名应当遵循下列原则：（一）维护国家尊严、民族团结、社会和谐；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0397479e945d_9 : Rule :=
  ⟨"地名的命名、更名应当遵循下列原则", .duty, ["维护国家尊严、民族团结、社会和谐"]⟩
theorem rule_0397479e945d_9 (e : Evidence) :
    review check_0397479e945d_9 1 e = positive check_0397479e945d_9.mode ↔
    e.scope check_0397479e945d_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0397479e945d_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0397479e945d_9 1 e
set_option maxRecDepth 4096 in
example : tests check_0397479e945d_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0397479e945d_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
