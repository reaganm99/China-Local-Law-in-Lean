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

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第八条（节选）　城市建成区范围内现有中小学校、幼儿园用地面积未达到标准的，应当在旧城改造或者新区开发时统筹解决。
条件义务
-/
def check_7629b2acbbe3_8 : Clause := .duty "城市建成区范围内现有中小学校、幼儿园用地面积未达到标准的" "" "在旧城改造或者新区开发时统筹解决"
theorem rule_7629b2acbbe3_8 (f : Key → Fact) :
    evaluate check_7629b2acbbe3_8 f = .opposed ↔ Opposed check_7629b2acbbe3_8 f :=
  opposed_iff _ _
example : probes check_7629b2acbbe3_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第十四条（节选）　设定行政强制、行政处罚、行政许可、行政收费以及涉及社会公众切身利益等内容的，应当通过论证会、听证会等方式公开听取意见。
条件义务
-/
def check_b974e8d83f89_14 : Clause := .duty "设定行政强制、行政处罚、行政许可、行政收费以及涉及社会公众切身利益等内容的" "" "通过论证会、听证会等方式公开听取意见"
theorem rule_b974e8d83f89_14 (f : Key → Fact) :
    evaluate check_b974e8d83f89_14 f = .opposed ↔ Opposed check_b974e8d83f89_14 f :=
  opposed_iff _ _
example : probes check_b974e8d83f89_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第二十条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_b974e8d83f89_20 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_b974e8d83f89_20 (f : Key → Fact) :
    evaluate check_b974e8d83f89_20 f = .opposed ↔ Opposed check_b974e8d83f89_20 f :=
  opposed_iff _ _
example : probes check_b974e8d83f89_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第三十六条（节选）　对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的，应当向有关专门委员会、常务委员会有关工作机构反馈。
条件义务
-/
def check_b974e8d83f89_36 : Clause := .duty "对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的" "" "向有关专门委员会、常务委员会有关工作机构反馈"
theorem rule_b974e8d83f89_36 (f : Key → Fact) :
    evaluate check_b974e8d83f89_36 f = .opposed ↔ Opposed check_b974e8d83f89_36 f :=
  opposed_iff _ _
example : probes check_b974e8d83f89_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第六十二条（节选）　法制委员会经审查认为市人民政府规章存在第五十七条规定情形之一的，应当向市人民政府提出书面审查意见。
条件义务
-/
def check_b974e8d83f89_62 : Clause := .duty "法制委员会经审查认为市人民政府规章存在第五十七条规定情形之一的" "" "向市人民政府提出书面审查意见"
theorem rule_b974e8d83f89_62 (f : Key → Fact) :
    evaluate check_b974e8d83f89_62 f = .opposed ↔ Opposed check_b974e8d83f89_62 f :=
  opposed_iff _ _
example : probes check_b974e8d83f89_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第六十七条（节选）　有关国家机关未能在期限内作出配套规定的，应当向常务委员会说明情况。
条件义务
-/
def check_b974e8d83f89_67 : Clause := .duty "有关国家机关未能在期限内作出配套规定的" "" "向常务委员会说明情况"
theorem rule_b974e8d83f89_67 (f : Key → Fact) :
    evaluate check_b974e8d83f89_67 f = .opposed ↔ Opposed check_b974e8d83f89_67 f :=
  opposed_iff _ _
example : probes check_b974e8d83f89_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第二十条（节选）　市、县两级农业农村、生态环境、自然资源、住房和城乡建设、林业、水行政等部门应当按照职责对农村人居环境质量和污染源进行动态监测，并定期向社会公开监测信息。
并列义务
-/
def check_3599a8bb4526_20 : Clause := .both "市、县两级农业农村、生态环境、自然资源、住房和城乡建设、林业、水行政等部门" "按照职责对农村人居环境质量和污染源进行动态监测" "定期向社会公开监测信息"
theorem rule_3599a8bb4526_20 (f : Key → Fact) :
    evaluate check_3599a8bb4526_20 f = .opposed ↔ Opposed check_3599a8bb4526_20 f :=
  opposed_iff _ _
