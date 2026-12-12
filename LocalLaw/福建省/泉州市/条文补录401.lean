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

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第十条（节选）　确需调整或者修改的，应当按照规划制定程序报原批准机关批准。
条件义务
-/
def check_706626cb4662_10 : Clause := .duty "确需调整或者修改的" "" "按照规划制定程序报原批准机关批准"
theorem rule_706626cb4662_10 (f : Key → Fact) :
    evaluate check_706626cb4662_10 f = .opposed ↔ Opposed check_706626cb4662_10 f :=
  opposed_iff _ _
example : probes check_706626cb4662_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文节选
第二条（节选）　中山路骑楼建筑保护范围内涉及文物、历史建筑保护的，应当执行文物、历史建筑保护法律、法规的规定。
条件义务
-/
def check_b690f3e35f83_2 : Clause := .duty "中山路骑楼建筑保护范围内涉及文物、历史建筑保护的" "" "执行文物、历史建筑保护法律、法规的规定"
theorem rule_b690f3e35f83_2 (f : Key → Fact) :
    evaluate check_b690f3e35f83_2 f = .opposed ↔ Opposed check_b690f3e35f83_2 f :=
  opposed_iff _ _
example : probes check_b690f3e35f83_2 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文节选
第十九条（节选）　鲤城区人民政府应当建立微型消防站，并合理确定站房位置。
并列义务
-/
def check_b690f3e35f83_19 : Clause := .both "鲤城区人民政府" "建立微型消防站" "合理确定站房位置"
theorem rule_b690f3e35f83_19 (f : Key → Fact) :
    evaluate check_b690f3e35f83_19 f = .opposed ↔ Opposed check_b690f3e35f83_19 f :=
  opposed_iff _ _
example : probes check_b690f3e35f83_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第十九条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_b81f696610d8_19 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_b81f696610d8_19 (f : Key → Fact) :
    evaluate check_b81f696610d8_19 f = .opposed ↔ Opposed check_b81f696610d8_19 f :=
  opposed_iff _ _
example : probes check_b81f696610d8_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第三十四条（节选）　对有关的专门委员会、常务委员会有关工作机构的重要意见没有采纳的，应当向有关的专门委员会、常务委员会有关工作机构反馈。
条件义务
-/
def check_b81f696610d8_34 : Clause := .duty "对有关的专门委员会、常务委员会有关工作机构的重要意见没有采纳的" "" "向有关的专门委员会、常务委员会有关工作机构反馈"
theorem rule_b81f696610d8_34 (f : Key → Fact) :
    evaluate check_b81f696610d8_34 f = .opposed ↔ Opposed check_b81f696610d8_34 f :=
  opposed_iff _ _
example : probes check_b81f696610d8_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第六十三条（节选）　未能在期限内制定的，应当向常务委员会说明情况。
条件义务
-/
def check_b81f696610d8_63 : Clause := .duty "未能在期限内制定的" "" "向常务委员会说明情况"
theorem rule_b81f696610d8_63 (f : Key → Fact) :
    evaluate check_b81f696610d8_63 f = .opposed ↔ Opposed check_b81f696610d8_63 f :=
  opposed_iff _ _
example : probes check_b81f696610d8_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第十条（节选）　单位和个人提出申报华侨历史遗存建议的，县（市、区）华侨历史遗存管理部门应当按照职责开展调查。
条件义务
-/
def check_498a603c3610_10 : Clause := .duty "单位和个人提出申报华侨历史遗存建议的" "县（市、区）华侨历史遗存管理部门" "按照职责开展调查"
theorem rule_498a603c3610_10 (f : Key → Fact) :
    evaluate check_498a603c3610_10 f = .opposed ↔ Opposed check_498a603c3610_10 f :=
  opposed_iff _ _
example : probes check_498a603c3610_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第十九条（节选）　不可移动华侨历史遗存有损毁危险的，保护责任人应当采取加固等抢救保护措施。
条件义务
-/
def check_498a603c3610_19 : Clause := .duty "不可移动华侨历史遗存有损毁危险的" "保护责任人" "采取加固等抢救保护措施"
theorem rule_498a603c3610_19 (f : Key → Fact) :
    evaluate check_498a603c3610_19 f = .opposed ↔ Opposed check_498a603c3610_19 f :=
  opposed_iff _ _
example : probes check_498a603c3610_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第九条（节选）　确需修改的，应当报经原审批机关批准。
条件义务
-/
def check_5233eeaf1b03_9 : Clause := .duty "确需修改的" "" "报经原审批机关批准"
theorem rule_5233eeaf1b03_9 (f : Key → Fact) :
    evaluate check_5233eeaf1b03_9 f = .opposed ↔ Opposed check_5233eeaf1b03_9 f :=
  opposed_iff _ _
example : probes check_5233eeaf1b03_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第二十九条（节选）　市、县（市、区）人民政府在历史城区、历史文化街区、历史建筑保护范围内依法实施房屋征收的，应当事先开展历史文化遗产普查等工作。
条件义务
-/
def check_5233eeaf1b03_29 : Clause := .duty "市、县（市、区）人民政府在历史城区、历史文化街区、历史建筑保护范围内依法实施房屋征收的" "" "事先开展历史文化遗产普查等工作"
theorem rule_5233eeaf1b03_29 (f : Key → Fact) :
    evaluate check_5233eeaf1b03_29 f = .opposed ↔ Opposed check_5233eeaf1b03_29 f :=
  opposed_iff _ _
