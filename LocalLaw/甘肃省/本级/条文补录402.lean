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

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第十一条（节选）　供水单位需要延续卫生许可证有效期的，应当在该卫生许可证有效期届满六个月前向颁发卫生许可证的疾病预防控制部门提出申请。
条件义务
-/
def check_793aa82f8cb6_11 : Clause := .duty "供水单位需要延续卫生许可证有效期的" "" "在该卫生许可证有效期届满六个月前向颁发卫生许可证的疾病预防控制部门提出申请"
theorem rule_793aa82f8cb6_11 (f : Key → Fact) :
    evaluate check_793aa82f8cb6_11 f = .opposed ↔ Opposed check_793aa82f8cb6_11 f :=
  opposed_iff _ _
example : probes check_793aa82f8cb6_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第十四条（节选）　需要在居住区设置的，应当优先设置在非居住建筑物上。
条件义务
-/
def check_2b94c47f8c63_14 : Clause := .duty "需要在居住区设置的" "" "优先设置在非居住建筑物上"
theorem rule_2b94c47f8c63_14 (f : Key → Fact) :
    evaluate check_2b94c47f8c63_14 f = .opposed ↔ Opposed check_2b94c47f8c63_14 f :=
  opposed_iff _ _
example : probes check_2b94c47f8c63_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第十七条（节选）　建设通信机房、基站、管道、杆（塔）、交接箱（间）等电信设施需要占用土地的，应当依法办理相关手续。
条件义务
-/
def check_2b94c47f8c63_17 : Clause := .duty "建设通信机房、基站、管道、杆（塔）、交接箱（间）等电信设施需要占用土地的" "" "依法办理相关手续"
theorem rule_2b94c47f8c63_17 (f : Key → Fact) :
    evaluate check_2b94c47f8c63_17 f = .opposed ↔ Opposed check_2b94c47f8c63_17 f :=
  opposed_iff _ _
example : probes check_2b94c47f8c63_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第十九条（节选）　经检测电磁辐射超出国家规定标准的，生态环境主管部门或者省电信管理机构应当责令电信业务经营者限期整改。
条件义务
-/
def check_2b94c47f8c63_19 : Clause := .duty "经检测电磁辐射超出国家规定标准的" "生态环境主管部门或者省电信管理机构" "责令电信业务经营者限期整改"
theorem rule_2b94c47f8c63_19 (f : Key → Fact) :
    evaluate check_2b94c47f8c63_19 f = .opposed ↔ Opposed check_2b94c47f8c63_19 f :=
  opposed_iff _ _
example : probes check_2b94c47f8c63_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第二十九条（节选）　任何组织或者个人需要使用他人电信设施的，应当征得电信设施产权人或者管理人同意。
条件义务
-/
def check_2b94c47f8c63_29 : Clause := .duty "任何组织或者个人需要使用他人电信设施的" "" "征得电信设施产权人或者管理人同意"
theorem rule_2b94c47f8c63_29 (f : Key → Fact) :
    evaluate check_2b94c47f8c63_29 f = .opposed ↔ Opposed check_2b94c47f8c63_29 f :=
  opposed_iff _ _
example : probes check_2b94c47f8c63_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第三十三条（节选）　调解不成的，应当及时依法处理。
条件义务
-/
def check_0a64da2d4846_33 : Clause := .duty "调解不成的" "" "及时依法处理"
theorem rule_0a64da2d4846_33 (f : Key → Fact) :
    evaluate check_0a64da2d4846_33 f = .opposed ↔ Opposed check_0a64da2d4846_33 f :=
  opposed_iff _ _
example : probes check_0a64da2d4846_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第二十一条（节选）　确需旧井更新的，应当报省人民政府水行政主管部门批准。
条件义务
-/
def check_ae6cbba6408a_21 : Clause := .duty "确需旧井更新的" "" "报省人民政府水行政主管部门批准"
theorem rule_ae6cbba6408a_21 (f : Key → Fact) :
    evaluate check_ae6cbba6408a_21 f = .opposed ↔ Opposed check_ae6cbba6408a_21 f :=
  opposed_iff _ _