example : probes check_3599a8bb4526_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第二十一条（节选）　新种植行道树或者新建管线、设施的，应当保证树木与管线间的安全距离或者采取有效保护措施。
条件义务
-/
def check_27b322dc3cb1_21 : Clause := .duty "新种植行道树或者新建管线、设施的" "" "保证树木与管线间的安全距离或者采取有效保护措施"
theorem rule_27b322dc3cb1_21 (f : Key → Fact) :
    evaluate check_27b322dc3cb1_21 f = .opposed ↔ Opposed check_27b322dc3cb1_21 f :=
  opposed_iff _ _
example : probes check_27b322dc3cb1_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第二十四条（节选）　城市绿化工程建设、代建单位应当建立各方责任主体项目负责人质量责任信息档案，并督促勘察、设计、施工、监理等单位履行法定责任和义务。
并列义务
-/
def check_27b322dc3cb1_24 : Clause := .both "城市绿化工程建设、代建单位" "建立各方责任主体项目负责人质量责任信息档案" "督促勘察、设计、施工、监理等单位履行法定责任和义务"
theorem rule_27b322dc3cb1_24 (f : Key → Fact) :
    evaluate check_27b322dc3cb1_24 f = .opposed ↔ Opposed check_27b322dc3cb1_24 f :=
  opposed_iff _ _
example : probes check_27b322dc3cb1_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第二十六条（节选）　绿化树木受损、死亡、缺株或者设施损坏的，应当及时补植、修复或者采取其他补救措施。
条件义务
-/
def check_27b322dc3cb1_26 : Clause := .duty "绿化树木受损、死亡、缺株或者设施损坏的" "" "及时补植、修复或者采取其他补救措施"
theorem rule_27b322dc3cb1_26 (f : Key → Fact) :
    evaluate check_27b322dc3cb1_26 f = .opposed ↔ Opposed check_27b322dc3cb1_26 f :=
  opposed_iff _ _
example : probes check_27b322dc3cb1_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第三十条（节选）　管线、监控、交通设施管理单位和交通管理部门需要在公共绿地修剪树木的，应当征得城市绿化主管部门同意。
条件义务
-/
def check_27b322dc3cb1_30 : Clause := .duty "管线、监控、交通设施管理单位和交通管理部门需要在公共绿地修剪树木的" "" "征得城市绿化主管部门同意"
theorem rule_27b322dc3cb1_30 (f : Key → Fact) :
    evaluate check_27b322dc3cb1_30 f = .opposed ↔ Opposed check_27b322dc3cb1_30 f :=
  opposed_iff _ _
example : probes check_27b322dc3cb1_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第三十二条（节选）　城市绿化主管部门应当确定城市古树名木养护责任单位和责任人，并进行检查指导。
并列义务
-/
def check_27b322dc3cb1_32 : Clause := .both "城市绿化主管部门" "确定城市古树名木养护责任单位和责任人" "进行检查指导"
theorem rule_27b322dc3cb1_32 (f : Key → Fact) :
    evaluate check_27b322dc3cb1_32 f = .opposed ↔ Opposed check_27b322dc3cb1_32 f :=
  opposed_iff _ _
example : probes check_27b322dc3cb1_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市奇和洞遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a
原文节选
第二十条（节选）　单位或者个人需要利用奇和洞遗址作为场景拍摄电影、电视和其他音像资料的，应当依法履行报批手续。
条件义务
-/
def check_dc40a8f26159_20 : Clause := .duty "单位或者个人需要利用奇和洞遗址作为场景拍摄电影、电视和其他音像资料的" "" "依法履行报批手续"
theorem rule_dc40a8f26159_20 (f : Key → Fact) :
    evaluate check_dc40a8f26159_20 f = .opposed ↔ Opposed check_dc40a8f26159_20 f :=
  opposed_iff _ _
example : probes check_dc40a8f26159_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文节选
第十六条（节选）　各级河长、河道警长相关信息发生变化的，应当及时更新。
条件义务
-/
def check_7a4ff55686e5_16 : Clause := .duty "各级河长、河道警长相关信息发生变化的" "" "及时更新"
theorem rule_7a4ff55686e5_16 (f : Key → Fact) :
    evaluate check_7a4ff55686e5_16 f = .opposed ↔ Opposed check_7a4ff55686e5_16 f :=
  opposed_iff _ _
