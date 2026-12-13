import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第十条（节选）　本条例第九条规定范围内的下列事项由市人民代表大会制定地方性法规：（一）规定本市特别重大事项的；（二）规定市人民代表大会及其常务委员会立法程序的；（三）对市人民代表大会的法定职责等作出具体规定的；（四）其他必须由市人民代表大会制定地方性法规的。
按项核对地方立法事项
-/
def check_f9df89fcc933_10 : Rule :=
  ⟨"本条例第九条规定范围内的下列事项由市人民代表大会制定地方性法规：", .legislation, ["规定本市特别重大事项的", "规定市人民代表大会及其常务委员会立法程序的", "对市人民代表大会的法定职责等作出具体规定的", "其他必须由市人民代表大会制定地方性法规的"]⟩
theorem rule_f9df89fcc933_10 (i : Nat) (e : Evidence) :
    review check_f9df89fcc933_10 i e = positive check_f9df89fcc933_10.mode ↔
    e.scope check_f9df89fcc933_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9df89fcc933_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f9df89fcc933_10 i e
example : tests check_f9df89fcc933_10 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第十一条（节选）　常务委员会可以就本条例第九条规定范围内下列事项制定地方性法规：（一）为执行法律、行政法规、辽宁省地方性法规的规定，需要根据本市实际情况作出具体规定的；（二）属于地方性事务需要作出规定的；（三）除立法法第十一条规定的只能制定法律的事项外，国家尚未制定法律或者行政法规的；（四）法律规定的其他由地方人民代表大会常务委员会作出规定的。
按项核对地方立法事项
-/
def check_f9df89fcc933_11 : Rule :=
  ⟨"常务委员会可以就本条例第九条规定范围内下列事项制定地方性法规：", .legislation, ["为执行法律、行政法规、辽宁省地方性法规的规定，需要根据本市实际情况作出具体规定的", "属于地方性事务需要作出规定的", "除立法法第十一条规定的只能制定法律的事项外，国家尚未制定法律或者行政法规的", "法律规定的其他由地方人民代表大会常务委员会作出规定的"]⟩
theorem rule_f9df89fcc933_11 (i : Nat) (e : Evidence) :
    review check_f9df89fcc933_11 i e = positive check_f9df89fcc933_11.mode ↔
    e.scope check_f9df89fcc933_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9df89fcc933_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f9df89fcc933_11 i e
example : tests check_f9df89fcc933_11 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鞍山市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c86b639a
原文节选
第五条（节选）　下列重大事项，应当征求市人民代表大会常务委员会意见后，按照审批权限报请批准，并抄报市人民代表大会常务委员会：（一）下级行政区划的调整和行政区域名称变更；（二）市人民政府职能部门的设立、增加、减少或者合并情况；（三）同外国城市缔结友好城市；（四）城乡建设、土地利用、生态环境保护、矿山发展等相关规划、计划的编制和修改；（五）人民群众普遍关注的、对经济社会发展和生态环境有重大影响的、需要由国务院或者省政府及其有关部门审批的重大建设项目；（六）市人民政府、市中级人民法院、市人民检察院认为需要向市人民代表大会常务委员会征求意见的其他重大事项；（七）法律、法规规定应当征求市人民代表大会常务委员会意见后，按照审批权限报请批准，并抄报市人民代表大会常务委员会的其他事项。
按项核对办理要求
-/
def check_b0c5f2f61d67_5 : Rule :=
  ⟨"下列重大事项，应当征求市人民代表大会常务委员会意见后，按照审批权限报请批准，并抄报市人民代表大会常务委员会：", .duty, ["下级行政区划的调整和行政区域名称变更", "市人民政府职能部门的设立、增加、减少或者合并情况", "同外国城市缔结友好城市", "城乡建设、土地利用、生态环境保护、矿山发展等相关规划、计划的编制和修改", "人民群众普遍关注的、对经济社会发展和生态环境有重大影响的、需要由国务院或者省政府及其有关部门审批的重大建设项目", "市人民政府、市中级人民法院、市人民检察院认为需要向市人民代表大会常务委员会征求意见的其他重大事项", "法律、法规规定应当征求市人民代表大会常务委员会意见后，按照审批权限报请批准，并抄报市人民代表大会常务委员会的其他事项"]⟩