example : probes check_ae6cbba6408a_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第四十七条（节选）　受理单位应当按照国家有关规定进行处理，并将处理结果及时告知申请人。
并列义务
-/
def check_8569de9331d4_47 : Clause := .both "受理单位" "按照国家有关规定进行处理" "将处理结果及时告知申请人"
theorem rule_8569de9331d4_47 (f : Key → Fact) :
    evaluate check_8569de9331d4_47 f = .opposed ↔ Opposed check_8569de9331d4_47 f :=
  opposed_iff _ _
example : probes check_8569de9331d4_47 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第二十三条（节选）　民政等部门应当及时核实本行政区域内居民住房恢复重建补助对象，并给予资金、物资等救助。
并列义务
-/
def check_341d47226214_23 : Clause := .both "民政等部门" "及时核实本行政区域内居民住房恢复重建补助对象" "给予资金、物资等救助"
theorem rule_341d47226214_23 (f : Key → Fact) :
    evaluate check_341d47226214_23 f = .opposed ↔ Opposed check_341d47226214_23 f :=
  opposed_iff _ _
example : probes check_341d47226214_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第二十八条（节选）　对不符合救助条件的，应当书面通知申请人并说明理由。
条件义务
-/
def check_341d47226214_28 : Clause := .duty "对不符合救助条件的" "" "书面通知申请人并说明理由"
theorem rule_341d47226214_28 (f : Key → Fact) :
    evaluate check_341d47226214_28 f = .opposed ↔ Opposed check_341d47226214_28 f :=
  opposed_iff _ _
example : probes check_341d47226214_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecf4642cac
原文节选
第十六条（节选）　监护人因监护不力造成危害结果的，应当承担相关责任。
条件义务
-/
def check_306315bf40c7_16 : Clause := .duty "监护人因监护不力造成危害结果的" "" "承担相关责任"
theorem rule_306315bf40c7_16 (f : Key → Fact) :
    evaluate check_306315bf40c7_16 f = .opposed ↔ Opposed check_306315bf40c7_16 f :=
  opposed_iff _ _
example : probes check_306315bf40c7_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecf4642cac
原文节选
第二十三条（节选）　医学教学、科研等活动涉及心理咨询对象及精神障碍患者个人信息的，开展医学教学、科研等活动的单位和个人应当取得心理咨询对象及精神障碍患者本人及其监护人书面同意后方可进行。
条件义务
-/
def check_306315bf40c7_23 : Clause := .duty "医学教学、科研等活动涉及心理咨询对象及精神障碍患者个人信息的" "开展医学教学、科研等活动的单位和个人" "取得心理咨询对象及精神障碍患者本人及其监护人书面同意后方可进行"
theorem rule_306315bf40c7_23 (f : Key → Fact) :
    evaluate check_306315bf40c7_23 f = .opposed ↔ Opposed check_306315bf40c7_23 f :=
  opposed_iff _ _
example : probes check_306315bf40c7_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第十三条（节选）　经批准的统计调查项目、统计调查制度内容变更的，应当重新报请审批。
条件义务
-/
def check_2072d20e77dd_13 : Clause := .duty "经批准的统计调查项目、统计调查制度内容变更的" "" "重新报请审批"
theorem rule_2072d20e77dd_13 (f : Key → Fact) :
    evaluate check_2072d20e77dd_13 f = .opposed ↔ Opposed check_2072d20e77dd_13 f :=
  opposed_iff _ _
example : probes check_2072d20e77dd_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第十六条（节选）　统计资料能够通过行政记录取得的，不得组织实施调查。
条件禁止
-/
def check_2072d20e77dd_16 : Clause := .ban "统计资料能够通过行政记录取得的" "" "组织实施调查"
theorem rule_2072d20e77dd_16 (f : Key → Fact) :
    evaluate check_2072d20e77dd_16 f = .opposed ↔ Opposed check_2072d20e77dd_16 f :=
  opposed_iff _ _
