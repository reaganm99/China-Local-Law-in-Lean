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

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文节选
第二十二条（节选）　对存在安全隐患不能及时消除的，应当采取必要的防护措施或者设置警示标志。
条件义务
-/
def check_f3cca04da104_22 : Clause := .duty "对存在安全隐患不能及时消除的" "" "采取必要的防护措施或者设置警示标志"
theorem rule_f3cca04da104_22 (f : Key → Fact) :
    evaluate check_f3cca04da104_22 f = .opposed ↔ Opposed check_f3cca04da104_22 f :=
  opposed_iff _ _
example : probes check_f3cca04da104_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文节选
第四条（节选）　市、县（市、区）人民政府应当将中小学校、幼儿园的规划和建设纳入国民经济和社会发展规划，并与国土空间规划相衔接。
并列义务
-/
def check_ac034c418a84_4 : Clause := .both "市、县（市、区）人民政府" "将中小学校、幼儿园的规划和建设纳入国民经济和社会发展规划" "与国土空间规划相衔接"
theorem rule_ac034c418a84_4 (f : Key → Fact) :
    evaluate check_ac034c418a84_4 f = .opposed ↔ Opposed check_ac034c418a84_4 f :=
  opposed_iff _ _
example : probes check_ac034c418a84_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《焦作市农村公路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b5fbd376455
原文节选
第十二条（节选）　因挖掘农村公路等原因需移动或者损坏农村公路交通安全设施的，应当事先征得交通运输和公安机关交通管理部门的同意。
条件义务
-/
def check_80e786fd73f1_12 : Clause := .duty "因挖掘农村公路等原因需移动或者损坏农村公路交通安全设施的" "" "事先征得交通运输和公安机关交通管理部门的同意"
theorem rule_80e786fd73f1_12 (f : Key → Fact) :
    evaluate check_80e786fd73f1_12 f = .opposed ↔ Opposed check_80e786fd73f1_12 f :=
  opposed_iff _ _
example : probes check_80e786fd73f1_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第二十二条（节选）　市、相关县（市）、区林业、城市绿化主管部门应当建立北山古树名木图文数据档案，并及时更新。
并列义务
-/
def check_1083206f7556_22 : Clause := .both "市、相关县（市）、区林业、城市绿化主管部门" "建立北山古树名木图文数据档案" "及时更新"
theorem rule_1083206f7556_22 (f : Key → Fact) :
    evaluate check_1083206f7556_22 f = .opposed ↔ Opposed check_1083206f7556_22 f :=
  opposed_iff _ _
example : probes check_1083206f7556_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《焦作市四大怀药保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3592804646c
原文节选
第十六条（节选）　知识产权管理部门应当向社会公开怀药地理标志专用标志的申请条件、使用规则以及管理细则，并对怀药地理标志专用标志的印刷、发放、数量、使用情况等进行日常监督管理。
并列义务
-/
def check_5e700f32e097_16 : Clause := .both "知识产权管理部门" "向社会公开怀药地理标志专用标志的申请条件、使用规则以及管理细则" "对怀药地理标志专用标志的印刷、发放、数量、使用情况等进行日常监督管理"
theorem rule_5e700f32e097_16 (f : Key → Fact) :
    evaluate check_5e700f32e097_16 f = .opposed ↔ Opposed check_5e700f32e097_16 f :=
  opposed_iff _ _
example : probes check_5e700f32e097_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第二十七条（节选）　确需变更规划条件的，建设单位或者个人应当向自然资源和规划主管部门申请变更规划条件。
条件义务
-/
def check_ad3f4c51018f_27 : Clause := .duty "确需变更规划条件的" "建设单位或者个人" "向自然资源和规划主管部门申请变更规划条件"
theorem rule_ad3f4c51018f_27 (f : Key → Fact) :
    evaluate check_ad3f4c51018f_27 f = .opposed ↔ Opposed check_ad3f4c51018f_27 f :=
  opposed_iff _ _
