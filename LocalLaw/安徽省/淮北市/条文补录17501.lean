import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第五十五条（节选）　本条例下列用语的含义：（一）改造，是指改变原电梯主要受力结构、机构(传动系统)或者控制系统，致使电梯性能参数与技术指标发生变更的活动。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_daae9d32e122_55 : Rule :=
  ⟨"本条例下列用语的含义", .includeItem, ["改造，是指改变原电梯主要受力结构、机构(传动系统)或者控制系统，致使电梯性能参数与技术指标发生变更的活动"]⟩
theorem rule_daae9d32e122_55 (e : Evidence) :
    review check_daae9d32e122_55 1 e = positive check_daae9d32e122_55.mode ↔
    e.scope check_daae9d32e122_55.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_daae9d32e122_55 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_daae9d32e122_55 1 e
set_option maxRecDepth 4096 in
example : tests check_daae9d32e122_55 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_daae9d32e122_55 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
