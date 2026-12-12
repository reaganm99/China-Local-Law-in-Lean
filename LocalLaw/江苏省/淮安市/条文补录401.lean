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

/- 《淮安国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55
原文节选
第十六条（节选）　对历史建筑进行修缮维护、添加设施以及改变历史建筑的结构或者使用性质的，不得破坏历史建筑的历史特征、艺术特征、空间和风貌特色。
条件禁止
-/
def check_97295f9ae7d5_16 : Clause := .ban "对历史建筑进行修缮维护、添加设施以及改变历史建筑的结构或者使用性质的" "" "破坏历史建筑的历史特征、艺术特征、空间和风貌特色"
theorem rule_97295f9ae7d5_16 (f : Key → Fact) :
    evaluate check_97295f9ae7d5_16 f = .opposed ↔ Opposed check_97295f9ae7d5_16 f :=
  opposed_iff _ _
example : probes check_97295f9ae7d5_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮安国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55
原文节选
第十九条（节选）　市人民政府、淮安区人民政府应当加强对名人、名著、美食等历史文化资源的搜集、整理、研究保护，并支持其创造性转化与创新性发展。
并列义务
-/
def check_97295f9ae7d5_19 : Clause := .both "市人民政府、淮安区人民政府" "加强对名人、名著、美食等历史文化资源的搜集、整理、研究保护" "支持其创造性转化与创新性发展"
theorem rule_97295f9ae7d5_19 (f : Key → Fact) :
    evaluate check_97295f9ae7d5_19 f = .opposed ↔ Opposed check_97295f9ae7d5_19 f :=
  opposed_iff _ _
example : probes check_97295f9ae7d5_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
原文节选
第十条（节选）　县（区）住房和城乡建设部门应当向村民无偿提供适合本地实际的村民住房建设通用图集，并给予技术指导。
并列义务
-/
def check_cea68238e033_10 : Clause := .both "县（区）住房和城乡建设部门" "向村民无偿提供适合本地实际的村民住房建设通用图集" "给予技术指导"
theorem rule_cea68238e033_10 (f : Key → Fact) :
    evaluate check_cea68238e033_10 f = .opposed ↔ Opposed check_cea68238e033_10 f :=
  opposed_iff _ _
example : probes check_cea68238e033_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第二十二条（节选）　因自然灾害、事故灾难或者公共卫生等重大突发事件造成市场主体普遍性经营困难的，市、县（区）人民政府应当及时制定纾困救助政策。
条件义务
-/
def check_86e46b5115c1_22 : Clause := .duty "因自然灾害、事故灾难或者公共卫生等重大突发事件造成市场主体普遍性经营困难的" "市、县（区）人民政府" "及时制定纾困救助政策"
theorem rule_86e46b5115c1_22 (f : Key → Fact) :
    evaluate check_86e46b5115c1_22 f = .opposed ↔ Opposed check_86e46b5115c1_22 f :=
  opposed_iff _ _
example : probes check_86e46b5115c1_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第九条（节选）　住宅物业管理区域需要分立、合并的，应当依照相关法律、法规的规定办理。
条件义务
-/
def check_103ab5ba880e_9 : Clause := .duty "住宅物业管理区域需要分立、合并的" "" "依照相关法律、法规的规定办理"
theorem rule_103ab5ba880e_9 (f : Key → Fact) :
    evaluate check_103ab5ba880e_9 f = .opposed ↔ Opposed check_103ab5ba880e_9 f :=
  opposed_iff _ _
example : probes check_103ab5ba880e_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第五十九条（节选）　增加收费项目、提高物业服务收费标准的，应当依照法定程序征得业主同意。
条件义务
-/
def check_103ab5ba880e_59 : Clause := .duty "增加收费项目、提高物业服务收费标准的" "" "依照法定程序征得业主同意"
theorem rule_103ab5ba880e_59 (f : Key → Fact) :
    evaluate check_103ab5ba880e_59 f = .opposed ↔ Opposed check_103ab5ba880e_59 f :=
  opposed_iff _ _
example : probes check_103ab5ba880e_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第六十条（节选）　业主、实际使用人或者业主委员会对公示的分摊情况提出异议的，物业服务企业应当答复。
条件义务
-/
def check_103ab5ba880e_60 : Clause := .duty "业主、实际使用人或者业主委员会对公示的分摊情况提出异议的" "物业服务企业" "答复"
theorem rule_103ab5ba880e_60 (f : Key → Fact) :
    evaluate check_103ab5ba880e_60 f = .opposed ↔ Opposed check_103ab5ba880e_60 f :=
  opposed_iff _ _
