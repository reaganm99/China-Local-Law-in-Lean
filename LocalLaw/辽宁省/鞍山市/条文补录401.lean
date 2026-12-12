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

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第十二条（节选）　规章实施满两年需要继续实施规章规定的行政措施的，市人民政府应当提请市人民代表大会或者常务委员会制定地方性法规。
条件义务
-/
def check_f9df89fcc933_12 : Clause := .duty "规章实施满两年需要继续实施规章规定的行政措施的" "市人民政府" "提请市人民代表大会或者常务委员会制定地方性法规"
theorem rule_f9df89fcc933_12 (f : Key → Fact) :
    evaluate check_f9df89fcc933_12 f = .opposed ↔ Opposed check_f9df89fcc933_12 f :=
  opposed_iff _ _
example : probes check_f9df89fcc933_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第三十六条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_f9df89fcc933_36 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_f9df89fcc933_36 (f : Key → Fact) :
    evaluate check_f9df89fcc933_36 f = .opposed ↔ Opposed check_f9df89fcc933_36 f :=
  opposed_iff _ _
example : probes check_f9df89fcc933_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第六十九条（节选）　有关单位未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_f9df89fcc933_69 : Clause := .duty "有关单位未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_f9df89fcc933_69 (f : Key → Fact) :
    evaluate check_f9df89fcc933_69 f = .opposed ↔ Opposed check_f9df89fcc933_69 f :=
  opposed_iff _ _
example : probes check_f9df89fcc933_69 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第二十二条（节选）　政务服务事项发生变更的，应当同步更新。
条件义务
-/
def check_0935029951d5_22 : Clause := .duty "政务服务事项发生变更的" "" "同步更新"
theorem rule_0935029951d5_22 (f : Key → Fact) :
    evaluate check_0935029951d5_22 f = .opposed ↔ Opposed check_0935029951d5_22 f :=
  opposed_iff _ _
example : probes check_0935029951d5_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第三十六条（节选）　发现存在妨碍市场公平竞争、侵害市场主体合法权益情形的，应当及时修改或者废止。
条件义务
-/
def check_0935029951d5_36 : Clause := .duty "发现存在妨碍市场公平竞争、侵害市场主体合法权益情形的" "" "及时修改或者废止"
theorem rule_0935029951d5_36 (f : Key → Fact) :
    evaluate check_0935029951d5_36 f = .opposed ↔ Opposed check_0935029951d5_36 f :=
  opposed_iff _ _
example : probes check_0935029951d5_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第二十三条（节选）　中小企业依法申请国内外发明专利并拥有自主知识产权的，有关行政管理部门应当给予指导和按照国家有关规定给予资金支持。
条件义务
-/
def check_0463d0d9bf6c_23 : Clause := .duty "中小企业依法申请国内外发明专利并拥有自主知识产权的" "有关行政管理部门" "给予指导和按照国家有关规定给予资金支持"
theorem rule_0463d0d9bf6c_23 (f : Key → Fact) :
    evaluate check_0463d0d9bf6c_23 f = .opposed ↔ Opposed check_0463d0d9bf6c_23 f :=
  opposed_iff _ _
example : probes check_0463d0d9bf6c_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文节选
第十三条（节选）　口头申请的，调解组织应当当场记录申请人基本情况、申请调解的争议事项、理由和时间。
条件义务
-/
def check_64ea01b7d744_13 : Clause := .duty "口头申请的" "调解组织" "当场记录申请人基本情况、申请调解的争议事项、理由和时间"
theorem rule_64ea01b7d744_13 (f : Key → Fact) :
    evaluate check_64ea01b7d744_13 f = .opposed ↔ Opposed check_64ea01b7d744_13 f :=
  opposed_iff _ _
example : probes check_64ea01b7d744_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文节选
第二十五条（节选）　经调解达成协议的，应当制作调解协议书。
条件义务
-/
def check_64ea01b7d744_25 : Clause := .duty "经调解达成协议的" "" "制作调解协议书"
theorem rule_64ea01b7d744_25 (f : Key → Fact) :
    evaluate check_64ea01b7d744_25 f = .opposed ↔ Opposed check_64ea01b7d744_25 f :=
  opposed_iff _ _
