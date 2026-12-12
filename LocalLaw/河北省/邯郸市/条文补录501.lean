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

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第三十二条（节选）　法规案经过常务委员会第一次审议后，常务委员会有关工作机构应当向法制委员会或者法制工作委员会提出法规草案修改建议文本。
阶段义务
-/
def check_578ea3df8164_32 : Clause := .duty "法规案经过常务委员会第一次审议后" "常务委员会有关工作机构" "向法制委员会或者法制工作委员会提出法规草案修改建议文本"
theorem rule_578ea3df8164_32 (f : Key → Fact) :
    evaluate check_578ea3df8164_32 f = .opposed ↔ Opposed check_578ea3df8164_32 f :=
  opposed_iff _ _
example : probes check_578ea3df8164_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第四十二条（节选）　年度工作计划草案提请市人民政府常务会议审定前，应当按照规定向有关机关履行报告程序。
阶段义务
-/
def check_578ea3df8164_42 : Clause := .duty "年度工作计划草案提请市人民政府常务会议审定前" "" "按照规定向有关机关履行报告程序"
theorem rule_578ea3df8164_42 (f : Key → Fact) :
    evaluate check_578ea3df8164_42 f = .opposed ↔ Opposed check_578ea3df8164_42 f :=
  opposed_iff _ _
example : probes check_578ea3df8164_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第五十二条（节选）　规章公布后，应当向国务院、省人民代表大会常务委员会、省人民政府、市人民代表大会常务委员会备案。
阶段义务
-/
def check_578ea3df8164_52 : Clause := .duty "规章公布后" "" "向国务院、省人民代表大会常务委员会、省人民政府、市人民代表大会常务委员会备案"
theorem rule_578ea3df8164_52 (f : Key → Fact) :
    evaluate check_578ea3df8164_52 f = .opposed ↔ Opposed check_578ea3df8164_52 f :=
  opposed_iff _ _
example : probes check_578ea3df8164_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第十条（节选）　规划的组织编制机关报送城市总体规划、镇总体规划或者乡规划时，应当将本级人民代表大会常务委员会组成人员或者镇（乡）人民代表大会代表的审议意见和根据审议意见修改规划的情况一并报送。
阶段义务
-/
def check_9bed9089730c_10 : Clause := .duty "规划的组织编制机关报送城市总体规划、镇总体规划或者乡规划时" "" "将本级人民代表大会常务委员会组成人员或者镇（乡）人民代表大会代表的审议意见和根据审议意见修改规划的情况一并报送"
theorem rule_9bed9089730c_10 (f : Key → Fact) :
    evaluate check_9bed9089730c_10 f = .opposed ↔ Opposed check_9bed9089730c_10 f :=
  opposed_iff _ _
example : probes check_9bed9089730c_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第十六条（节选）　城镇体系规划、总体规划、专项规划、控制性详细规划在审批前，应当组织专家和有关部门进行技术审查。
阶段义务
-/
def check_9bed9089730c_16 : Clause := .duty "城镇体系规划、总体规划、专项规划、控制性详细规划在审批前" "" "组织专家和有关部门进行技术审查"
theorem rule_9bed9089730c_16 (f : Key → Fact) :
    evaluate check_9bed9089730c_16 f = .opposed ↔ Opposed check_9bed9089730c_16 f :=
  opposed_iff _ _
example : probes check_9bed9089730c_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文节选
第十八条（节选）　隐蔽的供水工程在隐蔽前，建设单位应当通知城市供水行政主管部门进行阶段验收。
阶段义务
-/
def check_fa176c358cbc_18 : Clause := .duty "隐蔽的供水工程在隐蔽前" "建设单位" "通知城市供水行政主管部门进行阶段验收"
theorem rule_fa176c358cbc_18 (f : Key → Fact) :
    evaluate check_fa176c358cbc_18 f = .opposed ↔ Opposed check_fa176c358cbc_18 f :=
  opposed_iff _ _
