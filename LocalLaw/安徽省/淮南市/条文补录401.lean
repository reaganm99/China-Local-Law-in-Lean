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

/- 《淮南市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e96a6d28c9
原文节选
第五条（节选）　因建设需要确需变更的，应当按原审批程序报请批准。
条件义务
-/
def check_1ac784f9fbd1_5 : Clause := .duty "因建设需要确需变更的" "" "按原审批程序报请批准"
theorem rule_1ac784f9fbd1_5 (f : Key → Fact) :
    evaluate check_1ac784f9fbd1_5 f = .opposed ↔ Opposed check_1ac784f9fbd1_5 f :=
  opposed_iff _ _
example : probes check_1ac784f9fbd1_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第八条（节选）　市场监督管理部门应当按照规定对举报产品质量重大违法行为给予奖励，并为举报人保密。
并列义务
-/
def check_59c390957df4_8 : Clause := .both "市场监督管理部门" "按照规定对举报产品质量重大违法行为给予奖励" "为举报人保密"
theorem rule_59c390957df4_8 (f : Key → Fact) :
    evaluate check_59c390957df4_8 f = .opposed ↔ Opposed check_59c390957df4_8 f :=
  opposed_iff _ _
example : probes check_59c390957df4_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第二十三条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_d12bfe2853d5_23 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_d12bfe2853d5_23 (f : Key → Fact) :
    evaluate check_d12bfe2853d5_23 f = .opposed ↔ Opposed check_d12bfe2853d5_23 f :=
  opposed_iff _ _
example : probes check_d12bfe2853d5_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第二十六条（节选）　对有关专门委员会或者常务委员会有关工作机构的重要的审查意见没有采纳的，应当向有关专门委员会或者常务委员会有关工作机构反馈。
条件义务
-/
def check_d12bfe2853d5_26 : Clause := .duty "对有关专门委员会或者常务委员会有关工作机构的重要的审查意见没有采纳的" "" "向有关专门委员会或者常务委员会有关工作机构反馈"
theorem rule_d12bfe2853d5_26 (f : Key → Fact) :
    evaluate check_d12bfe2853d5_26 f = .opposed ↔ Opposed check_d12bfe2853d5_26 f :=
  opposed_iff _ _
example : probes check_d12bfe2853d5_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市优化行政审批条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a36e26d3
原文节选
第十二条（节选）　未列入目录清单的，不得在实施行政审批中增加中介服务。
条件禁止
-/
def check_0e9bc235eedd_12 : Clause := .ban "未列入目录清单的" "" "在实施行政审批中增加中介服务"
theorem rule_0e9bc235eedd_12 (f : Key → Fact) :
    evaluate check_0e9bc235eedd_12 f = .opposed ↔ Opposed check_0e9bc235eedd_12 f :=
  opposed_iff _ _
example : probes check_0e9bc235eedd_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第三十七条（节选）　物业服务企业发现业主、物业使用人使用的窗户、阳台、搁置物、悬挂物等存在安全隐患的，应当通知业主或者物业使用人及时处理。
条件义务
-/
def check_07db8bafcc31_37 : Clause := .duty "物业服务企业发现业主、物业使用人使用的窗户、阳台、搁置物、悬挂物等存在安全隐患的" "" "通知业主或者物业使用人及时处理"
theorem rule_07db8bafcc31_37 (f : Key → Fact) :
    evaluate check_07db8bafcc31_37 f = .opposed ↔ Opposed check_07db8bafcc31_37 f :=
  opposed_iff _ _
example : probes check_07db8bafcc31_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第八条（节选）　确需变更的，应当报原审批机关批准。
条件义务
-/
def check_6c355f97f29f_8 : Clause := .duty "确需变更的" "" "报原审批机关批准"
theorem rule_6c355f97f29f_8 (f : Key → Fact) :
    evaluate check_6c355f97f29f_8 f = .opposed ↔ Opposed check_6c355f97f29f_8 f :=
  opposed_iff _ _