example : probes check_2072d20e77dd_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第十九条（节选）　统计资料不完整或者存在明显错误的，应当由统计调查对象依法予以补充或者改正。
条件义务
-/
def check_2072d20e77dd_19 : Clause := .duty "统计资料不完整或者存在明显错误的" "" "由统计调查对象依法予以补充或者改正"
theorem rule_2072d20e77dd_19 (f : Key → Fact) :
    evaluate check_2072d20e77dd_19 f = .opposed ↔ Opposed check_2072d20e77dd_19 f :=
  opposed_iff _ _
example : probes check_2072d20e77dd_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第二十三条（节选）　县级以上人民政府有关部门调查取得的涉及经济、社会发展的重要统计资料报送上级业务主管部门的，应当同时报同级人民政府统计机构留存。
条件义务
-/
def check_2072d20e77dd_23 : Clause := .duty "县级以上人民政府有关部门调查取得的涉及经济、社会发展的重要统计资料报送上级业务主管部门的" "" "同时报同级人民政府统计机构留存"
theorem rule_2072d20e77dd_23 (f : Key → Fact) :
    evaluate check_2072d20e77dd_23 f = .opposed ↔ Opposed check_2072d20e77dd_23 f :=
  opposed_iff _ _
example : probes check_2072d20e77dd_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第二十四条（节选）　涉及经济、社会发展的重要统计资料需要公布的，应当经同级人民政府统计机构核实。
条件义务
-/
def check_2072d20e77dd_24 : Clause := .duty "涉及经济、社会发展的重要统计资料需要公布的" "" "经同级人民政府统计机构核实"
theorem rule_2072d20e77dd_24 (f : Key → Fact) :
    evaluate check_2072d20e77dd_24 f = .opposed ↔ Opposed check_2072d20e77dd_24 f :=
  opposed_iff _ _
example : probes check_2072d20e77dd_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第九条（节选）　举报人要求回复的，受理单位应当及时回复处理结果。
条件义务
-/
def check_7f384622ee36_9 : Clause := .duty "举报人要求回复的" "受理单位" "及时回复处理结果"
theorem rule_7f384622ee36_9 (f : Key → Fact) :
    evaluate check_7f384622ee36_9 f = .opposed ↔ Opposed check_7f384622ee36_9 f :=
  opposed_iff _ _
example : probes check_7f384622ee36_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第二十三条（节选）　旧城区和已建成的住宅区无养老服务设施或者养老服务设施未达到建设规划标准的，应当通过新建、改建、购置、置换、租赁等方式进行配置。
条件义务
-/
def check_7f384622ee36_23 : Clause := .duty "旧城区和已建成的住宅区无养老服务设施或者养老服务设施未达到建设规划标准的" "" "通过新建、改建、购置、置换、租赁等方式进行配置"
theorem rule_7f384622ee36_23 (f : Key → Fact) :
    evaluate check_7f384622ee36_23 f = .opposed ↔ Opposed check_7f384622ee36_23 f :=
  opposed_iff _ _
example : probes check_7f384622ee36_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第十六条（节选）　县级以上人民政府农业农村、住建等有关行政主管部门应当对列入重点监控名录的用水单位的节水情况进行监督检查，并向本级人民政府水行政主管部门通报年度用水、节水情况。
并列义务
-/
def check_6a8723e49c97_16 : Clause := .both "县级以上人民政府农业农村、住建等有关行政主管部门" "对列入重点监控名录的用水单位的节水情况进行监督检查" "向本级人民政府水行政主管部门通报年度用水、节水情况"
theorem rule_6a8723e49c97_16 (f : Key → Fact) :
    evaluate check_6a8723e49c97_16 f = .opposed ↔ Opposed check_6a8723e49c97_16 f :=
  opposed_iff _ _
example : probes check_6a8723e49c97_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第二十三条（节选）　出售、收购国家二级保护草原野生植物的，应当经省人民政府草原行政主管部门批准。
条件义务
-/
def check_5b8b8f54d7cc_23 : Clause := .duty "出售、收购国家二级保护草原野生植物的" "" "经省人民政府草原行政主管部门批准"
theorem rule_5b8b8f54d7cc_23 (f : Key → Fact) :
    evaluate check_5b8b8f54d7cc_23 f = .opposed ↔ Opposed check_5b8b8f54d7cc_23 f :=
  opposed_iff _ _
