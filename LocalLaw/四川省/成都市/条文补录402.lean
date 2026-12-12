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

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第十二条（节选）　规划和自然资源、社区发展治理部门应当制定社区形态改善相关规划和导则，并会同住建、城市管理、公园城市等部门加强指导和监督管理。
并列义务
-/
def check_67152250d4cb_12 : Clause := .both "规划和自然资源、社区发展治理部门" "制定社区形态改善相关规划和导则" "会同住建、城市管理、公园城市等部门加强指导和监督管理"
theorem rule_67152250d4cb_12 (f : Key → Fact) :
    evaluate check_67152250d4cb_12 f = .opposed ↔ Opposed check_67152250d4cb_12 f :=
  opposed_iff _ _
example : probes check_67152250d4cb_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第三十一条（节选）　通过协议定价的，应当在本单位公示科学技术成果名称和拟交易价格。
条件义务
-/
def check_dc9e860d555c_31 : Clause := .duty "通过协议定价的" "" "在本单位公示科学技术成果名称和拟交易价格"
theorem rule_dc9e860d555c_31 (f : Key → Fact) :
    evaluate check_dc9e860d555c_31 f = .opposed ↔ Opposed check_dc9e860d555c_31 f :=
  opposed_iff _ _
example : probes check_dc9e860d555c_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第十二条（节选）　市人民政府有关部门应当建立与各类创新平台发展特点相适应的遴选机制、评价标准，并制定支持政策。
并列义务
-/
def check_74e310a9e7a9_12 : Clause := .both "市人民政府有关部门" "建立与各类创新平台发展特点相适应的遴选机制、评价标准" "制定支持政策"
theorem rule_74e310a9e7a9_12 (f : Key → Fact) :
    evaluate check_74e310a9e7a9_12 f = .opposed ↔ Opposed check_74e310a9e7a9_12 f :=
  opposed_iff _ _
example : probes check_74e310a9e7a9_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第三十条（节选）　大型公共建筑、国家机关办公建筑、政府投资和以政府投资为主的公共建筑超过能耗限额的，应当采取有效措施降低建筑能耗至限额之内。
条件义务
-/
def check_f0914e60044f_30 : Clause := .duty "大型公共建筑、国家机关办公建筑、政府投资和以政府投资为主的公共建筑超过能耗限额的" "" "采取有效措施降低建筑能耗至限额之内"
theorem rule_f0914e60044f_30 (f : Key → Fact) :
    evaluate check_f0914e60044f_30 f = .opposed ↔ Opposed check_f0914e60044f_30 f :=
  opposed_iff _ _
example : probes check_f0914e60044f_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第三十一条（节选）　既有大型公共建筑、国家机关办公建筑、政府投资和以政府投资为主的公共建筑经评估不符合相应绿色建筑标准的，应当纳入绿色改造计划。
条件义务
-/
def check_f0914e60044f_31 : Clause := .duty "既有大型公共建筑、国家机关办公建筑、政府投资和以政府投资为主的公共建筑经评估不符合相应绿色建筑标准的" "" "纳入绿色改造计划"
theorem rule_f0914e60044f_31 (f : Key → Fact) :
    evaluate check_f0914e60044f_31 f = .opposed ↔ Opposed check_f0914e60044f_31 f :=
  opposed_iff _ _
example : probes check_f0914e60044f_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文节选
第二十五条（节选）　因公共利益需要确需变更的，应当按照原批准程序办理。
条件义务
-/
def check_959632bbfd68_25 : Clause := .duty "因公共利益需要确需变更的" "" "按照原批准程序办理"
theorem rule_959632bbfd68_25 (f : Key → Fact) :
    evaluate check_959632bbfd68_25 f = .opposed ↔ Opposed check_959632bbfd68_25 f :=
  opposed_iff _ _
example : probes check_959632bbfd68_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第十六条（节选）　市和区(市)县教育、人社行政主管部门应当制定职业教育教师培养计划，并通过参与课程改革、挂职锻炼等形式对职业教育教师进行培训。
并列义务
-/
def check_76cf1a8fa0d1_16 : Clause := .both "市和区(市)县教育、人社行政主管部门" "制定职业教育教师培养计划" "通过参与课程改革、挂职锻炼等形式对职业教育教师进行培训"
theorem rule_76cf1a8fa0d1_16 (f : Key → Fact) :
    evaluate check_76cf1a8fa0d1_16 f = .opposed ↔ Opposed check_76cf1a8fa0d1_16 f :=
  opposed_iff _ _
example : probes check_76cf1a8fa0d1_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文节选
第十五条（节选）　建设项目的节水设施、设备和器具验收不合格的，不得投入使用。
条件禁止
-/
def check_62f076ed3d17_15 : Clause := .ban "建设项目的节水设施、设备和器具验收不合格的" "" "投入使用"
theorem rule_62f076ed3d17_15 (f : Key → Fact) :
    evaluate check_62f076ed3d17_15 f = .opposed ↔ Opposed check_62f076ed3d17_15 f :=
  opposed_iff _ _
