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

/- 《百色市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5
原文节选
第二十一条（节选）　万峰湖保护范围内乡镇人民政府应当对入湖农（自）用船舶实行总量控制，并负责农（自）用船舶作业活动的监督管理。
并列义务
-/
def check_ab2bef1e2114_21 : Clause := .both "万峰湖保护范围内乡镇人民政府" "对入湖农（自）用船舶实行总量控制" "负责农（自）用船舶作业活动的监督管理"
theorem rule_ab2bef1e2114_21 (f : Key → Fact) :
    evaluate check_ab2bef1e2114_21 f = .opposed ↔ Opposed check_ab2bef1e2114_21 f :=
  opposed_iff _ _
example : probes check_ab2bef1e2114_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《百色市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5
原文节选
第二十二条（节选）　隆林各族自治县、西林县人民政府应当在万峰湖保护范围内依法划定畜禽养殖禁养区和限养区，并向社会公布。
并列义务
-/
def check_ab2bef1e2114_22 : Clause := .both "隆林各族自治县、西林县人民政府" "在万峰湖保护范围内依法划定畜禽养殖禁养区和限养区" "向社会公布"
theorem rule_ab2bef1e2114_22 (f : Key → Fact) :
    evaluate check_ab2bef1e2114_22 f = .opposed ↔ Opposed check_ab2bef1e2114_22 f :=
  opposed_iff _ _
example : probes check_ab2bef1e2114_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文节选
第十二条（节选）　利用公共资源的地下空间建设公共停车场的，不得影响公共资源原有设施的使用功能和安全。
条件禁止
-/
def check_d8bfaac483b1_12 : Clause := .ban "利用公共资源的地下空间建设公共停车场的" "" "影响公共资源原有设施的使用功能和安全"
theorem rule_d8bfaac483b1_12 (f : Key → Fact) :
    evaluate check_d8bfaac483b1_12 f = .opposed ↔ Opposed check_d8bfaac483b1_12 f :=
  opposed_iff _ _
example : probes check_d8bfaac483b1_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
原文节选
第十一条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_a218b639cc4c_11 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_a218b639cc4c_11 (f : Key → Fact) :
    evaluate check_a218b639cc4c_11 f = .opposed ↔ Opposed check_a218b639cc4c_11 f :=
  opposed_iff _ _
example : probes check_a218b639cc4c_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第十三条（节选）　市人民政府生态环境主管部门应当定期向社会公布水环境执法监测和污染源监测等环境信息，并接受社会监督。
并列义务
-/
def check_61ffad8d2e7d_13 : Clause := .both "市人民政府生态环境主管部门" "定期向社会公布水环境执法监测和污染源监测等环境信息" "接受社会监督"
theorem rule_61ffad8d2e7d_13 (f : Key → Fact) :
    evaluate check_61ffad8d2e7d_13 f = .opposed ↔ Opposed check_61ffad8d2e7d_13 f :=
  opposed_iff _ _
example : probes check_61ffad8d2e7d_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文节选
第九条（节选）　已经种植的，应当采取改良、更替或者其他科学处置措施。
条件义务
-/
def check_b254d3e25eaa_9 : Clause := .duty "已经种植的" "" "采取改良、更替或者其他科学处置措施"
theorem rule_b254d3e25eaa_9 (f : Key → Fact) :
    evaluate check_b254d3e25eaa_9 f = .opposed ↔ Opposed check_b254d3e25eaa_9 f :=
  opposed_iff _ _
example : probes check_b254d3e25eaa_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文节选
第十二条（节选）　绿化工程设计方案确需修改的，应当按照原审批程序报批。
条件义务
-/
def check_b254d3e25eaa_12 : Clause := .duty "绿化工程设计方案确需修改的" "" "按照原审批程序报批"
theorem rule_b254d3e25eaa_12 (f : Key → Fact) :
    evaluate check_b254d3e25eaa_12 f = .opposed ↔ Opposed check_b254d3e25eaa_12 f :=
  opposed_iff _ _
