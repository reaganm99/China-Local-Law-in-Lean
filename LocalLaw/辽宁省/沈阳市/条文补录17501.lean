import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第二十条（节选）　下列区域不得设置道路停车泊位：（一）城市快速路、市区主干路以及其他交通流量大的市区城市道路；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2429ea763ce3_20 : Rule :=
  ⟨"下列区域不得设置道路停车泊位", .includeItem, ["城市快速路、市区主干路以及其他交通流量大的市区城市道路"]⟩
theorem rule_2429ea763ce3_20 (e : Evidence) :
    review check_2429ea763ce3_20 1 e = positive check_2429ea763ce3_20.mode ↔
    e.scope check_2429ea763ce3_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2429ea763ce3_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2429ea763ce3_20 1 e
set_option maxRecDepth 4096 in
example : tests check_2429ea763ce3_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2429ea763ce3_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第十七条（节选）　生产经营单位的主要负责人对本单位安全生产工作负有下列职责：（一）建立健全并落实本单位全员安全生产责任制，加强安全生产标准化建设；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0d54bd2d8dd6_17 : Rule :=
  ⟨"生产经营单位的主要负责人对本单位安全生产工作负有下列职责", .includeItem, ["建立健全并落实本单位全员安全生产责任制，加强安全生产标准化建设"]⟩
theorem rule_0d54bd2d8dd6_17 (e : Evidence) :
    review check_0d54bd2d8dd6_17 1 e = positive check_0d54bd2d8dd6_17.mode ↔
    e.scope check_0d54bd2d8dd6_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0d54bd2d8dd6_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0d54bd2d8dd6_17 1 e
set_option maxRecDepth 4096 in
example : tests check_0d54bd2d8dd6_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0d54bd2d8dd6_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第四十六条（节选）　事故调查组有权向有关单位和个人了解与事故有关的情况，并要求其提供下列文件、资料：（一）营业执照、行政许可及资质证明；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0d54bd2d8dd6_46 : Rule :=
  ⟨"事故调查组有权向有关单位和个人了解与事故有关的情况，并要求其提供下列文件、资料", .includeItem, ["营业执照、行政许可及资质证明"]⟩
theorem rule_0d54bd2d8dd6_46 (e : Evidence) :
    review check_0d54bd2d8dd6_46 1 e = positive check_0d54bd2d8dd6_46.mode ↔
    e.scope check_0d54bd2d8dd6_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0d54bd2d8dd6_46 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0d54bd2d8dd6_46 1 e
set_option maxRecDepth 4096 in
example : tests check_0d54bd2d8dd6_46 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0d54bd2d8dd6_46 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第四条（节选）　居家养老服务主要包括以下内容：（一）全托、日托、助餐、助洁、助浴、助行及代购代缴等生活照料服务；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_cc39fc899056_4 : Rule :=
  ⟨"居家养老服务主要包括以下内容", .includeItem, ["全托、日托、助餐、助洁、助浴、助行及代购代缴等生活照料服务"]⟩
theorem rule_cc39fc899056_4 (e : Evidence) :
    review check_cc39fc899056_4 1 e = positive check_cc39fc899056_4.mode ↔
    e.scope check_cc39fc899056_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cc39fc899056_4 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_cc39fc899056_4 1 e
set_option maxRecDepth 4096 in
example : tests check_cc39fc899056_4 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_cc39fc899056_4 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第十七条（节选）　电梯使用单位应当履行下列安全管理职责：（一）制定安全运行管理制度，建立安全技术档案，安全技术档案可以采用电子化方式。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_14b30ad9922a_17 : Rule :=
  ⟨"电梯使用单位应当履行下列安全管理职责", .includeItem, ["制定安全运行管理制度，建立安全技术档案，安全技术档案可以采用电子化方式"]⟩
theorem rule_14b30ad9922a_17 (e : Evidence) :
    review check_14b30ad9922a_17 1 e = positive check_14b30ad9922a_17.mode ↔
    e.scope check_14b30ad9922a_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_14b30ad9922a_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_14b30ad9922a_17 1 e
set_option maxRecDepth 4096 in
example : tests check_14b30ad9922a_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_14b30ad9922a_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第三十条（节选）　市和区、县（市）安全生产监督管理部门依法对用人单位进行监督检查，应当重点监督检查下列内容：（一）设置或者指定职业卫生管理机构或者组织，配备专职或者兼职的职业卫生管理人员情况。
首项核对审议与决定事项
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2510e7210ace_30 : Rule :=
  ⟨"市和区、县（市）安全生产监督管理部门依法对用人单位进行监督检查，应当重点监督检查下列内容", .agenda, ["设置或者指定职业卫生管理机构或者组织，配备专职或者兼职的职业卫生管理人员情况"]⟩
theorem rule_2510e7210ace_30 (e : Evidence) :
    review check_2510e7210ace_30 1 e = positive check_2510e7210ace_30.mode ↔
    e.scope check_2510e7210ace_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2510e7210ace_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2510e7210ace_30 1 e
set_option maxRecDepth 4096 in
example : tests check_2510e7210ace_30 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .agendaMatter, .agendaMatter, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2510e7210ace_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《沈阳市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69e68a875745
原文节选
第十四条（节选）　市和区、县（市）人民政府应当将下列事项所需经费纳入年度本级政府预算：（一）院前医疗急救网络建设和运行；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_12142d42b192_14 : Rule :=
  ⟨"市和区、县（市）人民政府应当将下列事项所需经费纳入年度本级政府预算", .duty, ["院前医疗急救网络建设和运行"]⟩
theorem rule_12142d42b192_14 (e : Evidence) :
    review check_12142d42b192_14 1 e = positive check_12142d42b192_14.mode ↔
    e.scope check_12142d42b192_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_12142d42b192_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_12142d42b192_14 1 e
set_option maxRecDepth 4096 in
example : tests check_12142d42b192_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_12142d42b192_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《沈阳市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69e68a875745
原文节选
第十六条（节选）　市和区、县（市）有关主管部门以及相关单位应当为院前医疗急救工作提供以下保障：（一）公安机关应当依法处置侵害急救人员、患者人身安全和扰乱院前医疗急救秩序的违法行为，必要时依法核查患者身份并协助转运患者；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_12142d42b192_16 : Rule :=
  ⟨"市和区、县（市）有关主管部门以及相关单位应当为院前医疗急救工作提供以下保障", .duty, ["公安机关应当依法处置侵害急救人员、患者人身安全和扰乱院前医疗急救秩序的违法行为，必要时依法核查患者身份并协助转运患者"]⟩
theorem rule_12142d42b192_16 (e : Evidence) :
    review check_12142d42b192_16 1 e = positive check_12142d42b192_16.mode ↔
    e.scope check_12142d42b192_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_12142d42b192_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_12142d42b192_16 1 e
set_option maxRecDepth 4096 in
example : tests check_12142d42b192_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_12142d42b192_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
