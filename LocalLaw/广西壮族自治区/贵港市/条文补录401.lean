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

/- 《贵港市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2a821d7208f
原文节选
第九条（节选）　对于改造新能源专用充能停车泊位、充能设施的，发展改革、住房城乡建设、消防救援、供电等部门应当加强服务指导。
条件义务
-/
def check_7701f799edc0_9 : Clause := .duty "对于改造新能源专用充能停车泊位、充能设施的" "发展改革、住房城乡建设、消防救援、供电等部门" "加强服务指导"
theorem rule_7701f799edc0_9 (f : Key → Fact) :
    evaluate check_7701f799edc0_9 f = .opposed ↔ Opposed check_7701f799edc0_9 f :=
  opposed_iff _ _
example : probes check_7701f799edc0_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵港市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2a821d7208f
原文节选
第十四条（节选）　利用城市道路、体育场馆、广场、公园、人防工程等地下空间资源建设公共停车设施的，不得影响原有设施的使用功能和安全。
条件禁止
-/
def check_7701f799edc0_14 : Clause := .ban "利用城市道路、体育场馆、广场、公园、人防工程等地下空间资源建设公共停车设施的" "" "影响原有设施的使用功能和安全"
theorem rule_7701f799edc0_14 (f : Key → Fact) :
    evaluate check_7701f799edc0_14 f = .opposed ↔ Opposed check_7701f799edc0_14 f :=
  opposed_iff _ _
example : probes check_7701f799edc0_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵港市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2a821d7208f
原文节选
第十七条（节选）　停车设施使用实行服务收费的，应当根据停车设施性质和类别实行政府定价、政府指导价和市场调节价。
条件义务
-/
def check_7701f799edc0_17 : Clause := .duty "停车设施使用实行服务收费的" "" "根据停车设施性质和类别实行政府定价、政府指导价和市场调节价"
theorem rule_7701f799edc0_17 (f : Key → Fact) :
    evaluate check_7701f799edc0_17 f = .opposed ↔ Opposed check_7701f799edc0_17 f :=
  opposed_iff _ _
example : probes check_7701f799edc0_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第二十九条（节选）　出现基本设施故障以及需要更换、维修的，应当及时更换、维修。
条件义务
-/
def check_cb7414ef6d48_29 : Clause := .duty "出现基本设施故障以及需要更换、维修的" "" "及时更换、维修"
theorem rule_cb7414ef6d48_29 (f : Key → Fact) :
    evaluate check_cb7414ef6d48_29 f = .opposed ↔ Opposed check_cb7414ef6d48_29 f :=
  opposed_iff _ _
example : probes check_cb7414ef6d48_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第十八条（节选）　委托有关单位养护、维修的，城市道路行政主管部门应当将委托内容向社会公告。
条件义务
-/
def check_64044345efd6_18 : Clause := .duty "委托有关单位养护、维修的" "城市道路行政主管部门" "将委托内容向社会公告"
theorem rule_64044345efd6_18 (f : Key → Fact) :
    evaluate check_64044345efd6_18 f = .opposed ↔ Opposed check_64044345efd6_18 f :=
  opposed_iff _ _
example : probes check_64044345efd6_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第二十六条（节选）　因交通通行需要或者占地面积小于3平方米等特殊情况不能设置固定式围挡的，应当设置移动式围挡。
条件义务
-/
def check_64044345efd6_26 : Clause := .duty "因交通通行需要或者占地面积小于3平方米等特殊情况不能设置固定式围挡的" "" "设置移动式围挡"
theorem rule_64044345efd6_26 (f : Key → Fact) :
    evaluate check_64044345efd6_26 f = .opposed ↔ Opposed check_64044345efd6_26 f :=
  opposed_iff _ _
