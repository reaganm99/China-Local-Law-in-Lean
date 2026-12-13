import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文节选
第十七条（节选）　历史文化街区、历史建筑的核心保护范围和建设控制地带应当明确边界，并符合下列规定：（一）历史文化街区核心保护范围沿较为集中分布的不可移动文物、历史建筑、传统街巷的外围边界线进行划定，在核心保护范围之外划定建设控制地带；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_635bac02ae35_17 : Rule :=
  ⟨"历史文化街区、历史建筑的核心保护范围和建设控制地带应当明确边界，并符合下列规定", .duty, ["历史文化街区核心保护范围沿较为集中分布的不可移动文物、历史建筑、传统街巷的外围边界线进行划定，在核心保护范围之外划定建设控制地带"]⟩
theorem rule_635bac02ae35_17 (e : Evidence) :
    review check_635bac02ae35_17 1 e = positive check_635bac02ae35_17.mode ↔
    e.scope check_635bac02ae35_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_635bac02ae35_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_635bac02ae35_17 1 e
set_option maxRecDepth 4096 in
example : tests check_635bac02ae35_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_635bac02ae35_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
