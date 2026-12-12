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

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文节选
第二十五条（节选）　犬吠干扰他人正常生活或者犬只恐吓、伤害他人的，养犬人、管理人应当采取有效措施予以制止。
条件义务
-/
def check_f7977615917f_25 : Clause := .duty "犬吠干扰他人正常生活或者犬只恐吓、伤害他人的" "养犬人、管理人" "采取有效措施予以制止"
theorem rule_f7977615917f_25 (f : Key → Fact) :
    evaluate check_f7977615917f_25 f = .opposed ↔ Opposed check_f7977615917f_25 f :=
  opposed_iff _ _
example : probes check_f7977615917f_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文节选
第二十九条（节选）　被伤害人是未成年人、老年人或者残疾人的，应当立即告知被伤害人的监护人或者家属。
条件义务
-/
def check_f7977615917f_29 : Clause := .duty "被伤害人是未成年人、老年人或者残疾人的" "" "立即告知被伤害人的监护人或者家属"
theorem rule_f7977615917f_29 (f : Key → Fact) :
    evaluate check_f7977615917f_29 f = .opposed ↔ Opposed check_f7977615917f_29 f :=
  opposed_iff _ _
example : probes check_f7977615917f_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市出租屋治安与消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72cbb7a222a
原文节选
第二十条（节选）　出租人发现存在侵害妇女权益的违法犯罪行为或者可疑情况的，应当及时向公安机关报告。
条件义务
-/
def check_571dfc43995f_20 : Clause := .duty "出租人发现存在侵害妇女权益的违法犯罪行为或者可疑情况的" "" "及时向公安机关报告"
theorem rule_571dfc43995f_20 (f : Key → Fact) :
    evaluate check_571dfc43995f_20 f = .opposed ↔ Opposed check_571dfc43995f_20 f :=
  opposed_iff _ _
example : probes check_571dfc43995f_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第二十六条（节选）　主席团决定不列入会议议程的，应当向大会报告或者向提案人说明。
条件义务
-/
def check_77da23ff9927_26 : Clause := .duty "主席团决定不列入会议议程的" "" "向大会报告或者向提案人说明"
theorem rule_77da23ff9927_26 (f : Key → Fact) :
    evaluate check_77da23ff9927_26 f = .opposed ↔ Opposed check_77da23ff9927_26 f :=
  opposed_iff _ _
example : probes check_77da23ff9927_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第三十九条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_77da23ff9927_39 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_77da23ff9927_39 (f : Key → Fact) :
    evaluate check_77da23ff9927_39 f = .opposed ↔ Opposed check_77da23ff9927_39 f :=
  opposed_iff _ _
example : probes check_77da23ff9927_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第四十六条（节选）　对有关专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见没有采纳的，应当向有关的专门委员会或常务委员会有关的工作机构反馈。
条件义务
-/
def check_77da23ff9927_46 : Clause := .duty "对有关专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见没有采纳的" "" "向有关的专门委员会或常务委员会有关的工作机构反馈"
theorem rule_77da23ff9927_46 (f : Key → Fact) :
    evaluate check_77da23ff9927_46 f = .opposed ↔ Opposed check_77da23ff9927_46 f :=
  opposed_iff _ _
example : probes check_77da23ff9927_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第六十三条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
条件义务
-/
def check_77da23ff9927_63 : Clause := .duty "地方性法规被修改的" "" "公布新的地方性法规文本"
theorem rule_77da23ff9927_63 (f : Key → Fact) :
    evaluate check_77da23ff9927_63 f = .opposed ↔ Opposed check_77da23ff9927_63 f :=
  opposed_iff _ _
example : probes check_77da23ff9927_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第七十二条（节选）　有关国家机关未能在期限内作出配套具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_77da23ff9927_72 : Clause := .duty "有关国家机关未能在期限内作出配套具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_77da23ff9927_72 (f : Key → Fact) :
    evaluate check_77da23ff9927_72 f = .opposed ↔ Opposed check_77da23ff9927_72 f :=
  opposed_iff _ _
