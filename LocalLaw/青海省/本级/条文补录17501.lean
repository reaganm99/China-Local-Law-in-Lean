import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第二十条（节选）　矿山企业职工应当履行下列权利和义务：（一）制止违章作业，拒绝接受违章指挥；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_92ee84967417_20 : Rule :=
  ⟨"矿山企业职工应当履行下列权利和义务", .includeItem, ["制止违章作业，拒绝接受违章指挥"]⟩
theorem rule_92ee84967417_20 (e : Evidence) :
    review check_92ee84967417_20 1 e = positive check_92ee84967417_20.mode ↔
    e.scope check_92ee84967417_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_92ee84967417_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_92ee84967417_20 1 e
set_option maxRecDepth 4096 in
example : tests check_92ee84967417_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_92ee84967417_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青海省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1a7e6c700a73
原文节选
第十一条（节选）　县级以上红十字会应当履行下列职责:（一）宣传、执行《中华人民共和国红十字会法》以及相关法律法规；
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_47495c5b81e5_11 : Rule :=
  ⟨"县级以上红十字会应当履行下列职责", .role, ["宣传、执行《中华人民共和国红十字会法》以及相关法律法规"]⟩
theorem rule_47495c5b81e5_11 (e : Evidence) :
    review check_47495c5b81e5_11 1 e = positive check_47495c5b81e5_11.mode ↔
    e.scope check_47495c5b81e5_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_47495c5b81e5_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_47495c5b81e5_11 1 e
set_option maxRecDepth 4096 in
example : tests check_47495c5b81e5_11 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_47495c5b81e5_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青海省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87ce92b6160b
原文节选
第十五条（节选）　下列场所周边距离10米到300米内，非经省人民政府批准，不得举行集会、游行、示威：（一）国宾下榻处；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_50a0708a700a_15 : Rule :=
  ⟨"下列场所周边距离10米到300米内，非经省人民政府批准，不得举行集会、游行、示威", .includeItem, ["国宾下榻处"]⟩
theorem rule_50a0708a700a_15 (e : Evidence) :
    review check_50a0708a700a_15 1 e = positive check_50a0708a700a_15.mode ↔
    e.scope check_50a0708a700a_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50a0708a700a_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_50a0708a700a_15 1 e
set_option maxRecDepth 4096 in
example : tests check_50a0708a700a_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_50a0708a700a_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第十五条（节选）　未成年人的父母或者其他监护人应当及时预防和制止未成年人的下列行为，并进行合理管教：（一）打架斗殴、欺凌他人、行骗、盗窃、抢劫抢夺、故意损毁公私财物、赌博、吸毒、卖淫嫖娼等；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d6fcc620bbf9_15 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当及时预防和制止未成年人的下列行为，并进行合理管教", .includeItem, ["打架斗殴、欺凌他人、行骗、盗窃、抢劫抢夺、故意损毁公私财物、赌博、吸毒、卖淫嫖娼等"]⟩
theorem rule_d6fcc620bbf9_15 (e : Evidence) :
    review check_d6fcc620bbf9_15 1 e = positive check_d6fcc620bbf9_15.mode ↔
    e.scope check_d6fcc620bbf9_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d6fcc620bbf9_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d6fcc620bbf9_15 1 e
set_option maxRecDepth 4096 in
example : tests check_d6fcc620bbf9_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d6fcc620bbf9_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第三十九条（节选）　禁止在运输机场净空保护区域内从事下列活动：（一）修建可能在空中排放大量烟雾、粉尘、火焰、废气而影响飞行安全的建筑物或者设施；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a87929740bc3_39 : Rule :=
  ⟨"禁止在运输机场净空保护区域内从事下列活动", .ban, ["修建可能在空中排放大量烟雾、粉尘、火焰、废气而影响飞行安全的建筑物或者设施"]⟩
theorem rule_a87929740bc3_39 (e : Evidence) :
    review check_a87929740bc3_39 1 e = positive check_a87929740bc3_39.mode ↔
    e.scope check_a87929740bc3_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a87929740bc3_39 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a87929740bc3_39 1 e
set_option maxRecDepth 4096 in
example : tests check_a87929740bc3_39 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a87929740bc3_39 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第十二条（节选）　禁止下列危害气象设施和气象探测环境的行为：（一）侵占、损毁和擅自移动气象台站所属建筑、设备和传输设施；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_88d50fc3e043_12 : Rule :=
  ⟨"禁止下列危害气象设施和气象探测环境的行为", .ban, ["侵占、损毁和擅自移动气象台站所属建筑、设备和传输设施"]⟩
theorem rule_88d50fc3e043_12 (e : Evidence) :
    review check_88d50fc3e043_12 1 e = positive check_88d50fc3e043_12.mode ↔
    e.scope check_88d50fc3e043_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_88d50fc3e043_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_88d50fc3e043_12 1 e
set_option maxRecDepth 4096 in
example : tests check_88d50fc3e043_12 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_88d50fc3e043_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第五十二条（节选）　物业服务企业根据物业服务合同的约定，提供下列服务：（一）物业共有部分及其附属设施设备的维护和管理；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e5747f0801cf_52 : Rule :=
  ⟨"物业服务企业根据物业服务合同的约定，提供下列服务", .includeItem, ["物业共有部分及其附属设施设备的维护和管理"]⟩
theorem rule_e5747f0801cf_52 (e : Evidence) :
    review check_e5747f0801cf_52 1 e = positive check_e5747f0801cf_52.mode ↔
    e.scope check_e5747f0801cf_52.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e5747f0801cf_52 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e5747f0801cf_52 1 e
set_option maxRecDepth 4096 in
example : tests check_e5747f0801cf_52 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e5747f0801cf_52 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文节选
第九条（节选）　畜禽定点屠宰厂（场）应当具备下列条件:（一）有与屠宰规模相适应、水质符合国家规定标准的水源条件;
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0c10d2f0eeb1_9 : Rule :=
  ⟨"畜禽定点屠宰厂（场）应当具备下列条件", .duty, ["有与屠宰规模相适应、水质符合国家规定标准的水源条件"]⟩
theorem rule_0c10d2f0eeb1_9 (e : Evidence) :
    review check_0c10d2f0eeb1_9 1 e = positive check_0c10d2f0eeb1_9.mode ↔
    e.scope check_0c10d2f0eeb1_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0c10d2f0eeb1_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0c10d2f0eeb1_9 1 e
set_option maxRecDepth 4096 in
example : tests check_0c10d2f0eeb1_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0c10d2f0eeb1_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