example : probes check_103ab5ba880e_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第六十二条（节选）　业主或者物业使用人装饰装修物业的，应当事先告知物业服务企业。
条件义务
-/
def check_103ab5ba880e_62 : Clause := .duty "业主或者物业使用人装饰装修物业的" "" "事先告知物业服务企业"
theorem rule_103ab5ba880e_62 (f : Key → Fact) :
    evaluate check_103ab5ba880e_62 f = .opposed ↔ Opposed check_103ab5ba880e_62 f :=
  opposed_iff _ _
example : probes check_103ab5ba880e_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第六十五条（节选）　占用业主共有的道路或者其他场地设立停车位的，不得妨碍消防等应急车辆的通行和作业。
条件禁止
-/
def check_103ab5ba880e_65 : Clause := .ban "占用业主共有的道路或者其他场地设立停车位的" "" "妨碍消防等应急车辆的通行和作业"
theorem rule_103ab5ba880e_65 (f : Key → Fact) :
    evaluate check_103ab5ba880e_65 f = .opposed ↔ Opposed check_103ab5ba880e_65 f :=
  opposed_iff _ _
example : probes check_103ab5ba880e_65 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第八十条（节选）　相关主管部门进入住宅物业管理区域开展监督管理活动的，业主、业主委员会、物业服务企业应当予以配合。
条件义务
-/
def check_103ab5ba880e_80 : Clause := .duty "相关主管部门进入住宅物业管理区域开展监督管理活动的" "业主、业主委员会、物业服务企业" "予以配合"
theorem rule_103ab5ba880e_80 (f : Key → Fact) :
    evaluate check_103ab5ba880e_80 f = .opposed ↔ Opposed check_103ab5ba880e_80 f :=
  opposed_iff _ _
example : probes check_103ab5ba880e_80 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文节选
第七条（节选）　新建四层以上住宅或者住户入口层楼面距室外设计地面的高度超过十米的，应当安装电梯。
条件义务
-/
def check_ff2e9311b668_7 : Clause := .duty "新建四层以上住宅或者住户入口层楼面距室外设计地面的高度超过十米的" "" "安装电梯"
theorem rule_ff2e9311b668_7 (f : Key → Fact) :
    evaluate check_ff2e9311b668_7 f = .opposed ↔ Opposed check_ff2e9311b668_7 f :=
  opposed_iff _ _
example : probes check_ff2e9311b668_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文节选
第二十条（节选）　实行计时收费的，应当以分钟为计费单位。
条件义务
-/
def check_abb0fd635a27_20 : Clause := .duty "实行计时收费的" "" "以分钟为计费单位"
theorem rule_abb0fd635a27_20 (f : Key → Fact) :
    evaluate check_abb0fd635a27_20 f = .opposed ↔ Opposed check_abb0fd635a27_20 f :=
  opposed_iff _ _
example : probes check_abb0fd635a27_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文节选
第十二条（节选）　一般管理区内饲养烈性犬、大型犬的，应当实行圈养或者拴养、设置醒目警示标志等有效防范措施。
条件义务
-/
def check_325438a1a8eb_12 : Clause := .duty "一般管理区内饲养烈性犬、大型犬的" "" "实行圈养或者拴养、设置醒目警示标志等有效防范措施"
theorem rule_325438a1a8eb_12 (f : Key → Fact) :
    evaluate check_325438a1a8eb_12 f = .opposed ↔ Opposed check_325438a1a8eb_12 f :=
  opposed_iff _ _
example : probes check_325438a1a8eb_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文节选
第十四条（节选）　农业农村、城市管理、卫生健康、市场监督管理等部门应当将养犬免疫和监督管理相关信息录入养犬管理服务信息系统，并加强有关信息数据安全管理。
并列义务
-/
def check_325438a1a8eb_14 : Clause := .both "农业农村、城市管理、卫生健康、市场监督管理等部门" "将养犬免疫和监督管理相关信息录入养犬管理服务信息系统" "加强有关信息数据安全管理"
theorem rule_325438a1a8eb_14 (f : Key → Fact) :
    evaluate check_325438a1a8eb_14 f = .opposed ↔ Opposed check_325438a1a8eb_14 f :=
  opposed_iff _ _
example : probes check_325438a1a8eb_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文节选
第二十五条（节选）　销售犬只的，应当如实记录犬只的品种、数量、狂犬病免疫情况和买受人信息。
条件义务
-/
def check_325438a1a8eb_25 : Clause := .duty "销售犬只的" "" "如实记录犬只的品种、数量、狂犬病免疫情况和买受人信息"
theorem rule_325438a1a8eb_25 (f : Key → Fact) :
    evaluate check_325438a1a8eb_25 f = .opposed ↔ Opposed check_325438a1a8eb_25 f :=
  opposed_iff _ _
