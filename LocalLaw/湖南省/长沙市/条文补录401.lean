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

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第十八条（节选）　对不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_d3f3ca786257_18 : Clause := .duty "对不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_d3f3ca786257_18 (f : Key → Fact) :
    evaluate check_d3f3ca786257_18 f = .opposed ↔ Opposed check_d3f3ca786257_18 f :=
  opposed_iff _ _
example : probes check_d3f3ca786257_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第二十五条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_d3f3ca786257_25 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_d3f3ca786257_25 (f : Key → Fact) :
    evaluate check_d3f3ca786257_25 f = .opposed ↔ Opposed check_d3f3ca786257_25 f :=
  opposed_iff _ _
example : probes check_d3f3ca786257_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第五十六条（节选）　地方性法规规定另行制定规范性文件的，有关国家机关应当自地方性法规施行之日起一年内制定公布。
条件义务
-/
def check_d3f3ca786257_56 : Clause := .duty "地方性法规规定另行制定规范性文件的" "有关国家机关" "自地方性法规施行之日起一年内制定公布"
theorem rule_d3f3ca786257_56 (f : Key → Fact) :
    evaluate check_d3f3ca786257_56 f = .opposed ↔ Opposed check_d3f3ca786257_56 f :=
  opposed_iff _ _
example : probes check_d3f3ca786257_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第十八条（节选）　确需变更或者取消的，听证机构应当事先公告并通知听证人、听证陈述人、旁听人等相关人员。
条件义务
-/
def check_159bd244cdb1_18 : Clause := .duty "确需变更或者取消的" "听证机构" "事先公告并通知听证人、听证陈述人、旁听人等相关人员"
theorem rule_159bd244cdb1_18 (f : Key → Fact) :
    evaluate check_159bd244cdb1_18 f = .opposed ↔ Opposed check_159bd244cdb1_18 f :=
  opposed_iff _ _
example : probes check_159bd244cdb1_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第二十一条（节选）　需要延长发言时间或者补充发言的，应当征得听证主持人的同意。
条件义务
-/
def check_159bd244cdb1_21 : Clause := .duty "需要延长发言时间或者补充发言的" "" "征得听证主持人的同意"
theorem rule_159bd244cdb1_21 (f : Key → Fact) :
    evaluate check_159bd244cdb1_21 f = .opposed ↔ Opposed check_159bd244cdb1_21 f :=
  opposed_iff _ _
example : probes check_159bd244cdb1_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文节选
第十六条（节选）　需要埋设管线、电缆等设施的，应当事先经县级以上地方人民政府交通行政部门批准。
条件义务
-/
def check_6a80de6dc6a8_16 : Clause := .duty "需要埋设管线、电缆等设施的" "" "事先经县级以上地方人民政府交通行政部门批准"
theorem rule_6a80de6dc6a8_16 (f : Key → Fact) :
    evaluate check_6a80de6dc6a8_16 f = .opposed ↔ Opposed check_6a80de6dc6a8_16 f :=
  opposed_iff _ _
example : probes check_6a80de6dc6a8_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第五条（节选）　市、区（县、市）人民政府应当把历史文化名城的保护纳入国民经济和社会发展计划，并在财政预算中安排专项资金。
并列义务
-/
def check_8cd18d6a2722_5 : Clause := .both "市、区（县、市）人民政府" "把历史文化名城的保护纳入国民经济和社会发展计划" "在财政预算中安排专项资金"
theorem rule_8cd18d6a2722_5 (f : Key → Fact) :
    evaluate check_8cd18d6a2722_5 f = .opposed ↔ Opposed check_8cd18d6a2722_5 f :=
  opposed_iff _ _
example : probes check_8cd18d6a2722_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第四十一条（节选）　现有公共建筑未使用节水型器具的，应当逐步改造。
条件义务
-/
def check_d905177eea96_41 : Clause := .duty "现有公共建筑未使用节水型器具的" "" "逐步改造"
theorem rule_d905177eea96_41 (f : Key → Fact) :
    evaluate check_d905177eea96_41 f = .opposed ↔ Opposed check_d905177eea96_41 f :=
  opposed_iff _ _