example : probes check_64044345efd6_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第三十五条（节选）　施划、调整城市道路机动车停车泊位的，应当规定停放时段。
条件义务
-/
def check_64044345efd6_35 : Clause := .duty "施划、调整城市道路机动车停车泊位的" "" "规定停放时段"
theorem rule_64044345efd6_35 (f : Key → Fact) :
    evaluate check_64044345efd6_35 f = .opposed ↔ Opposed check_64044345efd6_35 f :=
  opposed_iff _ _
example : probes check_64044345efd6_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第三十六条（节选）　机动车停放在停车泊位的，不得超过限时停车标志、标线标明的时间。
条件禁止
-/
def check_64044345efd6_36 : Clause := .ban "机动车停放在停车泊位的" "" "超过限时停车标志、标线标明的时间"
theorem rule_64044345efd6_36 (f : Key → Fact) :
    evaluate check_64044345efd6_36 f = .opposed ↔ Opposed check_64044345efd6_36 f :=
  opposed_iff _ _
example : probes check_64044345efd6_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵港市平南龚州生态园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
原文节选
第八条（节选）　确需对生态园规划进行调整或者变更的，应当按原审批程序报批。
条件义务
-/
def check_75bb43cd6416_8 : Clause := .duty "确需对生态园规划进行调整或者变更的" "" "按原审批程序报批"
theorem rule_75bb43cd6416_8 (f : Key → Fact) :
    evaluate check_75bb43cd6416_8 f = .opposed ↔ Opposed check_75bb43cd6416_8 f :=
  opposed_iff _ _
example : probes check_75bb43cd6416_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵港市平南龚州生态园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
原文节选
第二十三条（节选）　临时摆摊经营的，应当在指定时间、区域内经营。
条件义务
-/
def check_75bb43cd6416_23 : Clause := .duty "临时摆摊经营的" "" "在指定时间、区域内经营"
theorem rule_75bb43cd6416_23 (f : Key → Fact) :
    evaluate check_75bb43cd6416_23 f = .opposed ↔ Opposed check_75bb43cd6416_23 f :=
  opposed_iff _ _
example : probes check_75bb43cd6416_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵港市平南龚州生态园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
原文节选
第二十八条（节选）　对生态园树木、草坪、设施造成损坏的，应当赔偿。
条件义务
-/
def check_75bb43cd6416_28 : Clause := .duty "对生态园树木、草坪、设施造成损坏的" "" "赔偿"
theorem rule_75bb43cd6416_28 (f : Key → Fact) :
    evaluate check_75bb43cd6416_28 f = .opposed ↔ Opposed check_75bb43cd6416_28 f :=
  opposed_iff _ _
example : probes check_75bb43cd6416_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵港市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f
原文节选
第十六条（节选）　畜禽养殖废弃物经处理后向环境排放的，应当符合国家、自治区的相关规定。
条件义务
-/
def check_f912e94e4d4f_16 : Clause := .duty "畜禽养殖废弃物经处理后向环境排放的" "" "符合国家、自治区的相关规定"
theorem rule_f912e94e4d4f_16 (f : Key → Fact) :
    evaluate check_f912e94e4d4f_16 f = .opposed ↔ Opposed check_f912e94e4d4f_16 f :=
  opposed_iff _ _
example : probes check_f912e94e4d4f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵港市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f
原文节选
第十八条（节选）　对生态环境造成损害的，应当依法承担修复责任和损害赔偿责任。
条件义务
-/
def check_f912e94e4d4f_18 : Clause := .duty "对生态环境造成损害的" "" "依法承担修复责任和损害赔偿责任"
theorem rule_f912e94e4d4f_18 (f : Key → Fact) :
    evaluate check_f912e94e4d4f_18 f = .opposed ↔ Opposed check_f912e94e4d4f_18 f :=
  opposed_iff _ _