example : probes check_6c355f97f29f_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
原文节选
第十二条（节选）　因工程施工临时占用公园用地的，应当报城乡建设部门批准。
条件义务
-/
def check_418d09fd4e43_12 : Clause := .duty "因工程施工临时占用公园用地的" "" "报城乡建设部门批准"
theorem rule_418d09fd4e43_12 (f : Key → Fact) :
    evaluate check_418d09fd4e43_12 f = .opposed ↔ Opposed check_418d09fd4e43_12 f :=
  opposed_iff _ _
example : probes check_418d09fd4e43_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文节选
第十五条（节选）　犬只转让他人的，受让人应当在三十日内申请办理养犬登记。
条件义务
-/
def check_78121957ff9c_15 : Clause := .duty "犬只转让他人的" "受让人" "在三十日内申请办理养犬登记"
theorem rule_78121957ff9c_15 (f : Key → Fact) :
    evaluate check_78121957ff9c_15 f = .opposed ↔ Opposed check_78121957ff9c_15 f :=
  opposed_iff _ _
example : probes check_78121957ff9c_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文节选
第二十二条（节选）　携带犬只乘坐出租车的，应当征得出租车驾驶员的同意。
条件义务
-/
def check_78121957ff9c_22 : Clause := .duty "携带犬只乘坐出租车的" "" "征得出租车驾驶员的同意"
theorem rule_78121957ff9c_22 (f : Key → Fact) :
    evaluate check_78121957ff9c_22 f = .opposed ↔ Opposed check_78121957ff9c_22 f :=
  opposed_iff _ _
example : probes check_78121957ff9c_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文节选
第二十八条（节选）　公安机关、城市管理行政执法部门发现流浪犬的，应当将犬只送至收留场所。
条件义务
-/
def check_78121957ff9c_28 : Clause := .duty "公安机关、城市管理行政执法部门发现流浪犬的" "" "将犬只送至收留场所"
theorem rule_78121957ff9c_28 (f : Key → Fact) :
    evaluate check_78121957ff9c_28 f = .opposed ↔ Opposed check_78121957ff9c_28 f :=
  opposed_iff _ _
example : probes check_78121957ff9c_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b84855953404d
原文节选
第十一条（节选）　餐饮服务经营者通过餐饮外卖平台提供服务的，应当在平台页面上向消费者提供食品分量、规格或者建议消费人数等信息。
条件义务
-/
def check_6d7eafdbf981_11 : Clause := .duty "餐饮服务经营者通过餐饮外卖平台提供服务的" "" "在平台页面上向消费者提供食品分量、规格或者建议消费人数等信息"
theorem rule_6d7eafdbf981_11 (f : Key → Fact) :
    evaluate check_6d7eafdbf981_11 f = .opposed ↔ Opposed check_6d7eafdbf981_11 f :=
  opposed_iff _ _
example : probes check_6d7eafdbf981_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文节选
第十九条（节选）　使用暂用名称的，应当加以注明。
条件义务
-/
def check_d817c29c4d9b_19 : Clause := .duty "使用暂用名称的" "" "加以注明"
theorem rule_d817c29c4d9b_19 (f : Key → Fact) :
    evaluate check_d817c29c4d9b_19 f = .opposed ↔ Opposed check_d817c29c4d9b_19 f :=
  opposed_iff _ _
example : probes check_d817c29c4d9b_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文节选
第二十四条（节选）　地名标志设置后需要移交管理的，应当在验收合格后办理交接手续。
条件义务
-/
def check_d817c29c4d9b_24 : Clause := .duty "地名标志设置后需要移交管理的" "" "在验收合格后办理交接手续"
theorem rule_d817c29c4d9b_24 (f : Key → Fact) :
    evaluate check_d817c29c4d9b_24 f = .opposed ↔ Opposed check_d817c29c4d9b_24 f :=
  opposed_iff _ _
