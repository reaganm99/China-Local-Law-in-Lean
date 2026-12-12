import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第十五条（节选）　涉及多个行政管理部门的，应当征求相关部门的意见。
分句条件义务
-/
def check_f063caa8ad81_15 : Branch := ⟨.d, "涉及多个行政管理部门的", "", "征求相关部门的意见", ""⟩
theorem rule_f063caa8ad81_15 (e) :
    evaluate check_f063caa8ad81_15 e = .opposed ↔ Violated check_f063caa8ad81_15 e :=
  conflict_iff _ _
example : tests check_f063caa8ad81_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第二十八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告，并向提案人说明。
条件下的两项义务
-/
def check_f063caa8ad81_28 : Branch := ⟨.dd, "不列入常务委员会会议议程的", "", "向常务委员会会议报告", "向提案人说明"⟩
theorem rule_f063caa8ad81_28 (e) :
    evaluate check_f063caa8ad81_28 e = .opposed ↔ Violated check_f063caa8ad81_28 e :=
  conflict_iff _ _
example : tests check_f063caa8ad81_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第十一条（节选）　建设项目批准、核准文件要求配套建设公共交通设施的，建设单位应当按照要求建设相关设施并同步投入使用。
分句条件义务
-/
def check_80299e21f8eb_11 : Branch := ⟨.d, "建设项目批准、核准文件要求配套建设公共交通设施的", "建设单位", "按照要求建设相关设施并同步投入使用", ""⟩
theorem rule_80299e21f8eb_11 (e) :
    evaluate check_80299e21f8eb_11 e = .opposed ↔ Violated check_80299e21f8eb_11 e :=
  conflict_iff _ _
example : tests check_80299e21f8eb_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第十八条（节选）　运营企业不得转让、出租或者变相转让、出租公共交通线路运营权，不得擅自终止公共交通线路运营。
两项禁止
-/
def check_80299e21f8eb_18 : Branch := ⟨.bb, "", "运营企业", "转让、出租或者变相转让、出租公共交通线路运营权", "擅自终止公共交通线路运营"⟩
theorem rule_80299e21f8eb_18 (e) :
    evaluate check_80299e21f8eb_18 e = .opposed ↔ Violated check_80299e21f8eb_18 e :=
  conflict_iff _ _
example : tests check_80299e21f8eb_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文节选
第二十三条（节选）　临时禁入区域和时间划定后，应当向社会公布，并设置犬只禁入标志。
条件下的两项义务
-/
def check_10b47653f684_23 : Branch := ⟨.dd, "临时禁入区域和时间划定后", "", "向社会公布", "设置犬只禁入标志"⟩
theorem rule_10b47653f684_23 (e) :
    evaluate check_10b47653f684_23 e = .opposed ↔ Violated check_10b47653f684_23 e :=
  conflict_iff _ _
example : tests check_10b47653f684_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
原文节选
第二十三条（节选）　县（市、区）商务行政主管部门应当加强对农副产品市场等与居民日常生活密切相关的公益性商业网点用途的监管，不得随意改变使用性质。
义务与禁止
-/
def check_0b16ab7dc0c1_23 : Branch := ⟨.db, "", "县（市、区）商务行政主管部门", "加强对农副产品市场等与居民日常生活密切相关的公益性商业网点用途的监管", "随意改变使用性质"⟩
theorem rule_0b16ab7dc0c1_23 (e) :
    evaluate check_0b16ab7dc0c1_23 e = .opposed ↔ Violated check_0b16ab7dc0c1_23 e :=
  conflict_iff _ _
example : tests check_0b16ab7dc0c1_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第十三条（节选）　未建设连接管网等设施的，不得投入使用。
分句条件禁止
-/
def check_81ad4ce469b3_13 : Branch := ⟨.b, "未建设连接管网等设施的", "", "投入使用", ""⟩
theorem rule_81ad4ce469b3_13 (e) :
    evaluate check_81ad4ce469b3_13 e = .opposed ↔ Violated check_81ad4ce469b3_13 e :=
  conflict_iff _ _