example : probes check_5b8b8f54d7cc_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第二十四条（节选）　采集国家重点保护草原野生植物的，应当按照采集证规定的种类、数量、地点、期限和方法进行。
条件义务
-/
def check_5b8b8f54d7cc_24 : Clause := .duty "采集国家重点保护草原野生植物的" "" "按照采集证规定的种类、数量、地点、期限和方法进行"
theorem rule_5b8b8f54d7cc_24 (f : Key → Fact) :
    evaluate check_5b8b8f54d7cc_24 f = .opposed ↔ Opposed check_5b8b8f54d7cc_24 f :=
  opposed_iff _ _
example : probes check_5b8b8f54d7cc_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第三十六条（节选）　因建设征收、征用或者使用草原的，应当交纳草原植被恢复费。
条件义务
-/
def check_5b8b8f54d7cc_36 : Clause := .duty "因建设征收、征用或者使用草原的" "" "交纳草原植被恢复费"
theorem rule_5b8b8f54d7cc_36 (f : Key → Fact) :
    evaluate check_5b8b8f54d7cc_36 f = .opposed ↔ Opposed check_5b8b8f54d7cc_36 f :=
  opposed_iff _ _
example : probes check_5b8b8f54d7cc_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d
原文节选
第十七条（节选）　各级人民政府和行政执法机关应当将制定的规范性文件向社会公布，并依法报送有关机关备案。
并列义务
-/
def check_36cd3de60d74_17 : Clause := .both "各级人民政府和行政执法机关" "将制定的规范性文件向社会公布" "依法报送有关机关备案"
theorem rule_36cd3de60d74_17 (f : Key → Fact) :
    evaluate check_36cd3de60d74_17 f = .opposed ↔ Opposed check_36cd3de60d74_17 f :=
  opposed_iff _ _
example : probes check_36cd3de60d74_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018064d9414c060e
原文节选
第八条（节选）　未按照规定申请检定或者检定不合格的，不得使用。
条件禁止
-/
def check_93924bd2c634_8 : Clause := .ban "未按照规定申请检定或者检定不合格的" "" "使用"
theorem rule_93924bd2c634_8 (f : Key → Fact) :
    evaluate check_93924bd2c634_8 f = .opposed ↔ Opposed check_93924bd2c634_8 f :=
  opposed_iff _ _
example : probes check_93924bd2c634_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第二十四条（节选）　在道路上学习驾驶的，应当按公安机关交通管理部门指定的路线、时间行驶。
条件义务
-/
def check_00d78b626194_24 : Clause := .duty "在道路上学习驾驶的" "" "按公安机关交通管理部门指定的路线、时间行驶"
theorem rule_00d78b626194_24 (f : Key → Fact) :
    evaluate check_00d78b626194_24 f = .opposed ↔ Opposed check_00d78b626194_24 f :=
  opposed_iff _ _
example : probes check_00d78b626194_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第三十一条（节选）　发现有交通肇事逃逸嫌疑车辆的，应当立即报告公安机关交通管理部门并配合调查。
条件义务
-/
def check_00d78b626194_31 : Clause := .duty "发现有交通肇事逃逸嫌疑车辆的" "" "立即报告公安机关交通管理部门并配合调查"
theorem rule_00d78b626194_31 (f : Key → Fact) :
    evaluate check_00d78b626194_31 f = .opposed ↔ Opposed check_00d78b626194_31 f :=
  opposed_iff _ _
example : probes check_00d78b626194_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第三十五条（节选）　机动车驾驶人违反道路交通安全法律、法规或者对发生道路交通事故负有责任的，应当按照规定接受一定时间的道路交通安全知识的学习和教育。
条件义务
-/
def check_00d78b626194_35 : Clause := .duty "机动车驾驶人违反道路交通安全法律、法规或者对发生道路交通事故负有责任的" "" "按照规定接受一定时间的道路交通安全知识的学习和教育"
theorem rule_00d78b626194_35 (f : Key → Fact) :
    evaluate check_00d78b626194_35 f = .opposed ↔ Opposed check_00d78b626194_35 f :=
  opposed_iff _ _
