import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第三十八条（节选）　禁止从事下列活动：（一）散发商业传单，违法设置、张贴商业广告；（二）围追兜售、强买强卖、强行揽客；（三）擅自搭棚、设摊、设点、扩面经营、出店经营；（四）其他违法经营行为。
清单禁止适用
-/
def check_423e666bec29_38 : Rule := ⟨.prohibition, "禁止从事下列活动：", ["散发商业传单，违法设置、张贴商业广告", "围追兜售、强买强卖、强行揽客", "擅自搭棚、设摊、设点、扩面经营、出店经营", "其他违法经营行为"]⟩
theorem rule_423e666bec29_38 (e : Evidence) (k : Nat) (s : String)
    (h : check_423e666bec29_38.items[k]? = some s) (a : eligible e s) :
    review check_423e666bec29_38 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_423e666bec29_38 e k s h a
example : tests check_423e666bec29_38 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第二十八条（节选）　在人民调解活动中，当事人履行下列义务：（一）如实陈述纠纷事实，不得提供虚假证明材料；（二）尊重人民调解员，遵守调解规则；（三）不得加剧纠纷、激化矛盾；（四）自觉履行调解协议。
清单义务适用
-/
def check_48547aa4c076_28 : Rule := ⟨.duty, "在人民调解活动中，当事人履行下列义务：", ["如实陈述纠纷事实，不得提供虚假证明材料", "尊重人民调解员，遵守调解规则", "不得加剧纠纷、激化矛盾", "自觉履行调解协议"]⟩
theorem rule_48547aa4c076_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_48547aa4c076_28.items[k]? = some s) (a : eligible e s) :
    review check_48547aa4c076_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_48547aa4c076_28 e k s h a
example : tests check_48547aa4c076_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第十六条（节选）　建筑景观管理应当达到下列要求：（一）主干道两侧、城市窗口地带和景观区域的建筑符合控制性详细规划；（二）建筑色彩符合有关城市建筑色彩的管理规定和技术规范；（三）现有建筑物、构筑物外形完好、整洁；（四）新建、改建、扩建建筑物按照本市有关建筑规划的管理规定进行立面设计和建造；（五）历史文化风貌街区和优秀历史建筑按照有关规定进行规划保护控制，保持原有风貌特色，并设置专门标志。
清单义务适用
-/
def check_3af3303b7a9b_16 : Rule := ⟨.duty, "建筑景观管理应当达到下列要求：", ["主干道两侧、城市窗口地带和景观区域的建筑符合控制性详细规划", "建筑色彩符合有关城市建筑色彩的管理规定和技术规范", "现有建筑物、构筑物外形完好、整洁", "新建、改建、扩建建筑物按照本市有关建筑规划的管理规定进行立面设计和建造", "历史文化风貌街区和优秀历史建筑按照有关规定进行规划保护控制，保持原有风貌特色，并设置专门标志"]⟩
theorem rule_3af3303b7a9b_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_3af3303b7a9b_16.items[k]? = some s) (a : eligible e s) :
    review check_3af3303b7a9b_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3af3303b7a9b_16 e k s h a
example : tests check_3af3303b7a9b_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第十七条（节选）　临街建筑物、构筑物立面容貌管理应当达到下列要求：（一）顶部、平台、外走廊、外墙无杂物堆放、无违法搭建附属设施；（二）防盗网、遮阳篷、空调外机等附属设施按照规定设置，不影响城市容貌；（三）按照规定和有关标准清洗、粉刷或者修缮。
清单义务适用
-/
def check_3af3303b7a9b_17 : Rule := ⟨.duty, "临街建筑物、构筑物立面容貌管理应当达到下列要求：", ["顶部、平台、外走廊、外墙无杂物堆放、无违法搭建附属设施", "防盗网、遮阳篷、空调外机等附属设施按照规定设置，不影响城市容貌", "按照规定和有关标准清洗、粉刷或者修缮"]⟩
theorem rule_3af3303b7a9b_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_3af3303b7a9b_17.items[k]? = some s) (a : eligible e s) :
    review check_3af3303b7a9b_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3af3303b7a9b_17 e k s h a