example : probes check_f912e94e4d4f_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第十六条（节选）　报送的相关材料不符合前三款规定的，应当补充完善。
条件义务
-/
def check_220289818c48_16 : Clause := .duty "报送的相关材料不符合前三款规定的" "" "补充完善"
theorem rule_220289818c48_16 (f : Key → Fact) :
    evaluate check_220289818c48_16 f = .opposed ↔ Opposed check_220289818c48_16 f :=
  opposed_iff _ _
example : probes check_220289818c48_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第三十五条（节选）　不列入常务委员会会议议程的，应当及时向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_220289818c48_35 : Clause := .duty "不列入常务委员会会议议程的" "" "及时向常务委员会会议报告或者向提案人说明"
theorem rule_220289818c48_35 (f : Key → Fact) :
    evaluate check_220289818c48_35 f = .opposed ↔ Opposed check_220289818c48_35 f :=
  opposed_iff _ _
example : probes check_220289818c48_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第四十六条（节选）　专门委员会之间对法规草案的重要问题不能取得一致意见的，应当向主任会议报告。
条件义务
-/
def check_220289818c48_46 : Clause := .duty "专门委员会之间对法规草案的重要问题不能取得一致意见的" "" "向主任会议报告"
theorem rule_220289818c48_46 (f : Key → Fact) :
    evaluate check_220289818c48_46 f = .opposed ↔ Opposed check_220289818c48_46 f :=
  opposed_iff _ _
example : probes check_220289818c48_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第五十六条（节选）　决定对市人民代表大会通过的地方性法规不再报请批准的，应当向下一次市人民代表大会会议报告。
条件义务
-/
def check_220289818c48_56 : Clause := .duty "决定对市人民代表大会通过的地方性法规不再报请批准的" "" "向下一次市人民代表大会会议报告"
theorem rule_220289818c48_56 (f : Key → Fact) :
    evaluate check_220289818c48_56 f = .opposed ↔ Opposed check_220289818c48_56 f :=
  opposed_iff _ _
example : probes check_220289818c48_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第八条（节选）　县人民政府及其有关部门应当加强鹏山保护志愿服务的引导、组织和培训工作，并提供必要的信息支持。
并列义务
-/
def check_9010004980d3_8 : Clause := .both "县人民政府及其有关部门" "加强鹏山保护志愿服务的引导、组织和培训工作" "提供必要的信息支持"
theorem rule_9010004980d3_8 (f : Key → Fact) :
    evaluate check_9010004980d3_8 f = .opposed ↔ Opposed check_9010004980d3_8 f :=
  opposed_iff _ _
example : probes check_9010004980d3_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第十条（节选）　确需修改的，应当依照原编制和批准程序进行。
条件义务
-/
def check_9010004980d3_10 : Clause := .duty "确需修改的" "" "依照原编制和批准程序进行"
theorem rule_9010004980d3_10 (f : Key → Fact) :
    evaluate check_9010004980d3_10 f = .opposed ↔ Opposed check_9010004980d3_10 f :=
  opposed_iff _ _
example : probes check_9010004980d3_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第十一条（节选）　确因生态保护和灾害防治需要进行建设的，应当报县人民政府批准。
条件义务
-/
def check_9010004980d3_11 : Clause := .duty "确因生态保护和灾害防治需要进行建设的" "" "报县人民政府批准"
theorem rule_9010004980d3_11 (f : Key → Fact) :
    evaluate check_9010004980d3_11 f = .opposed ↔ Opposed check_9010004980d3_11 f :=
  opposed_iff _ _
example : probes check_9010004980d3_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第三十二条（节选）　临时摆摊经营的，应当在指定的时段、区域内经营。
条件义务
-/
def check_9010004980d3_32 : Clause := .duty "临时摆摊经营的" "" "在指定的时段、区域内经营"
theorem rule_9010004980d3_32 (f : Key → Fact) :
    evaluate check_9010004980d3_32 f = .opposed ↔ Opposed check_9010004980d3_32 f :=
  opposed_iff _ _
example : probes check_9010004980d3_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