example : probes check_00d78b626194_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第四十条（节选）　不能提供出厂合格证明的，应当提交国家强制性产品认证合格证书。
条件义务
-/
def check_00d78b626194_40 : Clause := .duty "不能提供出厂合格证明的" "" "提交国家强制性产品认证合格证书"
theorem rule_00d78b626194_40 (f : Key → Fact) :
    evaluate check_00d78b626194_40 f = .opposed ↔ Opposed check_00d78b626194_40 f :=
  opposed_iff _ _
example : probes check_00d78b626194_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第四十七条（节选）　道路出现坍塌、坑漕、水毁、隆起等损毁或者交通信号灯、交通标志、交通标线等交通设施损毁、灭失的，道路、交通设施的养护部门或者管理部门应当设置警示标志并及时修复。
条件义务
-/
def check_00d78b626194_47 : Clause := .duty "道路出现坍塌、坑漕、水毁、隆起等损毁或者交通信号灯、交通标志、交通标线等交通设施损毁、灭失的" "道路、交通设施的养护部门或者管理部门" "设置警示标志并及时修复"
theorem rule_00d78b626194_47 (f : Key → Fact) :
    evaluate check_00d78b626194_47 f = .opposed ↔ Opposed check_00d78b626194_47 f :=
  opposed_iff _ _
example : probes check_00d78b626194_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第五十条（节选）　设有客运出租车停靠站点的，应当在停靠站点停车候客。
条件义务
-/
def check_00d78b626194_50 : Clause := .duty "设有客运出租车停靠站点的" "" "在停靠站点停车候客"
theorem rule_00d78b626194_50 (f : Key → Fact) :
    evaluate check_00d78b626194_50 f = .opposed ↔ Opposed check_00d78b626194_50 f :=
  opposed_iff _ _
example : probes check_00d78b626194_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第五十一条（节选）　需延长施工期限的，应当重新申请。
条件义务
-/
def check_00d78b626194_51 : Clause := .duty "需延长施工期限的" "" "重新申请"
theorem rule_00d78b626194_51 (f : Key → Fact) :
    evaluate check_00d78b626194_51 f = .opposed ↔ Opposed check_00d78b626194_51 f :=
  opposed_iff _ _
example : probes check_00d78b626194_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第六十三条（节选）　货运机动车需要附载作业人员的，应当设置保护作业人员的安全措施。
条件义务
-/
def check_00d78b626194_63 : Clause := .duty "货运机动车需要附载作业人员的" "" "设置保护作业人员的安全措施"
theorem rule_00d78b626194_63 (f : Key → Fact) :
    evaluate check_00d78b626194_63 f = .opposed ↔ Opposed check_00d78b626194_63 f :=
  opposed_iff _ _
example : probes check_00d78b626194_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第六十五条（节选）　城市公共汽车进出站点需要借道通行的，应当避让该车道正常行驶的车辆。
条件义务
-/
def check_00d78b626194_65 : Clause := .duty "城市公共汽车进出站点需要借道通行的" "" "避让该车道正常行驶的车辆"
theorem rule_00d78b626194_65 (f : Key → Fact) :
    evaluate check_00d78b626194_65 f = .opposed ↔ Opposed check_00d78b626194_65 f :=
  opposed_iff _ _
example : probes check_00d78b626194_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第七十六条（节选）　搭载学龄前儿童的，应当使用安全座椅。
条件义务
-/
def check_00d78b626194_76 : Clause := .duty "搭载学龄前儿童的" "" "使用安全座椅"
theorem rule_00d78b626194_76 (f : Key → Fact) :
    evaluate check_00d78b626194_76 f = .opposed ↔ Opposed check_00d78b626194_76 f :=
  opposed_iff _ _
