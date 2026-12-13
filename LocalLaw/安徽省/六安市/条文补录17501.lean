import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文节选
第十一条（节选）　支持和鼓励下列文明行为：（一）依法建立志愿服务队伍，积极组织、参加志愿服务活动；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_31e7b31fb763_11 : Rule :=
  ⟨"支持和鼓励下列文明行为", .support, ["依法建立志愿服务队伍，积极组织、参加志愿服务活动"]⟩
theorem rule_31e7b31fb763_11 (e : Evidence) :
    review check_31e7b31fb763_11 1 e = positive check_31e7b31fb763_11.mode ↔
    e.scope check_31e7b31fb763_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_31e7b31fb763_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_31e7b31fb763_11 1 e
set_option maxRecDepth 4096 in
example : tests check_31e7b31fb763_11 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_31e7b31fb763_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文节选
第十三条（节选）　维护公共卫生，自觉遵守下列文明行为要求：（一）爱护和合理使用公共卫生设施，维护公共场所干净、整洁；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_31e7b31fb763_13 : Rule :=
  ⟨"维护公共卫生，自觉遵守下列文明行为要求", .includeItem, ["爱护和合理使用公共卫生设施，维护公共场所干净、整洁"]⟩
theorem rule_31e7b31fb763_13 (e : Evidence) :
    review check_31e7b31fb763_13 1 e = positive check_31e7b31fb763_13.mode ↔
    e.scope check_31e7b31fb763_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_31e7b31fb763_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_31e7b31fb763_13 1 e
set_option maxRecDepth 4096 in
example : tests check_31e7b31fb763_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_31e7b31fb763_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第七条（节选）　县级以上人民政府有关部门或者机构，应当按照下列规定，做好物业管理活动的相关监督管理工作，依法查处相应的违法行为：（一）住房和城乡建设部门监督建设单位履行建筑工程质量保修责任，监督管理装饰装修过程中影响建筑结构和使用安全的行为，依法处理房屋质量问题投诉等；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f884e4c798b8_7 : Rule :=
  ⟨"县级以上人民政府有关部门或者机构，应当按照下列规定，做好物业管理活动的相关监督管理工作，依法查处相应的违法行为", .duty, ["住房和城乡建设部门监督建设单位履行建筑工程质量保修责任，监督管理装饰装修过程中影响建筑结构和使用安全的行为，依法处理房屋质量问题投诉等"]⟩
theorem rule_f884e4c798b8_7 (e : Evidence) :
    review check_f884e4c798b8_7 1 e = positive check_f884e4c798b8_7.mode ↔
    e.scope check_f884e4c798b8_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f884e4c798b8_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f884e4c798b8_7 1 e
set_option maxRecDepth 4096 in
example : tests check_f884e4c798b8_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f884e4c798b8_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