example : probes check_d817c29c4d9b_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第二十一条（节选）　国家或者省重点建设项目需要独立选址的，应当按照有关规定核发选址意见书。
条件义务
-/
def check_52f23aa4c87d_21 : Clause := .duty "国家或者省重点建设项目需要独立选址的" "" "按照有关规定核发选址意见书"
theorem rule_52f23aa4c87d_21 (f : Key → Fact) :
    evaluate check_52f23aa4c87d_21 f = .opposed ↔ Opposed check_52f23aa4c87d_21 f :=
  opposed_iff _ _
example : probes check_52f23aa4c87d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第二十四条（节选）　不符合控制性详细规划的，应当重新办理国有建设用地使用权出让手续。
条件义务
-/
def check_52f23aa4c87d_24 : Clause := .duty "不符合控制性详细规划的" "" "重新办理国有建设用地使用权出让手续"
theorem rule_52f23aa4c87d_24 (f : Key → Fact) :
    evaluate check_52f23aa4c87d_24 f = .opposed ↔ Opposed check_52f23aa4c87d_24 f :=
  opposed_iff _ _
example : probes check_52f23aa4c87d_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第二十九条（节选）　有条件的，应当配套建设地下公共管沟。
条件义务
-/
def check_52f23aa4c87d_29 : Clause := .duty "有条件的" "" "配套建设地下公共管沟"
theorem rule_52f23aa4c87d_29 (f : Key → Fact) :
    evaluate check_52f23aa4c87d_29 f = .opposed ↔ Opposed check_52f23aa4c87d_29 f :=
  opposed_iff _ _
example : probes check_52f23aa4c87d_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文节选
第十二条（节选）　卫生、公用事业行政主管部门应当按照各自的职责对城市供水全过程进行水质监测、监督和检查，并按照规定定期将水质检测结果向社会公布。
并列义务
-/
def check_62594e7cd1ca_12 : Clause := .both "卫生、公用事业行政主管部门" "按照各自的职责对城市供水全过程进行水质监测、监督和检查" "按照规定定期将水质检测结果向社会公布"
theorem rule_62594e7cd1ca_12 (f : Key → Fact) :
    evaluate check_62594e7cd1ca_12 f = .opposed ↔ Opposed check_62594e7cd1ca_12 f :=
  opposed_iff _ _
example : probes check_62594e7cd1ca_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文节选
第十八条（节选）　画面污损、字体残缺、灯光显示不完整等影响市容的，应当及时维修或者更换。
条件义务
-/
def check_8c9f6a70c9f2_18 : Clause := .duty "画面污损、字体残缺、灯光显示不完整等影响市容的" "" "及时维修或者更换"
theorem rule_8c9f6a70c9f2_18 (f : Key → Fact) :
    evaluate check_8c9f6a70c9f2_18 f = .opposed ↔ Opposed check_8c9f6a70c9f2_18 f :=
  opposed_iff _ _
example : probes check_8c9f6a70c9f2_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文节选
第十七条（节选）　市城市建设档案管理机构应当及时登记、编目所接收的档案，并确定密级和保管期限。
并列义务
-/
def check_55060b2510ec_17 : Clause := .both "市城市建设档案管理机构" "及时登记、编目所接收的档案" "确定密级和保管期限"
theorem rule_55060b2510ec_17 (f : Key → Fact) :
    evaluate check_55060b2510ec_17 f = .opposed ↔ Opposed check_55060b2510ec_17 f :=
  opposed_iff _ _
example : probes check_55060b2510ec_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第五十一条（节选）　当事人拒绝签名、盖章或者不在现场的，应当由有关基层组织、所在单位的代表或者无利害关系的见证人签名或者盖章。
条件义务
-/
def check_46977e581c83_51 : Clause := .duty "当事人拒绝签名、盖章或者不在现场的" "" "由有关基层组织、所在单位的代表或者无利害关系的见证人签名或者盖章"
theorem rule_46977e581c83_51 (f : Key → Fact) :
    evaluate check_46977e581c83_51 f = .opposed ↔ Opposed check_46977e581c83_51 f :=
  opposed_iff _ _