example : probes check_62f076ed3d17_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文节选
第十六条（节选）　已建项目使用国家明令淘汰的用水设施、设备和器具的，应当逐步进行更换。
条件义务
-/
def check_62f076ed3d17_16 : Clause := .duty "已建项目使用国家明令淘汰的用水设施、设备和器具的" "" "逐步进行更换"
theorem rule_62f076ed3d17_16 (f : Key → Fact) :
    evaluate check_62f076ed3d17_16 f = .opposed ↔ Opposed check_62f076ed3d17_16 f :=
  opposed_iff _ _
example : probes check_62f076ed3d17_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第二十四条（节选）　采取公告方式送达的，应当在案卷中记明原因和经过。
条件义务
-/
def check_f71d83d87f9e_24 : Clause := .duty "采取公告方式送达的" "" "在案卷中记明原因和经过"
theorem rule_f71d83d87f9e_24 (f : Key → Fact) :
    evaluate check_f71d83d87f9e_24 f = .opposed ↔ Opposed check_f71d83d87f9e_24 f :=
  opposed_iff _ _
example : probes check_f71d83d87f9e_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第三十五条（节选）　国家工作人员包庇违法建设或者阻挠违法建设查处工作的，查处机关应当建议有关机关依法予以处理。
条件义务
-/
def check_f71d83d87f9e_35 : Clause := .duty "国家工作人员包庇违法建设或者阻挠违法建设查处工作的" "查处机关" "建议有关机关依法予以处理"
theorem rule_f71d83d87f9e_35 (f : Key → Fact) :
    evaluate check_f71d83d87f9e_35 f = .opposed ↔ Opposed check_f71d83d87f9e_35 f :=
  opposed_iff _ _
example : probes check_f71d83d87f9e_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31
原文节选
第十六条（节选）　需要设置快递末端服务场所、智能快件箱的，应当依法征得业主同意。
条件义务
-/
def check_a05e978f9e4b_16 : Clause := .duty "需要设置快递末端服务场所、智能快件箱的" "" "依法征得业主同意"
theorem rule_a05e978f9e4b_16 (f : Key → Fact) :
    evaluate check_a05e978f9e4b_16 f = .opposed ↔ Opposed check_a05e978f9e4b_16 f :=
  opposed_iff _ _
example : probes check_a05e978f9e4b_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第十二条（节选）　生态环境主管部门应当组织设置废铅蓄电池等危险废物的收集网点，并向社会公布。
并列义务
-/
def check_096caa27ca8f_12 : Clause := .both "生态环境主管部门" "组织设置废铅蓄电池等危险废物的收集网点" "向社会公布"
theorem rule_096caa27ca8f_12 (f : Key → Fact) :
    evaluate check_096caa27ca8f_12 f = .opposed ↔ Opposed check_096caa27ca8f_12 f :=
  opposed_iff _ _
example : probes check_096caa27ca8f_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第二十九条（节选）　没有设置非机动车停车场的，应当停放在划定区域内。
条件义务
-/
def check_096caa27ca8f_29 : Clause := .duty "没有设置非机动车停车场的" "" "停放在划定区域内"
theorem rule_096caa27ca8f_29 (f : Key → Fact) :
    evaluate check_096caa27ca8f_29 f = .opposed ↔ Opposed check_096caa27ca8f_29 f :=
  opposed_iff _ _
example : probes check_096caa27ca8f_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文节选
第九条（节选）　因公共利益需要确需修改的，应当按原审批程序办理。
条件义务
-/
def check_e581c3678186_9 : Clause := .duty "因公共利益需要确需修改的" "" "按原审批程序办理"
theorem rule_e581c3678186_9 (f : Key → Fact) :
    evaluate check_e581c3678186_9 f = .opposed ↔ Opposed check_e581c3678186_9 f :=
  opposed_iff _ _
example : probes check_e581c3678186_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文节选
第十八条（节选）　确需砍伐、移植树木的，应当经林业、园林主管部门批准。
条件义务
-/
def check_e581c3678186_18 : Clause := .duty "确需砍伐、移植树木的" "" "经林业、园林主管部门批准"
theorem rule_e581c3678186_18 (f : Key → Fact) :
    evaluate check_e581c3678186_18 f = .opposed ↔ Opposed check_e581c3678186_18 f :=
  opposed_iff _ _
example : probes check_e581c3678186_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文节选
第二十九条（节选）　在城市森林公园内从事经营活动的，应当服从城市森林公园管理机构的管理。
条件义务
-/
def check_e581c3678186_29 : Clause := .duty "在城市森林公园内从事经营活动的" "" "服从城市森林公园管理机构的管理"
theorem rule_e581c3678186_29 (f : Key → Fact) :
    evaluate check_e581c3678186_29 f = .opposed ↔ Opposed check_e581c3678186_29 f :=
  opposed_iff _ _
example : probes check_e581c3678186_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
