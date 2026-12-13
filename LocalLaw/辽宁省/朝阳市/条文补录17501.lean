import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文节选
第四条（节选）　本市生活垃圾分为以下四类：（一）可回收物，是指未污染的适宜回收和资源利用的废弃物，主要包括纸类、塑料、玻璃、木材、金属和布料等；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_56f412c2b1ac_4 : Rule :=
  ⟨"本市生活垃圾分为以下四类", .includeItem, ["可回收物，是指未污染的适宜回收和资源利用的废弃物，主要包括纸类、塑料、玻璃、木材、金属和布料等"]⟩
theorem rule_56f412c2b1ac_4 (e : Evidence) :
    review check_56f412c2b1ac_4 1 e = positive check_56f412c2b1ac_4.mode ↔
    e.scope check_56f412c2b1ac_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_56f412c2b1ac_4 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_56f412c2b1ac_4 1 e
set_option maxRecDepth 4096 in
example : tests check_56f412c2b1ac_4 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_56f412c2b1ac_4 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