example : tests check_3af3303b7a9b_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第十八条（节选）　临街商业网点管理应当达到下列要求：（一）临街商业网点设置符合商业网点空间布局规划；（二）门面和橱窗陈设美观，门店招牌、照明灯光及遮阳篷等附属设施设置符合有关规定和相关技术规范，安全、完好、整洁、有序。
清单义务适用
-/
def check_3af3303b7a9b_18 : Rule := ⟨.duty, "临街商业网点管理应当达到下列要求：", ["临街商业网点设置符合商业网点空间布局规划", "门面和橱窗陈设美观，门店招牌、照明灯光及遮阳篷等附属设施设置符合有关规定和相关技术规范，安全、完好、整洁、有序"]⟩
theorem rule_3af3303b7a9b_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_3af3303b7a9b_18.items[k]? = some s) (a : eligible e s) :
    review check_3af3303b7a9b_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3af3303b7a9b_18 e k s h a
example : tests check_3af3303b7a9b_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第十九条（节选）　城市道路、桥梁管理应当达到下列要求：（一）路面、桥面保持平坦，附属设施完好、整洁，发生塌陷、损毁等情况及时修复；（二）交通信号灯、交通标志、交通标线、交通技术监控设备、交通护栏、隔离墩等设施设置符合国家标准和道路交通安全的相关规定；（三）机动车、非机动车在划定的区域内有序停放，不占用、堵塞消防通道和人行通道。
清单义务适用
-/
def check_3af3303b7a9b_19 : Rule := ⟨.duty, "城市道路、桥梁管理应当达到下列要求：", ["路面、桥面保持平坦，附属设施完好、整洁，发生塌陷、损毁等情况及时修复", "交通信号灯、交通标志、交通标线、交通技术监控设备、交通护栏、隔离墩等设施设置符合国家标准和道路交通安全的相关规定", "机动车、非机动车在划定的区域内有序停放，不占用、堵塞消防通道和人行通道"]⟩
theorem rule_3af3303b7a9b_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_3af3303b7a9b_19.items[k]? = some s) (a : eligible e s) :
    review check_3af3303b7a9b_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3af3303b7a9b_19 e k s h a
example : tests check_3af3303b7a9b_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第二十一条（节选）　城市公共排水管理应当达到下列要求：（一）管网设置符合规划，井（沟）盖齐全完好；（二）泵站设备完好，排放正常；（三）管道定期疏浚维护，保持畅通，污水和雨后渍水及时排除；（四）污水处理达到国家标准。
清单义务适用
-/
def check_3af3303b7a9b_21 : Rule := ⟨.duty, "城市公共排水管理应当达到下列要求：", ["管网设置符合规划，井（沟）盖齐全完好", "泵站设备完好，排放正常", "管道定期疏浚维护，保持畅通，污水和雨后渍水及时排除", "污水处理达到国家标准"]⟩
theorem rule_3af3303b7a9b_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_3af3303b7a9b_21.items[k]? = some s) (a : eligible e s) :
    review check_3af3303b7a9b_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3af3303b7a9b_21 e k s h a
example : tests check_3af3303b7a9b_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第二十三条（节选）　路灯照明和景观灯光管理应当达到下列要求：（一）新建道路路灯照明与主体工程同时设计、同时竣工验收、同时投入使用，做到路通灯亮；（二）主次干道、街巷路灯照明设施及功能完好；（三）同一条道路的路灯灯杆、灯具和光源的安装统一、整齐、协调；（四）景观灯光设置符合规划要求，节能环保，防止光污染，开闭时间、开启率、完好率符合相关规定。
清单义务适用
-/
def check_3af3303b7a9b_23 : Rule := ⟨.duty, "路灯照明和景观灯光管理应当达到下列要求：", ["新建道路路灯照明与主体工程同时设计、同时竣工验收、同时投入使用，做到路通灯亮", "主次干道、街巷路灯照明设施及功能完好", "同一条道路的路灯灯杆、灯具和光源的安装统一、整齐、协调", "景观灯光设置符合规划要求，节能环保，防止光污染，开闭时间、开启率、完好率符合相关规定"]⟩
theorem rule_3af3303b7a9b_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_3af3303b7a9b_23.items[k]? = some s) (a : eligible e s) :
    review check_3af3303b7a9b_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3af3303b7a9b_23 e k s h a