theorem rule_b0c5f2f61d67_5 (i : Nat) (e : Evidence) :
    review check_b0c5f2f61d67_5 i e = positive check_b0c5f2f61d67_5.mode ↔
    e.scope check_b0c5f2f61d67_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b0c5f2f61d67_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b0c5f2f61d67_5 i e
example : tests check_b0c5f2f61d67_5 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第四十六条（节选）　行政机关可以采取下列方式指导、提示市场主体依法合规经营：（一）发布一般性的指导意见或者提出具体指导建议；（二）制定、发布相关合同示范文本；（三）对于市场主体容易疏漏的相关事项，通过发送提示信函等方式进行提醒；（四）对有违法行为的市场主体进行规劝、约谈。
按项核对可选方式
-/
def check_0935029951d5_46 : Rule :=
  ⟨"行政机关可以采取下列方式指导、提示市场主体依法合规经营：", .option, ["发布一般性的指导意见或者提出具体指导建议", "制定、发布相关合同示范文本", "对于市场主体容易疏漏的相关事项，通过发送提示信函等方式进行提醒", "对有违法行为的市场主体进行规劝、约谈"]⟩
theorem rule_0935029951d5_46 (i : Nat) (e : Evidence) :
    review check_0935029951d5_46 i e = positive check_0935029951d5_46.mode ↔
    e.scope check_0935029951d5_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0935029951d5_46 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0935029951d5_46 i e
example : tests check_0935029951d5_46 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文节选
第七条（节选）　发生劳动争议，当事人可以到用人单位所在地或者劳动争议发生地的下列调解组织申请调解：（一）企业劳动争议调解委员会；（二）依法设立的基层人民调解组织；（三）在乡镇、街道设立的具有劳动争议调解职能的组织。
按项核对可选方式
-/
def check_64ea01b7d744_7 : Rule :=
  ⟨"发生劳动争议，当事人可以到用人单位所在地或者劳动争议发生地的下列调解组织申请调解：", .option, ["企业劳动争议调解委员会", "依法设立的基层人民调解组织", "在乡镇、街道设立的具有劳动争议调解职能的组织"]⟩
theorem rule_64ea01b7d744_7 (i : Nat) (e : Evidence) :
    review check_64ea01b7d744_7 i e = positive check_64ea01b7d744_7.mode ↔
    e.scope check_64ea01b7d744_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_64ea01b7d744_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_64ea01b7d744_7 i e
example : tests check_64ea01b7d744_7 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文节选
第八条（节选）　我市古树按照下列规定实行分级保护：（一）树龄在五百年以上（含本数）的古树，实施一级保护；（二）树龄在三百年以上（含本数）不满五百年的古树，实施二级保护；（三）树龄在一百年以上（含本数）不满三百年的古树，实施三级保护；（四）市、县（市）城市建成区范围内树龄在三十年以上（含本数）不满一百年，生长态势良好，具有一定科研价值或者观赏价值的树木，或者本地珍稀珍贵树种（本地珍稀珍贵树种目录由市绿化委员会另行制定），参照实施三级保护。
按项核对办理规定
-/
def check_9f8125b16bc6_8 : Rule :=
  ⟨"我市古树按照下列规定实行分级保护：", .standard, ["树龄在五百年以上（含本数）的古树，实施一级保护", "树龄在三百年以上（含本数）不满五百年的古树，实施二级保护", "树龄在一百年以上（含本数）不满三百年的古树，实施三级保护", "市、县（市）城市建成区范围内树龄在三十年以上（含本数）不满一百年，生长态势良好，具有一定科研价值或者观赏价值的树木，或者本地珍稀珍贵树种（本地珍稀珍贵树种目录由市绿化委员会另行制定），参照实施三级保护"]⟩
theorem rule_9f8125b16bc6_8 (i : Nat) (e : Evidence) :
    review check_9f8125b16bc6_8 i e = positive check_9f8125b16bc6_8.mode ↔
    e.scope check_9f8125b16bc6_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9f8125b16bc6_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9f8125b16bc6_8 i e
