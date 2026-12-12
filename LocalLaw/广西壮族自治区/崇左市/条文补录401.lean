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

/- 《崇左市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190529262330ba4
原文节选
第十六条（节选）　市、县级人民政府有关部门应当制定依法不予行政处罚清单，并实行动态管理。
并列义务
-/
def check_cca7a7a95ac1_16 : Clause := .both "市、县级人民政府有关部门" "制定依法不予行政处罚清单" "实行动态管理"
theorem rule_cca7a7a95ac1_16 (f : Key → Fact) :
    evaluate check_cca7a7a95ac1_16 f = .opposed ↔ Opposed check_cca7a7a95ac1_16 f :=
  opposed_iff _ _
example : probes check_cca7a7a95ac1_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《崇左市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b6843bd4b2a73
原文节选
第十七条（节选）　车辆进入农贸市场装卸货物的，应当按照市场开办者指定的时间、路线、区域行驶和装卸。
条件义务
-/
def check_c26643a69b90_17 : Clause := .duty "车辆进入农贸市场装卸货物的" "" "按照市场开办者指定的时间、路线、区域行驶和装卸"
theorem rule_c26643a69b90_17 (f : Key → Fact) :
    evaluate check_c26643a69b90_17 f = .opposed ↔ Opposed check_c26643a69b90_17 f :=
  opposed_iff _ _
example : probes check_c26643a69b90_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文节选
第二十一条（节选）　施工单位需要使用施工现场外的建筑垃圾回填的，应当在回填施工五日前向施工现场所在地市容环境卫生行政主管部门书面报告回填地点、回填量、符合回填标准的建筑垃圾来源等事项。
条件义务
-/
def check_7f7b2673f39b_21 : Clause := .duty "施工单位需要使用施工现场外的建筑垃圾回填的" "" "在回填施工五日前向施工现场所在地市容环境卫生行政主管部门书面报告回填地点、回填量、符合回填标准的建筑垃圾来源等事项"
theorem rule_7f7b2673f39b_21 (f : Key → Fact) :
    evaluate check_7f7b2673f39b_21 f = .opposed ↔ Opposed check_7f7b2673f39b_21 f :=
  opposed_iff _ _
example : probes check_7f7b2673f39b_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文节选
第九条（节选）　左江花山岩画文化景观保护区域内的环境保护、交通运输、水利、农业、林业、旅游发展等需要制定专项规划的，应当与左江花山岩画文化景观保护管理总体规划相协调。
条件义务
-/
def check_99fabc6ed951_9 : Clause := .duty "左江花山岩画文化景观保护区域内的环境保护、交通运输、水利、农业、林业、旅游发展等需要制定专项规划的" "" "与左江花山岩画文化景观保护管理总体规划相协调"
theorem rule_99fabc6ed951_9 (f : Key → Fact) :
    evaluate check_99fabc6ed951_9 f = .opposed ↔ Opposed check_99fabc6ed951_9 f :=
  opposed_iff _ _
example : probes check_99fabc6ed951_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《崇左市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca27af710e6f
原文节选
第十四条（节选）　十四周岁以下的未成年人燃放烟花爆竹的，应当有成年人陪同看护。
条件义务
-/
def check_44f6fcfbfc76_14 : Clause := .duty "十四周岁以下的未成年人燃放烟花爆竹的" "" "有成年人陪同看护"
theorem rule_44f6fcfbfc76_14 (f : Key → Fact) :
    evaluate check_44f6fcfbfc76_14 f = .opposed ↔ Opposed check_44f6fcfbfc76_14 f :=
  opposed_iff _ _
