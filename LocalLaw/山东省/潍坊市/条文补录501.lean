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

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文节选
第三十三条（节选）　重大会展活动结束后，举办单位应当及时向会展业主管部门提供有关统计数据。
阶段义务
-/
def check_f2fc287c1390_33 : Clause := .duty "重大会展活动结束后" "举办单位" "及时向会展业主管部门提供有关统计数据"
theorem rule_f2fc287c1390_33 (f : Key → Fact) :
    evaluate check_f2fc287c1390_33 f = .opposed ↔ Opposed check_f2fc287c1390_33 f :=
  opposed_iff _ _
example : probes check_f2fc287c1390_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第十二条（节选）　供热工程竣工后，工程建设单位应当依法组织竣工验收。
阶段义务
-/
def check_b895a1a5951d_12 : Clause := .duty "供热工程竣工后" "工程建设单位" "依法组织竣工验收"
theorem rule_b895a1a5951d_12 (f : Key → Fact) :
    evaluate check_b895a1a5951d_12 f = .opposed ↔ Opposed check_b895a1a5951d_12 f :=
  opposed_iff _ _
example : probes check_b895a1a5951d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第十条（节选）　编制地方立法规划和年度立法计划时，应当征求省人民代表大会常务委员会法制工作机构的意见。
阶段义务
-/
def check_644c50a64345_10 : Clause := .duty "编制地方立法规划和年度立法计划时" "" "征求省人民代表大会常务委员会法制工作机构的意见"
theorem rule_644c50a64345_10 (f : Key → Fact) :
    evaluate check_644c50a64345_10 f = .opposed ↔ Opposed check_644c50a64345_10 f :=
  opposed_iff _ _
example : probes check_644c50a64345_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第三十一条（节选）　常务委员会审议地方性法规案时，应当保证常务委员会组成人员和列席人大代表有足够的时间充分发表意见。
阶段义务
-/
def check_644c50a64345_31 : Clause := .duty "常务委员会审议地方性法规案时" "" "保证常务委员会组成人员和列席人大代表有足够的时间充分发表意见"
theorem rule_644c50a64345_31 (f : Key → Fact) :
    evaluate check_644c50a64345_31 f = .opposed ↔ Opposed check_644c50a64345_31 f :=
  opposed_iff _ _
example : probes check_644c50a64345_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第十六条（节选）　历史建筑、传统风貌建筑确定公布后，所在地县（市、区）人民政府应当建立保护档案。
阶段义务
-/
def check_25ca18dd5896_16 : Clause := .duty "历史建筑、传统风貌建筑确定公布后" "所在地县（市、区）人民政府" "建立保护档案"
theorem rule_25ca18dd5896_16 (f : Key → Fact) :
    evaluate check_25ca18dd5896_16 f = .opposed ↔ Opposed check_25ca18dd5896_16 f :=
  opposed_iff _ _
example : probes check_25ca18dd5896_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文节选
第十三条（节选）　石油化工以及生产、使用和储存挥发性有机溶剂的企业在计划开工和维修、检修、停工过程中，应当按照规定对生产装置系统的停运、倒空、清洗等环节实施挥发性有机物排放控制。
阶段义务
-/
def check_141d49870ee7_13 : Clause := .duty "石油化工以及生产、使用和储存挥发性有机溶剂的企业在计划开工和维修、检修、停工过程中" "" "按照规定对生产装置系统的停运、倒空、清洗等环节实施挥发性有机物排放控制"
theorem rule_141d49870ee7_13 (f : Key → Fact) :
    evaluate check_141d49870ee7_13 f = .opposed ↔ Opposed check_141d49870ee7_13 f :=
  opposed_iff _ _
example : probes check_141d49870ee7_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文节选
第十四条（节选）　任何单位和其他生产经营者在生产经营过程中，不得排放影响周边居民正常生活的有毒有害和异味气体。
阶段禁止
-/
def check_141d49870ee7_14 : Clause := .ban "任何单位和其他生产经营者在生产经营过程中" "" "排放影响周边居民正常生活的有毒有害和异味气体"
theorem rule_141d49870ee7_14 (f : Key → Fact) :
    evaluate check_141d49870ee7_14 f = .opposed ↔ Opposed check_141d49870ee7_14 f :=
  opposed_iff _ _
example : probes check_141d49870ee7_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1243f8c7421
原文节选
第六条（节选）　新建住宅区或者旧住宅区改造时，应当配套建设快递末端服务设施。
阶段义务
-/
def check_3b5399f23622_6 : Clause := .duty "新建住宅区或者旧住宅区改造时" "" "配套建设快递末端服务设施"
theorem rule_3b5399f23622_6 (f : Key → Fact) :
    evaluate check_3b5399f23622_6 f = .opposed ↔ Opposed check_3b5399f23622_6 f :=
  opposed_iff _ _
