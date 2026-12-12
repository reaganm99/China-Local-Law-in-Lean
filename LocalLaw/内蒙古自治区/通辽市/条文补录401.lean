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

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第三十四条（节选）　对有关的专门委员会的重要意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_a8ecf7dec67f_34 : Clause := .duty "对有关的专门委员会的重要意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_a8ecf7dec67f_34 (f : Key → Fact) :
    evaluate check_a8ecf7dec67f_34 f = .opposed ↔ Opposed check_a8ecf7dec67f_34 f :=
  opposed_iff _ _
example : probes check_a8ecf7dec67f_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第六十三条（节选）　有关国家机关未能在期限内做出配套的具体规定的，应当书面向常务委员会说明情况。
条件义务
-/
def check_a8ecf7dec67f_63 : Clause := .duty "有关国家机关未能在期限内做出配套的具体规定的" "" "书面向常务委员会说明情况"
theorem rule_a8ecf7dec67f_63 (f : Key → Fact) :
    evaluate check_a8ecf7dec67f_63 f = .opposed ↔ Opposed check_a8ecf7dec67f_63 f :=
  opposed_iff _ _
example : probes check_a8ecf7dec67f_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通辽市住宅小区公共休闲场地用电安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056f7c19a7a52
原文节选
第七条（节选）　设计单位应当具备相应资质，并应按照国家技术标准进行住宅小区公共休闲场地用电设施设计。
并列义务
-/
def check_e446fce4b36b_7 : Clause := .both "设计单位" "具备相应资质" "应按照国家技术标准进行住宅小区公共休闲场地用电设施设计"
theorem rule_e446fce4b36b_7 (f : Key → Fact) :
    evaluate check_e446fce4b36b_7 f = .opposed ↔ Opposed check_e446fce4b36b_7 f :=
  opposed_iff _ _
example : probes check_e446fce4b36b_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
原文节选
第十三条（节选）　市、旗县级人民政府住房和城乡建设主管部门应当会同卫生健康、生态环境等部门建立健全水质监测及信息发布制度，并实现水质监测信息共享。
并列义务
-/
def check_4b196dc35cd1_13 : Clause := .both "市、旗县级人民政府住房和城乡建设主管部门" "会同卫生健康、生态环境等部门建立健全水质监测及信息发布制度" "实现水质监测信息共享"
theorem rule_4b196dc35cd1_13 (f : Key → Fact) :
    evaluate check_4b196dc35cd1_13 f = .opposed ↔ Opposed check_4b196dc35cd1_13 f :=
  opposed_iff _ _
example : probes check_4b196dc35cd1_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第十四条（节选）　城市道路两侧的建筑物前需要分界的，应当采用透景或者半透景的栅栏、绿篱、花坛（池）、草坪等形式。
条件义务
-/
def check_a49dbf7bc2f6_14 : Clause := .duty "城市道路两侧的建筑物前需要分界的" "" "采用透景或者半透景的栅栏、绿篱、花坛（池）、草坪等形式"
theorem rule_a49dbf7bc2f6_14 (f : Key → Fact) :
    evaluate check_a49dbf7bc2f6_14 f = .opposed ↔ Opposed check_a49dbf7bc2f6_14 f :=
  opposed_iff _ _
example : probes check_a49dbf7bc2f6_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第十八条（节选）　城市道路两侧树木和花草枯死、残缺的，管理维护单位应当适时更新、补植。
条件义务
-/
def check_a49dbf7bc2f6_18 : Clause := .duty "城市道路两侧树木和花草枯死、残缺的" "管理维护单位" "适时更新、补植"
theorem rule_a49dbf7bc2f6_18 (f : Key → Fact) :
    evaluate check_a49dbf7bc2f6_18 f = .opposed ↔ Opposed check_a49dbf7bc2f6_18 f :=
  opposed_iff _ _
example : probes check_a49dbf7bc2f6_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第二十三条（节选）　留有联系方式的，通讯运营单位应当配合查处。
条件义务
-/
def check_a49dbf7bc2f6_23 : Clause := .duty "留有联系方式的" "通讯运营单位" "配合查处"
theorem rule_a49dbf7bc2f6_23 (f : Key → Fact) :
    evaluate check_a49dbf7bc2f6_23 f = .opposed ↔ Opposed check_a49dbf7bc2f6_23 f :=
  opposed_iff _ _