example : probes check_00d78b626194_76 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第八十四条（节选）　涉及保险理赔的，应当及时通知保险公司。
条件义务
-/
def check_00d78b626194_84 : Clause := .duty "涉及保险理赔的" "" "及时通知保险公司"
theorem rule_00d78b626194_84 (f : Key → Fact) :
    evaluate check_00d78b626194_84 f = .opposed ↔ Opposed check_00d78b626194_84 f :=
  opposed_iff _ _
example : probes check_00d78b626194_84 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第九条（节选）　道路运输及相关业务经营者需要变更许可或者备案事项的，应当依法到作出许可或者办理备案的交通运输主管部门办理相关手续。
条件义务
-/
def check_1e792596ecdc_9 : Clause := .duty "道路运输及相关业务经营者需要变更许可或者备案事项的" "" "依法到作出许可或者办理备案的交通运输主管部门办理相关手续"
theorem rule_1e792596ecdc_9 (f : Key → Fact) :
    evaluate check_1e792596ecdc_9 f = .opposed ↔ Opposed check_1e792596ecdc_9 f :=
  opposed_iff _ _
example : probes check_1e792596ecdc_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第十一条（节选）　客运和货运驾驶人员、道路危险货物运输装卸管理人员和押运人员应当按照国家规定取得从业资格证，并在从事经营活动时随身携带。
并列义务
-/
def check_1e792596ecdc_11 : Clause := .both "客运和货运驾驶人员、道路危险货物运输装卸管理人员和押运人员" "按照国家规定取得从业资格证" "在从事经营活动时随身携带"
theorem rule_1e792596ecdc_11 (f : Key → Fact) :
    evaluate check_1e792596ecdc_11 f = .opposed ↔ Opposed check_1e792596ecdc_11 f :=
  opposed_iff _ _
example : probes check_1e792596ecdc_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第六十条（节选）　车辆依法解除暂扣的，交通运输综合行政执法机构应当书面通知当事人限期领取车辆。
条件义务
-/
def check_1e792596ecdc_60 : Clause := .duty "车辆依法解除暂扣的" "交通运输综合行政执法机构" "书面通知当事人限期领取车辆"
theorem rule_1e792596ecdc_60 (f : Key → Fact) :
    evaluate check_1e792596ecdc_60 f = .opposed ↔ Opposed check_1e792596ecdc_60 f :=
  opposed_iff _ _
example : probes check_1e792596ecdc_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第三十二条（节选）　省邮政管理部门应当向社会公布快递业务经营许可的企业名单，并及时更新。
并列义务
-/
def check_8bdce6e75612_32 : Clause := .both "省邮政管理部门" "向社会公布快递业务经营许可的企业名单" "及时更新"
theorem rule_8bdce6e75612_32 (f : Key → Fact) :
    evaluate check_8bdce6e75612_32 f = .opposed ↔ Opposed check_8bdce6e75612_32 f :=
  opposed_iff _ _
example : probes check_8bdce6e75612_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文节选
第十二条（节选）　长城所在地县（市、区）和嘉峪关市人民政府应当建立本行政区域内的长城档案，并进行续补、完善。
并列义务
-/
def check_3652e865cf0c_12 : Clause := .both "长城所在地县（市、区）和嘉峪关市人民政府" "建立本行政区域内的长城档案" "进行续补、完善"
theorem rule_3652e865cf0c_12 (f : Key → Fact) :
    evaluate check_3652e865cf0c_12 f = .opposed ↔ Opposed check_3652e865cf0c_12 f :=
  opposed_iff _ _
example : probes check_3652e865cf0c_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第十六条（节选）　建设单位应当将有关建设情况报省人民政府地震工作主管部门备案，并接受其业务指导。
并列义务
-/
def check_6f8d478bc6cb_16 : Clause := .both "建设单位" "将有关建设情况报省人民政府地震工作主管部门备案" "接受其业务指导"
theorem rule_6f8d478bc6cb_16 (f : Key → Fact) :
    evaluate check_6f8d478bc6cb_16 f = .opposed ↔ Opposed check_6f8d478bc6cb_16 f :=
  opposed_iff _ _