example : probes check_64ea01b7d744_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文节选
第十一条（节选）　变更古树名木养护责任人的，应当重新签订养护责任书。
条件义务
-/
def check_9f8125b16bc6_11 : Clause := .duty "变更古树名木养护责任人的" "" "重新签订养护责任书"
theorem rule_9f8125b16bc6_11 (f : Key → Fact) :
    evaluate check_9f8125b16bc6_11 f = .opposed ↔ Opposed check_9f8125b16bc6_11 f :=
  opposed_iff _ _
example : probes check_9f8125b16bc6_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文节选
第十四条（节选）　未经市古树名木保护主管部门核实注销的，养护责任人不得擅自处理。
条件禁止
-/
def check_9f8125b16bc6_14 : Clause := .ban "未经市古树名木保护主管部门核实注销的" "养护责任人" "擅自处理"
theorem rule_9f8125b16bc6_14 (f : Key → Fact) :
    evaluate check_9f8125b16bc6_14 f = .opposed ↔ Opposed check_9f8125b16bc6_14 f :=
  opposed_iff _ _
example : probes check_9f8125b16bc6_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文节选
第七条（节选）　市交通运输主管部门应当对接轨工作予以指导和协调，并对地方铁路建设工程质量的法律、法规和强制标准执行情况实施监督检查。
并列义务
-/
def check_cb0a7a86f671_7 : Clause := .both "市交通运输主管部门" "对接轨工作予以指导和协调" "对地方铁路建设工程质量的法律、法规和强制标准执行情况实施监督检查"
theorem rule_cb0a7a86f671_7 (f : Key → Fact) :
    evaluate check_cb0a7a86f671_7 f = .opposed ↔ Opposed check_cb0a7a86f671_7 f :=
  opposed_iff _ _
example : probes check_cb0a7a86f671_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文节选
第九条（节选）　线路使用权发生转移的，使用单位应当按照约定履行维修、更新改造责任。
条件义务
-/
def check_cb0a7a86f671_9 : Clause := .duty "线路使用权发生转移的" "使用单位" "按照约定履行维修、更新改造责任"
theorem rule_cb0a7a86f671_9 (f : Key → Fact) :
    evaluate check_cb0a7a86f671_9 f = .opposed ↔ Opposed check_cb0a7a86f671_9 f :=
  opposed_iff _ _
example : probes check_cb0a7a86f671_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文节选
第十二条（节选）　铁路专用线停止使用六个月以上的，产权单位或者使用单位应当书面告知市交通运输主管部门。
条件义务
-/
def check_cb0a7a86f671_12 : Clause := .duty "铁路专用线停止使用六个月以上的" "产权单位或者使用单位" "书面告知市交通运输主管部门"
theorem rule_cb0a7a86f671_12 (f : Key → Fact) :
    evaluate check_cb0a7a86f671_12 f = .opposed ↔ Opposed check_cb0a7a86f671_12 f :=
  opposed_iff _ _
example : probes check_cb0a7a86f671_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第十四条（节选）　本市以外的城乡规划编制单位承担本市行政区域内编制任务的，应当向市、县（市）城乡规划主管部门备案。
条件义务
-/
def check_57c46b0142f8_14 : Clause := .duty "本市以外的城乡规划编制单位承担本市行政区域内编制任务的" "" "向市、县（市）城乡规划主管部门备案"
theorem rule_57c46b0142f8_14 (f : Key → Fact) :
    evaluate check_57c46b0142f8_14 f = .opposed ↔ Opposed check_57c46b0142f8_14 f :=
  opposed_iff _ _