example : probes check_d905177eea96_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第四十四条（节选）　园林绿化、建筑施工、卫生设施、道路保洁、洗车、景观、设备冷却等用水具备再生水使用条件的，应当优先使用再生水。
条件义务
-/
def check_d905177eea96_44 : Clause := .duty "园林绿化、建筑施工、卫生设施、道路保洁、洗车、景观、设备冷却等用水具备再生水使用条件的" "" "优先使用再生水"
theorem rule_d905177eea96_44 (f : Key → Fact) :
    evaluate check_d905177eea96_44 f = .opposed ↔ Opposed check_d905177eea96_44 f :=
  opposed_iff _ _
example : probes check_d905177eea96_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第十八条（节选）　因城市建设确需迁移、拆除、改建、占用城市公共客运设施的，建设单位应当提前15日到公共客运主管部门和产权单位依法办理重建、补偿等有关手续。
条件义务
-/
def check_186f49e2f736_18 : Clause := .duty "因城市建设确需迁移、拆除、改建、占用城市公共客运设施的" "建设单位" "提前15日到公共客运主管部门和产权单位依法办理重建、补偿等有关手续"
theorem rule_186f49e2f736_18 (f : Key → Fact) :
    evaluate check_186f49e2f736_18 f = .opposed ↔ Opposed check_186f49e2f736_18 f :=
  opposed_iff _ _
example : probes check_186f49e2f736_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第三十五条（节选）　征用车辆的，市人民政府或者有关部门应当给予合理补偿。
条件义务
-/
def check_186f49e2f736_35 : Clause := .duty "征用车辆的" "市人民政府或者有关部门" "给予合理补偿"
theorem rule_186f49e2f736_35 (f : Key → Fact) :
    evaluate check_186f49e2f736_35 f = .opposed ↔ Opposed check_186f49e2f736_35 f :=
  opposed_iff _ _
example : probes check_186f49e2f736_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第三十二条（节选）　地下管线相关信息数据用于国家机关决策和社会公益事业的，应当无偿提供。
条件义务
-/
def check_526bc4b7236d_32 : Clause := .duty "地下管线相关信息数据用于国家机关决策和社会公益事业的" "" "无偿提供"
theorem rule_526bc4b7236d_32 (f : Key → Fact) :
    evaluate check_526bc4b7236d_32 f = .opposed ↔ Opposed check_526bc4b7236d_32 f :=
  opposed_iff _ _
example : probes check_526bc4b7236d_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第九条（节选）　责任人不能及时履行上述责任的，应当委托他人或者市容环境卫生专业单位代为履行。
条件义务
-/
def check_010ccf4d1ae8_9 : Clause := .duty "责任人不能及时履行上述责任的" "" "委托他人或者市容环境卫生专业单位代为履行"
theorem rule_010ccf4d1ae8_9 (f : Key → Fact) :
    evaluate check_010ccf4d1ae8_9 f = .opposed ↔ Opposed check_010ccf4d1ae8_9 f :=
  opposed_iff _ _
example : probes check_010ccf4d1ae8_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第十三条（节选）　因施工等原因致使建筑物外立面有明显污迹的，应当及时进行清洗、粉刷。
条件义务
-/
def check_010ccf4d1ae8_13 : Clause := .duty "因施工等原因致使建筑物外立面有明显污迹的" "" "及时进行清洗、粉刷"
theorem rule_010ccf4d1ae8_13 (f : Key → Fact) :
    evaluate check_010ccf4d1ae8_13 f = .opposed ↔ Opposed check_010ccf4d1ae8_13 f :=
  opposed_iff _ _