example : tests check_3af3303b7a9b_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第二十五条（节选）　公共信息标志管理应当达到下列要求：（一）设计、制作符合国家、行业和地方标准，准确、简洁、醒目，中文表述符合国家通用语言文字规范，城市窗口地带、旅游景点、宾馆饭店等涉外场所有规范的外文提示；（二）出现污浊、损坏、脱落等情况，及时清洗、修复或者更新，修复更新前设立临时标志。
清单义务适用
-/
def check_3af3303b7a9b_25 : Rule := ⟨.duty, "公共信息标志管理应当达到下列要求：", ["设计、制作符合国家、行业和地方标准，准确、简洁、醒目，中文表述符合国家通用语言文字规范，城市窗口地带、旅游景点、宾馆饭店等涉外场所有规范的外文提示", "出现污浊、损坏、脱落等情况，及时清洗、修复或者更新，修复更新前设立临时标志"]⟩
theorem rule_3af3303b7a9b_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_3af3303b7a9b_25.items[k]? = some s) (a : eligible e s) :
    review check_3af3303b7a9b_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3af3303b7a9b_25 e k s h a
example : tests check_3af3303b7a9b_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第二十六条（节选）　道路交通秩序管理应当达到下列要求：（一）车辆、行人遵守道路交通通行规定；（二）道路障碍物及时清除，交通事故及时处理，交通拥堵有效疏导；（三）重点路段车辆出行诱导和行驶指引服务设施、措施完善。
清单义务适用
-/
def check_3af3303b7a9b_26 : Rule := ⟨.duty, "道路交通秩序管理应当达到下列要求：", ["车辆、行人遵守道路交通通行规定", "道路障碍物及时清除，交通事故及时处理，交通拥堵有效疏导", "重点路段车辆出行诱导和行驶指引服务设施、措施完善"]⟩
theorem rule_3af3303b7a9b_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_3af3303b7a9b_26.items[k]? = some s) (a : eligible e s) :
    review check_3af3303b7a9b_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3af3303b7a9b_26 e k s h a
example : tests check_3af3303b7a9b_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第二十七条（节选）　公共停车管理应当达到下列要求：（一）公共停车场建设符合规划；（二）在城市道路范围内施划的停车泊位不影响行人、车辆通行；（三）停车指引标志清晰、醒目，收费标准合理、公开；（四）车辆在泊位线内顺向有序停放。
清单义务适用
-/
def check_3af3303b7a9b_27 : Rule := ⟨.duty, "公共停车管理应当达到下列要求：", ["公共停车场建设符合规划", "在城市道路范围内施划的停车泊位不影响行人、车辆通行", "停车指引标志清晰、醒目，收费标准合理、公开", "车辆在泊位线内顺向有序停放"]⟩
theorem rule_3af3303b7a9b_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_3af3303b7a9b_27.items[k]? = some s) (a : eligible e s) :
    review check_3af3303b7a9b_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3af3303b7a9b_27 e k s h a
example : tests check_3af3303b7a9b_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第二十八条（节选）　公共客运交通管理应当达到下列要求：（一）运营线路设计符合公共客运交通发展规划，方便出行；（二）站点设施齐全，标志规范，站区整洁；（三）车辆性能良好，设施齐全，车身内外保持清洁卫生，线路标识统一规范，尾气排放达标；（四）驾驶员、乘务员操作规范、安全，服务文明。
清单义务适用
-/
def check_3af3303b7a9b_28 : Rule := ⟨.duty, "公共客运交通管理应当达到下列要求：", ["运营线路设计符合公共客运交通发展规划，方便出行", "站点设施齐全，标志规范，站区整洁", "车辆性能良好，设施齐全，车身内外保持清洁卫生，线路标识统一规范，尾气排放达标", "驾驶员、乘务员操作规范、安全，服务文明"]⟩
theorem rule_3af3303b7a9b_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_3af3303b7a9b_28.items[k]? = some s) (a : eligible e s) :
    review check_3af3303b7a9b_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3af3303b7a9b_28 e k s h a