example : probes check_57c46b0142f8_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第三十七条（节选）　申请变更建设单位名称的，应当提供有关合同和发改、土地、工商行政管理等主管部门出具的证明文件。
条件义务
-/
def check_57c46b0142f8_37 : Clause := .duty "申请变更建设单位名称的" "" "提供有关合同和发改、土地、工商行政管理等主管部门出具的证明文件"
theorem rule_57c46b0142f8_37 (f : Key → Fact) :
    evaluate check_57c46b0142f8_37 f = .opposed ↔ Opposed check_57c46b0142f8_37 f :=
  opposed_iff _ _
example : probes check_57c46b0142f8_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第五十八条（节选）　建设单位（个人）的建设工程对公民、法人和其他组织的合法权益造成损害的，应当依法承担相应的民事责任。
条件义务
-/
def check_57c46b0142f8_58 : Clause := .duty "建设单位（个人）的建设工程对公民、法人和其他组织的合法权益造成损害的" "" "依法承担相应的民事责任"
theorem rule_57c46b0142f8_58 (f : Key → Fact) :
    evaluate check_57c46b0142f8_58 f = .opposed ↔ Opposed check_57c46b0142f8_58 f :=
  opposed_iff _ _
example : probes check_57c46b0142f8_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第七条（节选）　供热工程未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_320040013689_7 : Clause := .ban "供热工程未经验收或者验收不合格的" "" "投入使用"
theorem rule_320040013689_7 (f : Key → Fact) :
    evaluate check_320040013689_7 f = .opposed ↔ Opposed check_320040013689_7 f :=
  opposed_iff _ _
example : probes check_320040013689_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第九条（节选）　新建、扩建、改建建筑增加供热面积的，建设单位应当按照国家有关规定缴纳城市基础设施配套费。
条件义务
-/
def check_320040013689_9 : Clause := .duty "新建、扩建、改建建筑增加供热面积的" "建设单位" "按照国家有关规定缴纳城市基础设施配套费"
theorem rule_320040013689_9 (f : Key → Fact) :
    evaluate check_320040013689_9 f = .opposed ↔ Opposed check_320040013689_9 f :=
  opposed_iff _ _
example : probes check_320040013689_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第十七条（节选）　已办理暂停供热的用户需要恢复供热的，应当在当年供热期开始前或者按照供用热合同的约定及时交纳热费。
条件义务
-/
def check_320040013689_17 : Clause := .duty "已办理暂停供热的用户需要恢复供热的" "" "在当年供热期开始前或者按照供用热合同的约定及时交纳热费"
theorem rule_320040013689_17 (f : Key → Fact) :
    evaluate check_320040013689_17 f = .opposed ↔ Opposed check_320040013689_17 f :=
  opposed_iff _ _
example : probes check_320040013689_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第二十七条（节选）　因供热设施维护、改造给有关单位和个人造成损失的，供热单位应当给予赔偿。
条件义务
-/
def check_320040013689_27 : Clause := .duty "因供热设施维护、改造给有关单位和个人造成损失的" "供热单位" "给予赔偿"
theorem rule_320040013689_27 (f : Key → Fact) :
    evaluate check_320040013689_27 f = .opposed ↔ Opposed check_320040013689_27 f :=
  opposed_iff _ _
example : probes check_320040013689_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第十条（节选）　经鉴定为危险房屋的，房屋所有人必须按照鉴定机构的处理意见及时加固或者修缮治理。
条件义务
-/
def check_0b7d940cc60a_10 : Clause := .duty "经鉴定为危险房屋的" "房屋所有人" "按照鉴定机构的处理意见及时加固或者修缮治理"
theorem rule_0b7d940cc60a_10 (f : Key → Fact) :
    evaluate check_0b7d940cc60a_10 f = .opposed ↔ Opposed check_0b7d940cc60a_10 f :=
  opposed_iff _ _
example : probes check_0b7d940cc60a_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文节选
第十四条（节选）　挖掘城市道路的，应当交纳城市道路挖掘修复费。
条件义务
-/
def check_b94fc1686d07_14 : Clause := .duty "挖掘城市道路的" "" "交纳城市道路挖掘修复费"
theorem rule_b94fc1686d07_14 (f : Key → Fact) :
    evaluate check_b94fc1686d07_14 f = .opposed ↔ Opposed check_b94fc1686d07_14 f :=
  opposed_iff _ _