example : probes check_fa176c358cbc_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文节选
第二十四条（节选）　供水单位达不到保本微利且不宜调整价格时，城市人民政府应当适当给予补贴。
阶段义务
-/
def check_fa176c358cbc_24 : Clause := .duty "供水单位达不到保本微利且不宜调整价格时" "城市人民政府" "适当给予补贴"
theorem rule_fa176c358cbc_24 (f : Key → Fact) :
    evaluate check_fa176c358cbc_24 f = .opposed ↔ Opposed check_fa176c358cbc_24 f :=
  opposed_iff _ _
example : probes check_fa176c358cbc_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第九条（节选）　新建、扩建、改建城市道路时，应当依据城市供热专项规划同时设计、改造、敷设供热管网。
阶段义务
-/
def check_f0c5a083d1f8_9 : Clause := .duty "新建、扩建、改建城市道路时" "" "依据城市供热专项规划同时设计、改造、敷设供热管网"
theorem rule_f0c5a083d1f8_9 (f : Key → Fact) :
    evaluate check_f0c5a083d1f8_9 f = .opposed ↔ Opposed check_f0c5a083d1f8_9 f :=
  opposed_iff _ _
example : probes check_f0c5a083d1f8_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文节选
第二十六条（节选）　城市排水管理单位进行城市排水设施养护维修作业时，应当设置明显标志。
阶段义务
-/
def check_b6fa0ff1c522_26 : Clause := .duty "城市排水管理单位进行城市排水设施养护维修作业时" "" "设置明显标志"
theorem rule_b6fa0ff1c522_26 (f : Key → Fact) :
    evaluate check_b6fa0ff1c522_26 f = .opposed ↔ Opposed check_b6fa0ff1c522_26 f :=
  opposed_iff _ _
example : probes check_b6fa0ff1c522_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第二十二条（节选）　城市树木生长影响架空管线安全运行时，城市绿化行政主管部门应当组织及时修剪。
阶段义务
-/
def check_1639ddf492bc_22 : Clause := .duty "城市树木生长影响架空管线安全运行时" "城市绿化行政主管部门" "组织及时修剪"
theorem rule_1639ddf492bc_22 (f : Key → Fact) :
    evaluate check_1639ddf492bc_22 f = .opposed ↔ Opposed check_1639ddf492bc_22 f :=
  opposed_iff _ _
example : probes check_1639ddf492bc_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3
原文节选
第十二条（节选）　石油、化工以及生产、使用和储存挥发性有机物的企业在计划开工和维修、检修、停工过程中，应当按照规定对生产、储存装置的停运、倒空、清洗等环节实施挥发性有机物排放控制。
阶段义务
-/
def check_fe6e45bc579f_12 : Clause := .duty "石油、化工以及生产、使用和储存挥发性有机物的企业在计划开工和维修、检修、停工过程中" "" "按照规定对生产、储存装置的停运、倒空、清洗等环节实施挥发性有机物排放控制"
theorem rule_fe6e45bc579f_12 (f : Key → Fact) :
    evaluate check_fe6e45bc579f_12 f = .opposed ↔ Opposed check_fe6e45bc579f_12 f :=
  opposed_iff _ _
example : probes check_fe6e45bc579f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3
原文节选
第十六条（节选）　行政审批部门核发建筑工程施工许可证后，应当通过审批管理信息系统同步推送至同级生态环境主管部门。
阶段义务
-/
def check_fe6e45bc579f_16 : Clause := .duty "行政审批部门核发建筑工程施工许可证后" "" "通过审批管理信息系统同步推送至同级生态环境主管部门"
theorem rule_fe6e45bc579f_16 (f : Key → Fact) :
    evaluate check_fe6e45bc579f_16 f = .opposed ↔ Opposed check_fe6e45bc579f_16 f :=
  opposed_iff _ _