example : probes check_5233eeaf1b03_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第十八条（节选）　普通学校接收孤独症儿童就读的，市、县（市、区）教育、财政部门应当按照接收人数核拨特殊教育生均经费。
条件义务
-/
def check_1cb202aeb7f6_18 : Clause := .duty "普通学校接收孤独症儿童就读的" "市、县（市、区）教育、财政部门" "按照接收人数核拨特殊教育生均经费"
theorem rule_1cb202aeb7f6_18 (f : Key → Fact) :
    evaluate check_1cb202aeb7f6_18 f = .opposed ↔ Opposed check_1cb202aeb7f6_18 f :=
  opposed_iff _ _
example : probes check_1cb202aeb7f6_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第十九条（节选）　市、县（市、区）特殊教育学校应当根据实际需要开设孤独症班，并按照规定标准配备相应师资和教学支持条件。
并列义务
-/
def check_1cb202aeb7f6_19 : Clause := .both "市、县（市、区）特殊教育学校" "根据实际需要开设孤独症班" "按照规定标准配备相应师资和教学支持条件"
theorem rule_1cb202aeb7f6_19 (f : Key → Fact) :
    evaluate check_1cb202aeb7f6_19 f = .opposed ↔ Opposed check_1cb202aeb7f6_19 f :=
  opposed_iff _ _
example : probes check_1cb202aeb7f6_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第十四条（节选）　空调外机滴水影响市容或者他人的，应当采取措施予以整改。
条件义务
-/
def check_b6387b71898a_14 : Clause := .duty "空调外机滴水影响市容或者他人的" "" "采取措施予以整改"
theorem rule_b6387b71898a_14 (f : Key → Fact) :
    evaluate check_b6387b71898a_14 f = .opposed ↔ Opposed check_b6387b71898a_14 f :=
  opposed_iff _ _
example : probes check_b6387b71898a_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泉州市晋江洛阳江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
原文节选
第十四条（节选）　市、县（市、区）人民政府应当在饮用水水源保护区和准保护区的边界设立明显的警示标志，并在县级以上饮用水水源一级保护区周围安装全程监控设施。
并列义务
-/
def check_4a1070bdf27d_14 : Clause := .both "市、县（市、区）人民政府" "在饮用水水源保护区和准保护区的边界设立明显的警示标志" "在县级以上饮用水水源一级保护区周围安装全程监控设施"
theorem rule_4a1070bdf27d_14 (f : Key → Fact) :
    evaluate check_4a1070bdf27d_14 f = .opposed ↔ Opposed check_4a1070bdf27d_14 f :=
  opposed_iff _ _
example : probes check_4a1070bdf27d_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泉州市晋江洛阳江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
原文节选
第十六条（节选）　公安机关应当将饮用水水源保护区列入危险化学品运输车辆限制通行区域，并设置明显标志。
并列义务
-/
def check_4a1070bdf27d_16 : Clause := .both "公安机关" "将饮用水水源保护区列入危险化学品运输车辆限制通行区域" "设置明显标志"
theorem rule_4a1070bdf27d_16 (f : Key → Fact) :
    evaluate check_4a1070bdf27d_16 f = .opposed ↔ Opposed check_4a1070bdf27d_16 f :=
  opposed_iff _ _
example : probes check_4a1070bdf27d_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第十一条（节选）　利用人防工程建设停车场的，应当遵守人防工程管理法律、法规的规定。
条件义务
-/
def check_e27151783690_11 : Clause := .duty "利用人防工程建设停车场的" "" "遵守人防工程管理法律、法规的规定"
theorem rule_e27151783690_11 (f : Key → Fact) :
    evaluate check_e27151783690_11 f = .opposed ↔ Opposed check_e27151783690_11 f :=
  opposed_iff _ _
example : probes check_e27151783690_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第十二条（节选）　新建停车场项目涉及使用新增建设用地的，应当在土地利用年度计划指标中优先予以安排。
条件义务
-/
def check_e27151783690_12 : Clause := .duty "新建停车场项目涉及使用新增建设用地的" "" "在土地利用年度计划指标中优先予以安排"
theorem rule_e27151783690_12 (f : Key → Fact) :
    evaluate check_e27151783690_12 f = .opposed ↔ Opposed check_e27151783690_12 f :=
  opposed_iff _ _
example : probes check_e27151783690_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第三十一条（节选）　在道路上临时停车的，不得妨碍其他车辆、行人通行。
条件禁止
-/
def check_e27151783690_31 : Clause := .ban "在道路上临时停车的" "" "妨碍其他车辆、行人通行"
theorem rule_e27151783690_31 (f : Key → Fact) :
    evaluate check_e27151783690_31 f = .opposed ↔ Opposed check_e27151783690_31 f :=
  opposed_iff _ _
example : probes check_e27151783690_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泉州市砂石资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966744c925078e
原文节选
第十五条（节选）　项目业主单位、相关行业主管部门发现未按照规定处置自用外剩余砂石的，应当及时制止并报自然资源主管部门依法处理。
条件义务
-/
def check_e959b7525f4b_15 : Clause := .duty "项目业主单位、相关行业主管部门发现未按照规定处置自用外剩余砂石的" "" "及时制止并报自然资源主管部门依法处理"
theorem rule_e959b7525f4b_15 (f : Key → Fact) :
    evaluate check_e959b7525f4b_15 f = .opposed ↔ Opposed check_e959b7525f4b_15 f :=
  opposed_iff _ _
example : probes check_e959b7525f4b_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第九条（节选）　处理自然人信用信息的，应当遵守个人信息保护有关法律、法规的规定。
条件义务
-/
def check_c3f7e276aea0_9 : Clause := .duty "处理自然人信用信息的" "" "遵守个人信息保护有关法律、法规的规定"
theorem rule_c3f7e276aea0_9 (f : Key → Fact) :
    evaluate check_c3f7e276aea0_9 f = .opposed ↔ Opposed check_c3f7e276aea0_9 f :=
  opposed_iff _ _
example : probes check_c3f7e276aea0_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