example : probes check_010ccf4d1ae8_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第二十六条（节选）　凡委托环境卫生专业单位清扫、收集、运输和处理废弃物的，应当按照省人民政府的规定缴纳服务费。
条件义务
-/
def check_010ccf4d1ae8_26 : Clause := .duty "凡委托环境卫生专业单位清扫、收集、运输和处理废弃物的" "" "按照省人民政府的规定缴纳服务费"
theorem rule_010ccf4d1ae8_26 (f : Key → Fact) :
    evaluate check_010ccf4d1ae8_26 f = .opposed ↔ Opposed check_010ccf4d1ae8_26 f :=
  opposed_iff _ _
example : probes check_010ccf4d1ae8_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第十一条（节选）　城市建设中新建、改建、扩建市容环卫、市政道路及交通、绿化、城市照明等城市公共设施的，应当在设计审查和竣工验收时征求相关行政管理部门意见。
条件义务
-/
def check_936d43f730bf_11 : Clause := .duty "城市建设中新建、改建、扩建市容环卫、市政道路及交通、绿化、城市照明等城市公共设施的" "" "在设计审查和竣工验收时征求相关行政管理部门意见"
theorem rule_936d43f730bf_11 (f : Key → Fact) :
    evaluate check_936d43f730bf_11 f = .opposed ↔ Opposed check_936d43f730bf_11 f :=
  opposed_iff _ _
example : probes check_936d43f730bf_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第三十二条（节选）　城市管理部门发现公民、法人或者其他组织有违法行为的，应当责令立即改正或者限期改正。
条件义务
-/
def check_936d43f730bf_32 : Clause := .duty "城市管理部门发现公民、法人或者其他组织有违法行为的" "" "责令立即改正或者限期改正"
theorem rule_936d43f730bf_32 (f : Key → Fact) :
    evaluate check_936d43f730bf_32 f = .opposed ↔ Opposed check_936d43f730bf_32 f :=
  opposed_iff _ _
example : probes check_936d43f730bf_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第十一条（节选）　因调整绿线减少局部规划绿地的，应当在同一或相邻地块重新落实不少于原有面积的规划绿地。
条件义务
-/
def check_d1bb891ad64f_11 : Clause := .duty "因调整绿线减少局部规划绿地的" "" "在同一或相邻地块重新落实不少于原有面积的规划绿地"
theorem rule_d1bb891ad64f_11 (f : Key → Fact) :
    evaluate check_d1bb891ad64f_11 f = .opposed ↔ Opposed check_d1bb891ad64f_11 f :=
  opposed_iff _ _
example : probes check_d1bb891ad64f_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市城市道路车辆通行若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939
原文节选
第十二条（节选）　政府有关部门已划定指定停放地点的，应当在指定地点停放。
条件义务
-/
def check_35bf5e19674b_12 : Clause := .duty "政府有关部门已划定指定停放地点的" "" "在指定地点停放"
theorem rule_35bf5e19674b_12 (f : Key → Fact) :
    evaluate check_35bf5e19674b_12 f = .opposed ↔ Opposed check_35bf5e19674b_12 f :=
  opposed_iff _ _
example : probes check_35bf5e19674b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第十四条（节选）　确需变更的，应当按照原审批程序报批。
条件义务
-/
def check_23dc8af0ed94_14 : Clause := .duty "确需变更的" "" "按照原审批程序报批"
theorem rule_23dc8af0ed94_14 (f : Key → Fact) :
    evaluate check_23dc8af0ed94_14 f = .opposed ↔ Opposed check_23dc8af0ed94_14 f :=
  opposed_iff _ _
example : probes check_23dc8af0ed94_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第三十六条（节选）　因项目开发建设造成生态和人文资源破坏的，建设单位、施工单位应当依法承担治理和相关法律责任。
条件义务
-/
def check_23dc8af0ed94_36 : Clause := .duty "因项目开发建设造成生态和人文资源破坏的" "建设单位、施工单位" "依法承担治理和相关法律责任"
theorem rule_23dc8af0ed94_36 (f : Key → Fact) :
    evaluate check_23dc8af0ed94_36 f = .opposed ↔ Opposed check_23dc8af0ed94_36 f :=
  opposed_iff _ _