example : tests check_3af3303b7a9b_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第二十九条（节选）　城市公共自行车管理应当达到下列要求：（一）站点设置符合规划和技术规范，与公共交通站点、住宅区和商业网点对接，方便市民出行；（二）营运信息公开，管理规范，营运时间和车辆配置科学、合理；（三）车辆外观整洁，使用状况良好，损坏车辆及时维修。
清单义务适用
-/
def check_3af3303b7a9b_29 : Rule := ⟨.duty, "城市公共自行车管理应当达到下列要求：", ["站点设置符合规划和技术规范，与公共交通站点、住宅区和商业网点对接，方便市民出行", "营运信息公开，管理规范，营运时间和车辆配置科学、合理", "车辆外观整洁，使用状况良好，损坏车辆及时维修"]⟩
theorem rule_3af3303b7a9b_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_3af3303b7a9b_29.items[k]? = some s) (a : eligible e s) :
    review check_3af3303b7a9b_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3af3303b7a9b_29 e k s h a
example : tests check_3af3303b7a9b_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第三十三条（节选）　环境噪声污染防治管理应当达到下列要求：（一）产生环境噪声的生产、施工、营业场所和公园、广场等公共场所的边界噪声排放符合国家和地方标准；（二）噪声污染防治措施、设施符合规定和技术要求。
清单义务适用
-/
def check_3af3303b7a9b_33 : Rule := ⟨.duty, "环境噪声污染防治管理应当达到下列要求：", ["产生环境噪声的生产、施工、营业场所和公园、广场等公共场所的边界噪声排放符合国家和地方标准", "噪声污染防治措施、设施符合规定和技术要求"]⟩
theorem rule_3af3303b7a9b_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_3af3303b7a9b_33.items[k]? = some s) (a : eligible e s) :
    review check_3af3303b7a9b_33 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3af3303b7a9b_33 e k s h a
example : tests check_3af3303b7a9b_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第三十四条（节选）　市容环境卫生责任区管理应当达到下列要求：（一）责任区域、责任单位、责任人明确；（二）责任区内环境卫生保持整洁，环境卫生设施保持完好，无乱搭乱盖、乱牵乱挂、乱摆乱卖、乱涂乱画等行为，无暴露垃圾、粪便、污水，无污迹，无渣土；（三）责任区内栽植的树木花草和绿化设施的管理符合规定；（四）责任区内的车辆停放有序。
清单义务适用
-/
def check_3af3303b7a9b_34 : Rule := ⟨.duty, "市容环境卫生责任区管理应当达到下列要求：", ["责任区域、责任单位、责任人明确", "责任区内环境卫生保持整洁，环境卫生设施保持完好，无乱搭乱盖、乱牵乱挂、乱摆乱卖、乱涂乱画等行为，无暴露垃圾、粪便、污水，无污迹，无渣土", "责任区内栽植的树木花草和绿化设施的管理符合规定", "责任区内的车辆停放有序"]⟩
theorem rule_3af3303b7a9b_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_3af3303b7a9b_34.items[k]? = some s) (a : eligible e s) :
    review check_3af3303b7a9b_34 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3af3303b7a9b_34 e k s h a
example : tests check_3af3303b7a9b_34 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第三十五条（节选）　社区环境管理应当达到下列要求：（一）设施齐全，布局合理，功能完善，运行正常；（二）路面平整、排水通畅，定期清洗生活供水设施；（三）环境整洁、有序，无乱搭乱盖、乱牵乱挂、乱摆乱卖。
清单义务适用
-/
def check_3af3303b7a9b_35 : Rule := ⟨.duty, "社区环境管理应当达到下列要求：", ["设施齐全，布局合理，功能完善，运行正常", "路面平整、排水通畅，定期清洗生活供水设施", "环境整洁、有序，无乱搭乱盖、乱牵乱挂、乱摆乱卖"]⟩
theorem rule_3af3303b7a9b_35 (e : Evidence) (k : Nat) (s : String)
    (h : check_3af3303b7a9b_35.items[k]? = some s) (a : eligible e s) :
    review check_3af3303b7a9b_35 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3af3303b7a9b_35 e k s h a