example : probes check_a49dbf7bc2f6_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第二十八条（节选）　因特殊原因确需拆除、迁移、改建、封闭的，应当经过批准。
条件义务
-/
def check_a49dbf7bc2f6_28 : Clause := .duty "因特殊原因确需拆除、迁移、改建、封闭的" "" "经过批准"
theorem rule_a49dbf7bc2f6_28 (f : Key → Fact) :
    evaluate check_a49dbf7bc2f6_28 f = .opposed ↔ Opposed check_a49dbf7bc2f6_28 f :=
  opposed_iff _ _
example : probes check_a49dbf7bc2f6_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第四十条（节选）　粪便需要清运、处理的，责任人应当委托专业服务单位进行清运、处理。
条件义务
-/
def check_a49dbf7bc2f6_40 : Clause := .duty "粪便需要清运、处理的" "责任人" "委托专业服务单位进行清运、处理"
theorem rule_a49dbf7bc2f6_40 (f : Key → Fact) :
    evaluate check_a49dbf7bc2f6_40 f = .opposed ↔ Opposed check_a49dbf7bc2f6_40 f :=
  opposed_iff _ _
example : probes check_a49dbf7bc2f6_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第十四条（节选）　排水主管部门应当就排水设计方案是否符合城市排水专项规划和相关标准提出意见，并明确建成后的接收、管理单位。
并列义务
-/
def check_b81ffa0b4bf9_14 : Clause := .both "排水主管部门" "就排水设计方案是否符合城市排水专项规划和相关标准提出意见" "明确建成后的接收、管理单位"
theorem rule_b81ffa0b4bf9_14 (f : Key → Fact) :
    evaluate check_b81ffa0b4bf9_14 f = .opposed ↔ Opposed check_b81ffa0b4bf9_14 f :=
  opposed_iff _ _
example : probes check_b81ffa0b4bf9_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《通辽市城市行道树管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019dadad18bc01f7
原文节选
第十七条（节选）　城市绿化主管部门应当向社会公开投诉、举报的受理渠道，并依法及时处理。
并列义务
-/
def check_d6cce980cd24_17 : Clause := .both "城市绿化主管部门" "向社会公开投诉、举报的受理渠道" "依法及时处理"
theorem rule_d6cce980cd24_17 (f : Key → Fact) :
    evaluate check_d6cce980cd24_17 f = .opposed ↔ Opposed check_d6cce980cd24_17 f :=
  opposed_iff _ _
example : probes check_d6cce980cd24_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《通辽市肉牛种源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118ede9977f3b
原文节选
第十六条（节选）　接到投诉、举报的相关部门应当按照管理职责依法处理，并及时反馈处理结果。
并列义务
-/
def check_0c2dd2b2e6f6_16 : Clause := .both "接到投诉、举报的相关部门" "按照管理职责依法处理" "及时反馈处理结果"
theorem rule_0c2dd2b2e6f6_16 (f : Key → Fact) :
    evaluate check_0c2dd2b2e6f6_16 f = .opposed ↔ Opposed check_0c2dd2b2e6f6_16 f :=
  opposed_iff _ _
example : probes check_0c2dd2b2e6f6_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《通辽市蒙古族音乐类非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190952c593616d1
原文节选
第十四条（节选）　未取得蒙古族音乐类非物质文化遗产代表性项目保护单位、代表性传承人资格的，不得以保护单位、代表性传承人的名义开展传承、传播活动。
条件禁止
-/
def check_66e3dd7090ab_14 : Clause := .ban "未取得蒙古族音乐类非物质文化遗产代表性项目保护单位、代表性传承人资格的" "" "以保护单位、代表性传承人的名义开展传承、传播活动"
theorem rule_66e3dd7090ab_14 (f : Key → Fact) :
    evaluate check_66e3dd7090ab_14 f = .opposed ↔ Opposed check_66e3dd7090ab_14 f :=
  opposed_iff _ _
example : probes check_66e3dd7090ab_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