example : probes check_23dc8af0ed94_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第十二条（节选）　因城乡建设等确需改变的，应当依法按照不低于原有规模和标准就近补建或者置换。
条件义务
-/
def check_74641ee329ee_12 : Clause := .duty "因城乡建设等确需改变的" "" "依法按照不低于原有规模和标准就近补建或者置换"
theorem rule_74641ee329ee_12 (f : Key → Fact) :
    evaluate check_74641ee329ee_12 f = .opposed ↔ Opposed check_74641ee329ee_12 f :=
  opposed_iff _ _
example : probes check_74641ee329ee_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第二十一条（节选）　市民政行政主管部门应当会同相关行政主管部门制定家庭养老床位实施办法，并向社会公布。
并列义务
-/
def check_74641ee329ee_21 : Clause := .both "市民政行政主管部门" "会同相关行政主管部门制定家庭养老床位实施办法" "向社会公布"
theorem rule_74641ee329ee_21 (f : Key → Fact) :
    evaluate check_74641ee329ee_21 f = .opposed ↔ Opposed check_74641ee329ee_21 f :=
  opposed_iff _ _
example : probes check_74641ee329ee_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第二十九条（节选）　寄件人或者其委托人拒绝验视或者安全检查的，寄递企业不得收寄。
条件禁止
-/
def check_0031ec4127a1_29 : Clause := .ban "寄件人或者其委托人拒绝验视或者安全检查的" "寄递企业" "收寄"
theorem rule_0031ec4127a1_29 (f : Key → Fact) :
    evaluate check_0031ec4127a1_29 f = .opposed ↔ Opposed check_0031ec4127a1_29 f :=
  opposed_iff _ _
example : probes check_0031ec4127a1_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市株树桥水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282673c368fe
原文节选
第十八条（节选）　乡、镇人民政府应当对集水区域内集镇居民的生活垃圾实行无害化处理，并逐步建设生活和工业污水集中处理设施。
并列义务
-/
def check_d35091af297d_18 : Clause := .both "乡、镇人民政府" "对集水区域内集镇居民的生活垃圾实行无害化处理" "逐步建设生活和工业污水集中处理设施"
theorem rule_d35091af297d_18 (f : Key → Fact) :
    evaluate check_d35091af297d_18 f = .opposed ↔ Opposed check_d35091af297d_18 f :=
  opposed_iff _ _
example : probes check_d35091af297d_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市株树桥水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282673c368fe
原文节选
第二十一条（节选）　供水企业应当加强对供水水质的监测，并定期向有关部门报送水质监测资料。
并列义务
-/
def check_d35091af297d_21 : Clause := .both "供水企业" "加强对供水水质的监测" "定期向有关部门报送水质监测资料"
theorem rule_d35091af297d_21 (f : Key → Fact) :
    evaluate check_d35091af297d_21 f = .opposed ↔ Opposed check_d35091af297d_21 f :=
  opposed_iff _ _
example : probes check_d35091af297d_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第十九条（节选）　因征收征用土地需要迁坟的，应当迁至公墓、骨灰堂安葬或者生态安葬。
条件义务
-/
def check_7017398b2769_19 : Clause := .duty "因征收征用土地需要迁坟的" "" "迁至公墓、骨灰堂安葬或者生态安葬"
theorem rule_7017398b2769_19 (f : Key → Fact) :
    evaluate check_7017398b2769_19 f = .opposed ↔ Opposed check_7017398b2769_19 f :=
  opposed_iff _ _
