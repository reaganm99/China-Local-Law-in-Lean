import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文节选
第八条（节选）　公民应当自觉遵守公共秩序，爱护公共设施，维护公共环境卫生：（一）不在图书馆、纪念馆、博物馆、影剧院等公共场所内和公共交通工具内大声喧哗，使用电话和其他电子设备不妨碍他人；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6f77528500ac_8 : Rule :=
  ⟨"公民应当自觉遵守公共秩序，爱护公共设施，维护公共环境卫生", .duty, ["不在图书馆、纪念馆、博物馆、影剧院等公共场所内和公共交通工具内大声喧哗，使用电话和其他电子设备不妨碍他人"]⟩
theorem rule_6f77528500ac_8 (e : Evidence) :
    review check_6f77528500ac_8 1 e = positive check_6f77528500ac_8.mode ↔
    e.scope check_6f77528500ac_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6f77528500ac_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6f77528500ac_8 1 e
set_option maxRecDepth 4096 in
example : tests check_6f77528500ac_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6f77528500ac_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
