import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第十三条（节选）　嘎查、村（居）民委员会依法协助开展下列消防安全工作：（一）建立健全消防工作制度，确定消防安全管理人员，组织制定防火安全公约；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_15495d608bd7_13 : Rule :=
  ⟨"嘎查、村（居）民委员会依法协助开展下列消防安全工作", .includeItem, ["建立健全消防工作制度，确定消防安全管理人员，组织制定防火安全公约"]⟩
theorem rule_15495d608bd7_13 (e : Evidence) :
    review check_15495d608bd7_13 1 e = positive check_15495d608bd7_13.mode ↔
    e.scope check_15495d608bd7_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_15495d608bd7_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_15495d608bd7_13 1 e
set_option maxRecDepth 4096 in
example : tests check_15495d608bd7_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_15495d608bd7_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第二十八条（节选）　任何单位和个人不得在居民住宅区内实施下列行为：（一）占用、堵塞、封闭疏散通道、安全出口或者有其他妨碍安全疏散的行为；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_15495d608bd7_28 : Rule :=
  ⟨"任何单位和个人不得在居民住宅区内实施下列行为", .ban, ["占用、堵塞、封闭疏散通道、安全出口或者有其他妨碍安全疏散的行为"]⟩
theorem rule_15495d608bd7_28 (e : Evidence) :
    review check_15495d608bd7_28 1 e = positive check_15495d608bd7_28.mode ↔
    e.scope check_15495d608bd7_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_15495d608bd7_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_15495d608bd7_28 1 e
set_option maxRecDepth 4096 in
example : tests check_15495d608bd7_28 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_15495d608bd7_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第十八条（节选）　在黄河河道管理范围内进行下列活动，应当报经有关水行政主管部门批准，涉及其他部门的，由有关水行政主管部门会同有关部门批准：（一）采砂、采石、取土、淘金、弃置砂石或者淤泥；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_149fc2916d13_18 : Rule :=
  ⟨"在黄河河道管理范围内进行下列活动，应当报经有关水行政主管部门批准，涉及其他部门的，由有关水行政主管部门会同有关部门批准", .duty, ["采砂、采石、取土、淘金、弃置砂石或者淤泥"]⟩
theorem rule_149fc2916d13_18 (e : Evidence) :
    review check_149fc2916d13_18 1 e = positive check_149fc2916d13_18.mode ↔
    e.scope check_149fc2916d13_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_149fc2916d13_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_149fc2916d13_18 1 e
set_option maxRecDepth 4096 in
example : tests check_149fc2916d13_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_149fc2916d13_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