example : tests check_3af3303b7a9b_35 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第三十六条（节选）　城市大型商业街区、机场、港口、码头、火车站、长途客运站、旅游景点等城市窗口地带管理应当达到下列要求：（一）路面整洁，无乱丢垃圾、占道经营；（二）公共交通便捷，公共设施齐全、完好、整洁、卫生，公共信息标志设置规范、醒目；（三）合理设置公共厕所并保持干净整洁，方便使用；（四）经营秩序良好，服务规范，无违法营运、强买强卖、欺客宰客、拒载乘客等现象。
清单义务适用
-/
def check_3af3303b7a9b_36 : Rule := ⟨.duty, "城市大型商业街区、机场、港口、码头、火车站、长途客运站、旅游景点等城市窗口地带管理应当达到下列要求：", ["路面整洁，无乱丢垃圾、占道经营", "公共交通便捷，公共设施齐全、完好、整洁、卫生，公共信息标志设置规范、醒目", "合理设置公共厕所并保持干净整洁，方便使用", "经营秩序良好，服务规范，无违法营运、强买强卖、欺客宰客、拒载乘客等现象"]⟩
theorem rule_3af3303b7a9b_36 (e : Evidence) (k : Nat) (s : String)
    (h : check_3af3303b7a9b_36.items[k]? = some s) (a : eligible e s) :
    review check_3af3303b7a9b_36 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3af3303b7a9b_36 e k s h a
example : tests check_3af3303b7a9b_36 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第三十七条（节选）　集贸市场管理应当达到下列要求：（一）集贸市场的设置符合市场布局总体规划；（二）商品交易划行归市，摆放整齐，保持场内环境卫生整洁、设施完好、通道畅通；（三）场内经营者按照核定的经营范围、经营方式，在指定区域亮照经营，明码标价，不短斤少两、强买强卖，不在场外交易；（四）场内无制售假冒伪劣商品和其他扰乱市场经营秩序的行为。
清单义务适用
-/
def check_3af3303b7a9b_37 : Rule := ⟨.duty, "集贸市场管理应当达到下列要求：", ["集贸市场的设置符合市场布局总体规划", "商品交易划行归市，摆放整齐，保持场内环境卫生整洁、设施完好、通道畅通", "场内经营者按照核定的经营范围、经营方式，在指定区域亮照经营，明码标价，不短斤少两、强买强卖，不在场外交易", "场内无制售假冒伪劣商品和其他扰乱市场经营秩序的行为"]⟩
theorem rule_3af3303b7a9b_37 (e : Evidence) (k : Nat) (s : String)
    (h : check_3af3303b7a9b_37.items[k]? = some s) (a : eligible e s) :
    review check_3af3303b7a9b_37 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3af3303b7a9b_37 e k s h a
example : tests check_3af3303b7a9b_37 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第三十九条（节选）　夜市管理应当达到下列要求：（一）按照规定的时间、地点经营，不影响附近居民休息；（二）摊位划分有序，不影响道路通行、消防安全；（三）市容环卫设施齐全、完好；（四）按照规定处理废弃物，不污染路面，不堵塞排水管道。
清单义务适用
-/
def check_3af3303b7a9b_39 : Rule := ⟨.duty, "夜市管理应当达到下列要求：", ["按照规定的时间、地点经营，不影响附近居民休息", "摊位划分有序，不影响道路通行、消防安全", "市容环卫设施齐全、完好", "按照规定处理废弃物，不污染路面，不堵塞排水管道"]⟩
theorem rule_3af3303b7a9b_39 (e : Evidence) (k : Nat) (s : String)
    (h : check_3af3303b7a9b_39.items[k]? = some s) (a : eligible e s) :
    review check_3af3303b7a9b_39 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3af3303b7a9b_39 e k s h a
