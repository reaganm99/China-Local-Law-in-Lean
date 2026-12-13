import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第二十六条（节选）　养老机构应当提供下列服务：（一）提供符合食品安全要求和民族风俗习惯，适宜老年人食用的膳食；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_63739f6a5d7f_26 : Rule :=
  ⟨"养老机构应当提供下列服务", .duty, ["提供符合食品安全要求和民族风俗习惯，适宜老年人食用的膳食"]⟩
theorem rule_63739f6a5d7f_26 (e : Evidence) :
    review check_63739f6a5d7f_26 1 e = positive check_63739f6a5d7f_26.mode ↔
    e.scope check_63739f6a5d7f_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_63739f6a5d7f_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_63739f6a5d7f_26 1 e
set_option maxRecDepth 4096 in
example : tests check_63739f6a5d7f_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_63739f6a5d7f_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第五十八条（节选）　本条例下列用语的含义：（一）可回收物，是指适宜回收的和循环利用的物品，包括废纸、废塑料、废玻璃、废金属、废包装物、废旧纺织物等。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f9da8cd4ec11_58 : Rule :=
  ⟨"本条例下列用语的含义", .includeItem, ["可回收物，是指适宜回收的和循环利用的物品，包括废纸、废塑料、废玻璃、废金属、废包装物、废旧纺织物等"]⟩
theorem rule_f9da8cd4ec11_58 (e : Evidence) :
    review check_f9da8cd4ec11_58 1 e = positive check_f9da8cd4ec11_58.mode ↔
    e.scope check_f9da8cd4ec11_58.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9da8cd4ec11_58 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f9da8cd4ec11_58 1 e
set_option maxRecDepth 4096 in
example : tests check_f9da8cd4ec11_58 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f9da8cd4ec11_58 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文节选
第十八条（节选）　电梯使用单位应当对电梯的使用安全负责，并遵守下列规定：（一）按照规定设置电梯安全管理机构或者配备电梯安全管理人员，并对安全管理人员进行必要的安全教育和技能培训；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_902c95b2f951_18 : Rule :=
  ⟨"电梯使用单位应当对电梯的使用安全负责，并遵守下列规定", .duty, ["按照规定设置电梯安全管理机构或者配备电梯安全管理人员，并对安全管理人员进行必要的安全教育和技能培训"]⟩
theorem rule_902c95b2f951_18 (e : Evidence) :
    review check_902c95b2f951_18 1 e = positive check_902c95b2f951_18.mode ↔
    e.scope check_902c95b2f951_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_902c95b2f951_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_902c95b2f951_18 1 e
set_option maxRecDepth 4096 in
example : tests check_902c95b2f951_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_902c95b2f951_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