example : tests check_81ad4ce469b3_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第十八条（节选）　因工程建设需要临时封堵排水管网或者改变排水流向的，建设单位应当在施工前与城镇排水设施运营维护单位商定实施方案，并接受运营维护单位监督。
条件下的两项义务
-/
def check_81ad4ce469b3_18 : Branch := ⟨.dd, "因工程建设需要临时封堵排水管网或者改变排水流向的", "建设单位", "在施工前与城镇排水设施运营维护单位商定实施方案", "接受运营维护单位监督"⟩
theorem rule_81ad4ce469b3_18 (e) :
    evaluate check_81ad4ce469b3_18 e = .opposed ↔ Violated check_81ad4ce469b3_18 e :=
  conflict_iff _ _
example : tests check_81ad4ce469b3_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第三十八条（节选）　结案后，应当在三个月内无偿移交文物行政主管部门。
分句条件义务
-/
def check_50efdab57984_38 : Branch := ⟨.d, "结案后", "", "在三个月内无偿移交文物行政主管部门", ""⟩
theorem rule_50efdab57984_38 (e) :
    evaluate check_50efdab57984_38 e = .opposed ↔ Violated check_50efdab57984_38 e :=
  conflict_iff _ _
example : tests check_50efdab57984_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第十六条（节选）　进行相关作业时，应当及时清除作业产生的垃圾。
分句条件义务
-/
def check_87aa5a181f3a_16 : Branch := ⟨.d, "进行相关作业时", "", "及时清除作业产生的垃圾", ""⟩
theorem rule_87aa5a181f3a_16 (e) :
    evaluate check_87aa5a181f3a_16 e = .opposed ↔ Violated check_87aa5a181f3a_16 e :=
  conflict_iff _ _
example : tests check_87aa5a181f3a_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第二十条（节选）　建（构）筑物外立面残损、变色、有明显污迹的，市容和环境卫生责任人应当及时修补、粉刷、清洁；
分句条件义务
-/
def check_87aa5a181f3a_20 : Branch := ⟨.d, "建（构）筑物外立面残损、变色、有明显污迹的", "市容和环境卫生责任人", "及时修补、粉刷、清洁", ""⟩
theorem rule_87aa5a181f3a_20 (e) :
    evaluate check_87aa5a181f3a_20 e = .opposed ↔ Violated check_87aa5a181f3a_20 e :=
  conflict_iff _ _
example : tests check_87aa5a181f3a_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第三十六条（节选）　确有需要的，应当向所在地县（市、区）城市管理部门备案。
分句条件义务
-/
def check_87aa5a181f3a_36 : Branch := ⟨.d, "确有需要的", "", "向所在地县（市、区）城市管理部门备案", ""⟩
theorem rule_87aa5a181f3a_36 (e) :
    evaluate check_87aa5a181f3a_36 e = .opposed ↔ Violated check_87aa5a181f3a_36 e :=
  conflict_iff _ _
example : tests check_87aa5a181f3a_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第四十条（节选）　任何单位和个人不得侵占、损坏环境卫生设施，不得擅自迁移、拆除、关闭环境卫生设施或者改变环境卫生设施用途。
两项禁止
-/
def check_87aa5a181f3a_40 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损坏环境卫生设施", "擅自迁移、拆除、关闭环境卫生设施或者改变环境卫生设施用途"⟩
theorem rule_87aa5a181f3a_40 (e) :
    evaluate check_87aa5a181f3a_40 e = .opposed ↔ Violated check_87aa5a181f3a_40 e :=
  conflict_iff _ _
example : tests check_87aa5a181f3a_40 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第十九条（节选）　市、县（市）城乡建设行政主管部门发现违法装修行为或者接到有关装修行为举报、投诉后，应当及时到装修现场检查核实，并依法作出相应处理。
条件下的两项义务
-/
def check_706422380809_19 : Branch := ⟨.dd, "市、县（市）城乡建设行政主管部门发现违法装修行为或者接到有关装修行为举报、投诉后", "", "及时到装修现场检查核实", "依法作出相应处理"⟩
theorem rule_706422380809_19 (e) :
    evaluate check_706422380809_19 e = .opposed ↔ Violated check_706422380809_19 e :=
  conflict_iff _ _