example : tests check_9f8125b16bc6_8 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第十一条（节选）　城乡规划主管部门或者镇（乡）人民政府应当组织编制下列区域内的城市设计和修建性详细规划，并经依法批准后，作为控制性详细规划相关内容的补充：（一）市、县（市）主要公共服务中心、文化中心和中央商务区等；（二）城市广场和公园周边、主要干道和河道两侧；（三）各级风景名胜区核心区边缘、特色历史街区、工业遗存集中区等；（四）新城、新市镇核心区；（五）其他重要区域。
按项核对办理要求
-/
def check_57c46b0142f8_11 : Rule :=
  ⟨"城乡规划主管部门或者镇（乡）人民政府应当组织编制下列区域内的城市设计和修建性详细规划，并经依法批准后，作为控制性详细规划相关内容的补充：", .duty, ["市、县（市）主要公共服务中心、文化中心和中央商务区等", "城市广场和公园周边、主要干道和河道两侧", "各级风景名胜区核心区边缘、特色历史街区、工业遗存集中区等", "新城、新市镇核心区", "其他重要区域"]⟩
theorem rule_57c46b0142f8_11 (i : Nat) (e : Evidence) :
    review check_57c46b0142f8_11 i e = positive check_57c46b0142f8_11.mode ↔
    e.scope check_57c46b0142f8_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_57c46b0142f8_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_57c46b0142f8_11 i e
example : tests check_57c46b0142f8_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第二十八条（节选）　城市市区的清扫与保洁，实行分级管理，条块结合，并按下列规定进行：（一）城市道路、广场等由所在区环卫专业队伍负责，居民区由街道办事处组织民办清扫队负责清扫保洁；（二）各企业建设的未成立街道办事处的家属住宅聚集区，由建设单位负责清扫保洁；（三）市区内按街道办事处划定的环境卫生责任区，由责任单位负责清扫保洁；（四）公共绿地和林带，由责任单位按划定的环境卫生责任区负责清扫保洁。
按项核对办理规定
-/
def check_04c0d6be4552_28 : Rule :=
  ⟨"城市市区的清扫与保洁，实行分级管理，条块结合，并按下列规定进行：", .standard, ["城市道路、广场等由所在区环卫专业队伍负责，居民区由街道办事处组织民办清扫队负责清扫保洁", "各企业建设的未成立街道办事处的家属住宅聚集区，由建设单位负责清扫保洁", "市区内按街道办事处划定的环境卫生责任区，由责任单位负责清扫保洁", "公共绿地和林带，由责任单位按划定的环境卫生责任区负责清扫保洁"]⟩
theorem rule_04c0d6be4552_28 (i : Nat) (e : Evidence) :
    review check_04c0d6be4552_28 i e = positive check_04c0d6be4552_28.mode ↔
    e.scope check_04c0d6be4552_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_04c0d6be4552_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_04c0d6be4552_28 i e
example : tests check_04c0d6be4552_28 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第二十一条（节选）　志愿服务组织与志愿者之间、志愿服务组织与接受志愿服务的组织或者个人之间，有下列情形之一的，应当签订书面协议:(一)对人身安全、身心健康有较高风险的;(二)连续一个月以上专职服务的;(三)为大型社会活动提供志愿服务的;(四)组织志愿者在本市行政区域以外开展志愿服务活动的;(五)志愿者、志愿服务组织、志愿服务对象任何一方要求签订书面协议的。
按项核对择一事由
-/
def check_984b0df7da74_21 : Rule :=
  ⟨"志愿服务组织与志愿者之间、志愿服务组织与接受志愿服务的组织或者个人之间，有下列情形之一的，应当签订书面协议:", .trigger, ["对人身安全、身心健康有较高风险的", "连续一个月以上专职服务的", "为大型社会活动提供志愿服务的", "组织志愿者在本市行政区域以外开展志愿服务活动的", "志愿者、志愿服务组织、志愿服务对象任何一方要求签订书面协议的"]⟩
theorem rule_984b0df7da74_21 (i : Nat) (e : Evidence) :
    review check_984b0df7da74_21 i e = positive check_984b0df7da74_21.mode ↔
    e.scope check_984b0df7da74_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_984b0df7da74_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_984b0df7da74_21 i e
