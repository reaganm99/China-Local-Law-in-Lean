import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《焦作市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623
原文节选
第十条（节选）　公民应当爱护公共环境卫生，养成良好的个人卫生习惯，自觉遵守下列规定：（一）践行简约适度、绿色低碳的生活方式，主动减少日常生活废弃物对环境造成的损害，按照规定对生活垃圾进行分类投放；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9d349b93e0eb_10 : Rule :=
  ⟨"公民应当爱护公共环境卫生，养成良好的个人卫生习惯，自觉遵守下列规定：", .duty, ["践行简约适度、绿色低碳的生活方式，主动减少日常生活废弃物对环境造成的损害，按照规定对生活垃圾进行分类投放；"]⟩
theorem rule_9d349b93e0eb_10 (e : Evidence) :
    review check_9d349b93e0eb_10 1 e = positive check_9d349b93e0eb_10.mode ↔
    e.scope check_9d349b93e0eb_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9d349b93e0eb_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9d349b93e0eb_10 1 e
set_option maxRecDepth 4096 in
example : tests check_9d349b93e0eb_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9d349b93e0eb_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
