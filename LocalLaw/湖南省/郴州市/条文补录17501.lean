import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文节选
第九条（节选）　农贸市场建设要求应当对下列事项作出规定：（一）大中小型农贸市场总面积、不同功能区域和相关设施，以及检测、净菜、消防、道路、停车场、卸货区、公共厕所、垃圾分类收集、污水处理、水电等设备设施；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c4557adc36ee_9 : Rule :=
  ⟨"农贸市场建设要求应当对下列事项作出规定", .includeItem, ["大中小型农贸市场总面积、不同功能区域和相关设施，以及检测、净菜、消防、道路、停车场、卸货区、公共厕所、垃圾分类收集、污水处理、水电等设备设施"]⟩
theorem rule_c4557adc36ee_9 (e : Evidence) :
    review check_c4557adc36ee_9 1 e = positive check_c4557adc36ee_9.mode ↔
    e.scope check_c4557adc36ee_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c4557adc36ee_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c4557adc36ee_9 1 e
set_option maxRecDepth 4096 in
example : tests check_c4557adc36ee_9 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c4557adc36ee_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