example : probes check_325438a1a8eb_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2
原文节选
第十八条（节选）　购货者要求提供批发产品销售凭证的，场内经营者应当提供。
条件义务
-/
def check_be9b66173cfc_18 : Clause := .duty "购货者要求提供批发产品销售凭证的" "场内经营者" "提供"
theorem rule_be9b66173cfc_18 (f : Key → Fact) :
    evaluate check_be9b66173cfc_18 f = .opposed ↔ Opposed check_be9b66173cfc_18 f :=
  opposed_iff _ _
example : probes check_be9b66173cfc_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第二十八条（节选）　不列入会议议程的，应当在两个月内向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_979ba8366144_28 : Clause := .duty "不列入会议议程的" "" "在两个月内向常务委员会会议报告或者向提案人说明"
theorem rule_979ba8366144_28 (f : Key → Fact) :
    evaluate check_979ba8366144_28 f = .opposed ↔ Opposed check_979ba8366144_28 f :=
  opposed_iff _ _
example : probes check_979ba8366144_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第三十二条（节选）　对有关专门委员会或者常务委员会有关工作机构的重要意见没有采纳的，应当向有关专门委员会或者常务委员会有关工作机构反馈。
条件义务
-/
def check_979ba8366144_32 : Clause := .duty "对有关专门委员会或者常务委员会有关工作机构的重要意见没有采纳的" "" "向有关专门委员会或者常务委员会有关工作机构反馈"
theorem rule_979ba8366144_32 (f : Key → Fact) :
    evaluate check_979ba8366144_32 f = .opposed ↔ Opposed check_979ba8366144_32 f :=
  opposed_iff _ _
example : probes check_979ba8366144_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第五十六条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_979ba8366144_56 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_979ba8366144_56 (f : Key → Fact) :
    evaluate check_979ba8366144_56 f = .opposed ↔ Opposed check_979ba8366144_56 f :=
  opposed_iff _ _
example : probes check_979ba8366144_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第五十七条（节选）　地方性法规施行满二年的，实施地方性法规的主管机关应当向常务委员会书面报告地方性法规的实施情况。
条件义务
-/
def check_979ba8366144_57 : Clause := .duty "地方性法规施行满二年的" "实施地方性法规的主管机关" "向常务委员会书面报告地方性法规的实施情况"
theorem rule_979ba8366144_57 (f : Key → Fact) :
    evaluate check_979ba8366144_57 f = .opposed ↔ Opposed check_979ba8366144_57 f :=
  opposed_iff _ _
example : probes check_979ba8366144_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第十二条（节选）　已经公布实施的规划确需修改的，应当依照原编制、批准和备案程序进行。
条件义务
-/
def check_886a0c835495_12 : Clause := .duty "已经公布实施的规划确需修改的" "" "依照原编制、批准和备案程序进行"
theorem rule_886a0c835495_12 (f : Key → Fact) :
    evaluate check_886a0c835495_12 f = .opposed ↔ Opposed check_886a0c835495_12 f :=
  opposed_iff _ _
example : probes check_886a0c835495_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市周恩来纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
原文节选
第二十条（节选）　涉及文物的，应当按照文物保护相关法律、法规执行。
条件义务
-/
def check_82a6b1e7246f_20 : Clause := .duty "涉及文物的" "" "按照文物保护相关法律、法规执行"
theorem rule_82a6b1e7246f_20 (f : Key → Fact) :
    evaluate check_82a6b1e7246f_20 f = .opposed ↔ Opposed check_82a6b1e7246f_20 f :=
  opposed_iff _ _
example : probes check_82a6b1e7246f_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第十五条（节选）　在地下管线工程施工中发生变更事项的，地下管线建设单位应当按照有关规定申请办理变更手续。
条件义务
-/
def check_519bd1f33e7f_15 : Clause := .duty "在地下管线工程施工中发生变更事项的" "地下管线建设单位" "按照有关规定申请办理变更手续"
theorem rule_519bd1f33e7f_15 (f : Key → Fact) :
    evaluate check_519bd1f33e7f_15 f = .opposed ↔ Opposed check_519bd1f33e7f_15 f :=
  opposed_iff _ _