example : probes check_3b5399f23622_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第十一条（节选）　海洋牧场建设主体在项目竣工后，应当按照国家、省有关规定组织开展生态环境保护设施竣工验收工作。
阶段义务
-/
def check_ffb29b320ede_11 : Clause := .duty "海洋牧场建设主体在项目竣工后" "" "按照国家、省有关规定组织开展生态环境保护设施竣工验收工作"
theorem rule_ffb29b320ede_11 (f : Key → Fact) :
    evaluate check_ffb29b320ede_11 f = .opposed ↔ Opposed check_ffb29b320ede_11 f :=
  opposed_iff _ _
example : probes check_ffb29b320ede_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文节选
第十七条（节选）　建设单位在组织建设项目竣工验收时，应当将海绵城市建设实施情况纳入建设项目竣工验收内容。
阶段义务
-/
def check_4d56495935c9_17 : Clause := .duty "建设单位在组织建设项目竣工验收时" "" "将海绵城市建设实施情况纳入建设项目竣工验收内容"
theorem rule_4d56495935c9_17 (f : Key → Fact) :
    evaluate check_4d56495935c9_17 f = .opposed ↔ Opposed check_4d56495935c9_17 f :=
  opposed_iff _ _
example : probes check_4d56495935c9_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第十五条（节选）　审批服务部门在核发建设工程规划许可证时，应当将物业服务用房的位置和建筑面积在许可证的附件或者附图上载明。
阶段义务
-/
def check_979647aa11db_15 : Clause := .duty "审批服务部门在核发建设工程规划许可证时" "" "将物业服务用房的位置和建筑面积在许可证的附件或者附图上载明"
theorem rule_979647aa11db_15 (f : Key → Fact) :
    evaluate check_979647aa11db_15 f = .opposed ↔ Opposed check_979647aa11db_15 f :=
  opposed_iff _ _
example : probes check_979647aa11db_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第六十八条（节选）　专业经营单位对相关管线和设施设备进行维修、养护和更新时，业主、物业使用人和物业服务人应当予以配合。
阶段义务
-/
def check_979647aa11db_68 : Clause := .duty "专业经营单位对相关管线和设施设备进行维修、养护和更新时" "业主、物业使用人和物业服务人" "予以配合"
theorem rule_979647aa11db_68 (f : Key → Fact) :
    evaluate check_979647aa11db_68 f = .opposed ↔ Opposed check_979647aa11db_68 f :=
  opposed_iff _ _
example : probes check_979647aa11db_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第十二条（节选）　电梯交付使用前，电梯施工单位应当采取有效措施防止电梯被非施工人员使用。
阶段义务
-/
def check_fc4a37c559f5_12 : Clause := .duty "电梯交付使用前" "电梯施工单位" "采取有效措施防止电梯被非施工人员使用"
theorem rule_fc4a37c559f5_12 (f : Key → Fact) :
    evaluate check_fc4a37c559f5_12 f = .opposed ↔ Opposed check_fc4a37c559f5_12 f :=
  opposed_iff _ _
example : probes check_fc4a37c559f5_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第二十一条（节选）　电梯使用单位变更后，原电梯使用单位应当按照规定向新电梯使用单位移交电梯安全技术档案。
阶段义务
-/
def check_fc4a37c559f5_21 : Clause := .duty "电梯使用单位变更后" "原电梯使用单位" "按照规定向新电梯使用单位移交电梯安全技术档案"
theorem rule_fc4a37c559f5_21 (f : Key → Fact) :
    evaluate check_fc4a37c559f5_21 f = .opposed ↔ Opposed check_fc4a37c559f5_21 f :=
  opposed_iff _ _
example : probes check_fc4a37c559f5_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第二十二条（节选）　电梯维护保养单位在本市首次开展维护保养业务前，应当书面告知市特种设备安全监督管理部门。
阶段义务
-/
def check_fc4a37c559f5_22 : Clause := .duty "电梯维护保养单位在本市首次开展维护保养业务前" "" "书面告知市特种设备安全监督管理部门"
theorem rule_fc4a37c559f5_22 (f : Key → Fact) :
    evaluate check_fc4a37c559f5_22 f = .opposed ↔ Opposed check_fc4a37c559f5_22 f :=
  opposed_iff _ _
example : probes check_fc4a37c559f5_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第二十七条（节选）　电梯发生危及人身安全等紧急情况时，住房城乡建设等部门应当按照有关规定启动住宅专项维修资金应急使用程序。
阶段义务
-/
def check_fc4a37c559f5_27 : Clause := .duty "电梯发生危及人身安全等紧急情况时" "住房城乡建设等部门" "按照有关规定启动住宅专项维修资金应急使用程序"
theorem rule_fc4a37c559f5_27 (f : Key → Fact) :
    evaluate check_fc4a37c559f5_27 f = .opposed ↔ Opposed check_fc4a37c559f5_27 f :=
  opposed_iff _ _
