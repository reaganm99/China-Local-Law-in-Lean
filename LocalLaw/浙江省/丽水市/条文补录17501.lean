import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《丽水市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215bc218056a0
原文节选
第十三条（节选）　房屋建筑拆除工程施工应当遵守下列规定：（一）对拟拆除的房屋建筑内装饰装修垃圾、废弃家具和生活垃圾进行分类清理，不得高空抛掷、扬洒垃圾；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_dcc52cd1a220_13 : Rule :=
  ⟨"房屋建筑拆除工程施工应当遵守下列规定", .includeItem, ["对拟拆除的房屋建筑内装饰装修垃圾、废弃家具和生活垃圾进行分类清理，不得高空抛掷、扬洒垃圾"]⟩
theorem rule_dcc52cd1a220_13 (e : Evidence) :
    review check_dcc52cd1a220_13 1 e = positive check_dcc52cd1a220_13.mode ↔
    e.scope check_dcc52cd1a220_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dcc52cd1a220_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_dcc52cd1a220_13 1 e
set_option maxRecDepth 4096 in
example : tests check_dcc52cd1a220_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_dcc52cd1a220_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文节选
第十一条（节选）　重点治理以下影响公共秩序的不文明行为：（一）机动车、非机动车占用消防车通道，占用盲道、坡道、残疾人专用停车位等无障碍设施，或者在疏散通道、安全出口、楼梯间等公共区域违规停放妨碍其他车辆和行人通行；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7526da03158f_11 : Rule :=
  ⟨"重点治理以下影响公共秩序的不文明行为", .includeItem, ["机动车、非机动车占用消防车通道，占用盲道、坡道、残疾人专用停车位等无障碍设施，或者在疏散通道、安全出口、楼梯间等公共区域违规停放妨碍其他车辆和行人通行"]⟩
theorem rule_7526da03158f_11 (e : Evidence) :
    review check_7526da03158f_11 1 e = positive check_7526da03158f_11.mode ↔
    e.scope check_7526da03158f_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7526da03158f_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7526da03158f_11 1 e
set_option maxRecDepth 4096 in
example : tests check_7526da03158f_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7526da03158f_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文节选
第二十条（节选）　革命遗址应当根据类型和形态特点实施分类保护：（一）建筑类革命遗址，应当加强革命历史时期的格局、形制、外观的保护，以及附属建筑、庭院、屋场等历史空间和生活设施，以及特殊历史事件造成的损伤痕迹等的保护；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_73fbb7c1012e_20 : Rule :=
  ⟨"革命遗址应当根据类型和形态特点实施分类保护", .includeItem, ["建筑类革命遗址，应当加强革命历史时期的格局、形制、外观的保护，以及附属建筑、庭院、屋场等历史空间和生活设施，以及特殊历史事件造成的损伤痕迹等的保护"]⟩
theorem rule_73fbb7c1012e_20 (e : Evidence) :
    review check_73fbb7c1012e_20 1 e = positive check_73fbb7c1012e_20.mode ↔
    e.scope check_73fbb7c1012e_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_73fbb7c1012e_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_73fbb7c1012e_20 1 e
set_option maxRecDepth 4096 in
example : tests check_73fbb7c1012e_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_73fbb7c1012e_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