example : probes check_b94fc1686d07_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文节选
第二十七条（节选）　挖掘单位因施工损坏道路附属设施、地下管线设施的，应当承担赔偿责任。
条件义务
-/
def check_b94fc1686d07_27 : Clause := .duty "挖掘单位因施工损坏道路附属设施、地下管线设施的" "" "承担赔偿责任"
theorem rule_b94fc1686d07_27 (f : Key → Fact) :
    evaluate check_b94fc1686d07_27 f = .opposed ↔ Opposed check_b94fc1686d07_27 f :=
  opposed_iff _ _
example : probes check_b94fc1686d07_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第五条（节选）　燃气经营者应当对燃气供应安全负责，并加强对燃气使用安全的服务指导和技术保障。
并列义务
-/
def check_8474f0cee302_5 : Clause := .both "燃气经营者" "对燃气供应安全负责" "加强对燃气使用安全的服务指导和技术保障"
theorem rule_8474f0cee302_5 (f : Key → Fact) :
    evaluate check_8474f0cee302_5 f = .opposed ↔ Opposed check_8474f0cee302_5 f :=
  opposed_iff _ _
example : probes check_8474f0cee302_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第二十一条（节选）　核发燃气经营许可证的部门作出准予燃气许可决定的，应当依法公开。
条件义务
-/
def check_8474f0cee302_21 : Clause := .duty "核发燃气经营许可证的部门作出准予燃气许可决定的" "" "依法公开"
theorem rule_8474f0cee302_21 (f : Key → Fact) :
    evaluate check_8474f0cee302_21 f = .opposed ↔ Opposed check_8474f0cee302_21 f :=
  opposed_iff _ _
example : probes check_8474f0cee302_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第三十四条（节选）　燃气用户需要更名、过户、销户的，应当到燃气经营者办理相应手续并结清燃气费。
条件义务
-/
def check_8474f0cee302_34 : Clause := .duty "燃气用户需要更名、过户、销户的" "" "到燃气经营者办理相应手续并结清燃气费"
theorem rule_8474f0cee302_34 (f : Key → Fact) :
    evaluate check_8474f0cee302_34 f = .opposed ↔ Opposed check_8474f0cee302_34 f :=
  opposed_iff _ _
example : probes check_8474f0cee302_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第三十九条（节选）　管道燃气用户需要安装、改装、迁移、拆除室内燃气设施的，应当委托具有相应资质的企业或者燃气经营者实施作业。
条件义务
-/
def check_8474f0cee302_39 : Clause := .duty "管道燃气用户需要安装、改装、迁移、拆除室内燃气设施的" "" "委托具有相应资质的企业或者燃气经营者实施作业"
theorem rule_8474f0cee302_39 (f : Key → Fact) :
    evaluate check_8474f0cee302_39 f = .opposed ↔ Opposed check_8474f0cee302_39 f :=
  opposed_iff _ _
example : probes check_8474f0cee302_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第四十九条（节选）　建设工程施工范围内有地下燃气管线等重要燃气设施的，建设单位应当会同施工单位与管道燃气经营者共同制定燃气设施保护方案。
条件义务
-/
def check_8474f0cee302_49 : Clause := .duty "建设工程施工范围内有地下燃气管线等重要燃气设施的" "建设单位" "会同施工单位与管道燃气经营者共同制定燃气设施保护方案"
theorem rule_8474f0cee302_49 (f : Key → Fact) :
    evaluate check_8474f0cee302_49 f = .opposed ↔ Opposed check_8474f0cee302_49 f :=
  opposed_iff _ _