example : probes check_b254d3e25eaa_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文节选
第二十四条（节选）　市政、交通、电力、通信等建设工程项目影响城市绿化的，建设单位应当在设计、施工前商城市绿化养护管理责任人确定保护措施。
条件义务
-/
def check_b254d3e25eaa_24 : Clause := .duty "市政、交通、电力、通信等建设工程项目影响城市绿化的" "建设单位" "在设计、施工前商城市绿化养护管理责任人确定保护措施"
theorem rule_b254d3e25eaa_24 (f : Key → Fact) :
    evaluate check_b254d3e25eaa_24 f = .opposed ↔ Opposed check_b254d3e25eaa_24 f :=
  opposed_iff _ _
example : probes check_b254d3e25eaa_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文节选
第二十五条（节选）　因既有树木影响新建管线、交通设施等公共设施安全需要修剪的，建设单位应当商城市绿化养护管理责任人进行修剪。
条件义务
-/
def check_b254d3e25eaa_25 : Clause := .duty "因既有树木影响新建管线、交通设施等公共设施安全需要修剪的" "建设单位" "商城市绿化养护管理责任人进行修剪"
theorem rule_b254d3e25eaa_25 (f : Key → Fact) :
    evaluate check_b254d3e25eaa_25 f = .opposed ↔ Opposed check_b254d3e25eaa_25 f :=
  opposed_iff _ _
example : probes check_b254d3e25eaa_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文节选
第二十一条（节选）　市人民政府市容环境卫生行政主管部门应当按照可回收物、厨余垃圾、有害垃圾、其他垃圾分类标准制定生活垃圾分类指南，并向社会公布。
并列义务
-/
def check_5e148edcf900_21 : Clause := .both "市人民政府市容环境卫生行政主管部门" "按照可回收物、厨余垃圾、有害垃圾、其他垃圾分类标准制定生活垃圾分类指南" "向社会公布"
theorem rule_5e148edcf900_21 (f : Key → Fact) :
    evaluate check_5e148edcf900_21 f = .opposed ↔ Opposed check_5e148edcf900_21 f :=
  opposed_iff _ _
example : probes check_5e148edcf900_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《百色市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a255dc4127fb9
原文节选
第十三条（节选）　监理单位应当按照设计图纸和施工技术标准对施工质量实施监理，并对施工质量承担监理责任。
并列义务
-/
def check_0201aaa4c06d_13 : Clause := .both "监理单位" "按照设计图纸和施工技术标准对施工质量实施监理" "对施工质量承担监理责任"
theorem rule_0201aaa4c06d_13 (f : Key → Fact) :
    evaluate check_0201aaa4c06d_13 f = .opposed ↔ Opposed check_0201aaa4c06d_13 f :=
  opposed_iff _ _
example : probes check_0201aaa4c06d_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文节选
第十八条（节选）　在水库饮用水水源二级保护区和准保护区内进行旅游开发的，应当严格控制开发利用强度。
条件义务
-/
def check_1f6e60c8bd0c_18 : Clause := .duty "在水库饮用水水源二级保护区和准保护区内进行旅游开发的" "" "严格控制开发利用强度"
theorem rule_1f6e60c8bd0c_18 (f : Key → Fact) :
    evaluate check_1f6e60c8bd0c_18 f = .opposed ↔ Opposed check_1f6e60c8bd0c_18 f :=
  opposed_iff _ _
example : probes check_1f6e60c8bd0c_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文节选
第二十条（节选）　在水库饮用水水源二级保护区、准保护区内新建、改建、扩建水电站的，应当符合自治区中小水电水能资源开发规划。
条件义务
-/
def check_1f6e60c8bd0c_20 : Clause := .duty "在水库饮用水水源二级保护区、准保护区内新建、改建、扩建水电站的" "" "符合自治区中小水电水能资源开发规划"
theorem rule_1f6e60c8bd0c_20 (f : Key → Fact) :
    evaluate check_1f6e60c8bd0c_20 f = .opposed ↔ Opposed check_1f6e60c8bd0c_20 f :=
  opposed_iff _ _
example : probes check_1f6e60c8bd0c_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文节选
第二十二条（节选）　右江区、凌云县人民政府应当统筹规划、建设本行政区域的水库水质保护范围内垃圾收集、处置设施，并保证其正常运转。
并列义务
-/
def check_1f6e60c8bd0c_22 : Clause := .both "右江区、凌云县人民政府" "统筹规划、建设本行政区域的水库水质保护范围内垃圾收集、处置设施" "保证其正常运转"
theorem rule_1f6e60c8bd0c_22 (f : Key → Fact) :
    evaluate check_1f6e60c8bd0c_22 f = .opposed ↔ Opposed check_1f6e60c8bd0c_22 f :=
  opposed_iff _ _
