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

/- 《江西阳际峰国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658
原文节选
第二十八条（节选）　在江西阳际峰保护区一般控制区内开展相关科学研究、科普宣传、生态旅游、教育文化体育等公共服务活动的，应当符合江西阳际峰保护区保护目标和规划要求。
条件义务
-/
def check_af16bb8c4a13_28 : Clause := .duty "在江西阳际峰保护区一般控制区内开展相关科学研究、科普宣传、生态旅游、教育文化体育等公共服务活动的" "" "符合江西阳际峰保护区保护目标和规划要求"
theorem rule_af16bb8c4a13_28 (f : Key → Fact) :
    evaluate check_af16bb8c4a13_28 f = .opposed ↔ Opposed check_af16bb8c4a13_28 f :=
  opposed_iff _ _
example : probes check_af16bb8c4a13_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文节选
第二十七条（节选）　生态环境主管部门应当对信江饮用水水源实施水质自动监测、开展水环境质量评估，并定期公布监测结果、评估报告。
并列义务
-/
def check_b61346a612a5_27 : Clause := .both "生态环境主管部门" "对信江饮用水水源实施水质自动监测、开展水环境质量评估" "定期公布监测结果、评估报告"
theorem rule_b61346a612a5_27 (f : Key → Fact) :
    evaluate check_b61346a612a5_27 f = .opposed ↔ Opposed check_b61346a612a5_27 f :=
  opposed_iff _ _
example : probes check_b61346a612a5_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第三十一条（节选）　主任会议决定不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_ac889c8e4b5b_31 : Clause := .duty "主任会议决定不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_ac889c8e4b5b_31 (f : Key → Fact) :
    evaluate check_ac889c8e4b5b_31 f = .opposed ↔ Opposed check_ac889c8e4b5b_31 f :=
  opposed_iff _ _
example : probes check_ac889c8e4b5b_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第三十七条（节选）　对有关的专门委员会或者常务委员会工作机构的重要审议或者审查意见没有采纳的，应当向有关的专门委员会或者常务委员会工作机构反馈。
条件义务
-/
def check_ac889c8e4b5b_37 : Clause := .duty "对有关的专门委员会或者常务委员会工作机构的重要审议或者审查意见没有采纳的" "" "向有关的专门委员会或者常务委员会工作机构反馈"
theorem rule_ac889c8e4b5b_37 (f : Key → Fact) :
    evaluate check_ac889c8e4b5b_37 f = .opposed ↔ Opposed check_ac889c8e4b5b_37 f :=
  opposed_iff _ _
example : probes check_ac889c8e4b5b_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第六十一条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_ac889c8e4b5b_61 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_ac889c8e4b5b_61 (f : Key → Fact) :
    evaluate check_ac889c8e4b5b_61 f = .opposed ↔ Opposed check_ac889c8e4b5b_61 f :=
  opposed_iff _ _
example : probes check_ac889c8e4b5b_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹰潭市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181983198da01985ab043e67a7e
原文节选
第九条（节选）　向农田灌溉渠道排放城镇污水以及未综合利用的畜禽养殖废水、农产品加工废水的，应当保证其下游最近的灌溉取水点的水质符合农田灌溉水质标准。
条件义务
-/
def check_b9c1d544fdb0_9 : Clause := .duty "向农田灌溉渠道排放城镇污水以及未综合利用的畜禽养殖废水、农产品加工废水的" "" "保证其下游最近的灌溉取水点的水质符合农田灌溉水质标准"
theorem rule_b9c1d544fdb0_9 (f : Key → Fact) :
    evaluate check_b9c1d544fdb0_9 f = .opposed ↔ Opposed check_b9c1d544fdb0_9 f :=
  opposed_iff _ _
example : probes check_b9c1d544fdb0_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹰潭市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181983198da01985ab043e67a7e
原文节选
第十条（节选）　从事规模以下畜禽养殖的，不得随意弃置、处理畜禽尸体、粪便、污水等畜禽养殖废弃物。
条件禁止
-/
def check_b9c1d544fdb0_10 : Clause := .ban "从事规模以下畜禽养殖的" "" "随意弃置、处理畜禽尸体、粪便、污水等畜禽养殖废弃物"
theorem rule_b9c1d544fdb0_10 (f : Key → Fact) :
    evaluate check_b9c1d544fdb0_10 f = .opposed ↔ Opposed check_b9c1d544fdb0_10 f :=
  opposed_iff _ _
example : probes check_b9c1d544fdb0_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鹰潭市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181983198da01985ab043e67a7e
原文节选
第十三条（节选）　需要采取调整种植结构、退耕还林还草、退耕还湿、轮作休耕等风险管控措施的，各级人民政府及其有关部门应当给予相应的政策支持。
条件义务
-/
def check_b9c1d544fdb0_13 : Clause := .duty "需要采取调整种植结构、退耕还林还草、退耕还湿、轮作休耕等风险管控措施的" "各级人民政府及其有关部门" "给予相应的政策支持"
theorem rule_b9c1d544fdb0_13 (f : Key → Fact) :
    evaluate check_b9c1d544fdb0_13 f = .opposed ↔ Opposed check_b9c1d544fdb0_13 f :=
  opposed_iff _ _
example : probes check_b9c1d544fdb0_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
