import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第二十九条（节选）　未经供水企业同意，任何单位和个人不得在公共供水管道上连接取水设施设备。
批准或同意等前提
-/
def check_e6bc8387b3b0_29 : Clause := .ban "未经供水企业同意" "任何单位和个人" "在公共供水管道上连接取水设施设备"
theorem rule_e6bc8387b3b0_29 (f : Key → Fact) :
    evaluate check_e6bc8387b3b0_29 f = .opposed ↔ Opposed check_e6bc8387b3b0_29 f :=
  opposed_iff _ _
example : probes check_e6bc8387b3b0_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第二十条（节选）　供热单位的主要供热设施、供热能力、供热面积等发生变化时，应当到供热用热管理机构办理相应的变更手续。
阶段义务
-/
def check_196f303b1151_20 : Clause := .duty "供热单位的主要供热设施、供热能力、供热面积等发生变化时" "" "到供热用热管理机构办理相应的变更手续"
theorem rule_196f303b1151_20 (f : Key → Fact) :
    evaluate check_196f303b1151_20 f = .opposed ↔ Opposed check_196f303b1151_20 f :=
  opposed_iff _ _
example : probes check_196f303b1151_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第十四条（节选）　年度立法计划在正式确定前，应当与省人民代表大会常务委员会法制工作机构和有关工作机构沟通并征求意见。
阶段义务
-/
def check_e40e3e9871ba_14 : Clause := .duty "年度立法计划在正式确定前" "" "与省人民代表大会常务委员会法制工作机构和有关工作机构沟通并征求意见"
theorem rule_e40e3e9871ba_14 (f : Key → Fact) :
    evaluate check_e40e3e9871ba_14 f = .opposed ↔ Opposed check_e40e3e9871ba_14 f :=
  opposed_iff _ _
example : probes check_e40e3e9871ba_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第四十四条（节选）　法制委员会审议法规案时，应当召开全体会议进行审议。
阶段义务
-/
def check_e40e3e9871ba_44 : Clause := .duty "法制委员会审议法规案时" "" "召开全体会议进行审议"
theorem rule_e40e3e9871ba_44 (f : Key → Fact) :
    evaluate check_e40e3e9871ba_44 f = .opposed ↔ Opposed check_e40e3e9871ba_44 f :=
  opposed_iff _ _
example : probes check_e40e3e9871ba_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第四十五条（节选）　市人民代表大会有关专门委员会之间、常务委员会工作机构之间对法规草案的重要问题意见不一致时，应当向常务委员会主任会议报告。
阶段义务
-/
def check_e40e3e9871ba_45 : Clause := .duty "市人民代表大会有关专门委员会之间、常务委员会工作机构之间对法规草案的重要问题意见不一致时" "" "向常务委员会主任会议报告"
theorem rule_e40e3e9871ba_45 (f : Key → Fact) :
    evaluate check_e40e3e9871ba_45 f = .opposed ↔ Opposed check_e40e3e9871ba_45 f :=
  opposed_iff _ _
example : probes check_e40e3e9871ba_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第三十四条（节选）　国有土地使用权依法转让时，应当附具原规划条件。
阶段义务
-/
def check_63e4f5ba690c_34 : Clause := .duty "国有土地使用权依法转让时" "" "附具原规划条件"
theorem rule_63e4f5ba690c_34 (f : Key → Fact) :
    evaluate check_63e4f5ba690c_34 f = .opposed ↔ Opposed check_63e4f5ba690c_34 f :=
  opposed_iff _ _
example : probes check_63e4f5ba690c_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市城市园林绿化管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176
原文节选
第九条（节选）　设计方案确需改变时，应当经原批准机关审批。
阶段义务
-/
def check_ea376b4fdee0_9 : Clause := .duty "设计方案确需改变时" "" "经原批准机关审批"
theorem rule_ea376b4fdee0_9 (f : Key → Fact) :
    evaluate check_ea376b4fdee0_9 f = .opposed ↔ Opposed check_ea376b4fdee0_9 f :=
  opposed_iff _ _
