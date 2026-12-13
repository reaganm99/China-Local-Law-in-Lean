import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第四十二条（节选）　城市管理部门集中行使下列行政处罚权：（一）住房城乡建设领域法律法规规章规定的全部行政处罚权；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_28ac0bec9152_42 : Rule :=
  ⟨"城市管理部门集中行使下列行政处罚权", .includeItem, ["住房城乡建设领域法律法规规章规定的全部行政处罚权"]⟩
theorem rule_28ac0bec9152_42 (e : Evidence) :
    review check_28ac0bec9152_42 1 e = positive check_28ac0bec9152_42.mode ↔
    e.scope check_28ac0bec9152_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_28ac0bec9152_42 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_28ac0bec9152_42 1 e
set_option maxRecDepth 4096 in
example : tests check_28ac0bec9152_42 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_28ac0bec9152_42 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《株洲市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f92734d1678
原文节选
第十八条（节选）　本条例下列用语的含义：（一）海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7d8ce92a3769_18 : Rule :=
  ⟨"本条例下列用语的含义", .includeItem, ["海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式"]⟩
theorem rule_7d8ce92a3769_18 (e : Evidence) :
    review check_7d8ce92a3769_18 1 e = positive check_7d8ce92a3769_18.mode ↔
    e.scope check_7d8ce92a3769_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7d8ce92a3769_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7d8ce92a3769_18 1 e
set_option maxRecDepth 4096 in
example : tests check_7d8ce92a3769_18 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7d8ce92a3769_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