example : probes check_7a4ff55686e5_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文节选
第二十一条（节选）　被督导检查单位应当按照要求及时整改，并在规定时限内报送整改情况。
并列义务
-/
def check_7a4ff55686e5_21 : Clause := .both "被督导检查单位" "按照要求及时整改" "在规定时限内报送整改情况"
theorem rule_7a4ff55686e5_21 (f : Key → Fact) :
    evaluate check_7a4ff55686e5_21 f = .opposed ↔ Opposed check_7a4ff55686e5_21 f :=
  opposed_iff _ _
example : probes check_7a4ff55686e5_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第十一条（节选）　新建、改建以及其他建设项目涉及重点区域的，不得对其传统格局和历史风貌造成破坏性影响。
条件禁止
-/
def check_c731c0733e39_11 : Clause := .ban "新建、改建以及其他建设项目涉及重点区域的" "" "对其传统格局和历史风貌造成破坏性影响"
theorem rule_c731c0733e39_11 (f : Key → Fact) :
    evaluate check_c731c0733e39_11 f = .opposed ↔ Opposed check_c731c0733e39_11 f :=
  opposed_iff _ _
example : probes check_c731c0733e39_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文节选
第十二条（节选）　利用市政建（构）筑物、公共场地、公用设施等国有公共资源设置商业户外广告的，应当通过拍卖、招标等公平竞争方式出让。
条件义务
-/
def check_3da722b0da77_12 : Clause := .duty "利用市政建（构）筑物、公共场地、公用设施等国有公共资源设置商业户外广告的" "" "通过拍卖、招标等公平竞争方式出让"
theorem rule_3da722b0da77_12 (f : Key → Fact) :
    evaluate check_3da722b0da77_12 f = .opposed ↔ Opposed check_3da722b0da77_12 f :=
  opposed_iff _ _
example : probes check_3da722b0da77_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文节选
第十五条（节选）　确需变更的，应当按照原审批程序办理变更手续。
条件义务
-/
def check_3da722b0da77_15 : Clause := .duty "确需变更的" "" "按照原审批程序办理变更手续"
theorem rule_3da722b0da77_15 (f : Key → Fact) :
    evaluate check_3da722b0da77_15 f = .opposed ↔ Opposed check_3da722b0da77_15 f :=
  opposed_iff _ _
example : probes check_3da722b0da77_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第五条（节选）　预案编制单位应当根据实际情况及时修订预案，并定期组织预案培训和应急演练。
并列义务
-/
def check_26d719a891ec_5 : Clause := .both "预案编制单位" "根据实际情况及时修订预案" "定期组织预案培训和应急演练"
theorem rule_26d719a891ec_5 (f : Key → Fact) :
    evaluate check_26d719a891ec_5 f = .opposed ↔ Opposed check_26d719a891ec_5 f :=
  opposed_iff _ _
example : probes check_26d719a891ec_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第十九条（节选）　现有污水集中处理设施排放的污水未达到排放标准的，应当逐步改造。
条件义务
-/
def check_e2176cbef33e_19 : Clause := .duty "现有污水集中处理设施排放的污水未达到排放标准的" "" "逐步改造"
theorem rule_e2176cbef33e_19 (f : Key → Fact) :
    evaluate check_e2176cbef33e_19 f = .opposed ↔ Opposed check_e2176cbef33e_19 f :=
  opposed_iff _ _
example : probes check_e2176cbef33e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第二十二条（节选）　对不符合要求的，市生态环境主管部门应当暂停审批该工业集聚区新增水污染物排放总量的建设项目环境影响评价文件。
条件义务
-/
def check_e2176cbef33e_22 : Clause := .duty "对不符合要求的" "市生态环境主管部门" "暂停审批该工业集聚区新增水污染物排放总量的建设项目环境影响评价文件"
theorem rule_e2176cbef33e_22 (f : Key → Fact) :
    evaluate check_e2176cbef33e_22 f = .opposed ↔ Opposed check_e2176cbef33e_22 f :=
  opposed_iff _ _
example : probes check_e2176cbef33e_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第二十九条（节选）　确因国家发展战略和国计民生需要建设的，应当进行科学论证并依法办理审批手续。
条件义务
-/
def check_e2176cbef33e_29 : Clause := .duty "确因国家发展战略和国计民生需要建设的" "" "进行科学论证并依法办理审批手续"
theorem rule_e2176cbef33e_29 (f : Key → Fact) :
    evaluate check_e2176cbef33e_29 f = .opposed ↔ Opposed check_e2176cbef33e_29 f :=
  opposed_iff _ _