example : probes check_519bd1f33e7f_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第二十四条（节选）　施工单位拒不整改或者不停止施工的，监理单位应当及时向有关主管部门报告。
条件义务
-/
def check_519bd1f33e7f_24 : Clause := .duty "施工单位拒不整改或者不停止施工的" "监理单位" "及时向有关主管部门报告"
theorem rule_519bd1f33e7f_24 (f : Key → Fact) :
    evaluate check_519bd1f33e7f_24 f = .opposed ↔ Opposed check_519bd1f33e7f_24 f :=
  opposed_iff _ _
example : probes check_519bd1f33e7f_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第三十条（节选）　地下管线废弃的，地下管线建设单位、地下管线使用单位应当自地下管线废弃之日起一个月内向住房和城乡建设、自然资源和规划部门报告。
条件义务
-/
def check_519bd1f33e7f_30 : Clause := .duty "地下管线废弃的" "地下管线建设单位、地下管线使用单位" "自地下管线废弃之日起一个月内向住房和城乡建设、自然资源和规划部门报告"
theorem rule_519bd1f33e7f_30 (f : Key → Fact) :
    evaluate check_519bd1f33e7f_30 f = .opposed ↔ Opposed check_519bd1f33e7f_30 f :=
  opposed_iff _ _
example : probes check_519bd1f33e7f_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第三十五条（节选）　地下管线相关信息数据用于国家机关决策和社会公益性事业的，应当无偿提供。
条件义务
-/
def check_519bd1f33e7f_35 : Clause := .duty "地下管线相关信息数据用于国家机关决策和社会公益性事业的" "" "无偿提供"
theorem rule_519bd1f33e7f_35 (f : Key → Fact) :
    evaluate check_519bd1f33e7f_35 f = .opposed ↔ Opposed check_519bd1f33e7f_35 f :=
  opposed_iff _ _
example : probes check_519bd1f33e7f_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第三十三条（节选）　市、县（区）文化主管部门应当组织大运河沿线非物质文化遗产代表性项目保护单位建设传承基地，并为社会参与建设传承基地提供帮助。
并列义务
-/
def check_6d9eb4f7537e_33 : Clause := .both "市、县（区）文化主管部门" "组织大运河沿线非物质文化遗产代表性项目保护单位建设传承基地" "为社会参与建设传承基地提供帮助"
theorem rule_6d9eb4f7537e_33 (f : Key → Fact) :
    evaluate check_6d9eb4f7537e_33 f = .opposed ↔ Opposed check_6d9eb4f7537e_33 f :=
  opposed_iff _ _
example : probes check_6d9eb4f7537e_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文节选
第十条（节选）　结构损坏、墙面剥离或者外立面污损的，应当及时修缮、维护和清洗。
条件义务
-/
def check_3abed9de5f4e_10 : Clause := .duty "结构损坏、墙面剥离或者外立面污损的" "" "及时修缮、维护和清洗"
theorem rule_3abed9de5f4e_10 (f : Key → Fact) :
    evaluate check_3abed9de5f4e_10 f = .opposed ↔ Opposed check_3abed9de5f4e_10 f :=
  opposed_iff _ _
example : probes check_3abed9de5f4e_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
原文节选
第二十五条（节选）　生态环境、住房和城乡建设、交通运输、水利、公安等部门在日常管理活动中发现违法处置建筑垃圾行为的，应当在三个工作日内移送有管辖权的城市管理部门处理并提供必要的技术支持。
条件义务
-/
def check_34dc7f8cd778_25 : Clause := .duty "生态环境、住房和城乡建设、交通运输、水利、公安等部门在日常管理活动中发现违法处置建筑垃圾行为的" "" "在三个工作日内移送有管辖权的城市管理部门处理并提供必要的技术支持"
theorem rule_34dc7f8cd778_25 (f : Key → Fact) :
    evaluate check_34dc7f8cd778_25 f = .opposed ↔ Opposed check_34dc7f8cd778_25 f :=
  opposed_iff _ _
example : probes check_34dc7f8cd778_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第四条（节选）　市、县（区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，并将文明行为促进工作所需经费纳入公共财政预算。
并列义务
-/
def check_da58e444018b_4 : Clause := .both "市、县（区）人民政府" "将文明行为促进工作纳入国民经济和社会发展规划" "将文明行为促进工作所需经费纳入公共财政预算"
theorem rule_da58e444018b_4 (f : Key → Fact) :
    evaluate check_da58e444018b_4 f = .opposed ↔ Opposed check_da58e444018b_4 f :=
  opposed_iff _ _