example : probes check_46977e581c83_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文节选
第五条（节选）　城市管理行政执法部门应当建立违法行为投诉、举报制度，并向社会公布全市统一的举报电话以及其他联系方式。
并列义务
-/
def check_d5683fd7101c_5 : Clause := .both "城市管理行政执法部门" "建立违法行为投诉、举报制度" "向社会公布全市统一的举报电话以及其他联系方式"
theorem rule_d5683fd7101c_5 (f : Key → Fact) :
    evaluate check_d5683fd7101c_5 f = .opposed ↔ Opposed check_d5683fd7101c_5 f :=
  opposed_iff _ _
example : probes check_d5683fd7101c_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文节选
第十二条（节选）　闲置土地具备绿化条件的，应当进行临时绿化。
条件义务
-/
def check_108a9d5d5014_12 : Clause := .duty "闲置土地具备绿化条件的" "" "进行临时绿化"
theorem rule_108a9d5d5014_12 (f : Key → Fact) :
    evaluate check_108a9d5d5014_12 f = .opposed ↔ Opposed check_108a9d5d5014_12 f :=
  opposed_iff _ _
example : probes check_108a9d5d5014_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文节选
第十一条（节选）　热用户需要改造用热系统的，应当将改造方案送供热企业征求意见。
条件义务
-/
def check_3915041743a0_11 : Clause := .duty "热用户需要改造用热系统的" "" "将改造方案送供热企业征求意见"
theorem rule_3915041743a0_11 (f : Key → Fact) :
    evaluate check_3915041743a0_11 f = .opposed ↔ Opposed check_3915041743a0_11 f :=
  opposed_iff _ _
example : probes check_3915041743a0_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文节选
第十五条（节选）　未取得供热特许经营权的，不得从事供热经营活动。
条件禁止
-/
def check_3915041743a0_15 : Clause := .ban "未取得供热特许经营权的" "" "从事供热经营活动"
theorem rule_3915041743a0_15 (f : Key → Fact) :
    evaluate check_3915041743a0_15 f = .opposed ↔ Opposed check_3915041743a0_15 f :=
  opposed_iff _ _
example : probes check_3915041743a0_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第十一条（节选）　学前教育机构变更行政许可事项的，应当到原行政许可、登记机关办理变更登记。
条件义务
-/
def check_ce006ee71984_11 : Clause := .duty "学前教育机构变更行政许可事项的" "" "到原行政许可、登记机关办理变更登记"
theorem rule_ce006ee71984_11 (f : Key → Fact) :
    evaluate check_ce006ee71984_11 f = .opposed ↔ Opposed check_ce006ee71984_11 f :=
  opposed_iff _ _
example : probes check_ce006ee71984_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第三十一条（节选）　市、县（区）人民政府教育督导机构应当对学前教育发展规划落实、经费保障、保教质量、管理水平、教师待遇等事项进行督查，并纳入年度教育工作督导考核范围。
并列义务
-/
def check_ce006ee71984_31 : Clause := .both "市、县（区）人民政府教育督导机构" "对学前教育发展规划落实、经费保障、保教质量、管理水平、教师待遇等事项进行督查" "纳入年度教育工作督导考核范围"
theorem rule_ce006ee71984_31 (f : Key → Fact) :
    evaluate check_ce006ee71984_31 f = .opposed ↔ Opposed check_ce006ee71984_31 f :=
  opposed_iff _ _
example : probes check_ce006ee71984_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第十三条（节选）　建设工程毗邻市政设施的，应当按照国家规定留出安全间距。
条件义务
-/
def check_060a05c4725d_13 : Clause := .duty "建设工程毗邻市政设施的" "" "按照国家规定留出安全间距"
theorem rule_060a05c4725d_13 (f : Key → Fact) :
    evaluate check_060a05c4725d_13 f = .opposed ↔ Opposed check_060a05c4725d_13 f :=
  opposed_iff _ _
