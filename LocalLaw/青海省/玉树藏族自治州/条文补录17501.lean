import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第五十一条（节选）　城镇管理主管部门集中行使下列行政处罚权：（一）住房城乡建设领域法律法规规章规定的与城镇管理密切相关的全部处罚权；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_925c3ed63582_51 : Rule :=
  ⟨"城镇管理主管部门集中行使下列行政处罚权", .includeItem, ["住房城乡建设领域法律法规规章规定的与城镇管理密切相关的全部处罚权"]⟩
theorem rule_925c3ed63582_51 (e : Evidence) :
    review check_925c3ed63582_51 1 e = positive check_925c3ed63582_51.mode ↔
    e.scope check_925c3ed63582_51.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_925c3ed63582_51 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_925c3ed63582_51 1 e
set_option maxRecDepth 4096 in
example : tests check_925c3ed63582_51 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_925c3ed63582_51 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