example : tests check_3af3303b7a9b_39 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第四十条（节选）　燃气安全管理应当达到下列要求：（一）燃气经营场所设置符合规划和技术规定；（二）燃气设施按照规定设置安全警示标志，在保护范围内，无压占燃气管线的建筑物、构筑物，无擅自取土、挖掘、钻探等危及燃气设施安全的行为；（三）燃气运输、储存和使用符合安全管理规定。
清单义务适用
-/
def check_3af3303b7a9b_40 : Rule := ⟨.duty, "燃气安全管理应当达到下列要求：", ["燃气经营场所设置符合规划和技术规定", "燃气设施按照规定设置安全警示标志，在保护范围内，无压占燃气管线的建筑物、构筑物，无擅自取土、挖掘、钻探等危及燃气设施安全的行为", "燃气运输、储存和使用符合安全管理规定"]⟩
theorem rule_3af3303b7a9b_40 (e : Evidence) (k : Nat) (s : String)
    (h : check_3af3303b7a9b_40.items[k]? = some s) (a : eligible e s) :
    review check_3af3303b7a9b_40 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3af3303b7a9b_40 e k s h a
example : tests check_3af3303b7a9b_40 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第十二条（节选）　市、区发展改革主管部门在循环经济工作中应当建立下列制度：（一）建立部门联席会议制度，解决循环经济发展中的问题；（二）建立循环经济信息公开制度，设立公共信息平台，及时向社会公布有关循环经济发展的情况；（三）建立推进循环经济发展重大项目实施的制度；（四）建立举报、投诉、咨询服务制度，及时处理举报和投诉，提供咨询服务。
清单义务适用
-/
def check_f13be06f7fe1_12 : Rule := ⟨.duty, "市、区发展改革主管部门在循环经济工作中应当建立下列制度：", ["建立部门联席会议制度，解决循环经济发展中的问题", "建立循环经济信息公开制度，设立公共信息平台，及时向社会公布有关循环经济发展的情况", "建立推进循环经济发展重大项目实施的制度", "建立举报、投诉、咨询服务制度，及时处理举报和投诉，提供咨询服务"]⟩
theorem rule_f13be06f7fe1_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_f13be06f7fe1_12.items[k]? = some s) (a : eligible e s) :
    review check_f13be06f7fe1_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f13be06f7fe1_12 e k s h a
example : tests check_f13be06f7fe1_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第十一条（节选）　志愿者享有以下权利：（一）自愿加入或者退出志愿服务组织；（二）自愿参加志愿服务活动；（三）参加志愿服务培训与交流活动；（四）获得与所从事的志愿服务活动相关的信息、必要物质条件和安全保障；（五）要求志愿服务组织出具志愿服务证明；（六）获得政府和其他组织给予的表彰、奖励；（七）自身遇到困难时优先获得志愿服务；（八）对志愿服务组织及其活动进行监督，提出意见和建议；（九）法律、法规以及志愿服务组织章程规定的其他权利。
清单权利适用
-/
def check_365b5dc7a592_11 : Rule := ⟨.right, "志愿者享有以下权利：", ["自愿加入或者退出志愿服务组织", "自愿参加志愿服务活动", "参加志愿服务培训与交流活动", "获得与所从事的志愿服务活动相关的信息、必要物质条件和安全保障", "要求志愿服务组织出具志愿服务证明", "获得政府和其他组织给予的表彰、奖励", "自身遇到困难时优先获得志愿服务", "对志愿服务组织及其活动进行监督，提出意见和建议", "法律、法规以及志愿服务组织章程规定的其他权利"]⟩
theorem rule_365b5dc7a592_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_365b5dc7a592_11.items[k]? = some s) (a : eligible e s) :
    review check_365b5dc7a592_11 e (k+1) = resolve .right (e.acted s) :=
  applicable check_365b5dc7a592_11 e k s h a
example : tests check_365b5dc7a592_11 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第十四条（节选）　房屋安全责任人应当对房屋使用安全承担下列责任：（一）按照设计用途、建筑物使用性质及房屋权属证明记载的房屋用途合理使用房屋；（二）检查、维修房屋，及时治理房屋安全隐患；（三）房屋的装饰装修不得影响房屋共有部分的使用，不得危及房屋的使用安全和毗邻房屋的使用安全；（四）防治白蚁；（五）委托房屋安全鉴定；（六）采取其他必要措施保障房屋安全。
清单义务适用
-/
def check_de65460be91e_14 : Rule := ⟨.duty, "房屋安全责任人应当对房屋使用安全承担下列责任：", ["按照设计用途、建筑物使用性质及房屋权属证明记载的房屋用途合理使用房屋", "检查、维修房屋，及时治理房屋安全隐患", "房屋的装饰装修不得影响房屋共有部分的使用，不得危及房屋的使用安全和毗邻房屋的使用安全", "防治白蚁", "委托房屋安全鉴定", "采取其他必要措施保障房屋安全"]⟩
theorem rule_de65460be91e_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_de65460be91e_14.items[k]? = some s) (a : eligible e s) :
    review check_de65460be91e_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_de65460be91e_14 e k s h a