example : probes check_e2176cbef33e_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b425562295fc9
原文节选
第十九条（节选）　城市建设档案管理机构对相关档案资料缺失或者不符合要求的，应当限期补充或者整改。
条件义务
-/
def check_3b8c7ecd69cf_19 : Clause := .duty "城市建设档案管理机构对相关档案资料缺失或者不符合要求的" "" "限期补充或者整改"
theorem rule_3b8c7ecd69cf_19 (f : Key → Fact) :
    evaluate check_3b8c7ecd69cf_19 f = .opposed ↔ Opposed check_3b8c7ecd69cf_19 f :=
  opposed_iff _ _
example : probes check_3b8c7ecd69cf_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7fc5150b0d
原文节选
第十条（节选）　在住宅小区燃放爆竹的，应当在燃放点燃放。
条件义务
-/
def check_8d50c6508339_10 : Clause := .duty "在住宅小区燃放爆竹的" "" "在燃放点燃放"
theorem rule_8d50c6508339_10 (f : Key → Fact) :
    evaluate check_8d50c6508339_10 f = .opposed ↔ Opposed check_8d50c6508339_10 f :=
  opposed_iff _ _
example : probes check_8d50c6508339_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7fc5150b0d
原文节选
第二十三条（节选）　无民事行为能力人或者限制民事行为能力人燃放烟花爆竹的，应当由监护人陪同。
条件义务
-/
def check_8d50c6508339_23 : Clause := .duty "无民事行为能力人或者限制民事行为能力人燃放烟花爆竹的" "" "由监护人陪同"
theorem rule_8d50c6508339_23 (f : Key → Fact) :
    evaluate check_8d50c6508339_23 f = .opposed ↔ Opposed check_8d50c6508339_23 f :=
  opposed_iff _ _
example : probes check_8d50c6508339_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第十五条（节选）　水土流失区的集体所有的土地承包、租赁给个人或者单位经营的，应当将治理水土流失的责任列入承包、租赁合同。
条件义务
-/
def check_02ca895d971c_15 : Clause := .duty "水土流失区的集体所有的土地承包、租赁给个人或者单位经营的" "" "将治理水土流失的责任列入承包、租赁合同"
theorem rule_02ca895d971c_15 (f : Key → Fact) :
    evaluate check_02ca895d971c_15 f = .opposed ↔ Opposed check_02ca895d971c_15 f :=
  opposed_iff _ _
example : probes check_02ca895d971c_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第十六条（节选）　实行承包治理的，发包方和承包方应当签订承包治理水土流失合同。
条件义务
-/
def check_02ca895d971c_16 : Clause := .duty "实行承包治理的" "发包方和承包方" "签订承包治理水土流失合同"
theorem rule_02ca895d971c_16 (f : Key → Fact) :
    evaluate check_02ca895d971c_16 f = .opposed ↔ Opposed check_02ca895d971c_16 f :=
  opposed_iff _ _
example : probes check_02ca895d971c_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第十九条（节选）　水土保持工程在设计、施工中有重大变更的，应当报原审批水土保持方案的水行政主管部门批准。
条件义务
-/
def check_02ca895d971c_19 : Clause := .duty "水土保持工程在设计、施工中有重大变更的" "" "报原审批水土保持方案的水行政主管部门批准"
theorem rule_02ca895d971c_19 (f : Key → Fact) :
    evaluate check_02ca895d971c_19 f = .opposed ↔ Opposed check_02ca895d971c_19 f :=
  opposed_iff _ _
example : probes check_02ca895d971c_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第十八条（节选）　尚未外迁的，应当采取措施对生活垃圾和污水进行收集处理。
条件义务
-/
def check_c2062644816b_18 : Clause := .duty "尚未外迁的" "" "采取措施对生活垃圾和污水进行收集处理"
theorem rule_c2062644816b_18 (f : Key → Fact) :
    evaluate check_c2062644816b_18 f = .opposed ↔ Opposed check_c2062644816b_18 f :=
  opposed_iff _ _
example : probes check_c2062644816b_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