example : probes check_8474f0cee302_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第九条（节选）　各级人民政府应当定期组织检查、督促绿地系统规划的落实，并接受公众监督。
并列义务
-/
def check_b6151985deb4_9 : Clause := .both "各级人民政府" "定期组织检查、督促绿地系统规划的落实" "接受公众监督"
theorem rule_b6151985deb4_9 (f : Key → Fact) :
    evaluate check_b6151985deb4_9 f = .opposed ↔ Opposed check_b6151985deb4_9 f :=
  opposed_iff _ _
example : probes check_b6151985deb4_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第十一条（节选）　因调整绿线减少规划绿地的，应当落实新的规划绿地。
条件义务
-/
def check_b6151985deb4_11 : Clause := .duty "因调整绿线减少规划绿地的" "" "落实新的规划绿地"
theorem rule_b6151985deb4_11 (f : Key → Fact) :
    evaluate check_b6151985deb4_11 f = .opposed ↔ Opposed check_b6151985deb4_11 f :=
  opposed_iff _ _
example : probes check_b6151985deb4_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第二十四条（节选）　市、县（市）区城镇绿化行政主管部门应当对绿地养护和管理责任单位履行养护管理责任情况进行监督，并给予技术指导。
并列义务
-/
def check_b6151985deb4_24 : Clause := .both "市、县（市）区城镇绿化行政主管部门" "对绿地养护和管理责任单位履行养护管理责任情况进行监督" "给予技术指导"
theorem rule_b6151985deb4_24 (f : Key → Fact) :
    evaluate check_b6151985deb4_24 f = .opposed ↔ Opposed check_b6151985deb4_24 f :=
  opposed_iff _ _
example : probes check_b6151985deb4_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第三十四条（节选）　未达到标准的，应当予以补植。
条件义务
-/
def check_b6151985deb4_34 : Clause := .duty "未达到标准的" "" "予以补植"
theorem rule_b6151985deb4_34 (f : Key → Fact) :
    evaluate check_b6151985deb4_34 f = .opposed ↔ Opposed check_b6151985deb4_34 f :=
  opposed_iff _ _
example : probes check_b6151985deb4_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第八条（节选）　建设项目的环境影响评价报告书或者报告表未经法律规定的审批部门审查或者审查后未予批准的，建设单位不得开工建设。
条件禁止
-/
def check_61235a447140_8 : Clause := .ban "建设项目的环境影响评价报告书或者报告表未经法律规定的审批部门审查或者审查后未予批准的" "建设单位" "开工建设"
theorem rule_61235a447140_8 (f : Key → Fact) :
    evaluate check_61235a447140_8 f = .opposed ↔ Opposed check_61235a447140_8 f :=
  opposed_iff _ _
example : probes check_61235a447140_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第三十八条（节选）　有关企业事业单位应当根据重污染天气应急预案的要求编制重污染天气应急响应操作方案，并按照规定执行相应的应急措施。
并列义务
-/
def check_61235a447140_38 : Clause := .both "有关企业事业单位" "根据重污染天气应急预案的要求编制重污染天气应急响应操作方案" "按照规定执行相应的应急措施"
theorem rule_61235a447140_38 (f : Key → Fact) :
    evaluate check_61235a447140_38 f = .opposed ↔ Opposed check_61235a447140_38 f :=
  opposed_iff _ _
example : probes check_61235a447140_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
原文节选
第十一条（节选）　对恶意扰乱热线工作秩序的，应当将线索移送公安机关依法处理。
条件义务
-/
def check_91d11344c4e4_11 : Clause := .duty "对恶意扰乱热线工作秩序的" "" "将线索移送公安机关依法处理"
theorem rule_91d11344c4e4_11 (f : Key → Fact) :
    evaluate check_91d11344c4e4_11 f = .opposed ↔ Opposed check_91d11344c4e4_11 f :=
  opposed_iff _ _