example : probes check_fe6e45bc579f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954
原文节选
第七条（节选）　市、县（市、区）人民政府和有关行政部门在提供公共服务或者建设公共服务设施时，应当兼顾女性的特殊需求。
阶段义务
-/
def check_b5fa0ed35a9c_7 : Clause := .duty "市、县（市、区）人民政府和有关行政部门在提供公共服务或者建设公共服务设施时" "" "兼顾女性的特殊需求"
theorem rule_b5fa0ed35a9c_7 (f : Key → Fact) :
    evaluate check_b5fa0ed35a9c_7 f = .opposed ↔ Opposed check_b5fa0ed35a9c_7 f :=
  opposed_iff _ _
example : probes check_b5fa0ed35a9c_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第三十八条（节选）　学校安全事故发生后，学校主管部门应当及时组织进行行政责任调查和处理。
阶段义务
-/
def check_a968ed3179a0_38 : Clause := .duty "学校安全事故发生后" "学校主管部门" "及时组织进行行政责任调查和处理"
theorem rule_a968ed3179a0_38 (f : Key → Fact) :
    evaluate check_a968ed3179a0_38 f = .opposed ↔ Opposed check_a968ed3179a0_38 f :=
  opposed_iff _ _
example : probes check_a968ed3179a0_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文节选
第十八条（节选）　居住证持有人换领新证时，应当交回原证。
阶段义务
-/
def check_6a37607592b5_18 : Clause := .duty "居住证持有人换领新证时" "" "交回原证"
theorem rule_6a37607592b5_18 (f : Key → Fact) :
    evaluate check_6a37607592b5_18 f = .opposed ↔ Opposed check_6a37607592b5_18 f :=
  opposed_iff _ _
example : probes check_6a37607592b5_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第十二条（节选）　隐蔽工程在隐蔽前，建设单位应当通知市政设施行政主管部门、规划行政主管部门和建设工程质量监督机构进行查验。
阶段义务
-/
def check_5357dddde63f_12 : Clause := .duty "隐蔽工程在隐蔽前" "建设单位" "通知市政设施行政主管部门、规划行政主管部门和建设工程质量监督机构进行查验"
theorem rule_5357dddde63f_12 (f : Key → Fact) :
    evaluate check_5357dddde63f_12 f = .opposed ↔ Opposed check_5357dddde63f_12 f :=
  opposed_iff _ _
example : probes check_5357dddde63f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第二十九条（节选）　城市树木生长影响城市道路照明设施时，城市绿化行政主管部门或者树木管理单位应当及时组织修剪。
阶段义务
-/
def check_5357dddde63f_29 : Clause := .duty "城市树木生长影响城市道路照明设施时" "城市绿化行政主管部门或者树木管理单位" "及时组织修剪"
theorem rule_5357dddde63f_29 (f : Key → Fact) :
    evaluate check_5357dddde63f_29 f = .opposed ↔ Opposed check_5357dddde63f_29 f :=
  opposed_iff _ _
example : probes check_5357dddde63f_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第三十二条（节选）　建设单位挖掘道路铺设管线回填隐蔽前，应当通知市政设施管理单位现场查验。
阶段义务
-/
def check_5357dddde63f_32 : Clause := .duty "建设单位挖掘道路铺设管线回填隐蔽前" "" "通知市政设施管理单位现场查验"
theorem rule_5357dddde63f_32 (f : Key → Fact) :
    evaluate check_5357dddde63f_32 f = .opposed ↔ Opposed check_5357dddde63f_32 f :=
  opposed_iff _ _
example : probes check_5357dddde63f_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文节选
第二十四条（节选）　建筑垃圾消纳场所封场后，其经营管理者应当根据封场方案采取平整、复垦、绿化等综合治理措施。
阶段义务
-/
def check_72e9a35c3025_24 : Clause := .duty "建筑垃圾消纳场所封场后" "其经营管理者" "根据封场方案采取平整、复垦、绿化等综合治理措施"
theorem rule_72e9a35c3025_24 (f : Key → Fact) :
    evaluate check_72e9a35c3025_24 f = .opposed ↔ Opposed check_72e9a35c3025_24 f :=
  opposed_iff _ _