example : probes check_6f8d478bc6cb_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第三十三条（节选）　确实无法避开的，应当采取符合建设工程使用功能要求和适应地震效应的抗震设防措施。
条件义务
-/
def check_6f8d478bc6cb_33 : Clause := .duty "确实无法避开的" "" "采取符合建设工程使用功能要求和适应地震效应的抗震设防措施"
theorem rule_6f8d478bc6cb_33 (f : Key → Fact) :
    evaluate check_6f8d478bc6cb_33 f = .opposed ↔ Opposed check_6f8d478bc6cb_33 f :=
  opposed_iff _ _
example : probes check_6f8d478bc6cb_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第五十三条（节选）　未认定为非物质文化遗产代表性项目保护单位、代表性传承人的，不得以保护单位、代表性传承人的名义开展传承、传播活动。
条件禁止
-/
def check_3ff8b573fae6_53 : Clause := .ban "未认定为非物质文化遗产代表性项目保护单位、代表性传承人的" "" "以保护单位、代表性传承人的名义开展传承、传播活动"
theorem rule_3ff8b573fae6_53 (f : Key → Fact) :
    evaluate check_3ff8b573fae6_53 f = .opposed ↔ Opposed check_3ff8b573fae6_53 f :=
  opposed_iff _ _
example : probes check_3ff8b573fae6_53 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第二十六条（节选）　需要引进外来生物物种的，应当按照国家有关法律法规的规定办理审批手续。
条件义务
-/
def check_32153ea0e1b6_26 : Clause := .duty "需要引进外来生物物种的" "" "按照国家有关法律法规的规定办理审批手续"
theorem rule_32153ea0e1b6_26 (f : Key → Fact) :
    evaluate check_32153ea0e1b6_26 f = .opposed ↔ Opposed check_32153ea0e1b6_26 f :=
  opposed_iff _ _
example : probes check_32153ea0e1b6_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第九条（节选）　食品小作坊、小经营店和小摊点申请人信息及登记事项发生变化的，应当在变化后十个工作日内向原登记部门申请办理变更登记。
条件义务
-/
def check_7331dedaea1a_9 : Clause := .duty "食品小作坊、小经营店和小摊点申请人信息及登记事项发生变化的" "" "在变化后十个工作日内向原登记部门申请办理变更登记"
theorem rule_7331dedaea1a_9 (f : Key → Fact) :
    evaluate check_7331dedaea1a_9 f = .opposed ↔ Opposed check_7331dedaea1a_9 f :=
  opposed_iff _ _
example : probes check_7331dedaea1a_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04209ad9a0a04
原文节选
第十三条（节选）　确需修改的，应当依照法律法规规定的规划编制程序批准、备案。
条件义务
-/
def check_49d6357abb60_13 : Clause := .duty "确需修改的" "" "依照法律法规规定的规划编制程序批准、备案"
theorem rule_49d6357abb60_13 (f : Key → Fact) :
    evaluate check_49d6357abb60_13 f = .opposed ↔ Opposed check_49d6357abb60_13 f :=
  opposed_iff _ _
example : probes check_49d6357abb60_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第九条（节选）　因修改风景名胜区规划对自然人、法人和非法人组织造成财产损失的，应当依法给予补偿。
条件义务
-/
def check_d24f97614274_9 : Clause := .duty "因修改风景名胜区规划对自然人、法人和非法人组织造成财产损失的" "" "依法给予补偿"
theorem rule_d24f97614274_9 (f : Key → Fact) :
    evaluate check_d24f97614274_9 f = .opposed ↔ Opposed check_d24f97614274_9 f :=
  opposed_iff _ _
example : probes check_d24f97614274_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第三十一条（节选）　从事生产建设活动造成水土流失的，应当按照国家规定的水土流失防治相关标准进行治理。
条件义务
-/
def check_480693c61ae8_31 : Clause := .duty "从事生产建设活动造成水土流失的" "" "按照国家规定的水土流失防治相关标准进行治理"
theorem rule_480693c61ae8_31 (f : Key → Fact) :
    evaluate check_480693c61ae8_31 f = .opposed ↔ Opposed check_480693c61ae8_31 f :=
  opposed_iff _ _
example : probes check_480693c61ae8_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