example : probes check_44f6fcfbfc76_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《崇左市白头叶猴栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
原文节选
第十四条（节选）　林业、生态环境保护、交通运输、水利、农业农村等专项规划涉及白头叶猴栖息地的，应当与白头叶猴栖息地保护规划相协调。
条件义务
-/
def check_719c4c6a3d9c_14 : Clause := .duty "林业、生态环境保护、交通运输、水利、农业农村等专项规划涉及白头叶猴栖息地的" "" "与白头叶猴栖息地保护规划相协调"
theorem rule_719c4c6a3d9c_14 (f : Key → Fact) :
    evaluate check_719c4c6a3d9c_14 f = .opposed ↔ Opposed check_719c4c6a3d9c_14 f :=
  opposed_iff _ _
example : probes check_719c4c6a3d9c_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第三十一条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_95b01c94bf01_31 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_95b01c94bf01_31 (f : Key → Fact) :
    evaluate check_95b01c94bf01_31 f = .opposed ↔ Opposed check_95b01c94bf01_31 f :=
  opposed_iff _ _
example : probes check_95b01c94bf01_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第三十二条（节选）　法规先交有关的专门委员会审议的，有关的专门委员会应当在交办之日起三个月内完成审议、提出报告。
条件义务
-/
def check_95b01c94bf01_32 : Clause := .duty "法规先交有关的专门委员会审议的" "有关的专门委员会" "在交办之日起三个月内完成审议、提出报告"
theorem rule_95b01c94bf01_32 (f : Key → Fact) :
    evaluate check_95b01c94bf01_32 f = .opposed ↔ Opposed check_95b01c94bf01_32 f :=
  opposed_iff _ _
example : probes check_95b01c94bf01_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第三十七条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_95b01c94bf01_37 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_95b01c94bf01_37 (f : Key → Fact) :
    evaluate check_95b01c94bf01_37 f = .opposed ↔ Opposed check_95b01c94bf01_37 f :=
  opposed_iff _ _
example : probes check_95b01c94bf01_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第四十九条（节选）　决定对市人民代表大会通过的地方性法规不再报请批准的，应当向下一次市人民代表大会会议报告。
条件义务
-/
def check_95b01c94bf01_49 : Clause := .duty "决定对市人民代表大会通过的地方性法规不再报请批准的" "" "向下一次市人民代表大会会议报告"
theorem rule_95b01c94bf01_49 (f : Key → Fact) :
    evaluate check_95b01c94bf01_49 f = .opposed ↔ Opposed check_95b01c94bf01_49 f :=
  opposed_iff _ _
example : probes check_95b01c94bf01_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第六十条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向地方性法规制定机关说明情况。
条件义务
-/
def check_95b01c94bf01_60 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向地方性法规制定机关说明情况"
theorem rule_95b01c94bf01_60 (f : Key → Fact) :
    evaluate check_95b01c94bf01_60 f = .opposed ↔ Opposed check_95b01c94bf01_60 f :=
  opposed_iff _ _
example : probes check_95b01c94bf01_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第六十五条（节选）　地方性法规所依据的上位法已经修改或者废止、所规范的社会实际情况发生重大变化的，应当及时予以修改或者废止。
条件义务
-/
def check_95b01c94bf01_65 : Clause := .duty "地方性法规所依据的上位法已经修改或者废止、所规范的社会实际情况发生重大变化的" "" "及时予以修改或者废止"
theorem rule_95b01c94bf01_65 (f : Key → Fact) :
    evaluate check_95b01c94bf01_65 f = .opposed ↔ Opposed check_95b01c94bf01_65 f :=
  opposed_iff _ _
example : probes check_95b01c94bf01_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《崇左市龙峡山保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9e688340681
原文节选
第十九条（节选）　龙峡山保护范围内举办大型群众性活动的，应当依法报公安机关批准。
条件义务
-/
def check_775a4520fdea_19 : Clause := .duty "龙峡山保护范围内举办大型群众性活动的" "" "依法报公安机关批准"
theorem rule_775a4520fdea_19 (f : Key → Fact) :
    evaluate check_775a4520fdea_19 f = .opposed ↔ Opposed check_775a4520fdea_19 f :=
  opposed_iff _ _
example : probes check_775a4520fdea_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
