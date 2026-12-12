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

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第三十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_3fd52927ae36_37 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_3fd52927ae36_37 (f : Key → Fact) :
    evaluate check_3fd52927ae36_37 f = .opposed ↔ Opposed check_3fd52927ae36_37 f :=
  opposed_iff _ _
example : probes check_3fd52927ae36_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第四十五条（节选）　对有关的专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见没有采纳的，应当向其反馈。
条件义务
-/
def check_3fd52927ae36_45 : Clause := .duty "对有关的专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见没有采纳的" "" "向其反馈"
theorem rule_3fd52927ae36_45 (f : Key → Fact) :
    evaluate check_3fd52927ae36_45 f = .opposed ↔ Opposed check_3fd52927ae36_45 f :=
  opposed_iff _ _
example : probes check_3fd52927ae36_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第六十四条（节选）　地方性法规被修改的，应当公布新的法规文本。
条件义务
-/
def check_3fd52927ae36_64 : Clause := .duty "地方性法规被修改的" "" "公布新的法规文本"
theorem rule_3fd52927ae36_64 (f : Key → Fact) :
    evaluate check_3fd52927ae36_64 f = .opposed ↔ Opposed check_3fd52927ae36_64 f :=
  opposed_iff _ _
example : probes check_3fd52927ae36_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第七十二条（节选）　有关机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_3fd52927ae36_72 : Clause := .duty "有关机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_3fd52927ae36_72 (f : Key → Fact) :
    evaluate check_3fd52927ae36_72 f = .opposed ↔ Opposed check_3fd52927ae36_72 f :=
  opposed_iff _ _
example : probes check_3fd52927ae36_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文节选
第二十九条（节选）　因实施预保护对单位或者个人的合法权益造成损害的，应当给予补偿。
条件义务
-/
def check_0e2108622560_29 : Clause := .duty "因实施预保护对单位或者个人的合法权益造成损害的" "" "给予补偿"
theorem rule_0e2108622560_29 (f : Key → Fact) :
    evaluate check_0e2108622560_29 f = .opposed ↔ Opposed check_0e2108622560_29 f :=
  opposed_iff _ _
example : probes check_0e2108622560_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第八条（节选）　县级以上市容和环境卫生行政主管部门应当及时依法对投诉、举报事项进行处理，并为投诉人、举报人保密。
并列义务
-/
def check_d5a316941c3b_8 : Clause := .both "县级以上市容和环境卫生行政主管部门" "及时依法对投诉、举报事项进行处理" "为投诉人、举报人保密"
theorem rule_d5a316941c3b_8 (f : Key → Fact) :
    evaluate check_d5a316941c3b_8 f = .opposed ↔ Opposed check_d5a316941c3b_8 f :=
  opposed_iff _ _
example : probes check_d5a316941c3b_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第十四条（节选）　责任人发现市容和环境卫生责任区内市政公用设施、市政绿化植物以及其他单位或者个人所有的设备、设施存在倒塌、损坏、污浊、腐蚀、陈旧等不符合城市容貌标准或者环境卫生标准的情形的，应当及时报告相关行政主管部门。
条件义务
-/
def check_d5a316941c3b_14 : Clause := .duty "责任人发现市容和环境卫生责任区内市政公用设施、市政绿化植物以及其他单位或者个人所有的设备、设施存在倒塌、损坏、污浊、腐蚀、陈旧等不符合城市容貌标准或者环境卫生标准的情形的" "" "及时报告相关行政主管部门"
theorem rule_d5a316941c3b_14 (f : Key → Fact) :
    evaluate check_d5a316941c3b_14 f = .opposed ↔ Opposed check_d5a316941c3b_14 f :=
  opposed_iff _ _
example : probes check_d5a316941c3b_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第十七条（节选）　建筑物设置的护栏、防盗网、空调设备托架、公用电视接收系统等设施不符合城市容貌标准的，应当逐步改装。
条件义务
-/
def check_d5a316941c3b_17 : Clause := .duty "建筑物设置的护栏、防盗网、空调设备托架、公用电视接收系统等设施不符合城市容貌标准的" "" "逐步改装"
theorem rule_d5a316941c3b_17 (f : Key → Fact) :
    evaluate check_d5a316941c3b_17 f = .opposed ↔ Opposed check_d5a316941c3b_17 f :=
  opposed_iff _ _
example : probes check_d5a316941c3b_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第二十条（节选）　出现破损、锈蚀、脱落、移位的，所有人或者管理人应当及时维修。
条件义务
-/
def check_d5a316941c3b_20 : Clause := .duty "出现破损、锈蚀、脱落、移位的" "所有人或者管理人" "及时维修"
theorem rule_d5a316941c3b_20 (f : Key → Fact) :
    evaluate check_d5a316941c3b_20 f = .opposed ↔ Opposed check_d5a316941c3b_20 f :=
  opposed_iff _ _