example : probes check_060a05c4725d_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843e7f30362
原文节选
第十六条（节选）　驻军所在地的公共就业服务机构应当为随军家属提供职业介绍、职业指导和职业培训等就业服务，并根据用工单位的需求在同等条件下优先推荐随军家属就业。
并列义务
-/
def check_1733519e77a0_16 : Clause := .both "驻军所在地的公共就业服务机构" "为随军家属提供职业介绍、职业指导和职业培训等就业服务" "根据用工单位的需求在同等条件下优先推荐随军家属就业"
theorem rule_1733519e77a0_16 (f : Key → Fact) :
    evaluate check_1733519e77a0_16 f = .opposed ↔ Opposed check_1733519e77a0_16 f :=
  opposed_iff _ _
example : probes check_1733519e77a0_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843e7f30362
原文节选
第二十条（节选）　家居农村的现役军人家属住房困难需要自建房屋的，当地人民政府应当在宅基地等方面给予照顾。
条件义务
-/
def check_1733519e77a0_20 : Clause := .duty "家居农村的现役军人家属住房困难需要自建房屋的" "当地人民政府" "在宅基地等方面给予照顾"
theorem rule_1733519e77a0_20 (f : Key → Fact) :
    evaluate check_1733519e77a0_20 f = .opposed ↔ Opposed check_1733519e77a0_20 f :=
  opposed_iff _ _
example : probes check_1733519e77a0_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第十九条（节选）　国家机关、企事业单位、社会组织应当将文明行为规范纳入本单位职业规范要求，并将文明行为规范纳入本单位入职培训、岗位培训内容。
并列义务
-/
def check_8331c10064b1_19 : Clause := .both "国家机关、企事业单位、社会组织" "将文明行为规范纳入本单位职业规范要求" "将文明行为规范纳入本单位入职培训、岗位培训内容"
theorem rule_8331c10064b1_19 (f : Key → Fact) :
    evaluate check_8331c10064b1_19 f = .opposed ↔ Opposed check_8331c10064b1_19 f :=
  opposed_iff _ _
example : probes check_8331c10064b1_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第十四条（节选）　在用机动车环保检验不合格的，公安机关交通管理部门不得核发机动车安全技术检验合格标志。
条件禁止
-/
def check_f7d4b1485ddf_14 : Clause := .ban "在用机动车环保检验不合格的" "公安机关交通管理部门" "核发机动车安全技术检验合格标志"
theorem rule_f7d4b1485ddf_14 (f : Key → Fact) :
    evaluate check_f7d4b1485ddf_14 f = .opposed ↔ Opposed check_f7d4b1485ddf_14 f :=
  opposed_iff _ _
example : probes check_f7d4b1485ddf_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e700105d47c38
原文节选
第十一条（节选）　设计用途为厨房、卫生间、阳台、地下储藏室等其他非居住空间的，不得居住。
条件禁止
-/
def check_27fbc8545fb0_11 : Clause := .ban "设计用途为厨房、卫生间、阳台、地下储藏室等其他非居住空间的" "" "居住"
theorem rule_27fbc8545fb0_11 (f : Key → Fact) :
    evaluate check_27fbc8545fb0_11 f = .opposed ↔ Opposed check_27fbc8545fb0_11 f :=
  opposed_iff _ _
example : probes check_27fbc8545fb0_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第四十条（节选）　市和县、区人民政府及其有关部门应当对淮南牛肉汤制作技艺代表性传承人的技艺传承、技术研发和创新、业务拓展等活动给予政策支持，并建立传承人的传承贡献评价机制。
并列义务
-/
def check_ee3e9f77467a_40 : Clause := .both "市和县、区人民政府及其有关部门" "对淮南牛肉汤制作技艺代表性传承人的技艺传承、技术研发和创新、业务拓展等活动给予政策支持" "建立传承人的传承贡献评价机制"
theorem rule_ee3e9f77467a_40 (f : Key → Fact) :
    evaluate check_ee3e9f77467a_40 f = .opposed ↔ Opposed check_ee3e9f77467a_40 f :=
  opposed_iff _ _