example : probes check_91d11344c4e4_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第四十五条（节选）　市、县（市）区精神文明建设指导委员会办事部门应当开展社会文明程度监测工作，并对文明村镇、文明单位、文明家庭、文明校园进行考核。
并列义务
-/
def check_b1296230f444_45 : Clause := .both "市、县（市）区精神文明建设指导委员会办事部门" "开展社会文明程度监测工作" "对文明村镇、文明单位、文明家庭、文明校园进行考核"
theorem rule_b1296230f444_45 (f : Key → Fact) :
    evaluate check_b1296230f444_45 f = .opposed ↔ Opposed check_b1296230f444_45 f :=
  opposed_iff _ _
example : probes check_b1296230f444_45 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第十五条（节选）　市、县（市）气象主管机构应当加强对雷电灾害防御工作的组织管理，并会同有关部门指导对可能遭受雷击的建筑物、构筑物和其他设施安装的雷电灾害防护装置的检测工作。
并列义务
-/
def check_7edc535ebdf6_15 : Clause := .both "市、县（市）气象主管机构" "加强对雷电灾害防御工作的组织管理" "会同有关部门指导对可能遭受雷击的建筑物、构筑物和其他设施安装的雷电灾害防护装置的检测工作"
theorem rule_7edc535ebdf6_15 (f : Key → Fact) :
    evaluate check_7edc535ebdf6_15 f = .opposed ↔ Opposed check_7edc535ebdf6_15 f :=
  opposed_iff _ _
example : probes check_7edc535ebdf6_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第二十二条（节选）　市、县（市）区人民政府应当建立以气象灾害预警为先导的部门应急联动机制和社会响应机制，并将气象灾害应对处置纳入本级突发事件应急指挥体系。
并列义务
-/
def check_7edc535ebdf6_22 : Clause := .both "市、县（市）区人民政府" "建立以气象灾害预警为先导的部门应急联动机制和社会响应机制" "将气象灾害应对处置纳入本级突发事件应急指挥体系"
theorem rule_7edc535ebdf6_22 (f : Key → Fact) :
    evaluate check_7edc535ebdf6_22 f = .opposed ↔ Opposed check_7edc535ebdf6_22 f :=
  opposed_iff _ _
example : probes check_7edc535ebdf6_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8d1762012fd
原文节选
第十条（节选）　因重大自然灾害等情况造成水土流失的，市水行政主管部门应当及时组织开展水土流失调查。
条件义务
-/
def check_bb56fd22be1f_10 : Clause := .duty "因重大自然灾害等情况造成水土流失的" "市水行政主管部门" "及时组织开展水土流失调查"
theorem rule_bb56fd22be1f_10 (f : Key → Fact) :
    evaluate check_bb56fd22be1f_10 f = .opposed ↔ Opposed check_bb56fd22be1f_10 f :=
  opposed_iff _ _
example : probes check_bb56fd22be1f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第二十八条（节选）　未经承接查验的，不得交付使用。
条件禁止
-/
def check_88c5a80c8c16_28 : Clause := .ban "未经承接查验的" "" "交付使用"
theorem rule_88c5a80c8c16_28 (f : Key → Fact) :
    evaluate check_88c5a80c8c16_28 f = .opposed ↔ Opposed check_88c5a80c8c16_28 f :=
  opposed_iff _ _
example : probes check_88c5a80c8c16_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第十九条（节选）　快递企业在本市开展经营活动的，应当使用电子运单和环保箱（袋）、环保胶带等环保包装。
条件义务
-/
def check_6b4fdfd03549_19 : Clause := .duty "快递企业在本市开展经营活动的" "" "使用电子运单和环保箱（袋）、环保胶带等环保包装"
theorem rule_6b4fdfd03549_19 (f : Key → Fact) :
    evaluate check_6b4fdfd03549_19 f = .opposed ↔ Opposed check_6b4fdfd03549_19 f :=
  opposed_iff _ _
example : probes check_6b4fdfd03549_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文节选
第十一条（节选）　确需修改的，应当报请原批准机关批准。
条件义务
-/
def check_4e0bb8463de4_11 : Clause := .duty "确需修改的" "" "报请原批准机关批准"
theorem rule_4e0bb8463de4_11 (f : Key → Fact) :
    evaluate check_4e0bb8463de4_11 f = .opposed ↔ Opposed check_4e0bb8463de4_11 f :=
  opposed_iff _ _