example : tests check_706422380809_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第二十一条（节选）　房屋建有建筑幕墙的，房屋安全责任人应当对建筑幕墙进行定期检查，并按照国家有关标准、规范进行维护、检修及委托安全鉴定。
条件下的两项义务
-/
def check_706422380809_21 : Branch := ⟨.dd, "房屋建有建筑幕墙的", "房屋安全责任人", "对建筑幕墙进行定期检查", "按照国家有关标准、规范进行维护、检修及委托安全鉴定"⟩
theorem rule_706422380809_21 (e) :
    evaluate check_706422380809_21 e = .opposed ↔ Violated check_706422380809_21 e :=
  conflict_iff _ _
example : tests check_706422380809_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第二十八条（节选）　房屋安全鉴定机构鉴定为危险房屋的，应当在作出鉴定结论后二十四小时内将鉴定报告送达委托人，并同时报县（市）房地产行政主管部门和区房屋安全主管部门备案。
条件下的两项义务
-/
def check_706422380809_28 : Branch := ⟨.dd, "房屋安全鉴定机构鉴定为危险房屋的", "", "在作出鉴定结论后二十四小时内将鉴定报告送达委托人", "同时报县（市）房地产行政主管部门和区房屋安全主管部门备案"⟩
theorem rule_706422380809_28 (e) :
    evaluate check_706422380809_28 e = .opposed ↔ Violated check_706422380809_28 e :=
  conflict_iff _ _
example : tests check_706422380809_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文节选
第二十七条（节选）　确需占用、改动、挖掘、拆除海绵城市设施的，应当征得运营维护责任主体同意，并承担设施恢复、改建和采取临时措施等相关费用。
条件下的两项义务
-/
def check_1dc2b558c1ff_27 : Branch := ⟨.dd, "确需占用、改动、挖掘、拆除海绵城市设施的", "", "征得运营维护责任主体同意", "承担设施恢复、改建和采取临时措施等相关费用"⟩
theorem rule_1dc2b558c1ff_27 (e) :
    evaluate check_1dc2b558c1ff_27 e = .opposed ↔ Violated check_1dc2b558c1ff_27 e :=
  conflict_iff _ _
example : tests check_1dc2b558c1ff_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文节选
第十四条（节选）　公安机关交通管理部门办理登记上牌时，应当查验车辆，并核实车辆所有人身份证明、购车发票等车辆来历证明、车辆产品合格证；
条件下的两项义务
-/
def check_0f57e5f208ac_14 : Branch := ⟨.dd, "公安机关交通管理部门办理登记上牌时", "", "查验车辆", "核实车辆所有人身份证明、购车发票等车辆来历证明、车辆产品合格证"⟩
theorem rule_0f57e5f208ac_14 (e) :
    evaluate check_0f57e5f208ac_14 e = .opposed ↔ Violated check_0f57e5f208ac_14 e :=
  conflict_iff _ _
example : tests check_0f57e5f208ac_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文节选
第十五条（节选）　过渡期满后，不得上道路行驶。
分句条件禁止
-/
def check_0f57e5f208ac_15 : Branch := ⟨.b, "过渡期满后", "", "上道路行驶", ""⟩
theorem rule_0f57e5f208ac_15 (e) :
    evaluate check_0f57e5f208ac_15 e = .opposed ↔ Violated check_0f57e5f208ac_15 e :=
  conflict_iff _ _
example : tests check_0f57e5f208ac_15 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文节选
第二十一条（节选）　在组织编制和审批道路建设工程设计方案时，应当征求公安机关交通管理、城市管理、交通运输等部门的意见；
分句条件义务
-/
def check_0f57e5f208ac_21 : Branch := ⟨.d, "在组织编制和审批道路建设工程设计方案时", "", "征求公安机关交通管理、城市管理、交通运输等部门的意见", ""⟩
theorem rule_0f57e5f208ac_21 (e) :
    evaluate check_0f57e5f208ac_21 e = .opposed ↔ Violated check_0f57e5f208ac_21 e :=
  conflict_iff _ _