example : probes check_fc4a37c559f5_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第三十三条（节选）　电梯检验检测机构在本市首次开展电梯检验检测工作前，应当书面告知市特种设备安全监督管理部门。
阶段义务
-/
def check_fc4a37c559f5_33 : Clause := .duty "电梯检验检测机构在本市首次开展电梯检验检测工作前" "" "书面告知市特种设备安全监督管理部门"
theorem rule_fc4a37c559f5_33 (f : Key → Fact) :
    evaluate check_fc4a37c559f5_33 f = .opposed ↔ Opposed check_fc4a37c559f5_33 f :=
  opposed_iff _ _
example : probes check_fc4a37c559f5_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第二十八条（节选）　民政、交通运输、文化和旅游等行政主管部门制作辖区地图、命名道路和交通站点、设置旅游交通标志和设施标牌时，应当结合实际包含红色文化资源相关内容。
阶段义务
-/
def check_0aed0c475d80_28 : Clause := .duty "民政、交通运输、文化和旅游等行政主管部门制作辖区地图、命名道路和交通站点、设置旅游交通标志和设施标牌时" "" "结合实际包含红色文化资源相关内容"
theorem rule_0aed0c475d80_28 (f : Key → Fact) :
    evaluate check_0aed0c475d80_28 f = .opposed ↔ Opposed check_0aed0c475d80_28 f :=
  opposed_iff _ _
example : probes check_0aed0c475d80_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第四十五条（节选）　能见度小于五十米时，应当从最近的出口驶离。
阶段义务
-/
def check_3b38080ff161_45 : Clause := .duty "能见度小于五十米时" "" "从最近的出口驶离"
theorem rule_3b38080ff161_45 (f : Key → Fact) :
    evaluate check_3b38080ff161_45 f = .opposed ↔ Opposed check_3b38080ff161_45 f :=
  opposed_iff _ _
example : probes check_3b38080ff161_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第五十三条（节选）　家禽、家畜以及宠物在道路上通行时，应当由动物饲养人或者管理人看管。
阶段义务
-/
def check_3b38080ff161_53 : Clause := .duty "家禽、家畜以及宠物在道路上通行时" "" "由动物饲养人或者管理人看管"
theorem rule_3b38080ff161_53 (f : Key → Fact) :
    evaluate check_3b38080ff161_53 f = .opposed ↔ Opposed check_3b38080ff161_53 f :=
  opposed_iff _ _
example : probes check_3b38080ff161_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市防汛抗旱规定》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073327ca4efd
原文节选
第三条（节选）　发展改革、自然资源和规划、住房城乡建设、城市管理、交通运输、水行政、农业农村、气象等部门和机构在编制有关规划时，应当将防汛抗旱工程和非工程措施纳入规划内容。
阶段义务
-/
def check_a186eceadbeb_3 : Clause := .duty "发展改革、自然资源和规划、住房城乡建设、城市管理、交通运输、水行政、农业农村、气象等部门和机构在编制有关规划时" "" "将防汛抗旱工程和非工程措施纳入规划内容"
theorem rule_a186eceadbeb_3 (f : Key → Fact) :
    evaluate check_a186eceadbeb_3 f = .opposed ↔ Opposed check_a186eceadbeb_3 f :=
  opposed_iff _ _
example : probes check_a186eceadbeb_3 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市防汛抗旱规定》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073327ca4efd
原文节选
第九条（节选）　灾害发生后，受灾地区人民政府应当及时协调相关保险公司依法做好理赔工作。
阶段义务
-/
def check_a186eceadbeb_9 : Clause := .duty "灾害发生后" "受灾地区人民政府" "及时协调相关保险公司依法做好理赔工作"
theorem rule_a186eceadbeb_9 (f : Key → Fact) :
    evaluate check_a186eceadbeb_9 f = .opposed ↔ Opposed check_a186eceadbeb_9 f :=
  opposed_iff _ _
example : probes check_a186eceadbeb_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第九条（节选）　青州历史文化名城保护规划、历史文化街区保护规划在按照规定报送批准前，应当报请青州市人民代表大会或者其常务委员会审议通过。
阶段义务
-/
def check_b4d17d614b45_9 : Clause := .duty "青州历史文化名城保护规划、历史文化街区保护规划在按照规定报送批准前" "" "报请青州市人民代表大会或者其常务委员会审议通过"
theorem rule_b4d17d614b45_9 (f : Key → Fact) :
    evaluate check_b4d17d614b45_9 f = .opposed ↔ Opposed check_b4d17d614b45_9 f :=
  opposed_iff _ _
example : probes check_b4d17d614b45_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第十九条（节选）　有关部门批准建设方案前，应当征求青州古城保护管理机构的意见。
阶段义务
-/
def check_b4d17d614b45_19 : Clause := .duty "有关部门批准建设方案前" "" "征求青州古城保护管理机构的意见"
theorem rule_b4d17d614b45_19 (f : Key → Fact) :
    evaluate check_b4d17d614b45_19 f = .opposed ↔ Opposed check_b4d17d614b45_19 f :=
  opposed_iff _ _
example : probes check_b4d17d614b45_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