example : probes check_4e0bb8463de4_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文节选
第十二条（节选）　采矿权人需要变更矿区范围、开采矿种和方式、企业名称、生产规模以及经批准转让采矿权等事项的，必须向有相关审批权限的登记管理机关办理变更登记手续。
条件义务
-/
def check_4e0bb8463de4_12 : Clause := .duty "采矿权人需要变更矿区范围、开采矿种和方式、企业名称、生产规模以及经批准转让采矿权等事项的" "" "向有相关审批权限的登记管理机关办理变更登记手续"
theorem rule_4e0bb8463de4_12 (f : Key → Fact) :
    evaluate check_4e0bb8463de4_12 f = .opposed ↔ Opposed check_4e0bb8463de4_12 f :=
  opposed_iff _ _
example : probes check_4e0bb8463de4_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文节选
第十三条（节选）　勘查、开采矿产资源需要占用、使用土地的，应当依照有关法律、法规的规定办理用地手续。
条件义务
-/
def check_4e0bb8463de4_13 : Clause := .duty "勘查、开采矿产资源需要占用、使用土地的" "" "依照有关法律、法规的规定办理用地手续"
theorem rule_4e0bb8463de4_13 (f : Key → Fact) :
    evaluate check_4e0bb8463de4_13 f = .opposed ↔ Opposed check_4e0bb8463de4_13 f :=
  opposed_iff _ _
example : probes check_4e0bb8463de4_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第三十八条（节选）　有关部门和用人单位应当为高层次创新人才提供良好的工作、生活条件，并对其从事科学技术研究开发的项目给予优先扶持。
并列义务
-/
def check_fa3276c16b72_38 : Clause := .both "有关部门和用人单位" "为高层次创新人才提供良好的工作、生活条件" "对其从事科学技术研究开发的项目给予优先扶持"
theorem rule_fa3276c16b72_38 (f : Key → Fact) :
    evaluate check_fa3276c16b72_38 f = .opposed ↔ Opposed check_fa3276c16b72_38 f :=
  opposed_iff _ _
example : probes check_fa3276c16b72_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山市预防和制止家庭暴力办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280965474b47
原文节选
第三条（节选）　各级人民政府应当将预防和制止家庭暴力工作列入法制宣传教育工作规划，并纳入社会治安综合治理范围。
并列义务
-/
def check_0fa431ffb03e_3 : Clause := .both "各级人民政府" "将预防和制止家庭暴力工作列入法制宣传教育工作规划" "纳入社会治安综合治理范围"
theorem rule_0fa431ffb03e_3 (f : Key → Fact) :
    evaluate check_0fa431ffb03e_3 f = .opposed ↔ Opposed check_0fa431ffb03e_3 f :=
  opposed_iff _ _
example : probes check_0fa431ffb03e_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文节选
第六条（节选）　确需调整和变更的，应当按照原审批程序办理。
条件义务
-/
def check_f9b6e26766b2_6 : Clause := .duty "确需调整和变更的" "" "按照原审批程序办理"
theorem rule_f9b6e26766b2_6 (f : Key → Fact) :
    evaluate check_f9b6e26766b2_6 f = .opposed ↔ Opposed check_f9b6e26766b2_6 f :=
  opposed_iff _ _
example : probes check_f9b6e26766b2_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文节选
第十四条（节选）　因科研、教学需要采集标本的，应当在规定的地点限量采集。
条件义务
-/
def check_f9b6e26766b2_14 : Clause := .duty "因科研、教学需要采集标本的" "" "在规定的地点限量采集"
theorem rule_f9b6e26766b2_14 (f : Key → Fact) :
    evaluate check_f9b6e26766b2_14 f = .opposed ↔ Opposed check_f9b6e26766b2_14 f :=
  opposed_iff _ _
example : probes check_f9b6e26766b2_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