example : probes check_77da23ff9927_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第八条（节选）　市自然资源部门应当会同市财政、税务等部门编制城中村改造项目优惠政策清单，并及时公开。
并列义务
-/
def check_6f9e7ad19338_8 : Clause := .both "市自然资源部门" "会同市财政、税务等部门编制城中村改造项目优惠政策清单" "及时公开"
theorem rule_6f9e7ad19338_8 (f : Key → Fact) :
    evaluate check_6f9e7ad19338_8 f = .opposed ↔ Opposed check_6f9e7ad19338_8 f :=
  opposed_iff _ _
example : probes check_6f9e7ad19338_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第二十条（节选）　对个别未达成征地补偿安置协议的，市人民政府应当在征收土地公告期限届满后依法及时作出征地补偿安置决定。
条件义务
-/
def check_6f9e7ad19338_20 : Clause := .duty "对个别未达成征地补偿安置协议的" "市人民政府" "在征收土地公告期限届满后依法及时作出征地补偿安置决定"
theorem rule_6f9e7ad19338_20 (f : Key → Fact) :
    evaluate check_6f9e7ad19338_20 f = .opposed ↔ Opposed check_6f9e7ad19338_20 f :=
  opposed_iff _ _
example : probes check_6f9e7ad19338_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第二十六条（节选）　按规定确需新建或者改建配套公共服务设施和基础设施的，建设单位应当确保与改造项目内其他工程同步规划、同步设计、同步施工、同步验收。
条件义务
-/
def check_6f9e7ad19338_26 : Clause := .duty "按规定确需新建或者改建配套公共服务设施和基础设施的" "建设单位" "确保与改造项目内其他工程同步规划、同步设计、同步施工、同步验收"
theorem rule_6f9e7ad19338_26 (f : Key → Fact) :
    evaluate check_6f9e7ad19338_26 f = .opposed ↔ Opposed check_6f9e7ad19338_26 f :=
  opposed_iff _ _
example : probes check_6f9e7ad19338_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文节选
第二十一条（节选）　被询问人或者当事人拒绝签名或者盖章的，应当注明情况。
条件义务
-/
def check_ddb2befdfc25_21 : Clause := .duty "被询问人或者当事人拒绝签名或者盖章的" "" "注明情况"
theorem rule_ddb2befdfc25_21 (f : Key → Fact) :
    evaluate check_ddb2befdfc25_21 f = .opposed ↔ Opposed check_ddb2befdfc25_21 f :=
  opposed_iff _ _
example : probes check_ddb2befdfc25_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第八条（节选）　城市管理综合执法部门应当及时依法处理投诉、举报，并为投诉人、举报人保密。
并列义务
-/
def check_fa0e74f8f417_8 : Clause := .both "城市管理综合执法部门" "及时依法处理投诉、举报" "为投诉人、举报人保密"
theorem rule_fa0e74f8f417_8 (f : Key → Fact) :
    evaluate check_fa0e74f8f417_8 f = .opposed ↔ Opposed check_fa0e74f8f417_8 f :=
  opposed_iff _ _
example : probes check_fa0e74f8f417_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第三十三条（节选）　村民委员会、居民委员会应当组织、督促辖区内单位和个人落实环境卫生管理要求，并加强对农村留用地、集体闲置土地、边角地等公共区域的环境卫生治理。
并列义务
-/
def check_fa0e74f8f417_33 : Clause := .both "村民委员会、居民委员会" "组织、督促辖区内单位和个人落实环境卫生管理要求" "加强对农村留用地、集体闲置土地、边角地等公共区域的环境卫生治理"
theorem rule_fa0e74f8f417_33 (f : Key → Fact) :
    evaluate check_fa0e74f8f417_33 f = .opposed ↔ Opposed check_fa0e74f8f417_33 f :=
  opposed_iff _ _
example : probes check_fa0e74f8f417_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第三十五条（节选）　未经竣工验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_fa0e74f8f417_35 : Clause := .ban "未经竣工验收或者验收不合格的" "" "投入使用"
theorem rule_fa0e74f8f417_35 (f : Key → Fact) :
    evaluate check_fa0e74f8f417_35 f = .opposed ↔ Opposed check_fa0e74f8f417_35 f :=
  opposed_iff _ _