example : probes check_da58e444018b_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第二十三条（节选）　市、县（区）精神文明建设指导委员会应当确定年度文明行为促进工作目标，并组织落实。
并列义务
-/
def check_da58e444018b_23 : Clause := .both "市、县（区）精神文明建设指导委员会" "确定年度文明行为促进工作目标" "组织落实"
theorem rule_da58e444018b_23 (f : Key → Fact) :
    evaluate check_da58e444018b_23 f = .opposed ↔ Opposed check_da58e444018b_23 f :=
  opposed_iff _ _
example : probes check_da58e444018b_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第三十四条（节选）　民政、公安、住房和城乡建设等部门应当加强对地名、路名、门牌等标识标志的命名、设置、维护和管理，并保持标识标志清晰、醒目、准确、完好。
并列义务
-/
def check_da58e444018b_34 : Clause := .both "民政、公安、住房和城乡建设等部门" "加强对地名、路名、门牌等标识标志的命名、设置、维护和管理" "保持标识标志清晰、醒目、准确、完好"
theorem rule_da58e444018b_34 (f : Key → Fact) :
    evaluate check_da58e444018b_34 f = .opposed ↔ Opposed check_da58e444018b_34 f :=
  opposed_iff _ _
example : probes check_da58e444018b_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第四条（节选）　市、县（区）人民政府应当将规划编制、文物普查、考古调查、勘探发掘、修缮保养、科学研究、安全防护、宣传教育等文物保护工作所需经费列入本级财政预算，并随着财政收入的增长而增加。
并列义务
-/
def check_0cf3cf18efbb_4 : Clause := .both "市、县（区）人民政府" "将规划编制、文物普查、考古调查、勘探发掘、修缮保养、科学研究、安全防护、宣传教育等文物保护工作所需经费列入本级财政预算" "随着财政收入的增长而增加"
theorem rule_0cf3cf18efbb_4 (f : Key → Fact) :
    evaluate check_0cf3cf18efbb_4 f = .opposed ↔ Opposed check_0cf3cf18efbb_4 f :=
  opposed_iff _ _
example : probes check_0cf3cf18efbb_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第二十三条（节选）　建设工程选址在地下、水下文物埋藏区以外且占地面积五万平方米以上的，建设单位应当在建设工程开工前依法申请进行考古调查、勘探。
条件义务
-/
def check_0cf3cf18efbb_23 : Clause := .duty "建设工程选址在地下、水下文物埋藏区以外且占地面积五万平方米以上的" "建设单位" "在建设工程开工前依法申请进行考古调查、勘探"
theorem rule_0cf3cf18efbb_23 (f : Key → Fact) :
    evaluate check_0cf3cf18efbb_23 f = .opposed ↔ Opposed check_0cf3cf18efbb_23 f :=
  opposed_iff _ _
example : probes check_0cf3cf18efbb_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
原文节选
第三条（节选）　市、县（区）人民政府应当将永久性绿地保护工作纳入本级国民经济和社会发展规划，并将其保护经费列入本级财政预算。
并列义务
-/
def check_9fdb08eda5ed_3 : Clause := .both "市、县（区）人民政府" "将永久性绿地保护工作纳入本级国民经济和社会发展规划" "将其保护经费列入本级财政预算"
theorem rule_9fdb08eda5ed_3 (f : Key → Fact) :
    evaluate check_9fdb08eda5ed_3 f = .opposed ↔ Opposed check_9fdb08eda5ed_3 f :=
  opposed_iff _ _
example : probes check_9fdb08eda5ed_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
原文节选
第二十条（节选）　在永久性绿地范围内砍伐、移植乔木的，应当按照规定程序报批。
条件义务
-/
def check_9fdb08eda5ed_20 : Clause := .duty "在永久性绿地范围内砍伐、移植乔木的" "" "按照规定程序报批"
theorem rule_9fdb08eda5ed_20 (f : Key → Fact) :
    evaluate check_9fdb08eda5ed_20 f = .opposed ↔ Opposed check_9fdb08eda5ed_20 f :=
  opposed_iff _ _
example : probes check_9fdb08eda5ed_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第十六条（节选）　市、县（区）自然资源主管部门应当定期开展湿地资源保护情况评估，并将评估结果报告市、县（区）人民政府。
并列义务
-/
def check_bfc91567ae57_16 : Clause := .both "市、县（区）自然资源主管部门" "定期开展湿地资源保护情况评估" "将评估结果报告市、县（区）人民政府"
theorem rule_bfc91567ae57_16 (f : Key → Fact) :
    evaluate check_bfc91567ae57_16 f = .opposed ↔ Opposed check_bfc91567ae57_16 f :=
  opposed_iff _ _
example : probes check_bfc91567ae57_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
