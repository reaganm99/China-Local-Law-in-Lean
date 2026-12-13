import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第十八条（节选）　通过审定的农作物品种，有下列情形之一的，经自治区农作物品种审定委员会审核确认后撤销审定，由自治区人民政府农牧主管部门发布公告，停止推广、销售。（一）在使用过程中出现不可克服严重缺陷的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f5708e579131_18 : Rule :=
  ⟨"通过审定的农作物品种，有下列情形之一的，经自治区农作物品种审定委员会审核确认后撤销审定，由自治区人民政府农牧主管部门发布公告，停止推广、销售。", .includeItem, ["在使用过程中出现不可克服严重缺陷的；"]⟩
theorem rule_f5708e579131_18 (e : Evidence) :
    review check_f5708e579131_18 1 e = positive check_f5708e579131_18.mode ↔
    e.scope check_f5708e579131_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f5708e579131_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f5708e579131_18 1 e
set_option maxRecDepth 4096 in
example : tests check_f5708e579131_18 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f5708e579131_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第十四条（节选）　贫困嘎查村按照下列程序确定：(一)嘎查村民委员会向苏木乡镇人民政府或者街道办事处提出书面申请；
列举首项与共同条件之按项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c79355125bd7_14 : Rule :=
  ⟨"贫困嘎查村按照下列程序确定：", .standard, ["嘎查村民委员会向苏木乡镇人民政府或者街道办事处提出书面申请；"]⟩
theorem rule_c79355125bd7_14 (e : Evidence) :
    review check_c79355125bd7_14 1 e = positive check_c79355125bd7_14.mode ↔
    e.scope check_c79355125bd7_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c79355125bd7_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c79355125bd7_14 1 e
set_option maxRecDepth 4096 in
example : tests check_c79355125bd7_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c79355125bd7_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第十五条（节选）　贫困户按照下列程序确定：(一)农牧户或者嘎查村民委员会代表农牧户提出书面申请；
列举首项与共同条件之按项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c79355125bd7_15 : Rule :=
  ⟨"贫困户按照下列程序确定：", .standard, ["农牧户或者嘎查村民委员会代表农牧户提出书面申请；"]⟩
theorem rule_c79355125bd7_15 (e : Evidence) :
    review check_c79355125bd7_15 1 e = positive check_c79355125bd7_15.mode ↔
    e.scope check_c79355125bd7_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c79355125bd7_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c79355125bd7_15 1 e
set_option maxRecDepth 4096 in
example : tests check_c79355125bd7_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c79355125bd7_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文节选
第二十七条（节选）　任何单位和个人不得在农村牧区饮用水供水设施安全保护范围内实施下列危害供水设施安全的活动：（一）挖坑取土；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0448ab8b6778_27 : Rule :=
  ⟨"任何单位和个人不得在农村牧区饮用水供水设施安全保护范围内实施下列危害供水设施安全的活动：", .includeItem, ["挖坑取土；"]⟩
theorem rule_0448ab8b6778_27 (e : Evidence) :
    review check_0448ab8b6778_27 1 e = positive check_0448ab8b6778_27.mode ↔
    e.scope check_0448ab8b6778_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0448ab8b6778_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0448ab8b6778_27 1 e
set_option maxRecDepth 4096 in
example : tests check_0448ab8b6778_27 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0448ab8b6778_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第三十三条（节选）　禁止食品小作坊、小餐饮店、小食杂店和食品摊贩在生产经营中有下列行为：（一）用非食品原料生产食品，在食品中添加食品添加剂以外的化学物质和其他可能危害人体健康的物质，用回收食品作为原料生产食品，或者经营上述食品；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0c1b0e5c5225_33 : Rule :=
  ⟨"禁止食品小作坊、小餐饮店、小食杂店和食品摊贩在生产经营中有下列行为：", .includeItem, ["用非食品原料生产食品，在食品中添加食品添加剂以外的化学物质和其他可能危害人体健康的物质，用回收食品作为原料生产食品，或者经营上述食品；"]⟩
theorem rule_0c1b0e5c5225_33 (e : Evidence) :
    review check_0c1b0e5c5225_33 1 e = positive check_0c1b0e5c5225_33.mode ↔
    e.scope check_0c1b0e5c5225_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0c1b0e5c5225_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0c1b0e5c5225_33 1 e
set_option maxRecDepth 4096 in
example : tests check_0c1b0e5c5225_33 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0c1b0e5c5225_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
