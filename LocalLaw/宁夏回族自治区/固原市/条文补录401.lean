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

/- 《固原古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036e7919225bb
原文节选
第五条（节选）　固原市、原州区人民政府应当将固原古城遗址保护纳入国民经济和社会发展规划，并将保护经费列入本级财政预算。
并列义务
-/
def check_0f3af937d1a9_5 : Clause := .both "固原市、原州区人民政府" "将固原古城遗址保护纳入国民经济和社会发展规划" "将保护经费列入本级财政预算"
theorem rule_0f3af937d1a9_5 (f : Key → Fact) :
    evaluate check_0f3af937d1a9_5 f = .opposed ↔ Opposed check_0f3af937d1a9_5 f :=
  opposed_iff _ _
example : probes check_0f3af937d1a9_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第十五条（节选）　设定行政许可、行政收费以及涉及社会公众切身利益等内容的，应当依法举行论证会、听证会或者以其他方式公开听取意见。
条件义务
-/
def check_c1a3abfdb4f8_15 : Clause := .duty "设定行政许可、行政收费以及涉及社会公众切身利益等内容的" "" "依法举行论证会、听证会或者以其他方式公开听取意见"
theorem rule_c1a3abfdb4f8_15 (f : Key → Fact) :
    evaluate check_c1a3abfdb4f8_15 f = .opposed ↔ Opposed check_c1a3abfdb4f8_15 f :=
  opposed_iff _ _
example : probes check_c1a3abfdb4f8_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第二十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_c1a3abfdb4f8_27 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_c1a3abfdb4f8_27 (f : Key → Fact) :
    evaluate check_c1a3abfdb4f8_27 f = .opposed ↔ Opposed check_c1a3abfdb4f8_27 f :=
  opposed_iff _ _
example : probes check_c1a3abfdb4f8_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第三十四条（节选）　对有关委员会的重要意见没有采纳的，应当向其反馈。
条件义务
-/
def check_c1a3abfdb4f8_34 : Clause := .duty "对有关委员会的重要意见没有采纳的" "" "向其反馈"
theorem rule_c1a3abfdb4f8_34 (f : Key → Fact) :
    evaluate check_c1a3abfdb4f8_34 f = .opposed ↔ Opposed check_c1a3abfdb4f8_34 f :=
  opposed_iff _ _
example : probes check_c1a3abfdb4f8_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第五十六条（节选）　法规被修改的，应当公布新的法规文本。
条件义务
-/
def check_c1a3abfdb4f8_56 : Clause := .duty "法规被修改的" "" "公布新的法规文本"
theorem rule_c1a3abfdb4f8_56 (f : Key → Fact) :
    evaluate check_c1a3abfdb4f8_56 f = .opposed ↔ Opposed check_c1a3abfdb4f8_56 f :=
  opposed_iff _ _
example : probes check_c1a3abfdb4f8_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第五十七条（节选）　有关机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_c1a3abfdb4f8_57 : Clause := .duty "有关机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_c1a3abfdb4f8_57 (f : Key → Fact) :
    evaluate check_c1a3abfdb4f8_57 f = .opposed ↔ Opposed check_c1a3abfdb4f8_57 f :=
  opposed_iff _ _
example : probes check_c1a3abfdb4f8_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文节选
第十四条（节选）　固原北朝隋唐墓地保护范围内集体土地改变权属和用途的，应当符合固原北朝隋唐墓地文物保护总体规划的规定。
条件义务
-/
def check_0562b9d3673a_14 : Clause := .duty "固原北朝隋唐墓地保护范围内集体土地改变权属和用途的" "" "符合固原北朝隋唐墓地文物保护总体规划的规定"
theorem rule_0562b9d3673a_14 (f : Key → Fact) :
    evaluate check_0562b9d3673a_14 f = .opposed ↔ Opposed check_0562b9d3673a_14 f :=
  opposed_iff _ _