example : probes check_ee3e9f77467a_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市舜耕山风景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1
原文节选
第十四条（节选）　需要建设污染防治设施的，应当与主体工程同时设计、同时施工、同时投入使用。
条件义务
-/
def check_3b54be59c4c1_14 : Clause := .duty "需要建设污染防治设施的" "" "与主体工程同时设计、同时施工、同时投入使用"
theorem rule_3b54be59c4c1_14 (f : Key → Fact) :
    evaluate check_3b54be59c4c1_14 f = .opposed ↔ Opposed check_3b54be59c4c1_14 f :=
  opposed_iff _ _
example : probes check_3b54be59c4c1_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市舜耕山风景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1
原文节选
第十五条（节选）　建设活动需要临时占地的，应当依法办理审批手续。
条件义务
-/
def check_3b54be59c4c1_15 : Clause := .duty "建设活动需要临时占地的" "" "依法办理审批手续"
theorem rule_3b54be59c4c1_15 (f : Key → Fact) :
    evaluate check_3b54be59c4c1_15 f = .opposed ↔ Opposed check_3b54be59c4c1_15 f :=
  opposed_iff _ _
example : probes check_3b54be59c4c1_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市舜耕山风景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1
原文节选
第十七条（节选）　确需改变风景区内土地使用性质的，应当依法办理审批手续。
条件义务
-/
def check_3b54be59c4c1_17 : Clause := .duty "确需改变风景区内土地使用性质的" "" "依法办理审批手续"
theorem rule_3b54be59c4c1_17 (f : Key → Fact) :
    evaluate check_3b54be59c4c1_17 f = .opposed ↔ Opposed check_3b54be59c4c1_17 f :=
  opposed_iff _ _
example : probes check_3b54be59c4c1_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第十一条（节选）　办理机动车转移、变更、注销登记和申请检验合格标志以及办理机动车驾驶证换证手续的，应当将涉及的道路交通安全违法行为处理完毕。
条件义务
-/
def check_1310f342a142_11 : Clause := .duty "办理机动车转移、变更、注销登记和申请检验合格标志以及办理机动车驾驶证换证手续的" "" "将涉及的道路交通安全违法行为处理完毕"
theorem rule_1310f342a142_11 (f : Key → Fact) :
    evaluate check_1310f342a142_11 f = .opposed ↔ Opposed check_1310f342a142_11 f :=
  opposed_iff _ _
example : probes check_1310f342a142_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第十四条（节选）　校车及校车驾驶人违反道路交通安全法律、法规以及规章的，公安机关交通管理部门应当在教育和处罚后将相关交通安全违法情况抄送教育行政部门和校车使用单位。
条件义务
-/
def check_1310f342a142_14 : Clause := .duty "校车及校车驾驶人违反道路交通安全法律、法规以及规章的" "公安机关交通管理部门" "在教育和处罚后将相关交通安全违法情况抄送教育行政部门和校车使用单位"
theorem rule_1310f342a142_14 (f : Key → Fact) :
    evaluate check_1310f342a142_14 f = .opposed ↔ Opposed check_1310f342a142_14 f :=
  opposed_iff _ _
example : probes check_1310f342a142_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第三十五条（节选）　既有公共建筑、商业街区、居住区以及大中型建筑未按规定配建停车场或者配建的停车场达不到标准的，应当限期补建或者扩建。
条件义务
-/
def check_1310f342a142_35 : Clause := .duty "既有公共建筑、商业街区、居住区以及大中型建筑未按规定配建停车场或者配建的停车场达不到标准的" "" "限期补建或者扩建"
theorem rule_1310f342a142_35 (f : Key → Fact) :
    evaluate check_1310f342a142_35 f = .opposed ↔ Opposed check_1310f342a142_35 f :=
  opposed_iff _ _
example : probes check_1310f342a142_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第五十二条（节选）　当事人提供相应的合法证明或者补办相应手续的，应当及时退还机动车。
条件义务
-/
def check_1310f342a142_52 : Clause := .duty "当事人提供相应的合法证明或者补办相应手续的" "" "及时退还机动车"
theorem rule_1310f342a142_52 (f : Key → Fact) :
    evaluate check_1310f342a142_52 f = .opposed ↔ Opposed check_1310f342a142_52 f :=
  opposed_iff _ _
example : probes check_1310f342a142_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