example : probes check_7017398b2769_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第三十三条（节选）　殡葬服务机构应当在服务场所醒目位置公示登记证书、服务项目、服务规范、服务内容、收费标准、监督部门和监督电话等内容，并自觉接受发展和改革、民政、市场监督管理等部门的监督检查。
并列义务
-/
def check_7017398b2769_33 : Clause := .both "殡葬服务机构" "在服务场所醒目位置公示登记证书、服务项目、服务规范、服务内容、收费标准、监督部门和监督电话等内容" "自觉接受发展和改革、民政、市场监督管理等部门的监督检查"
theorem rule_7017398b2769_33 (f : Key → Fact) :
    evaluate check_7017398b2769_33 f = .opposed ↔ Opposed check_7017398b2769_33 f :=
  opposed_iff _ _
example : probes check_7017398b2769_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第十条（节选）　市、区、县（市）水行政主管部门和乡（镇）人民政府应当制定新建、改建、扩建蓄水工程年度计划，并按照管理权限具体组织实施。
并列义务
-/
def check_93c037c72ffe_10 : Clause := .both "市、区、县（市）水行政主管部门和乡（镇）人民政府" "制定新建、改建、扩建蓄水工程年度计划" "按照管理权限具体组织实施"
theorem rule_93c037c72ffe_10 (f : Key → Fact) :
    evaluate check_93c037c72ffe_10 f = .opposed ↔ Opposed check_93c037c72ffe_10 f :=
  opposed_iff _ _
example : probes check_93c037c72ffe_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第三十四条（节选）　在非饮用水水源保护区范围内的河道、湖泊新建、改建或者扩大排污口的，应当按照国家有关规定报经有管辖权的生态环境行政主管部门或者长江流域生态环境监督管理机构同意。
条件义务
-/
def check_93c037c72ffe_34 : Clause := .duty "在非饮用水水源保护区范围内的河道、湖泊新建、改建或者扩大排污口的" "" "按照国家有关规定报经有管辖权的生态环境行政主管部门或者长江流域生态环境监督管理机构同意"
theorem rule_93c037c72ffe_34 (f : Key → Fact) :
    evaluate check_93c037c72ffe_34 f = .opposed ↔ Opposed check_93c037c72ffe_34 f :=
  opposed_iff _ _
example : probes check_93c037c72ffe_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第三十八条（节选）　农村建设确需填堵的，应当先征求乡（镇）人民政府意见后再依法办理相关手续。
条件义务
-/
def check_93c037c72ffe_38 : Clause := .duty "农村建设确需填堵的" "" "先征求乡（镇）人民政府意见后再依法办理相关手续"
theorem rule_93c037c72ffe_38 (f : Key → Fact) :
    evaluate check_93c037c72ffe_38 f = .opposed ↔ Opposed check_93c037c72ffe_38 f :=
  opposed_iff _ _
example : probes check_93c037c72ffe_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第十二条（节选）　沩山风景名胜区管理机构应当按批准的风景名胜区范围设立界碑、界桩，并在风景名胜区入口设立标志。
并列义务
-/
def check_169b04385274_12 : Clause := .both "沩山风景名胜区管理机构" "按批准的风景名胜区范围设立界碑、界桩" "在风景名胜区入口设立标志"
theorem rule_169b04385274_12 (f : Key → Fact) :
    evaluate check_169b04385274_12 f = .opposed ↔ Opposed check_169b04385274_12 f :=
  opposed_iff _ _
example : probes check_169b04385274_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第二十二条（节选）　已经建设的，应当逐步迁出。
条件义务
-/
def check_169b04385274_22 : Clause := .duty "已经建设的" "" "逐步迁出"
theorem rule_169b04385274_22 (f : Key → Fact) :
    evaluate check_169b04385274_22 f = .opposed ↔ Opposed check_169b04385274_22 f :=
  opposed_iff _ _