example : probes check_ad3f4c51018f_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第三十四条（节选）　确需变更许可内容的，应当向自然资源和规划主管部门提出申请。
条件义务
-/
def check_ad3f4c51018f_34 : Clause := .duty "确需变更许可内容的" "" "向自然资源和规划主管部门提出申请"
theorem rule_ad3f4c51018f_34 (f : Key → Fact) :
    evaluate check_ad3f4c51018f_34 f = .opposed ↔ Opposed check_ad3f4c51018f_34 f :=
  opposed_iff _ _
example : probes check_ad3f4c51018f_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第四十条（节选）　自然资源和规划主管部门、乡镇人民政府应当将违法建筑处置决定书面告知市场监管、公安等部门和供水、供电、供气、供暖、通信等单位，并向社会公开。
并列义务
-/
def check_ad3f4c51018f_40 : Clause := .both "自然资源和规划主管部门、乡镇人民政府" "将违法建筑处置决定书面告知市场监管、公安等部门和供水、供电、供气、供暖、通信等单位" "向社会公开"
theorem rule_ad3f4c51018f_40 (f : Key → Fact) :
    evaluate check_ad3f4c51018f_40 f = .opposed ↔ Opposed check_ad3f4c51018f_40 f :=
  opposed_iff _ _
example : probes check_ad3f4c51018f_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第二十四条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_2171a2ca3155_24 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_2171a2ca3155_24 (f : Key → Fact) :
    evaluate check_2171a2ca3155_24 f = .opposed ↔ Opposed check_2171a2ca3155_24 f :=
  opposed_iff _ _
example : probes check_2171a2ca3155_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第三十七条（节选）　对有关的专门委员会或者常务委员会工作机构的重要意见没有采纳的，应当予以反馈。
条件义务
-/
def check_2171a2ca3155_37 : Clause := .duty "对有关的专门委员会或者常务委员会工作机构的重要意见没有采纳的" "" "予以反馈"
theorem rule_2171a2ca3155_37 (f : Key → Fact) :
    evaluate check_2171a2ca3155_37 f = .opposed ↔ Opposed check_2171a2ca3155_37 f :=
  opposed_iff _ _
example : probes check_2171a2ca3155_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第五十五条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_2171a2ca3155_55 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_2171a2ca3155_55 (f : Key → Fact) :
    evaluate check_2171a2ca3155_55 f = .opposed ↔ Opposed check_2171a2ca3155_55 f :=
  opposed_iff _ _
example : probes check_2171a2ca3155_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第三十四条（节选）　对列入协助政府工作事项清单的，市、县（市）、区人民政府有关部门应当提供经费和必要的工作条件、业务指导、信息支持。
条件义务
-/
def check_0adaa575d7d1_34 : Clause := .duty "对列入协助政府工作事项清单的" "市、县（市）、区人民政府有关部门" "提供经费和必要的工作条件、业务指导、信息支持"
theorem rule_0adaa575d7d1_34 (f : Key → Fact) :
    evaluate check_0adaa575d7d1_34 f = .opposed ↔ Opposed check_0adaa575d7d1_34 f :=
  opposed_iff _ _
example : probes check_0adaa575d7d1_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第二十四条（节选）　绿地、绿化带损坏或者行道树缺株、枯死的，应当及时补植、更换。
条件义务
-/
def check_207f9aafe634_24 : Clause := .duty "绿地、绿化带损坏或者行道树缺株、枯死的" "" "及时补植、更换"
theorem rule_207f9aafe634_24 (f : Key → Fact) :
    evaluate check_207f9aafe634_24 f = .opposed ↔ Opposed check_207f9aafe634_24 f :=
  opposed_iff _ _
example : probes check_207f9aafe634_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第二十五条（节选）　图案、文字、灯光显示不全或者破损、腐蚀的，应当及时维修或者更换。
条件义务
-/
def check_207f9aafe634_25 : Clause := .duty "图案、文字、灯光显示不全或者破损、腐蚀的" "" "及时维修或者更换"
theorem rule_207f9aafe634_25 (f : Key → Fact) :
    evaluate check_207f9aafe634_25 f = .opposed ↔ Opposed check_207f9aafe634_25 f :=
  opposed_iff _ _