example : probes check_0562b9d3673a_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文节选
第十八条（节选）　固原北朝隋唐墓地建设控制地带内进行工程建设的，应当事先进行文物保护和环境影响评估并依法进行文物调查、勘探、考古发掘。
条件义务
-/
def check_0562b9d3673a_18 : Clause := .duty "固原北朝隋唐墓地建设控制地带内进行工程建设的" "" "事先进行文物保护和环境影响评估并依法进行文物调查、勘探、考古发掘"
theorem rule_0562b9d3673a_18 (f : Key → Fact) :
    evaluate check_0562b9d3673a_18 f = .opposed ↔ Opposed check_0562b9d3673a_18 f :=
  opposed_iff _ _
example : probes check_0562b9d3673a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文节选
第九条（节选）　建（构）筑物的外立面结构损坏、颜色脱落、墙面剥离或者门窗玻璃破损的，应当及时处理。
条件义务
-/
def check_dca5e18cc380_9 : Clause := .duty "建（构）筑物的外立面结构损坏、颜色脱落、墙面剥离或者门窗玻璃破损的" "" "及时处理"
theorem rule_dca5e18cc380_9 (f : Key → Fact) :
    evaluate check_dca5e18cc380_9 f = .opposed ↔ Opposed check_dca5e18cc380_9 f :=
  opposed_iff _ _
example : probes check_dca5e18cc380_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文节选
第十三条（节选）　城市道路交通标识标线、路缘石、窨井盖、无障碍设施、隔离栅栏、防护栏等破损、缺失、污秽的，管理责任人应当及时修复、更换、清洗。
条件义务
-/
def check_dca5e18cc380_13 : Clause := .duty "城市道路交通标识标线、路缘石、窨井盖、无障碍设施、隔离栅栏、防护栏等破损、缺失、污秽的" "管理责任人" "及时修复、更换、清洗"
theorem rule_dca5e18cc380_13 (f : Key → Fact) :
    evaluate check_dca5e18cc380_13 f = .opposed ↔ Opposed check_dca5e18cc380_13 f :=
  opposed_iff _ _
example : probes check_dca5e18cc380_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文节选
第十四条（节选）　城市道路路面受损的，管理责任人应当及时组织修复。
条件义务
-/
def check_dca5e18cc380_14 : Clause := .duty "城市道路路面受损的" "管理责任人" "及时组织修复"
theorem rule_dca5e18cc380_14 (f : Key → Fact) :
    evaluate check_dca5e18cc380_14 f = .opposed ↔ Opposed check_dca5e18cc380_14 f :=
  opposed_iff _ _
example : probes check_dca5e18cc380_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文节选
第十五条（节选）　交通、电力、通讯、邮政、消防、环卫、生活服务、文体休闲等公共设施破损、锈蚀、脱落、移位的，管理责任人应当及时维护。
条件义务
-/
def check_dca5e18cc380_15 : Clause := .duty "交通、电力、通讯、邮政、消防、环卫、生活服务、文体休闲等公共设施破损、锈蚀、脱落、移位的" "管理责任人" "及时维护"
theorem rule_dca5e18cc380_15 (f : Key → Fact) :
    evaluate check_dca5e18cc380_15 f = .opposed ↔ Opposed check_dca5e18cc380_15 f :=
  opposed_iff _ _
example : probes check_dca5e18cc380_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文节选
第十六条（节选）　在道路上设置的各类管线、架空杆线及其附属设施破损、移位、坠落的，管理责任人应当及时进行处置。
条件义务
-/
def check_dca5e18cc380_16 : Clause := .duty "在道路上设置的各类管线、架空杆线及其附属设施破损、移位、坠落的" "管理责任人" "及时进行处置"
theorem rule_dca5e18cc380_16 (f : Key → Fact) :
    evaluate check_dca5e18cc380_16 f = .opposed ↔ Opposed check_dca5e18cc380_16 f :=
  opposed_iff _ _