example : probes check_fa0e74f8f417_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文节选
第八条（节选）　被许可人逾期提出延续申请的，应当依法重新申请建筑垃圾处置证。
条件义务
-/
def check_cc5fd54fd3b5_8 : Clause := .duty "被许可人逾期提出延续申请的" "" "依法重新申请建筑垃圾处置证"
theorem rule_cc5fd54fd3b5_8 (f : Key → Fact) :
    evaluate check_cc5fd54fd3b5_8 f = .opposed ↔ Opposed check_cc5fd54fd3b5_8 f :=
  opposed_iff _ _
example : probes check_cc5fd54fd3b5_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文节选
第八条（节选）　市生态环境部门和其他有关监督管理部门接到举报的，应当按照规定进行登记、核实并处理。
条件义务
-/
def check_f323c20a92b8_8 : Clause := .duty "市生态环境部门和其他有关监督管理部门接到举报的" "" "按照规定进行登记、核实并处理"
theorem rule_f323c20a92b8_8 (f : Key → Fact) :
    evaluate check_f323c20a92b8_8 f = .opposed ↔ Opposed check_f323c20a92b8_8 f :=
  opposed_iff _ _
example : probes check_f323c20a92b8_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第三十八条（节选）　市精神文明建设委员会办事机构应当组织制定不文明行为重点治理清单和治理方案，并定期进行调整。
并列义务
-/
def check_c6ed0a405891_38 : Clause := .both "市精神文明建设委员会办事机构" "组织制定不文明行为重点治理清单和治理方案" "定期进行调整"
theorem rule_c6ed0a405891_38 (f : Key → Fact) :
    evaluate check_c6ed0a405891_38 f = .opposed ↔ Opposed check_c6ed0a405891_38 f :=
  opposed_iff _ _
example : probes check_c6ed0a405891_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文节选
第二十二条（节选）　水土流失重点预防区、重点治理区的生产建设项目和本市重大项目可能造成严重水土流失的，市水行政主管部门应当自行或者委托相应机构对水土流失进行监测。
条件义务
-/
def check_de37a1221e66_22 : Clause := .duty "水土流失重点预防区、重点治理区的生产建设项目和本市重大项目可能造成严重水土流失的" "市水行政主管部门" "自行或者委托相应机构对水土流失进行监测"
theorem rule_de37a1221e66_22 (f : Key → Fact) :
    evaluate check_de37a1221e66_22 f = .opposed ↔ Opposed check_de37a1221e66_22 f :=
  opposed_iff _ _
example : probes check_de37a1221e66_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第二十二条（节选）　业主参选业主委员会委员的，应当书面承诺积极、及时、全面履行工作职责。
条件义务
-/
def check_0c0536d35958_22 : Clause := .duty "业主参选业主委员会委员的" "" "书面承诺积极、及时、全面履行工作职责"
theorem rule_0c0536d35958_22 (f : Key → Fact) :
    evaluate check_0c0536d35958_22 f = .opposed ↔ Opposed check_0c0536d35958_22 f :=
  opposed_iff _ _
example : probes check_0c0536d35958_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文节选
第八条（节选）　申请主体为非申请项目传承人（团体）的，应当获得申请项目传承人（团体）的授权。
条件义务
-/
def check_3dc571c50201_8 : Clause := .duty "申请主体为非申请项目传承人（团体）的" "" "获得申请项目传承人（团体）的授权"
theorem rule_3dc571c50201_8 (f : Key → Fact) :
    evaluate check_3dc571c50201_8 f = .opposed ↔ Opposed check_3dc571c50201_8 f :=
  opposed_iff _ _
example : probes check_3dc571c50201_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第七条（节选）　市生态环境部门应当向社会公布举报电话，并保持畅通。
并列义务
-/
def check_9e981f3d65a4_7 : Clause := .both "市生态环境部门" "向社会公布举报电话" "保持畅通"
theorem rule_9e981f3d65a4_7 (f : Key → Fact) :
    evaluate check_9e981f3d65a4_7 f = .opposed ↔ Opposed check_9e981f3d65a4_7 f :=
  opposed_iff _ _
example : probes check_9e981f3d65a4_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
