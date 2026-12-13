import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第三十条（节选）　县级以上人民政府交通主管部门及其公路工程质量监督机构监督检查时，有权采取下列措施：（一）要求被检查的单位提供有关工程质量的文件和资料；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e82a8b2dd0b1_30 : Rule :=
  ⟨"县级以上人民政府交通主管部门及其公路工程质量监督机构监督检查时，有权采取下列措施", .includeItem, ["要求被检查的单位提供有关工程质量的文件和资料"]⟩
theorem rule_e82a8b2dd0b1_30 (e : Evidence) :
    review check_e82a8b2dd0b1_30 1 e = positive check_e82a8b2dd0b1_30.mode ↔
    e.scope check_e82a8b2dd0b1_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e82a8b2dd0b1_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e82a8b2dd0b1_30 1 e
set_option maxRecDepth 4096 in
example : tests check_e82a8b2dd0b1_30 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e82a8b2dd0b1_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第十六条（节选）　生产经营单位的主要负责人应当履行下列安全生产职责：（一）建立健全并落实本单位全员安全生产责任制，加强安全生产标准化、信息化建设；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c565314c7ae0_16 : Rule :=
  ⟨"生产经营单位的主要负责人应当履行下列安全生产职责", .duty, ["建立健全并落实本单位全员安全生产责任制，加强安全生产标准化、信息化建设"]⟩
theorem rule_c565314c7ae0_16 (e : Evidence) :
    review check_c565314c7ae0_16 1 e = positive check_c565314c7ae0_16.mode ↔
    e.scope check_c565314c7ae0_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c565314c7ae0_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c565314c7ae0_16 1 e
set_option maxRecDepth 4096 in
example : tests check_c565314c7ae0_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c565314c7ae0_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第二十四条（节选）　生产经营单位的决策机构、主要负责人或者个人经营的投资人应当保证安全生产所必需的资金投入，并专项用于下列安全生产事项：（一）安全技术措施工程建设；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c565314c7ae0_24 : Rule :=
  ⟨"生产经营单位的决策机构、主要负责人或者个人经营的投资人应当保证安全生产所必需的资金投入，并专项用于下列安全生产事项", .duty, ["安全技术措施工程建设"]⟩
theorem rule_c565314c7ae0_24 (e : Evidence) :
    review check_c565314c7ae0_24 1 e = positive check_c565314c7ae0_24.mode ↔
    e.scope check_c565314c7ae0_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c565314c7ae0_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c565314c7ae0_24 1 e
set_option maxRecDepth 4096 in
example : tests check_c565314c7ae0_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c565314c7ae0_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第五十条（节选）　县级以上人民政府有下列情形之一的，由上级人民政府责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人依法给予行政处分：（一）未按照国家和自治区有关规定制定、调整学校的设置规划的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b7c3d480147a_50 : Rule :=
  ⟨"县级以上人民政府有下列情形之一的，由上级人民政府责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人依法给予行政处分", .includeItem, ["未按照国家和自治区有关规定制定、调整学校的设置规划的"]⟩
theorem rule_b7c3d480147a_50 (e : Evidence) :
    review check_b7c3d480147a_50 1 e = positive check_b7c3d480147a_50.mode ↔
    e.scope check_b7c3d480147a_50.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b7c3d480147a_50 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b7c3d480147a_50 1 e
set_option maxRecDepth 4096 in
example : tests check_b7c3d480147a_50 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b7c3d480147a_50 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第十七条（节选）　本办法所称不良行为，是指未成年人实施的不利于其健康成长的下列行为：（一）吸烟（含电子烟）、饮酒；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b7d1c1323c52_17 : Rule :=
  ⟨"本办法所称不良行为，是指未成年人实施的不利于其健康成长的下列行为", .includeItem, ["吸烟（含电子烟）、饮酒"]⟩