example : tests check_de65460be91e_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第十七条（节选）　既有建筑幕墙安全责任人应当承担下列安全责任：（一）按照国家有关标准和《建筑幕墙使用维护说明书》进行常规维护和检修；（二）按照规定进行安全性鉴定与大修；（三）制订突发事件处置预案；（四）建立相关维护、检修及安全性鉴定档案。
清单义务适用
-/
def check_de65460be91e_17 : Rule := ⟨.duty, "既有建筑幕墙安全责任人应当承担下列安全责任：", ["按照国家有关标准和《建筑幕墙使用维护说明书》进行常规维护和检修", "按照规定进行安全性鉴定与大修", "制订突发事件处置预案", "建立相关维护、检修及安全性鉴定档案"]⟩
theorem rule_de65460be91e_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_de65460be91e_17.items[k]? = some s) (a : eligible e s) :
    review check_de65460be91e_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_de65460be91e_17 e k s h a
example : tests check_de65460be91e_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第二十一条（节选）　气象灾害防御重点单位应当履行下列气象灾害防御职责：（一）制订本单位气象灾害应急预案，定期组织应急演练；（二）确定气象灾害应急管理人员，组织实施本单位气象灾害应急管理工作；（三）建立气象灾害防御档案，确定防御重点部位，设置安全标志，实行严格管理；（四）定期巡查，对气象灾害隐患进行排查，并建立巡查记录；（五）对本单位人员进行气象灾害防御知识培训；（六）法律、法规规定的其他职责。
清单义务适用
-/
def check_319b0441d5e1_21 : Rule := ⟨.duty, "气象灾害防御重点单位应当履行下列气象灾害防御职责：", ["制订本单位气象灾害应急预案，定期组织应急演练", "确定气象灾害应急管理人员，组织实施本单位气象灾害应急管理工作", "建立气象灾害防御档案，确定防御重点部位，设置安全标志，实行严格管理", "定期巡查，对气象灾害隐患进行排查，并建立巡查记录", "对本单位人员进行气象灾害防御知识培训", "法律、法规规定的其他职责"]⟩
theorem rule_319b0441d5e1_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_319b0441d5e1_21.items[k]? = some s) (a : eligible e s) :
    review check_319b0441d5e1_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_319b0441d5e1_21 e k s h a
example : tests check_319b0441d5e1_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第三十条（节选）　轨道交通运营单位应当为乘客提供良好的乘车环境，履行下列义务：（一）建立公共卫生管理制度，落实卫生管理和污染防治措施，保持车站和车厢整洁、卫生，保证空气质量和卫生状况符合国家卫生标准；（二）合理设置自动售票设施和人工售票窗口，设置明确的标志引导乘客购票、乘车；（三）保持售票、检票、电梯、车辆、通风、照明等设施完好；（四）保持出入口、通道畅通，无障碍设施完好，引导标志齐全、准确、易识别；（五）合理配置车站卫生间和母婴设施；（六）为老、弱、病、残、孕和携带婴幼儿的乘客提供便利服务，并在列车内设置专座；（七）车站、车辆广告设置合法、规范、文明；（八）维护车站和列车内秩序，安排工作人员巡查，及时制止违法、违规行为；（九）宣传安全乘车知识，及时播报运营线路、站点；（十）法律、法规规定的其他义务。
清单义务适用
-/
def check_172e9ad8f38b_30 : Rule := ⟨.duty, "轨道交通运营单位应当为乘客提供良好的乘车环境，履行下列义务：", ["建立公共卫生管理制度，落实卫生管理和污染防治措施，保持车站和车厢整洁、卫生，保证空气质量和卫生状况符合国家卫生标准", "合理设置自动售票设施和人工售票窗口，设置明确的标志引导乘客购票、乘车", "保持售票、检票、电梯、车辆、通风、照明等设施完好", "保持出入口、通道畅通，无障碍设施完好，引导标志齐全、准确、易识别", "合理配置车站卫生间和母婴设施", "为老、弱、病、残、孕和携带婴幼儿的乘客提供便利服务，并在列车内设置专座", "车站、车辆广告设置合法、规范、文明", "维护车站和列车内秩序，安排工作人员巡查，及时制止违法、违规行为", "宣传安全乘车知识，及时播报运营线路、站点", "法律、法规规定的其他义务"]⟩
theorem rule_172e9ad8f38b_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_172e9ad8f38b_30.items[k]? = some s) (a : eligible e s) :
    review check_172e9ad8f38b_30 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_172e9ad8f38b_30 e k s h a