example : probes check_dca5e18cc380_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文节选
第十七条（节选）　市政灯光照明设施污损、残缺、故障的，管理责任人应当及时维护、修复或者更换。
条件义务
-/
def check_dca5e18cc380_17 : Clause := .duty "市政灯光照明设施污损、残缺、故障的" "管理责任人" "及时维护、修复或者更换"
theorem rule_dca5e18cc380_17 (f : Key → Fact) :
    evaluate check_dca5e18cc380_17 f = .opposed ↔ Opposed check_dca5e18cc380_17 f :=
  opposed_iff _ _
example : probes check_dca5e18cc380_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文节选
第二十一条（节选）　占用城市道路设置集贸市场、经营性流动摊点或者在公共场所摆摊设点从事经营性活动的，应当符合城市市容管理规定。
条件义务
-/
def check_dca5e18cc380_21 : Clause := .duty "占用城市道路设置集贸市场、经营性流动摊点或者在公共场所摆摊设点从事经营性活动的" "" "符合城市市容管理规定"
theorem rule_dca5e18cc380_21 (f : Key → Fact) :
    evaluate check_dca5e18cc380_21 f = .opposed ↔ Opposed check_dca5e18cc380_21 f :=
  opposed_iff _ _
example : probes check_dca5e18cc380_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文节选
第二十二条（节选）　户外广告设施破损、陈旧、污秽的，管理责任人应当及时维修、更换或者拆除。
条件义务
-/
def check_dca5e18cc380_22 : Clause := .duty "户外广告设施破损、陈旧、污秽的" "管理责任人" "及时维修、更换或者拆除"
theorem rule_dca5e18cc380_22 (f : Key → Fact) :
    evaluate check_dca5e18cc380_22 f = .opposed ↔ Opposed check_dca5e18cc380_22 f :=
  opposed_iff _ _
example : probes check_dca5e18cc380_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《固原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0263fc4a613a
原文节选
第四条（节选）　市、县（区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，并将所需经费纳入本级财政预算。
并列义务
-/
def check_17f1a77338db_4 : Clause := .both "市、县（区）人民政府" "将文明行为促进工作纳入国民经济和社会发展规划" "将所需经费纳入本级财政预算"
theorem rule_17f1a77338db_4 (f : Key → Fact) :
    evaluate check_17f1a77338db_4 f = .opposed ↔ Opposed check_17f1a77338db_4 f :=
  opposed_iff _ _
example : probes check_17f1a77338db_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第二十五条（节选）　确因特殊情况无法避开的，应当经文化行政主管部门同意报本级人民政府批准后实施。
条件义务
-/
def check_131dc940e8c6_25 : Clause := .duty "确因特殊情况无法避开的" "" "经文化行政主管部门同意报本级人民政府批准后实施"
theorem rule_131dc940e8c6_25 (f : Key → Fact) :
    evaluate check_131dc940e8c6_25 f = .opposed ↔ Opposed check_131dc940e8c6_25 f :=
  opposed_iff _ _
example : probes check_131dc940e8c6_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《固原市须弥山石窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c972e6fb6
原文节选
第十二条（节选）　因特殊原因确需进行其他工程建设的，应当依法报经自治区人民政府批准。
条件义务
-/
def check_03a2da79ab3e_12 : Clause := .duty "因特殊原因确需进行其他工程建设的" "" "依法报经自治区人民政府批准"
theorem rule_03a2da79ab3e_12 (f : Key → Fact) :
    evaluate check_03a2da79ab3e_12 f = .opposed ↔ Opposed check_03a2da79ab3e_12 f :=
  opposed_iff _ _
example : probes check_03a2da79ab3e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《固原市须弥山石窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c972e6fb6
原文节选
第十三条（节选）　在保护范围和建设控制地带内进行工程建设的，应当事先进行环境影响评估并依法进行考古调查、勘探。
条件义务
-/
def check_03a2da79ab3e_13 : Clause := .duty "在保护范围和建设控制地带内进行工程建设的" "" "事先进行环境影响评估并依法进行考古调查、勘探"
theorem rule_03a2da79ab3e_13 (f : Key → Fact) :
    evaluate check_03a2da79ab3e_13 f = .opposed ↔ Opposed check_03a2da79ab3e_13 f :=
  opposed_iff _ _
example : probes check_03a2da79ab3e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