example : tests check_984b0df7da74_21 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第二十二条（节选）　志愿服务协议应当包括以下内容:(一)志愿服务内容、时间和地点;(二)参加志愿服务的条件;(三)志愿者的培训;(四)志愿服务物资保障;(五)风险保障措施;(六)协议的变更和解除;(七)争议解决方式;(八)需要明确的其他事项。
按项核对办理要求
-/
def check_984b0df7da74_22 : Rule :=
  ⟨"志愿服务协议应当包括以下内容:", .duty, ["志愿服务内容、时间和地点", "参加志愿服务的条件", "志愿者的培训", "志愿服务物资保障", "风险保障措施", "协议的变更和解除", "争议解决方式", "需要明确的其他事项"]⟩
theorem rule_984b0df7da74_22 (i : Nat) (e : Evidence) :
    review check_984b0df7da74_22 i e = positive check_984b0df7da74_22.mode ↔
    e.scope check_984b0df7da74_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_984b0df7da74_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_984b0df7da74_22 i e
example : tests check_984b0df7da74_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第三十二条（节选）　市、县（市）区人民政府及相关部门应当加大投入，加强文明行为促进工作相关设施的规划、建设、管理，逐步完善下列设施：（一）道路、桥梁、公共交通工具、公交站牌、交通标志标线等交通设施；（二）人行横道、过街天桥、地下通道、绿化照明、停车泊位等市政设施；（三）有分类标识的垃圾箱、垃圾存放清运等环卫设施和环卫工人临时休息场所；（四）行政区划、自然地理、居住小区、街道、楼宇、门牌等地名指位设施；（五）广告栏、宣传栏等公益广告宣传设施和文明标识标志；（六）其他与文明行为促进工作相关的设施。
按项核对办理要求
-/
def check_b1296230f444_32 : Rule :=
  ⟨"市、县（市）区人民政府及相关部门应当加大投入，加强文明行为促进工作相关设施的规划、建设、管理，逐步完善下列设施：", .duty, ["道路、桥梁、公共交通工具、公交站牌、交通标志标线等交通设施", "人行横道、过街天桥、地下通道、绿化照明、停车泊位等市政设施", "有分类标识的垃圾箱、垃圾存放清运等环卫设施和环卫工人临时休息场所", "行政区划、自然地理、居住小区、街道、楼宇、门牌等地名指位设施", "广告栏、宣传栏等公益广告宣传设施和文明标识标志", "其他与文明行为促进工作相关的设施"]⟩
theorem rule_b1296230f444_32 (i : Nat) (e : Evidence) :
    review check_b1296230f444_32 i e = positive check_b1296230f444_32.mode ↔
    e.scope check_b1296230f444_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b1296230f444_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b1296230f444_32 i e
example : tests check_b1296230f444_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第十三条（节选）　与气候条件密切相关的下列规划和建设项目应当进行气候可行性论证：（一）国土空间规划、重点领域或者区域发展建设规划；（二）国家、省、市重点建设工程及其他重大建设工程；（三）重大区域性经济开发项目；（四）大型太阳能、风能等气候资源开发利用项目；（五）其他依法应当进行气候可行性论证的规划、建设项目。
按项核对办理要求
-/
def check_7edc535ebdf6_13 : Rule :=
  ⟨"与气候条件密切相关的下列规划和建设项目应当进行气候可行性论证：", .duty, ["国土空间规划、重点领域或者区域发展建设规划", "国家、省、市重点建设工程及其他重大建设工程", "重大区域性经济开发项目", "大型太阳能、风能等气候资源开发利用项目", "其他依法应当进行气候可行性论证的规划、建设项目"]⟩
theorem rule_7edc535ebdf6_13 (i : Nat) (e : Evidence) :
    review check_7edc535ebdf6_13 i e = positive check_7edc535ebdf6_13.mode ↔
    e.scope check_7edc535ebdf6_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7edc535ebdf6_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7edc535ebdf6_13 i e