example : probes check_ea376b4fdee0_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第四十五条（节选）　施工期间，管线权属单位应当安排专人现场管护和指导。
阶段义务
-/
def check_8329ec8dcfcf_45 : Clause := .duty "施工期间" "管线权属单位" "安排专人现场管护和指导"
theorem rule_8329ec8dcfcf_45 (f : Key → Fact) :
    evaluate check_8329ec8dcfcf_45 f = .opposed ↔ Opposed check_8329ec8dcfcf_45 f :=
  opposed_iff _ _
example : probes check_8329ec8dcfcf_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第十六条（节选）　新建、改建、扩建城市道路、桥梁时，应当按照国家规定设置缘石坡道、盲道等无障碍设施。
阶段义务
-/
def check_2d08586e9de8_16 : Clause := .duty "新建、改建、扩建城市道路、桥梁时" "" "按照国家规定设置缘石坡道、盲道等无障碍设施"
theorem rule_2d08586e9de8_16 (f : Key → Fact) :
    evaluate check_2d08586e9de8_16 f = .opposed ↔ Opposed check_2d08586e9de8_16 f :=
  opposed_iff _ _
example : probes check_2d08586e9de8_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第二十三条（节选）　气象台站监测到灾害性天气或者气象灾害可能发生时，应当立即报告有关气象主管机构。
阶段义务
-/
def check_dd3e8bf2a08b_23 : Clause := .duty "气象台站监测到灾害性天气或者气象灾害可能发生时" "" "立即报告有关气象主管机构"
theorem rule_dd3e8bf2a08b_23 (f : Key → Fact) :
    evaluate check_dd3e8bf2a08b_23 f = .opposed ↔ Opposed check_dd3e8bf2a08b_23 f :=
  opposed_iff _ _
example : probes check_dd3e8bf2a08b_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第二十九条（节选）　建设项目经批准后，建设单位应当将施工安排告知有管辖权的水行政主管部门。
阶段义务
-/
def check_f772148ff8c2_29 : Clause := .duty "建设项目经批准后" "建设单位" "将施工安排告知有管辖权的水行政主管部门"
theorem rule_f772148ff8c2_29 (f : Key → Fact) :
    evaluate check_f772148ff8c2_29 f = .opposed ↔ Opposed check_f772148ff8c2_29 f :=
  opposed_iff _ _
example : probes check_f772148ff8c2_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文节选
第十二条（节选）　自然资源部门在进行燃气建设工程选址和规划方案审查时，应当征求燃气管理部门意见。
阶段义务
-/
def check_5e104a6dae02_12 : Clause := .duty "自然资源部门在进行燃气建设工程选址和规划方案审查时" "" "征求燃气管理部门意见"
theorem rule_5e104a6dae02_12 (f : Key → Fact) :
    evaluate check_5e104a6dae02_12 f = .opposed ↔ Opposed check_5e104a6dae02_12 f :=
  opposed_iff _ _
example : probes check_5e104a6dae02_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第三十条（节选）　物业管理委员会组成后，应当由街道办事处、乡（镇）人民政府向全体业主公示。
阶段义务
-/
def check_1688784fbd3c_30 : Clause := .duty "物业管理委员会组成后" "" "由街道办事处、乡（镇）人民政府向全体业主公示"
theorem rule_1688784fbd3c_30 (f : Key → Fact) :
    evaluate check_1688784fbd3c_30 f = .opposed ↔ Opposed check_1688784fbd3c_30 f :=
  opposed_iff _ _
example : probes check_1688784fbd3c_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第六十六条（节选）　物业交付使用时，建设单位应当将有关设施设备移交专业单位管理的情况予以公示。
阶段义务
-/
def check_1688784fbd3c_66 : Clause := .duty "物业交付使用时" "建设单位" "将有关设施设备移交专业单位管理的情况予以公示"
theorem rule_1688784fbd3c_66 (f : Key → Fact) :
    evaluate check_1688784fbd3c_66 f = .opposed ↔ Opposed check_1688784fbd3c_66 f :=
  opposed_iff _ _
