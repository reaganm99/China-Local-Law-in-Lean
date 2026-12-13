import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第三十三条（节选）　生态林建设、保护资金主要用于：（一）营造生态林的直接支出；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ffd240a1b87f_33 : Rule :=
  ⟨"生态林建设、保护资金主要用于", .includeItem, ["营造生态林的直接支出"]⟩
theorem rule_ffd240a1b87f_33 (e : Evidence) :
    review check_ffd240a1b87f_33 1 e = positive check_ffd240a1b87f_33.mode ↔
    e.scope check_ffd240a1b87f_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ffd240a1b87f_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ffd240a1b87f_33 1 e
set_option maxRecDepth 4096 in
example : tests check_ffd240a1b87f_33 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ffd240a1b87f_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
