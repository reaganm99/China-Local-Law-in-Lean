import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第十六条（节选）　遗产点应当设置保护机构，履行下列保护管理责任：（一）负责组织实施对遗产本体的修缮、保养和维护；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_706626cb4662_16 : Rule :=
  ⟨"遗产点应当设置保护机构，履行下列保护管理责任", .duty, ["负责组织实施对遗产本体的修缮、保养和维护"]⟩
theorem rule_706626cb4662_16 (e : Evidence) :
    review check_706626cb4662_16 1 e = positive check_706626cb4662_16.mode ↔
    e.scope check_706626cb4662_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_706626cb4662_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_706626cb4662_16 1 e
set_option maxRecDepth 4096 in
example : tests check_706626cb4662_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_706626cb4662_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第二十一条（节选）　属于下列情形的，应当遵循宽容、审慎的原则进行认定、记录：（一）具有完全民事行为能力的未成年人的失信行为；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c3f7e276aea0_21 : Rule :=
  ⟨"属于下列情形的，应当遵循宽容、审慎的原则进行认定、记录", .includeItem, ["具有完全民事行为能力的未成年人的失信行为"]⟩
theorem rule_c3f7e276aea0_21 (e : Evidence) :
    review check_c3f7e276aea0_21 1 e = positive check_c3f7e276aea0_21.mode ↔
    e.scope check_c3f7e276aea0_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c3f7e276aea0_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c3f7e276aea0_21 1 e
set_option maxRecDepth 4096 in
example : tests check_c3f7e276aea0_21 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c3f7e276aea0_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