example : probes check_1688784fbd3c_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第六十七条（节选）　专业单位对专业经营设施设备进行维修、养护、更新时，业主、物业使用人、物业服务人应当配合。
阶段义务
-/
def check_1688784fbd3c_67 : Clause := .duty "专业单位对专业经营设施设备进行维修、养护、更新时" "业主、物业使用人、物业服务人" "配合"
theorem rule_1688784fbd3c_67 (f : Key → Fact) :
    evaluate check_1688784fbd3c_67 f = .opposed ↔ Opposed check_1688784fbd3c_67 f :=
  opposed_iff _ _
example : probes check_1688784fbd3c_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第七十一条（节选）　维修、更新、改造物业共用部位、共用设施设备时，相邻物业的业主、物业使用人应当予以配合。
阶段义务
-/
def check_1688784fbd3c_71 : Clause := .duty "维修、更新、改造物业共用部位、共用设施设备时" "相邻物业的业主、物业使用人" "予以配合"
theorem rule_1688784fbd3c_71 (f : Key → Fact) :
    evaluate check_1688784fbd3c_71 f = .opposed ↔ Opposed check_1688784fbd3c_71 f :=
  opposed_iff _ _
example : probes check_1688784fbd3c_71 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第七十八条（节选）　有关行政主管部门接到物业服务企业的报告后，应当依法对违法行为予以制止或者依法处理。
阶段义务
-/
def check_1688784fbd3c_78 : Clause := .duty "有关行政主管部门接到物业服务企业的报告后" "" "依法对违法行为予以制止或者依法处理"
theorem rule_1688784fbd3c_78 (f : Key → Fact) :
    evaluate check_1688784fbd3c_78 f = .opposed ↔ Opposed check_1688784fbd3c_78 f :=
  opposed_iff _ _
example : probes check_1688784fbd3c_78 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第二十五条（节选）　对航道进行施工维护时，应当按照规定在施工区域设置施工作业标志、施工船舶作业标志、通航标志和安全防撞设施。
阶段义务
-/
def check_4f5ac9f18c67_25 : Clause := .duty "对航道进行施工维护时" "" "按照规定在施工区域设置施工作业标志、施工船舶作业标志、通航标志和安全防撞设施"
theorem rule_4f5ac9f18c67_25 (f : Key → Fact) :
    evaluate check_4f5ac9f18c67_25 f = .opposed ↔ Opposed check_4f5ac9f18c67_25 f :=
  opposed_iff _ _
example : probes check_4f5ac9f18c67_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第二十一条（节选）　轨道交通建设期间，市公安机关交通管理部门应当会同市住房和城乡建设、交通运输等主管部门和轨道交通建设单位制定交通疏解方案、交通堵塞应急处理预案。
阶段义务
-/
def check_2472ad7ec116_21 : Clause := .duty "轨道交通建设期间" "市公安机关交通管理部门" "会同市住房和城乡建设、交通运输等主管部门和轨道交通建设单位制定交通疏解方案、交通堵塞应急处理预案"
theorem rule_2472ad7ec116_21 (f : Key → Fact) :
    evaluate check_2472ad7ec116_21 f = .opposed ↔ Opposed check_2472ad7ec116_21 f :=
  opposed_iff _ _
example : probes check_2472ad7ec116_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第十四条（节选）　驾驶人接受处理后，公安机关交通管理部门应当立即发还车辆。
阶段义务
-/
def check_8e6dd975685d_14 : Clause := .duty "驾驶人接受处理后" "公安机关交通管理部门" "立即发还车辆"
theorem rule_8e6dd975685d_14 (f : Key → Fact) :
    evaluate check_8e6dd975685d_14 f = .opposed ↔ Opposed check_8e6dd975685d_14 f :=
  opposed_iff _ _
example : probes check_8e6dd975685d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第十七条（节选）　施工单位在进入大景区施工前，应当告知大景区管理机构。
阶段义务
-/
def check_02bf2fd9aeaf_17 : Clause := .duty "施工单位在进入大景区施工前" "" "告知大景区管理机构"
theorem rule_02bf2fd9aeaf_17 (f : Key → Fact) :
    evaluate check_02bf2fd9aeaf_17 f = .opposed ↔ Opposed check_02bf2fd9aeaf_17 f :=
  opposed_iff _ _
example : probes check_02bf2fd9aeaf_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
