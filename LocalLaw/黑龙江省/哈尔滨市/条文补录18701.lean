import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第二十五条（节选）　任何单位和个人不得有下列危害供水设施安全的行为：（一）圈占、覆盖、堵塞检查井、供水管道进出口；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5631913bfe46_25 : Rule :=
  ⟨"任何单位和个人不得有下列危害供水设施安全的行为：", .ban, ["圈占、覆盖、堵塞检查井、供水管道进出口；"]⟩
theorem rule_5631913bfe46_25 (e : Evidence) :
    review check_5631913bfe46_25 1 e = positive check_5631913bfe46_25.mode ↔
    e.scope check_5631913bfe46_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5631913bfe46_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5631913bfe46_25 1 e
set_option maxRecDepth 4096 in
example : tests check_5631913bfe46_25 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5631913bfe46_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《哈尔滨市查处假冒巡游出租汽车若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168273e5ef20132
原文节选
第五条（节选）　违反本条前款规定，由交通运输行政主管部门依据管理权限，按照下列规定处罚：（一）安装专用或者相类似的巡游出租汽车营运标识、设施设备的，暂扣车辆，没收安装的专用或者相类似的营运标识和设施设备，安装一项的处五千元罚款、安装二项以上的处一万元罚款；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_274815285f86_5 : Rule :=
  ⟨"违反本条前款规定，由交通运输行政主管部门依据管理权限，按照下列规定处罚：", .includeItem, ["安装专用或者相类似的巡游出租汽车营运标识、设施设备的，暂扣车辆，没收安装的专用或者相类似的营运标识和设施设备，安装一项的处五千元罚款、安装二项以上的处一万元罚款；"]⟩
theorem rule_274815285f86_5 (e : Evidence) :
    review check_274815285f86_5 1 e = positive check_274815285f86_5.mode ↔
    e.scope check_274815285f86_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_274815285f86_5 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_274815285f86_5 1 e
set_option maxRecDepth 4096 in
example : tests check_274815285f86_5 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_274815285f86_5 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