theorem rule_b7d1c1323c52_17 (e : Evidence) :
    review check_b7d1c1323c52_17 1 e = positive check_b7d1c1323c52_17.mode ↔
    e.scope check_b7d1c1323c52_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b7d1c1323c52_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b7d1c1323c52_17 1 e
set_option maxRecDepth 4096 in
example : tests check_b7d1c1323c52_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b7d1c1323c52_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第三条（节选）　平安建设的主要任务是：（一）维护国家政治安全；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_80f33d97f99c_3 : Rule :=
  ⟨"平安建设的主要任务是", .includeItem, ["维护国家政治安全"]⟩
theorem rule_80f33d97f99c_3 (e : Evidence) :
    review check_80f33d97f99c_3 1 e = positive check_80f33d97f99c_3.mode ↔
    e.scope check_80f33d97f99c_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_80f33d97f99c_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_80f33d97f99c_3 1 e
set_option maxRecDepth 4096 in
example : tests check_80f33d97f99c_3 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_80f33d97f99c_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第三十六条（节选）　禁止在民用机场净空保护区域内从事下列活动：（一）排放影响飞行安全的烟雾、粉尘、废气等物质；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_655d09f74285_36 : Rule :=
  ⟨"禁止在民用机场净空保护区域内从事下列活动", .ban, ["排放影响飞行安全的烟雾、粉尘、废气等物质"]⟩
theorem rule_655d09f74285_36 (e : Evidence) :
    review check_655d09f74285_36 1 e = positive check_655d09f74285_36.mode ↔
    e.scope check_655d09f74285_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_655d09f74285_36 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_655d09f74285_36 1 e
set_option maxRecDepth 4096 in
example : tests check_655d09f74285_36 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_655d09f74285_36 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第六十条（节选）　禁止任何单位和个人从事下列危害机场设施设备的行为：（一）擅自进入通信导航、气象、油库等场所；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_655d09f74285_60 : Rule :=
  ⟨"禁止任何单位和个人从事下列危害机场设施设备的行为", .ban, ["擅自进入通信导航、气象、油库等场所"]⟩
theorem rule_655d09f74285_60 (e : Evidence) :
    review check_655d09f74285_60 1 e = positive check_655d09f74285_60.mode ↔
    e.scope check_655d09f74285_60.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_655d09f74285_60 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_655d09f74285_60 1 e
set_option maxRecDepth 4096 in
example : tests check_655d09f74285_60 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_655d09f74285_60 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第十九条（节选）　村（居）民委员会应当履行下列消防工作职责：（一）协助乡镇人民政府、街道办事处、公安机关、应急管理等部门以及消防救援机构做好消防宣传教育工作；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a62c00e7ea04_19 : Rule :=
  ⟨"村（居）民委员会应当履行下列消防工作职责", .duty, ["协助乡镇人民政府、街道办事处、公安机关、应急管理等部门以及消防救援机构做好消防宣传教育工作"]⟩
theorem rule_a62c00e7ea04_19 (e : Evidence) :
    review check_a62c00e7ea04_19 1 e = positive check_a62c00e7ea04_19.mode ↔
    e.scope check_a62c00e7ea04_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a62c00e7ea04_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a62c00e7ea04_19 1 e
set_option maxRecDepth 4096 in
example : tests check_a62c00e7ea04_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a62c00e7ea04_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第二十条（节选）　单位应当履行下列消防安全职责：（一）贯彻执行消防法律法规规章和消防技术标准；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a62c00e7ea04_20 : Rule :=
  ⟨"单位应当履行下列消防安全职责", .duty, ["贯彻执行消防法律法规规章和消防技术标准"]⟩
theorem rule_a62c00e7ea04_20 (e : Evidence) :
    review check_a62c00e7ea04_20 1 e = positive check_a62c00e7ea04_20.mode ↔
    e.scope check_a62c00e7ea04_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a62c00e7ea04_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a62c00e7ea04_20 1 e
set_option maxRecDepth 4096 in
example : tests check_a62c00e7ea04_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a62c00e7ea04_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