example : probes check_d5a316941c3b_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第三十七条（节选）　配套建设的公共环境卫生设施不符合规划条件的，建设单位不得组织竣工验收。
条件禁止
-/
def check_d5a316941c3b_37 : Clause := .ban "配套建设的公共环境卫生设施不符合规划条件的" "建设单位" "组织竣工验收"
theorem rule_d5a316941c3b_37 (f : Key → Fact) :
    evaluate check_d5a316941c3b_37 f = .opposed ↔ Opposed check_d5a316941c3b_37 f :=
  opposed_iff _ _
example : probes check_d5a316941c3b_37 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江门市市区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd2e9129b47e8
原文节选
第八条（节选）　市、区人民政府应当公布投诉、举报电话，并及时依法处理。
并列义务
-/
def check_9579775e6cac_8 : Clause := .both "市、区人民政府" "公布投诉、举报电话" "及时依法处理"
theorem rule_9579775e6cac_8 (f : Key → Fact) :
    evaluate check_9579775e6cac_8 f = .opposed ↔ Opposed check_9579775e6cac_8 f :=
  opposed_iff _ _
example : probes check_9579775e6cac_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第二十一条（节选）　转让户外广告设施的，转让人与受让人应当共同到属地城市管理主管部门办理户外广告设施设置变更登记。
条件义务
-/
def check_4b2525276af1_21 : Clause := .duty "转让户外广告设施的" "转让人与受让人" "共同到属地城市管理主管部门办理户外广告设施设置变更登记"
theorem rule_4b2525276af1_21 (f : Key → Fact) :
    evaluate check_4b2525276af1_21 f = .opposed ↔ Opposed check_4b2525276af1_21 f :=
  opposed_iff _ _
example : probes check_4b2525276af1_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第五条（节选）　气象灾害防御工作涉及两个以上行政区域的，有关地方人民政府、有关部门应当建立监测、预报、预警的联防制度和应急预案联动、信息沟通机制。
条件义务
-/
def check_253c90111840_5 : Clause := .duty "气象灾害防御工作涉及两个以上行政区域的" "有关地方人民政府、有关部门" "建立监测、预报、预警的联防制度和应急预案联动、信息沟通机制"
theorem rule_253c90111840_5 (f : Key → Fact) :
    evaluate check_253c90111840_5 f = .opposed ↔ Opposed check_253c90111840_5 f :=
  opposed_iff _ _
example : probes check_253c90111840_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当组织气象主管机构等部门确定气象灾害防御重点单位，并向社会公布。
并列义务
-/
def check_253c90111840_26 : Clause := .both "市、县（市、区）人民政府" "组织气象主管机构等部门确定气象灾害防御重点单位" "向社会公布"
theorem rule_253c90111840_26 (f : Key → Fact) :
    evaluate check_253c90111840_26 f = .opposed ↔ Opposed check_253c90111840_26 f :=
  opposed_iff _ _
example : probes check_253c90111840_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文节选
第十九条（节选）　暂未划定集中停放场所或者临时停放点的，应当有序停放。
条件义务
-/
def check_0ad1a04685be_19 : Clause := .duty "暂未划定集中停放场所或者临时停放点的" "" "有序停放"
theorem rule_0ad1a04685be_19 (f : Key → Fact) :
    evaluate check_0ad1a04685be_19 f = .opposed ↔ Opposed check_0ad1a04685be_19 f :=
  opposed_iff _ _
example : probes check_0ad1a04685be_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江门市谭江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdbf1172e30e3
原文节选
第二十条（节选）　生态环境主管部门应当将重点水污染物排放总量控制指标分解落实到排污单位，并向社会公布。
并列义务
-/
def check_ed93aaefa81e_20 : Clause := .both "生态环境主管部门" "将重点水污染物排放总量控制指标分解落实到排污单位" "向社会公布"
theorem rule_ed93aaefa81e_20 (f : Key → Fact) :
    evaluate check_ed93aaefa81e_20 f = .opposed ↔ Opposed check_ed93aaefa81e_20 f :=
  opposed_iff _ _
example : probes check_ed93aaefa81e_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江门市谭江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdbf1172e30e3
原文节选
第二十六条（节选）　流域内企业事业单位和其他生产经营者向城镇污水集中处理设施排放废水的，应当达到国家和省规定的水污染物排放标准。
条件义务
-/
def check_ed93aaefa81e_26 : Clause := .duty "流域内企业事业单位和其他生产经营者向城镇污水集中处理设施排放废水的" "" "达到国家和省规定的水污染物排放标准"
theorem rule_ed93aaefa81e_26 (f : Key → Fact) :
    evaluate check_ed93aaefa81e_26 f = .opposed ↔ Opposed check_ed93aaefa81e_26 f :=
  opposed_iff _ _
example : probes check_ed93aaefa81e_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