example : probes check_169b04385274_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第十四条（节选）　未依法进行环境影响评价的，不得开工建设。
条件禁止
-/
def check_4f541893adba_14 : Clause := .ban "未依法进行环境影响评价的" "" "开工建设"
theorem rule_4f541893adba_14 (f : Key → Fact) :
    evaluate check_4f541893adba_14 f = .opposed ↔ Opposed check_4f541893adba_14 f :=
  opposed_iff _ _
example : probes check_4f541893adba_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第二十一条（节选）　未建工业污水集中处理设施或者污水集中处理设施废水排放不达标的，不得引进新项目。
条件禁止
-/
def check_4f541893adba_21 : Clause := .ban "未建工业污水集中处理设施或者污水集中处理设施废水排放不达标的" "" "引进新项目"
theorem rule_4f541893adba_21 (f : Key → Fact) :
    evaluate check_4f541893adba_21 f = .opposed ↔ Opposed check_4f541893adba_21 f :=
  opposed_iff _ _
example : probes check_4f541893adba_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第三十二条（节选）　长沙市湘江流域内常年航行的船舶将有毒有害物质或者其他危险成分的垃圾排入港口接收设施或者委托船舶污染物接收单位接收的，应当提前向对方提供此类垃圾所含物质的名称、性质和数量等信息。
条件义务
-/
def check_4f541893adba_32 : Clause := .duty "长沙市湘江流域内常年航行的船舶将有毒有害物质或者其他危险成分的垃圾排入港口接收设施或者委托船舶污染物接收单位接收的" "" "提前向对方提供此类垃圾所含物质的名称、性质和数量等信息"
theorem rule_4f541893adba_32 (f : Key → Fact) :
    evaluate check_4f541893adba_32 f = .opposed ↔ Opposed check_4f541893adba_32 f :=
  opposed_iff _ _
example : probes check_4f541893adba_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第二十二条（节选）　按照炭河里遗址保护总体规划逐步迁出村（居）民、组织修缮或者改造村（居）民住宅的，宁乡市人民政府应当予以补偿、补助。
条件义务
-/
def check_fe561022b93d_22 : Clause := .duty "按照炭河里遗址保护总体规划逐步迁出村（居）民、组织修缮或者改造村（居）民住宅的" "宁乡市人民政府" "予以补偿、补助"
theorem rule_fe561022b93d_22 (f : Key → Fact) :
    evaluate check_fe561022b93d_22 f = .opposed ↔ Opposed check_fe561022b93d_22 f :=
  opposed_iff _ _
example : probes check_fe561022b93d_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第十三条（节选）　在本市行政区域内从事燃气经营活动的，应当取得燃气主管部门核发的燃气经营许可证。
条件义务
-/
def check_a17f0c8551a5_13 : Clause := .duty "在本市行政区域内从事燃气经营活动的" "" "取得燃气主管部门核发的燃气经营许可证"
theorem rule_a17f0c8551a5_13 (f : Key → Fact) :
    evaluate check_a17f0c8551a5_13 f = .opposed ↔ Opposed check_a17f0c8551a5_13 f :=
  opposed_iff _ _
example : probes check_a17f0c8551a5_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第二十六条（节选）　建设工程施工范围内有地下燃气管线等重要燃气设施的，建设单位应当会同施工单位与管道燃气经营企业共同制定燃气设施保护方案。
条件义务
-/
def check_a17f0c8551a5_26 : Clause := .duty "建设工程施工范围内有地下燃气管线等重要燃气设施的" "建设单位" "会同施工单位与管道燃气经营企业共同制定燃气设施保护方案"
theorem rule_a17f0c8551a5_26 (f : Key → Fact) :
    evaluate check_a17f0c8551a5_26 f = .opposed ↔ Opposed check_a17f0c8551a5_26 f :=
  opposed_iff _ _
