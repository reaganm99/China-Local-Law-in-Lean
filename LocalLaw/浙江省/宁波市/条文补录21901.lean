import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《宁波市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769387c42224d4
原文节选
第四条（节选）　勤务辅警依照国家有关规定，协助公安机关人民警察开展执法执勤和其他勤务工作，主要包括：（一）协助预防、制止违法犯罪活动;
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8a100655474b_4 : Rule :=
  ⟨"勤务辅警依照国家有关规定，协助公安机关人民警察开展执法执勤和其他勤务工作，主要包括", .includeItem, ["协助预防、制止违法犯罪活动"]⟩
theorem rule_8a100655474b_4 (e : Evidence) :
    review check_8a100655474b_4 1 e = positive check_8a100655474b_4.mode ↔
    e.scope check_8a100655474b_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8a100655474b_4 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8a100655474b_4 1 e
set_option maxRecDepth 4096 in
example : tests check_8a100655474b_4 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8a100655474b_4 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