example : tests check_7edc535ebdf6_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第十七条（节选）　业主大会会议讨论决定下列事项：（一）制定和修改管理规约、业主大会议事规则、业主委员会选举办法、业主委员会工作规则；（二）选举、罢免或者更换业主委员会成员；（三）确定物业管理方式，选聘、续聘和解聘物业服务企业；（四）确定物业服务事项、标准以及物业服务费用的标准和收取办法；（五）使用和筹集专项维修资金；（六）改建、重建建筑物及其附属设施；（七）改变共有部分的用途或者利用共有部分从事经营活动；（八）共用部位、共用设施设备经营方式和所得收益的管理、分配、使用；（九）制定公共绿地管护办法；（十）业主大会、业主委员会工作经费的筹集、管理、使用，以及业主委员会成员津贴的来源、支付标准；（十一）改变或者撤销业主委员会作出的不适当决定；（十二）法律、法规或者管理规约规定的应由业主共同决定的其他重大事项。
按项核对审议与决定事项
-/
def check_88c5a80c8c16_17 : Rule :=
  ⟨"业主大会会议讨论决定下列事项：", .agenda, ["制定和修改管理规约、业主大会议事规则、业主委员会选举办法、业主委员会工作规则", "选举、罢免或者更换业主委员会成员", "确定物业管理方式，选聘、续聘和解聘物业服务企业", "确定物业服务事项、标准以及物业服务费用的标准和收取办法", "使用和筹集专项维修资金", "改建、重建建筑物及其附属设施", "改变共有部分的用途或者利用共有部分从事经营活动", "共用部位、共用设施设备经营方式和所得收益的管理、分配、使用", "制定公共绿地管护办法", "业主大会、业主委员会工作经费的筹集、管理、使用，以及业主委员会成员津贴的来源、支付标准", "改变或者撤销业主委员会作出的不适当决定", "法律、法规或者管理规约规定的应由业主共同决定的其他重大事项"]⟩
theorem rule_88c5a80c8c16_17 (i : Nat) (e : Evidence) :
    review check_88c5a80c8c16_17 i e = positive check_88c5a80c8c16_17.mode ↔
    e.scope check_88c5a80c8c16_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_88c5a80c8c16_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_88c5a80c8c16_17 i e
example : tests check_88c5a80c8c16_17 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文节选
第十六条（节选）　下列区域应当划入重点治理恢复区，优先进行矿山地质环境治理恢复：（一）重要自然保护区、景观区、居民集中生活区的周边和海岫铁路、丹锡高速等重要交通干线、河流湖泊直观可视范围的矿山（以下简称“三区两线”）；（二）严重威胁人民群众生命财产安全的矿山；（三）矿山地质环境治理恢复后将产生良好的社会效益、经济效益和环境效益的矿山。
按项核对办理要求
-/
def check_cab53316512f_16 : Rule :=
  ⟨"下列区域应当划入重点治理恢复区，优先进行矿山地质环境治理恢复：", .duty, ["重要自然保护区、景观区、居民集中生活区的周边和海岫铁路、丹锡高速等重要交通干线、河流湖泊直观可视范围的矿山（以下简称“三区两线”）", "严重威胁人民群众生命财产安全的矿山", "矿山地质环境治理恢复后将产生良好的社会效益、经济效益和环境效益的矿山"]⟩
theorem rule_cab53316512f_16 (i : Nat) (e : Evidence) :
    review check_cab53316512f_16 i e = positive check_cab53316512f_16.mode ↔
    e.scope check_cab53316512f_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cab53316512f_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cab53316512f_16 i e
example : tests check_cab53316512f_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文节选
第十六条（节选）　在风景区内进行下列活动，应当经管委会审核后，依照有关法律、法规的规定报有关主管部门批准:（一）设置、张贴商业广告；（二）举办大型游乐等活动；（三）改变水资源、水环境自然状态的活动；（四）其他影响生态和景观的活动。
按项核对办理要求
-/
def check_f9b6e26766b2_16 : Rule :=
  ⟨"在风景区内进行下列活动，应当经管委会审核后，依照有关法律、法规的规定报有关主管部门批准:", .duty, ["设置、张贴商业广告", "举办大型游乐等活动", "改变水资源、水环境自然状态的活动", "其他影响生态和景观的活动"]⟩
theorem rule_f9b6e26766b2_16 (i : Nat) (e : Evidence) :
    review check_f9b6e26766b2_16 i e = positive check_f9b6e26766b2_16.mode ↔
    e.scope check_f9b6e26766b2_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9b6e26766b2_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f9b6e26766b2_16 i e
example : tests check_f9b6e26766b2_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