example : probes check_1f6e60c8bd0c_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第三十九条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_a34a827487c2_39 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_a34a827487c2_39 (f : Key → Fact) :
    evaluate check_a34a827487c2_39 f = .opposed ↔ Opposed check_a34a827487c2_39 f :=
  opposed_iff _ _
example : probes check_a34a827487c2_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第四十五条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_a34a827487c2_45 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_a34a827487c2_45 (f : Key → Fact) :
    evaluate check_a34a827487c2_45 f = .opposed ↔ Opposed check_a34a827487c2_45 f :=
  opposed_iff _ _
example : probes check_a34a827487c2_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第五十九条（节选）　决定对市人民代表大会通过的地方性法规不再报请批准的，应当向下一次市人民代表大会会议报告。
条件义务
-/
def check_a34a827487c2_59 : Clause := .duty "决定对市人民代表大会通过的地方性法规不再报请批准的" "" "向下一次市人民代表大会会议报告"
theorem rule_a34a827487c2_59 (f : Key → Fact) :
    evaluate check_a34a827487c2_59 f = .opposed ↔ Opposed check_a34a827487c2_59 f :=
  opposed_iff _ _
example : probes check_a34a827487c2_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第六十七条（节选）　地方性法规所依据的上位法已经修改或者废止、所规范的社会实际情况发生重大变化的，应当及时予以修改或者废止。
条件义务
-/
def check_a34a827487c2_67 : Clause := .duty "地方性法规所依据的上位法已经修改或者废止、所规范的社会实际情况发生重大变化的" "" "及时予以修改或者废止"
theorem rule_a34a827487c2_67 (f : Key → Fact) :
    evaluate check_a34a827487c2_67 f = .opposed ↔ Opposed check_a34a827487c2_67 f :=
  opposed_iff _ _
example : probes check_a34a827487c2_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第六十八条（节选）　地方性法规部分条文被修改的，应当公布新的地方性法规文本。
条件义务
-/
def check_a34a827487c2_68 : Clause := .duty "地方性法规部分条文被修改的" "" "公布新的地方性法规文本"
theorem rule_a34a827487c2_68 (f : Key → Fact) :
    evaluate check_a34a827487c2_68 f = .opposed ↔ Opposed check_a34a827487c2_68 f :=
  opposed_iff _ _
example : probes check_a34a827487c2_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第七十条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向地方性法规制定机关说明情况。
条件义务
-/
def check_a34a827487c2_70 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向地方性法规制定机关说明情况"
theorem rule_a34a827487c2_70 (f : Key → Fact) :
    evaluate check_a34a827487c2_70 f = .opposed ↔ Opposed check_a34a827487c2_70 f :=
  opposed_iff _ _
example : probes check_a34a827487c2_70 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第二十五条（节选）　使用百色芒果地理标志专用标志的，芒果生产经营者应当向市场监督管理部门提出申请。
条件义务
-/
def check_ce0ed6dd129c_25 : Clause := .duty "使用百色芒果地理标志专用标志的" "芒果生产经营者" "向市场监督管理部门提出申请"
theorem rule_ce0ed6dd129c_25 (f : Key → Fact) :
    evaluate check_ce0ed6dd129c_25 f = .opposed ↔ Opposed check_ce0ed6dd129c_25 f :=
  opposed_iff _ _
example : probes check_ce0ed6dd129c_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第十条（节选）　未经依法认定为非物质文化遗产代表性项目的保护单位、代表性传承人的，不得以非物质文化遗产代表性项目的保护单位、代表性传承人名义开展传承、传播活动。
条件禁止
-/
def check_7c6bd195432b_10 : Clause := .ban "未经依法认定为非物质文化遗产代表性项目的保护单位、代表性传承人的" "" "以非物质文化遗产代表性项目的保护单位、代表性传承人名义开展传承、传播活动"
theorem rule_7c6bd195432b_10 (f : Key → Fact) :
    evaluate check_7c6bd195432b_10 f = .opposed ↔ Opposed check_7c6bd195432b_10 f :=
  opposed_iff _ _
example : probes check_7c6bd195432b_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