example : probes check_72e9a35c3025_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市文物保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
原文节选
第十六条（节选）　工作结束后，应当及时向市文物行政管理部门提交考古工作报告。
阶段义务
-/
def check_57bc783eebab_16 : Clause := .duty "工作结束后" "" "及时向市文物行政管理部门提交考古工作报告"
theorem rule_57bc783eebab_16 (f : Key → Fact) :
    evaluate check_57bc783eebab_16 f = .opposed ↔ Opposed check_57bc783eebab_16 f :=
  opposed_iff _ _
example : probes check_57bc783eebab_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
原文节选
第二十五条（节选）　气象灾害发生后，所在地人民政府应当组织有关部门进行气象灾害情况调查评估。
阶段义务
-/
def check_f1b305a135e4_25 : Clause := .duty "气象灾害发生后" "所在地人民政府" "组织有关部门进行气象灾害情况调查评估"
theorem rule_f1b305a135e4_25 (f : Key → Fact) :
    evaluate check_f1b305a135e4_25 f = .opposed ↔ Opposed check_f1b305a135e4_25 f :=
  opposed_iff _ _
example : probes check_f1b305a135e4_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第三十二条（节选）　未经有管辖权的水行政主管部门审查同意，任何单位和个人不得擅自在水网内新建、改建或扩建排水口和排污口。
批准或同意等前提
-/
def check_f6018a5a9fe2_32 : Clause := .ban "未经有管辖权的水行政主管部门审查同意" "任何单位和个人" "擅自在水网内新建、改建或扩建排水口和排污口"
theorem rule_f6018a5a9fe2_32 (f : Key → Fact) :
    evaluate check_f6018a5a9fe2_32 f = .opposed ↔ Opposed check_f6018a5a9fe2_32 f :=
  opposed_iff _ _
example : probes check_f6018a5a9fe2_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市电动自行车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692bd93d30a1
原文节选
第十五条（节选）　消防救援机构、公安派出所或者乡镇人民政府、街道办事处接到报告后，应当依法处理。
阶段义务
-/
def check_780e22bf05d0_15 : Clause := .duty "消防救援机构、公安派出所或者乡镇人民政府、街道办事处接到报告后" "" "依法处理"
theorem rule_780e22bf05d0_15 (f : Key → Fact) :
    evaluate check_780e22bf05d0_15 f = .opposed ↔ Opposed check_780e22bf05d0_15 f :=
  opposed_iff _ _
example : probes check_780e22bf05d0_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第三十六条（节选）　住宅小区电梯经过安全评估后，使用管理单位应当将评估结论张贴在电梯轿厢内或者出入口处的显著位置。
阶段义务
-/
def check_27b225a0a9f6_36 : Clause := .duty "住宅小区电梯经过安全评估后" "使用管理单位" "将评估结论张贴在电梯轿厢内或者出入口处的显著位置"
theorem rule_27b225a0a9f6_36 (f : Key → Fact) :
    evaluate check_27b225a0a9f6_36 f = .opposed ↔ Opposed check_27b225a0a9f6_36 f :=
  opposed_iff _ _
example : probes check_27b225a0a9f6_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第十七条（节选）　按照规划治导线修建控制引导河水流向、保护堤岸、河道整治等工程设施时，不得任意改变河水流向。
阶段禁止
-/
def check_2870ed6439a8_17 : Clause := .ban "按照规划治导线修建控制引导河水流向、保护堤岸、河道整治等工程设施时" "" "任意改变河水流向"
theorem rule_2870ed6439a8_17 (f : Key → Fact) :
    evaluate check_2870ed6439a8_17 f = .opposed ↔ Opposed check_2870ed6439a8_17 f :=
  opposed_iff _ _
example : probes check_2870ed6439a8_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
