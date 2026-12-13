import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第十四条（节选）　急救网络医院履行院前医疗急救的下列职责：（一）服从本级急救中心的指挥、调度，完成院前医疗急救任务；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_47fff0524dc5_14 : Rule :=
  ⟨"急救网络医院履行院前医疗急救的下列职责", .includeItem, ["服从本级急救中心的指挥、调度，完成院前医疗急救任务"]⟩
theorem rule_47fff0524dc5_14 (e : Evidence) :
    review check_47fff0524dc5_14 1 e = positive check_47fff0524dc5_14.mode ↔
    e.scope check_47fff0524dc5_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_47fff0524dc5_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_47fff0524dc5_14 1 e
set_option maxRecDepth 4096 in
example : tests check_47fff0524dc5_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_47fff0524dc5_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第三十四条（节选）　院前医疗急救机构可以聘用医疗救护员按照国家相关规定开展以下辅助性医疗救护工作：（一）对常见急症进行现场初步处理；
首项核对可选方式
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_47fff0524dc5_34 : Rule :=
  ⟨"院前医疗急救机构可以聘用医疗救护员按照国家相关规定开展以下辅助性医疗救护工作", .option, ["对常见急症进行现场初步处理"]⟩
theorem rule_47fff0524dc5_34 (e : Evidence) :
    review check_47fff0524dc5_34 1 e = positive check_47fff0524dc5_34.mode ↔
    e.scope check_47fff0524dc5_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_47fff0524dc5_34 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_47fff0524dc5_34 1 e
set_option maxRecDepth 4096 in
example : tests check_47fff0524dc5_34 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_47fff0524dc5_34 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第三十八条（节选）　急救救护车执行院前医疗急救任务时，享有下列权利：（一）依法使用警报器、标志灯具；
首项核对权利行使
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_47fff0524dc5_38 : Rule :=
  ⟨"急救救护车执行院前医疗急救任务时，享有下列权利", .right, ["依法使用警报器、标志灯具"]⟩
theorem rule_47fff0524dc5_38 (e : Evidence) :
    review check_47fff0524dc5_38 1 e = positive check_47fff0524dc5_38.mode ↔
    e.scope check_47fff0524dc5_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_47fff0524dc5_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_47fff0524dc5_38 1 e
set_option maxRecDepth 4096 in
example : tests check_47fff0524dc5_38 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_47fff0524dc5_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第四十六条（节选）　下列重点单位、公共场所应当逐步组建适应急救基本需求的专业性或者群众性救护志愿者队伍，配备必要的急救器械、设备和药品，在日常急救和突发事件处置中协助院前医疗急救机构和急救人员进行紧急现场救护：（一）机场、长途汽车客运站、火车站、轨道交通站点等交通枢纽；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_47fff0524dc5_46 : Rule :=
  ⟨"下列重点单位、公共场所应当逐步组建适应急救基本需求的专业性或者群众性救护志愿者队伍，配备必要的急救器械、设备和药品，在日常急救和突发事件处置中协助院前医疗急救机构和急救人员进行紧急现场救护", .duty, ["机场、长途汽车客运站、火车站、轨道交通站点等交通枢纽"]⟩
theorem rule_47fff0524dc5_46 (e : Evidence) :
    review check_47fff0524dc5_46 1 e = positive check_47fff0524dc5_46.mode ↔
    e.scope check_47fff0524dc5_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_47fff0524dc5_46 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_47fff0524dc5_46 1 e
set_option maxRecDepth 4096 in
example : tests check_47fff0524dc5_46 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_47fff0524dc5_46 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