example : tests check_0f57e5f208ac_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文节选
第二十七条（节选）　已建成的未同步配套规划建设的，其所有人或者管理人应当设置电动自行车等非机动车专用停放场地。
分句条件义务
-/
def check_0f57e5f208ac_27 : Branch := ⟨.d, "已建成的未同步配套规划建设的", "其所有人或者管理人", "设置电动自行车等非机动车专用停放场地", ""⟩
theorem rule_0f57e5f208ac_27 (e) :
    evaluate check_0f57e5f208ac_27 e = .opposed ↔ Violated check_0f57e5f208ac_27 e :=
  conflict_iff _ _
example : tests check_0f57e5f208ac_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文节选
第二十九条（节选）　对不听劝阻、制止的，应当向公安派出所或者消防救援机构等负有消防监督管理职责的部门报告。
分句条件义务
-/
def check_0f57e5f208ac_29 : Branch := ⟨.d, "对不听劝阻、制止的", "", "向公安派出所或者消防救援机构等负有消防监督管理职责的部门报告", ""⟩
theorem rule_0f57e5f208ac_29 (e) :
    evaluate check_0f57e5f208ac_29 e = .opposed ↔ Violated check_0f57e5f208ac_29 e :=
  conflict_iff _ _
example : tests check_0f57e5f208ac_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文节选
第十二条（节选）　破坏地表植被的，应当及时恢复。
分句条件义务
-/
def check_8b5312fe23c7_12 : Branch := ⟨.d, "破坏地表植被的", "", "及时恢复", ""⟩
theorem rule_8b5312fe23c7_12 (e) :
    evaluate check_8b5312fe23c7_12 e = .opposed ↔ Violated check_8b5312fe23c7_12 e :=
  conflict_iff _ _
example : tests check_8b5312fe23c7_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文节选
第二十五条（节选）　矿产资源勘查、开采等活动导致发生矿山生态环境突发事件的，有关责任人应当采取应急处置措施，并及时向所在地县（市、区）人民政府及其自然资源主管部门报告。
条件下的两项义务
-/
def check_8b5312fe23c7_25 : Branch := ⟨.dd, "矿产资源勘查、开采等活动导致发生矿山生态环境突发事件的", "有关责任人", "采取应急处置措施", "及时向所在地县（市、区）人民政府及其自然资源主管部门报告"⟩
theorem rule_8b5312fe23c7_25 (e) :
    evaluate check_8b5312fe23c7_25 e = .opposed ↔ Violated check_8b5312fe23c7_25 e :=
  conflict_iff _ _
example : tests check_8b5312fe23c7_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第二十四条（节选）　公安机关指定剧毒化学品运输车辆线路时，应当避开饮用水水源保护区；
分句条件义务
-/
def check_915e26d67ffc_24 : Branch := ⟨.d, "公安机关指定剧毒化学品运输车辆线路时", "", "避开饮用水水源保护区", ""⟩
theorem rule_915e26d67ffc_24 (e) :
    evaluate check_915e26d67ffc_24 e = .opposed ↔ Violated check_915e26d67ffc_24 e :=
  conflict_iff _ _
example : tests check_915e26d67ffc_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第二十七条（节选）　在发生或者可能发生饮用水水源突发事件时，有关单位和个人应当立即采取妥善处理措施，并向市、县（市、区）人民政府及有关部门报告。
条件下的两项义务
-/
def check_915e26d67ffc_27 : Branch := ⟨.dd, "在发生或者可能发生饮用水水源突发事件时", "有关单位和个人", "立即采取妥善处理措施", "向市、县（市、区）人民政府及有关部门报告"⟩
theorem rule_915e26d67ffc_27 (e) :
    evaluate check_915e26d67ffc_27 e = .opposed ↔ Violated check_915e26d67ffc_27 e :=
  conflict_iff _ _
example : tests check_915e26d67ffc_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
