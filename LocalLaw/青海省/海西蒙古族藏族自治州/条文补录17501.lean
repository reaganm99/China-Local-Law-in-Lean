import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第十一条（节选）　城镇管理主管部门和有关部门在职责范围内，按照下列分工履行城镇管理职责：（一）城镇管理主管部门负责城镇供排水、市容市貌、环境卫生、城镇绿化、市政公用设施、门店招牌、城镇照明、城镇道路(桥涵)及其井具设施等的监督管理；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0a398d4df8c8_11 : Rule :=
  ⟨"城镇管理主管部门和有关部门在职责范围内，按照下列分工履行城镇管理职责", .includeItem, ["城镇管理主管部门负责城镇供排水、市容市貌、环境卫生、城镇绿化、市政公用设施、门店招牌、城镇照明、城镇道路(桥涵)及其井具设施等的监督管理"]⟩
theorem rule_0a398d4df8c8_11 (e : Evidence) :
    review check_0a398d4df8c8_11 1 e = positive check_0a398d4df8c8_11.mode ↔
    e.scope check_0a398d4df8c8_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0a398d4df8c8_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0a398d4df8c8_11 1 e
set_option maxRecDepth 4096 in
example : tests check_0a398d4df8c8_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0a398d4df8c8_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