example : tests check_172e9ad8f38b_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第九条（节选）　开发区管委会行使下列职权：（一）依据法律、法规和有关规定，制定开发区行政管理规定；（二）编制开发区经济、社会发展规划和计划，报市人民政府批准后组织实施；（三）根据武汉市城市总体规划和有关审批权限的规定，负责开发区内土地的规划、征用、开发、管理和土地使用权的有偿出让、转让工作；（四）按规定权限审批或审核在开发区内的投资项目；（五）管理开发区的基础设施、公共设施；（六）依法管理开发区的财政、税务、国有资产、劳动、人事和工商行政事务；（七）按规定权限管理开发区的进出口业务，处理或协助处理开发区的涉外事务；（八）兴办和管理开发区的教育、科技、文化、卫生、体育和其他社会公益事业；（九）保障开发区内的企业依法自主经营；（十）指导、协调市人民政府有关部门设在开发区的分支机构的工作；（十一）市人民政府授予的其他职权。
清单职权适用
-/
def check_159c8e3f5e67_9 : Rule := ⟨.power, "开发区管委会行使下列职权：", ["依据法律、法规和有关规定，制定开发区行政管理规定", "编制开发区经济、社会发展规划和计划，报市人民政府批准后组织实施", "根据武汉市城市总体规划和有关审批权限的规定，负责开发区内土地的规划、征用、开发、管理和土地使用权的有偿出让、转让工作", "按规定权限审批或审核在开发区内的投资项目", "管理开发区的基础设施、公共设施", "依法管理开发区的财政、税务、国有资产、劳动、人事和工商行政事务", "按规定权限管理开发区的进出口业务，处理或协助处理开发区的涉外事务", "兴办和管理开发区的教育、科技、文化、卫生、体育和其他社会公益事业", "保障开发区内的企业依法自主经营", "指导、协调市人民政府有关部门设在开发区的分支机构的工作", "市人民政府授予的其他职权"]⟩
theorem rule_159c8e3f5e67_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_159c8e3f5e67_9.items[k]? = some s) (a : eligible e s) :
    review check_159c8e3f5e67_9 e (k+1) = resolve .power (e.acted s) :=
  applicable check_159c8e3f5e67_9 e k s h a
example : tests check_159c8e3f5e67_9 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第十五条（节选）　在开发区投资和经营，可以采取下列方式：（一）中外合资经营；（二）中外合作经营；（三）外商独资经营；（四）国内投资者独立经营或联合经营；（五）股份制经营；（六）购买开发区内企业的股票和债券；（七）租赁经营；（八）补偿贸易；（九）法律、法规允许的其他方式。
清单许可适用
-/
def check_159c8e3f5e67_15 : Rule := ⟨.option, "在开发区投资和经营，可以采取下列方式：", ["中外合资经营", "中外合作经营", "外商独资经营", "国内投资者独立经营或联合经营", "股份制经营", "购买开发区内企业的股票和债券", "租赁经营", "补偿贸易", "法律、法规允许的其他方式"]⟩
theorem rule_159c8e3f5e67_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_159c8e3f5e67_15.items[k]? = some s) (a : eligible e s) :
    review check_159c8e3f5e67_15 e (k+1) = resolve .option (e.acted s) :=
  applicable check_159c8e3f5e67_15 e k s h a
example : tests check_159c8e3f5e67_15 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