example : probes check_a17f0c8551a5_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市知识产权保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcd34ba95530
原文节选
第九条（节选）　参加政府投资和政府采购项目、申请财政资金补助、参评政府表彰奖励等活动涉及知识产权的，应当向有关主管部门提交未侵犯他人知识产权的书面承诺。
条件义务
-/
def check_ca2a12bef409_9 : Clause := .duty "参加政府投资和政府采购项目、申请财政资金补助、参评政府表彰奖励等活动涉及知识产权的" "" "向有关主管部门提交未侵犯他人知识产权的书面承诺"
theorem rule_ca2a12bef409_9 (f : Key → Fact) :
    evaluate check_ca2a12bef409_9 f = .opposed ↔ Opposed check_ca2a12bef409_9 f :=
  opposed_iff _ _
example : probes check_ca2a12bef409_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第二十条（节选）　市人民政府应当逐步推进本市行政区域内自动驾驶汽车通行进程，并推动自动驾驶智能化路侧基础设施与周边城市互联互通。
并列义务
-/
def check_4f34282a3343_20 : Clause := .both "市人民政府" "逐步推进本市行政区域内自动驾驶汽车通行进程" "推动自动驾驶智能化路侧基础设施与周边城市互联互通"
theorem rule_4f34282a3343_20 (f : Key → Fact) :
    evaluate check_4f34282a3343_20 f = .opposed ↔ Opposed check_4f34282a3343_20 f :=
  opposed_iff _ _
example : probes check_4f34282a3343_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文节选
第十一条（节选）　确需征收、征用蔬菜基地的，应当按照有关法律、法规的规定办理。
条件义务
-/
def check_3da03c6a3dc5_11 : Clause := .duty "确需征收、征用蔬菜基地的" "" "按照有关法律、法规的规定办理"
theorem rule_3da03c6a3dc5_11 (f : Key → Fact) :
    evaluate check_3da03c6a3dc5_11 f = .opposed ↔ Opposed check_3da03c6a3dc5_11 f :=
  opposed_iff _ _
example : probes check_3da03c6a3dc5_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文节选
第十七条（节选）　公示无异议的，应当按计划拨付资金。
条件义务
-/
def check_3da03c6a3dc5_17 : Clause := .duty "公示无异议的" "" "按计划拨付资金"
theorem rule_3da03c6a3dc5_17 (f : Key → Fact) :
    evaluate check_3da03c6a3dc5_17 f = .opposed ↔ Opposed check_3da03c6a3dc5_17 f :=
  opposed_iff _ _
example : probes check_3da03c6a3dc5_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815ff6656cc
原文节选
第九条（节选）　接受备案机关发现行政处罚违反有关法律、法规、规章规定的，应当依法责令改正。
条件义务
-/
def check_ad31adc68c0c_9 : Clause := .duty "接受备案机关发现行政处罚违反有关法律、法规、规章规定的" "" "依法责令改正"
theorem rule_ad31adc68c0c_9 (f : Key → Fact) :
    evaluate check_ad31adc68c0c_9 f = .opposed ↔ Opposed check_ad31adc68c0c_9 f :=
  opposed_iff _ _
example : probes check_ad31adc68c0c_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第十一条（节选）　市自然资源和规划行政主管部门、县（市）人民政府应当做好轨道交通沿线和车站周边用地的控制管理，并优先安排有关用地。
并列义务
-/
def check_22e2bec29548_11 : Clause := .both "市自然资源和规划行政主管部门、县（市）人民政府" "做好轨道交通沿线和车站周边用地的控制管理" "优先安排有关用地"
theorem rule_22e2bec29548_11 (f : Key → Fact) :
    evaluate check_22e2bec29548_11 f = .opposed ↔ Opposed check_22e2bec29548_11 f :=
  opposed_iff _ _
example : probes check_22e2bec29548_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第十五条（节选）　造成损害的，应当依法承担相应法律责任。
条件义务
-/
def check_22e2bec29548_15 : Clause := .duty "造成损害的" "" "依法承担相应法律责任"
theorem rule_22e2bec29548_15 (f : Key → Fact) :
    evaluate check_22e2bec29548_15 f = .opposed ↔ Opposed check_22e2bec29548_15 f :=
  opposed_iff _ _
