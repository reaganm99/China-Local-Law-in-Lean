import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《遂宁市观音湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2
原文节选
第二十六条（节选）　市人民政府、船山区人民政府和三园区管委会应当按照应急响应级别，对观音湖保护范围内的下列突发事件做好应急准备、应急处置和事后恢复等工作：（一）洪涝灾害；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9e0923b58264_26 : Rule :=
  ⟨"市人民政府、船山区人民政府和三园区管委会应当按照应急响应级别，对观音湖保护范围内的下列突发事件做好应急准备、应急处置和事后恢复等工作", .duty, ["洪涝灾害"]⟩
theorem rule_9e0923b58264_26 (e : Evidence) :
    review check_9e0923b58264_26 1 e = positive check_9e0923b58264_26.mode ↔
    e.scope check_9e0923b58264_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9e0923b58264_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9e0923b58264_26 1 e
set_option maxRecDepth 4096 in
example : tests check_9e0923b58264_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9e0923b58264_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
