import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第三条（节选）　本办法所称野生动物是指：（一）国家和自治区重点保护的陆生、水生野生动物；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_87584af74f84_3 : Rule :=
  ⟨"本办法所称野生动物是指：", .includeItem, ["国家和自治区重点保护的陆生、水生野生动物；"]⟩
theorem rule_87584af74f84_3 (e : Evidence) :
    review check_87584af74f84_3 1 e = positive check_87584af74f84_3.mode ↔
    e.scope check_87584af74f84_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_87584af74f84_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_87584af74f84_3 1 e
set_option maxRecDepth 4096 in
example : tests check_87584af74f84_3 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_87584af74f84_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《西藏自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019758fa7d6c6b58
原文节选
第十九条（节选）　在下列场所周边距离十米至三百米内，不得举行集会、游行、示威，经国务院或者自治区人民政府批准的除外：（一）国宾下榻处；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c081b77cdcfa_19 : Rule :=
  ⟨"在下列场所周边距离十米至三百米内，不得举行集会、游行、示威，经国务院或者自治区人民政府批准的除外：", .includeItem, ["国宾下榻处；"]⟩
theorem rule_c081b77cdcfa_19 (e : Evidence) :
    review check_c081b77cdcfa_19 1 e = positive check_c081b77cdcfa_19.mode ↔
    e.scope check_c081b77cdcfa_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c081b77cdcfa_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c081b77cdcfa_19 1 e
set_option maxRecDepth 4096 in
example : tests check_c081b77cdcfa_19 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c081b77cdcfa_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第二十八条（节选）　任何组织和个人不得实施下列危害通信设施安全的行为：（一）侵占、哄抢、盗窃、损毁通信设施；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6c815ebee569_28 : Rule :=
  ⟨"任何组织和个人不得实施下列危害通信设施安全的行为：", .ban, ["侵占、哄抢、盗窃、损毁通信设施；"]⟩
theorem rule_6c815ebee569_28 (e : Evidence) :
    review check_6c815ebee569_28 1 e = positive check_6c815ebee569_28.mode ↔
    e.scope check_6c815ebee569_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6c815ebee569_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6c815ebee569_28 1 e
set_option maxRecDepth 4096 in
example : tests check_6c815ebee569_28 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6c815ebee569_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