example : probes check_207f9aafe634_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文节选
第十一条（节选）　确需修改的，应当按照法定程序进行修改。
条件义务
-/
def check_49d37d16ddd2_11 : Clause := .duty "确需修改的" "" "按照法定程序进行修改"
theorem rule_49d37d16ddd2_11 (f : Key → Fact) :
    evaluate check_49d37d16ddd2_11 f = .opposed ↔ Opposed check_49d37d16ddd2_11 f :=
  opposed_iff _ _
example : probes check_49d37d16ddd2_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第十六条（节选）　自动监测设备的计量器具属于强制检定管理的，应当依法进行强制检定。
条件义务
-/
def check_0abe56a7124d_16 : Clause := .duty "自动监测设备的计量器具属于强制检定管理的" "" "依法进行强制检定"
theorem rule_0abe56a7124d_16 (f : Key → Fact) :
    evaluate check_0abe56a7124d_16 f = .opposed ↔ Opposed check_0abe56a7124d_16 f :=
  opposed_iff _ _
example : probes check_0abe56a7124d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第二十一条（节选）　排放检验设备的计量器具属于强制检定管理的，应当依法进行强制检定。
条件义务
-/
def check_0abe56a7124d_21 : Clause := .duty "排放检验设备的计量器具属于强制检定管理的" "" "依法进行强制检定"
theorem rule_0abe56a7124d_21 (f : Key → Fact) :
    evaluate check_0abe56a7124d_21 f = .opposed ↔ Opposed check_0abe56a7124d_21 f :=
  opposed_iff _ _
example : probes check_0abe56a7124d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第二十七条（节选）　道路路面破损的，应当及时修复。
条件义务
-/
def check_0abe56a7124d_27 : Clause := .duty "道路路面破损的" "" "及时修复"
theorem rule_0abe56a7124d_27 (f : Key → Fact) :
    evaluate check_0abe56a7124d_27 f = .opposed ↔ Opposed check_0abe56a7124d_27 f :=
  opposed_iff _ _
example : probes check_0abe56a7124d_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第十六条（节选）　未经有关水行政主管部门审查同意的，建设单位不得开工建设。
条件禁止
-/
def check_dbc64dfbe1ad_16 : Clause := .ban "未经有关水行政主管部门审查同意的" "建设单位" "开工建设"
theorem rule_dbc64dfbe1ad_16 (f : Key → Fact) :
    evaluate check_dbc64dfbe1ad_16 f = .opposed ↔ Opposed check_dbc64dfbe1ad_16 f :=
  opposed_iff _ _
example : probes check_dbc64dfbe1ad_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第二十七条（节选）　新设、改设、扩大入河排污口的，应当按照规定报经市生态环境主管部门审查同意。
条件义务
-/
def check_dbc64dfbe1ad_27 : Clause := .duty "新设、改设、扩大入河排污口的" "" "按照规定报经市生态环境主管部门审查同意"
theorem rule_dbc64dfbe1ad_27 (f : Key → Fact) :
    evaluate check_dbc64dfbe1ad_27 f = .opposed ↔ Opposed check_dbc64dfbe1ad_27 f :=
  opposed_iff _ _
example : probes check_dbc64dfbe1ad_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第十二条（节选）　已有的生活垃圾分类设施不符合生活垃圾分类标准的，应当予以改造。
条件义务
-/
def check_a155eacb85eb_12 : Clause := .duty "已有的生活垃圾分类设施不符合生活垃圾分类标准的" "" "予以改造"
theorem rule_a155eacb85eb_12 (f : Key → Fact) :
    evaluate check_a155eacb85eb_12 f = .opposed ↔ Opposed check_a155eacb85eb_12 f :=
  opposed_iff _ _
example : probes check_a155eacb85eb_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