example : probes check_22e2bec29548_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第二十条（节选）　需要对轨道交通场站及周边进行综合开发的，市自然资源和规划行政主管部门应当会同有关部门和轨道交通建设单位组织编制综合开发规划和城市设计方案。
条件义务
-/
def check_22e2bec29548_20 : Clause := .duty "需要对轨道交通场站及周边进行综合开发的" "市自然资源和规划行政主管部门" "会同有关部门和轨道交通建设单位组织编制综合开发规划和城市设计方案"
theorem rule_22e2bec29548_20 (f : Key → Fact) :
    evaluate check_22e2bec29548_20 f = .opposed ↔ Opposed check_22e2bec29548_20 f :=
  opposed_iff _ _
example : probes check_22e2bec29548_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第二十八条（节选）　轨道交通建设需要在施工现场及周边设置临时导向标志的，有关单位和个人应当提供必要的便利和支持。
条件义务
-/
def check_22e2bec29548_28 : Clause := .duty "轨道交通建设需要在施工现场及周边设置临时导向标志的" "有关单位和个人" "提供必要的便利和支持"
theorem rule_22e2bec29548_28 (f : Key → Fact) :
    evaluate check_22e2bec29548_28 f = .opposed ↔ Opposed check_22e2bec29548_28 f :=
  opposed_iff _ _
example : probes check_22e2bec29548_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第五十六条（节选）　市交通运输行政主管部门应当对安全评估报告进行审查，并督促轨道交通运营单位对评估中发现的问题进行限期整改。
并列义务
-/
def check_22e2bec29548_56 : Clause := .both "市交通运输行政主管部门" "对安全评估报告进行审查" "督促轨道交通运营单位对评估中发现的问题进行限期整改"
theorem rule_22e2bec29548_56 (f : Key → Fact) :
    evaluate check_22e2bec29548_56 f = .opposed ↔ Opposed check_22e2bec29548_56 f :=
  opposed_iff _ _
example : probes check_22e2bec29548_56 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文节选
第十二条（节选）　120急救（指挥）中心和急救网络医院配备120救护车的，应当经卫生行政主管部门进行用途审查。
条件义务
-/
def check_83b81b3316f7_12 : Clause := .duty "120急救（指挥）中心和急救网络医院配备120救护车的" "" "经卫生行政主管部门进行用途审查"
theorem rule_83b81b3316f7_12 (f : Key → Fact) :
    evaluate check_83b81b3316f7_12 f = .opposed ↔ Opposed check_83b81b3316f7_12 f :=
  opposed_iff _ _
example : probes check_83b81b3316f7_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文节选
第二十八条（节选）　有关部门和单位需要卫生行政主管部门协助工作的，卫生行政主管部门应当配合。
条件义务
-/
def check_83b81b3316f7_28 : Clause := .duty "有关部门和单位需要卫生行政主管部门协助工作的" "卫生行政主管部门" "配合"
theorem rule_83b81b3316f7_28 (f : Key → Fact) :
    evaluate check_83b81b3316f7_28 f = .opposed ↔ Opposed check_83b81b3316f7_28 f :=
  opposed_iff _ _
example : probes check_83b81b3316f7_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文节选
第二十条（节选）　按照长沙铜官窑遗址保护总体规划迁出村民、组织改造或者整治村民住宅的，望城区人民政府应当予以补偿、补助。
条件义务
-/
def check_ccf8c61819f7_20 : Clause := .duty "按照长沙铜官窑遗址保护总体规划迁出村民、组织改造或者整治村民住宅的" "望城区人民政府" "予以补偿、补助"
theorem rule_ccf8c61819f7_20 (f : Key → Fact) :
    evaluate check_ccf8c61819f7_20 f = .opposed ↔ Opposed check_ccf8c61819f7_20 f :=
  opposed_iff _ _
example : probes check_ccf8c61819f7_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
