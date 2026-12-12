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

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文节选
第三十条（节选）　金坛区文物行政部门应当指导三星村遗址保护机构制定遗址开放管理规定，并在显著位置公示。
并列义务
-/
def check_2b711e4313dd_30 : Clause := .both "金坛区文物行政部门" "指导三星村遗址保护机构制定遗址开放管理规定" "在显著位置公示"
theorem rule_2b711e4313dd_30 (f : Key → Fact) :
    evaluate check_2b711e4313dd_30 f = .opposed ↔ Opposed check_2b711e4313dd_30 f :=
  opposed_iff _ _
example : probes check_2b711e4313dd_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第二十四条（节选）　大型企业从中小企业采购货物、工程、服务的，应当依法或者依合同约定及时支付账款。
条件义务
-/
def check_1b1079f1390b_24 : Clause := .duty "大型企业从中小企业采购货物、工程、服务的" "" "依法或者依合同约定及时支付账款"
theorem rule_1b1079f1390b_24 (f : Key → Fact) :
    evaluate check_1b1079f1390b_24 f = .opposed ↔ Opposed check_1b1079f1390b_24 f :=
  opposed_iff _ _
example : probes check_1b1079f1390b_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第三十七条（节选）　政务服务管理部门应当会同有关部门对政务服务标准化、规范化、便利化情况开展监测评估，并根据监测评估结果及时制定、调整优化政务服务的政策措施。
并列义务
-/
def check_1b1079f1390b_37 : Clause := .both "政务服务管理部门" "会同有关部门对政务服务标准化、规范化、便利化情况开展监测评估" "根据监测评估结果及时制定、调整优化政务服务的政策措施"
theorem rule_1b1079f1390b_37 (f : Key → Fact) :
    evaluate check_1b1079f1390b_37 f = .opposed ↔ Opposed check_1b1079f1390b_37 f :=
  opposed_iff _ _
example : probes check_1b1079f1390b_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第五十四条（节选）　经营主体提出的信用修复申请符合信用修复规定的，失信行为认定单位应当依法及时作出信用修复决定。
条件义务
-/
def check_1b1079f1390b_54 : Clause := .duty "经营主体提出的信用修复申请符合信用修复规定的" "失信行为认定单位" "依法及时作出信用修复决定"
theorem rule_1b1079f1390b_54 (f : Key → Fact) :
    evaluate check_1b1079f1390b_54 f = .opposed ↔ Opposed check_1b1079f1390b_54 f :=
  opposed_iff _ _
example : probes check_1b1079f1390b_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第六十二条（节选）　接到投诉举报的部门、单位应当依法及时调查处理，并保护投诉举报人的合法权益。
并列义务
-/
def check_1b1079f1390b_62 : Clause := .both "接到投诉举报的部门、单位" "依法及时调查处理" "保护投诉举报人的合法权益"
theorem rule_1b1079f1390b_62 (f : Key → Fact) :
    evaluate check_1b1079f1390b_62 f = .opposed ↔ Opposed check_1b1079f1390b_62 f :=
  opposed_iff _ _
example : probes check_1b1079f1390b_62 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第十六条（节选）　采用书面征求意见、运用市物业管理公共服务平台形式召开业主大会会议的，应当在物业所在地街道办事处（镇人民政府）或者居（村）民委员会监督指导下进行。
条件义务
-/
def check_b8e68550ffb2_16 : Clause := .duty "采用书面征求意见、运用市物业管理公共服务平台形式召开业主大会会议的" "" "在物业所在地街道办事处（镇人民政府）或者居（村）民委员会监督指导下进行"
theorem rule_b8e68550ffb2_16 (f : Key → Fact) :
    evaluate check_b8e68550ffb2_16 f = .opposed ↔ Opposed check_b8e68550ffb2_16 f :=
  opposed_iff _ _
example : probes check_b8e68550ffb2_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第五十条（节选）　电梯、消防等共用设施设备无法正常使用的，原物业服务企业应当在交接前及时组织修复或者承担相应责任。
条件义务
-/
def check_b8e68550ffb2_50 : Clause := .duty "电梯、消防等共用设施设备无法正常使用的" "原物业服务企业" "在交接前及时组织修复或者承担相应责任"
theorem rule_b8e68550ffb2_50 (f : Key → Fact) :
    evaluate check_b8e68550ffb2_50 f = .opposed ↔ Opposed check_b8e68550ffb2_50 f :=
  opposed_iff _ _
example : probes check_b8e68550ffb2_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第十九条（节选）　工业和信息化主管部门应当会同相关部门制定促进传统产业转型升级行动方案，并系统推进实施。
并列义务
-/
def check_d736eb92c986_19 : Clause := .both "工业和信息化主管部门" "会同相关部门制定促进传统产业转型升级行动方案" "系统推进实施"
theorem rule_d736eb92c986_19 (f : Key → Fact) :
    evaluate check_d736eb92c986_19 f = .opposed ↔ Opposed check_d736eb92c986_19 f :=
  opposed_iff _ _
example : probes check_d736eb92c986_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第三十条（节选）　公共文化设施开放收取费用的，应当每月定期向儿童免费开放。
条件义务
-/
def check_d3c245e3de8e_30 : Clause := .duty "公共文化设施开放收取费用的" "" "每月定期向儿童免费开放"
theorem rule_d3c245e3de8e_30 (f : Key → Fact) :
    evaluate check_d3c245e3de8e_30 f = .opposed ↔ Opposed check_d3c245e3de8e_30 f :=
  opposed_iff _ _
example : probes check_d3c245e3de8e_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第四十五条（节选）　有关部门应当依法及时受理、处置，并以适当方式将处理结果告知相关单位、人员。
并列义务
-/
def check_d3c245e3de8e_45 : Clause := .both "有关部门" "依法及时受理、处置" "以适当方式将处理结果告知相关单位、人员"
theorem rule_d3c245e3de8e_45 (f : Key → Fact) :
    evaluate check_d3c245e3de8e_45 f = .opposed ↔ Opposed check_d3c245e3de8e_45 f :=
  opposed_iff _ _
example : probes check_d3c245e3de8e_45 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第十五条（节选）　公安机关交通管理部门应当加强专用道通行秩序管理，并会同交通运输等主管部门制定公共汽车专用道管理办法。
并列义务
-/
def check_f610e5a9c0ba_15 : Clause := .both "公安机关交通管理部门" "加强专用道通行秩序管理" "会同交通运输等主管部门制定公共汽车专用道管理办法"
theorem rule_f610e5a9c0ba_15 (f : Key → Fact) :
    evaluate check_f610e5a9c0ba_15 f = .opposed ↔ Opposed check_f610e5a9c0ba_15 f :=
  opposed_iff _ _
example : probes check_f610e5a9c0ba_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第四十四条（节选）　公安机关发现公共汽车驾驶员有涉嫌吸毒、酒后驾驶等违法行为的，应当及时告知交通运输主管部门。
条件义务
-/
def check_f610e5a9c0ba_44 : Clause := .duty "公安机关发现公共汽车驾驶员有涉嫌吸毒、酒后驾驶等违法行为的" "" "及时告知交通运输主管部门"
theorem rule_f610e5a9c0ba_44 (f : Key → Fact) :
    evaluate check_f610e5a9c0ba_44 f = .opposed ↔ Opposed check_f610e5a9c0ba_44 f :=
  opposed_iff _ _
example : probes check_f610e5a9c0ba_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文节选
第六条（节选）　接到举报和投诉的部门和单位应当及时处理，并对举报、投诉人的相关信息予以保密。
并列义务
-/
def check_c36c09a03563_6 : Clause := .both "接到举报和投诉的部门和单位" "及时处理" "对举报、投诉人的相关信息予以保密"
theorem rule_c36c09a03563_6 (f : Key → Fact) :
    evaluate check_c36c09a03563_6 f = .opposed ↔ Opposed check_c36c09a03563_6 f :=
  opposed_iff _ _
example : probes check_c36c09a03563_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文节选
第二十条（节选）　对携犬进入作出限制的，应当在出入口显著位置设置明显标识或者说明。
条件义务
-/
def check_c36c09a03563_20 : Clause := .duty "对携犬进入作出限制的" "" "在出入口显著位置设置明显标识或者说明"
theorem rule_c36c09a03563_20 (f : Key → Fact) :
    evaluate check_c36c09a03563_20 f = .opposed ↔ Opposed check_c36c09a03563_20 f :=
  opposed_iff _ _
example : probes check_c36c09a03563_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第三十八条（节选）　不列入常务委员会会议议程的，应当在两个月内向常务委员会会议报告并向提案人说明。
条件义务
-/
def check_35f278c2ae71_38 : Clause := .duty "不列入常务委员会会议议程的" "" "在两个月内向常务委员会会议报告并向提案人说明"
theorem rule_35f278c2ae71_38 (f : Key → Fact) :
    evaluate check_35f278c2ae71_38 f = .opposed ↔ Opposed check_35f278c2ae71_38 f :=
  opposed_iff _ _
example : probes check_35f278c2ae71_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第五十二条（节选）　对有关专门委员会或者常务委员会工作机构重要的审议、审查意见没有采纳的，应当向专门委员会或者常务委员会工作机构反馈。
条件义务
-/
def check_35f278c2ae71_52 : Clause := .duty "对有关专门委员会或者常务委员会工作机构重要的审议、审查意见没有采纳的" "" "向专门委员会或者常务委员会工作机构反馈"
theorem rule_35f278c2ae71_52 (f : Key → Fact) :
    evaluate check_35f278c2ae71_52 f = .opposed ↔ Opposed check_35f278c2ae71_52 f :=
  opposed_iff _ _
example : probes check_35f278c2ae71_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第七十条（节选）　有关国家机关未能在规定的期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_35f278c2ae71_70 : Clause := .duty "有关国家机关未能在规定的期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_35f278c2ae71_70 (f : Key → Fact) :
    evaluate check_35f278c2ae71_70 f = .opposed ↔ Opposed check_35f278c2ae71_70 f :=
  opposed_iff _ _
example : probes check_35f278c2ae71_70 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第七十二条（节选）　地方性法规实施满二年的，有关国家机关、组织应当按照规定向常务委员会报告地方性法规的实施情况。
条件义务
-/
def check_35f278c2ae71_72 : Clause := .duty "地方性法规实施满二年的" "有关国家机关、组织" "按照规定向常务委员会报告地方性法规的实施情况"
theorem rule_35f278c2ae71_72 (f : Key → Fact) :
    evaluate check_35f278c2ae71_72 f = .opposed ↔ Opposed check_35f278c2ae71_72 f :=
  opposed_iff _ _
example : probes check_35f278c2ae71_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第三十二条（节选）　教育行政部门应当推动建立劳动教育指导服务站点，并给予指导。
并列义务
-/
def check_7164a3c0e01f_32 : Clause := .both "教育行政部门" "推动建立劳动教育指导服务站点" "给予指导"
theorem rule_7164a3c0e01f_32 (f : Key → Fact) :
    evaluate check_7164a3c0e01f_32 f = .opposed ↔ Opposed check_7164a3c0e01f_32 f :=
  opposed_iff _ _
example : probes check_7164a3c0e01f_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第三十四条（节选）　劳动教育实践基地有调整的，应当及时更新和公布。
条件义务
-/
def check_7164a3c0e01f_34 : Clause := .duty "劳动教育实践基地有调整的" "" "及时更新和公布"
theorem rule_7164a3c0e01f_34 (f : Key → Fact) :
    evaluate check_7164a3c0e01f_34 f = .opposed ↔ Opposed check_7164a3c0e01f_34 f :=
  opposed_iff _ _
example : probes check_7164a3c0e01f_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第三十条（节选）　单位或者个人对保护责任人的确定提出异议的，辖市（区）人民政府应当根据调查情况决定是否予以调整。
条件义务
-/
def check_b939f66f4944_30 : Clause := .duty "单位或者个人对保护责任人的确定提出异议的" "辖市（区）人民政府" "根据调查情况决定是否予以调整"
theorem rule_b939f66f4944_30 (f : Key → Fact) :
    evaluate check_b939f66f4944_30 f = .opposed ↔ Opposed check_b939f66f4944_30 f :=
  opposed_iff _ _
example : probes check_b939f66f4944_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第三十八条（节选）　在地下文物埋藏区进行工程建设的，应当依照相关法律、法规规定组织考古调查、勘探或者发掘。
条件义务
-/
def check_b939f66f4944_38 : Clause := .duty "在地下文物埋藏区进行工程建设的" "" "依照相关法律、法规规定组织考古调查、勘探或者发掘"
theorem rule_b939f66f4944_38 (f : Key → Fact) :
    evaluate check_b939f66f4944_38 f = .opposed ↔ Opposed check_b939f66f4944_38 f :=
  opposed_iff _ _
example : probes check_b939f66f4944_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第四十一条（节选）　历史文化街区、历史文化名镇、历史文化名村、中国传统村落和历史地段需要根据保护规划的要求进行环境风貌整治的，所在地的辖市（区）人民政府应当制定整治方案。
条件义务
-/
def check_b939f66f4944_41 : Clause := .duty "历史文化街区、历史文化名镇、历史文化名村、中国传统村落和历史地段需要根据保护规划的要求进行环境风貌整治的" "所在地的辖市（区）人民政府" "制定整治方案"
theorem rule_b939f66f4944_41 (f : Key → Fact) :
    evaluate check_b939f66f4944_41 f = .opposed ↔ Opposed check_b939f66f4944_41 f :=
  opposed_iff _ _
example : probes check_b939f66f4944_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第八条（节选）　接到投诉举报的部门应当依法及时处理，并保护投诉举报人的合法权益。
并列义务
-/
def check_365cc74902ec_8 : Clause := .both "接到投诉举报的部门" "依法及时处理" "保护投诉举报人的合法权益"
theorem rule_365cc74902ec_8 (f : Key → Fact) :
    evaluate check_365cc74902ec_8 f = .opposed ↔ Opposed check_365cc74902ec_8 f :=
  opposed_iff _ _
example : probes check_365cc74902ec_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第十三条（节选）　进行地下管线工程建设的，建设单位应当依法办理建设工程规划许可手续。
条件义务
-/
def check_365cc74902ec_13 : Clause := .duty "进行地下管线工程建设的" "建设单位" "依法办理建设工程规划许可手续"
theorem rule_365cc74902ec_13 (f : Key → Fact) :
    evaluate check_365cc74902ec_13 f = .opposed ↔ Opposed check_365cc74902ec_13 f :=
  opposed_iff _ _
example : probes check_365cc74902ec_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第十六条（节选）　与建（构）筑物、道路等主体工程同步建设的，应当与主体工程一并申请规划核实。
条件义务
-/
def check_365cc74902ec_16 : Clause := .duty "与建（构）筑物、道路等主体工程同步建设的" "" "与主体工程一并申请规划核实"
theorem rule_365cc74902ec_16 (f : Key → Fact) :
    evaluate check_365cc74902ec_16 f = .opposed ↔ Opposed check_365cc74902ec_16 f :=
  opposed_iff _ _
example : probes check_365cc74902ec_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第十九条（节选）　地下管线工程需要挖掘道路的，建设单位应当依法办理道路挖掘许可手续。
条件义务
-/
def check_365cc74902ec_19 : Clause := .duty "地下管线工程需要挖掘道路的" "建设单位" "依法办理道路挖掘许可手续"
theorem rule_365cc74902ec_19 (f : Key → Fact) :
    evaluate check_365cc74902ec_19 f = .opposed ↔ Opposed check_365cc74902ec_19 f :=
  opposed_iff _ _
example : probes check_365cc74902ec_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第二十一条（节选）　地下管线工程确因特殊情况不能与道路、轨道交通工程同步建设的，应当为地下管线预建沟槽、预埋管道或者预留通道。
条件义务
-/
def check_365cc74902ec_21 : Clause := .duty "地下管线工程确因特殊情况不能与道路、轨道交通工程同步建设的" "" "为地下管线预建沟槽、预埋管道或者预留通道"
theorem rule_365cc74902ec_21 (f : Key → Fact) :
    evaluate check_365cc74902ec_21 f = .opposed ↔ Opposed check_365cc74902ec_21 f :=
  opposed_iff _ _
example : probes check_365cc74902ec_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第二十六条（节选）　地下管线建设单位应当按照规定向城建档案机构报送工程档案，并接受城建档案机构的检查和验收。
并列义务
-/
def check_365cc74902ec_26 : Clause := .both "地下管线建设单位" "按照规定向城建档案机构报送工程档案" "接受城建档案机构的检查和验收"
theorem rule_365cc74902ec_26 (f : Key → Fact) :
    evaluate check_365cc74902ec_26 f = .opposed ↔ Opposed check_365cc74902ec_26 f :=
  opposed_iff _ _
example : probes check_365cc74902ec_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第二十七条（节选）　竣工验收合格且资料齐全的，管线权属单位不得拒绝接收。
条件禁止
-/
def check_365cc74902ec_27 : Clause := .ban "竣工验收合格且资料齐全的" "管线权属单位" "拒绝接收"
theorem rule_365cc74902ec_27 (f : Key → Fact) :
    evaluate check_365cc74902ec_27 f = .opposed ↔ Opposed check_365cc74902ec_27 f :=
  opposed_iff _ _
example : probes check_365cc74902ec_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第四十三条（节选）　自然资源和规划主管部门应当对汇交的管线数据进行质量检查和入库检查，并及时录入地下管线综合管理信息系统。
并列义务
-/
def check_365cc74902ec_43 : Clause := .both "自然资源和规划主管部门" "对汇交的管线数据进行质量检查和入库检查" "及时录入地下管线综合管理信息系统"
theorem rule_365cc74902ec_43 (f : Key → Fact) :
    evaluate check_365cc74902ec_43 f = .opposed ↔ Opposed check_365cc74902ec_43 f :=
  opposed_iff _ _
example : probes check_365cc74902ec_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第二十二条（节选）　开发利用城市绿地地下空间的，应当保证树木正常生长和绿地正常使用。
条件义务
-/
def check_262b98132db9_22 : Clause := .duty "开发利用城市绿地地下空间的" "" "保证树木正常生长和绿地正常使用"
theorem rule_262b98132db9_22 (f : Key → Fact) :
    evaluate check_262b98132db9_22 f = .opposed ↔ Opposed check_262b98132db9_22 f :=
  opposed_iff _ _
example : probes check_262b98132db9_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文节选
第二十八条（节选）　在保护区从事旅游等经营活动的，应当采取措施防止污染。
条件义务
-/
def check_766cd8f4d8c7_28 : Clause := .duty "在保护区从事旅游等经营活动的" "" "采取措施防止污染"
theorem rule_766cd8f4d8c7_28 (f : Key → Fact) :
    evaluate check_766cd8f4d8c7_28 f = .opposed ↔ Opposed check_766cd8f4d8c7_28 f :=
  opposed_iff _ _
example : probes check_766cd8f4d8c7_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第十三条（节选）　未配置或者未按照标准配置的，所在地县级市（区）人民政府应当通过购置、置换、租赁或者新（改、扩）建等方式解决。
条件义务
-/
def check_6849e1409f67_13 : Clause := .duty "未配置或者未按照标准配置的" "所在地县级市（区）人民政府" "通过购置、置换、租赁或者新（改、扩）建等方式解决"
theorem rule_6849e1409f67_13 (f : Key → Fact) :
    evaluate check_6849e1409f67_13 f = .opposed ↔ Opposed check_6849e1409f67_13 f :=
  opposed_iff _ _
example : probes check_6849e1409f67_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第十五条（节选）　未通过规划核实的，住房城乡建设主管部门不得办理竣工验收备案。
条件禁止
-/
def check_6849e1409f67_15 : Clause := .ban "未通过规划核实的" "住房城乡建设主管部门" "办理竣工验收备案"
theorem rule_6849e1409f67_15 (f : Key → Fact) :
    evaluate check_6849e1409f67_15 f = .opposed ↔ Opposed check_6849e1409f67_15 f :=
  opposed_iff _ _
example : probes check_6849e1409f67_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第十三条（节选）　确有必要临时占用或者挖掘消防车通道、消防车登高操作场地和消防设施的，应当及时恢复原状。
条件义务
-/
def check_245a87d91a38_13 : Clause := .duty "确有必要临时占用或者挖掘消防车通道、消防车登高操作场地和消防设施的" "" "及时恢复原状"
theorem rule_245a87d91a38_13 (f : Key → Fact) :
    evaluate check_245a87d91a38_13 f = .opposed ↔ Opposed check_245a87d91a38_13 f :=
  opposed_iff _ _
example : probes check_245a87d91a38_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第四十二条（节选）　短期内难以整改的，应当采取增设临时消防水源、配备消防器材、开辟消防疏散通道、改造老旧电气线路、规范管线敷设等消防安全措施。
条件义务
-/
def check_245a87d91a38_42 : Clause := .duty "短期内难以整改的" "" "采取增设临时消防水源、配备消防器材、开辟消防疏散通道、改造老旧电气线路、规范管线敷设等消防安全措施"
theorem rule_245a87d91a38_42 (f : Key → Fact) :
    evaluate check_245a87d91a38_42 f = .opposed ↔ Opposed check_245a87d91a38_42 f :=
  opposed_iff _ _
example : probes check_245a87d91a38_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第八条（节选）　市精神文明建设指导机构应当组织有关部门、单位和社会公众制定市民文明公约，并向社会公布。
并列义务
-/
def check_7972025b1b45_8 : Clause := .both "市精神文明建设指导机构" "组织有关部门、单位和社会公众制定市民文明公约" "向社会公布"
theorem rule_7972025b1b45_8 (f : Key → Fact) :
    evaluate check_7972025b1b45_8 f = .opposed ↔ Opposed check_7972025b1b45_8 f :=
  opposed_iff _ _
example : probes check_7972025b1b45_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第三十一条（节选）　有关部门和单位应当及时处理，并将处理结果予以反馈。
并列义务
-/
def check_7972025b1b45_31 : Clause := .both "有关部门和单位" "及时处理" "将处理结果予以反馈"
theorem rule_7972025b1b45_31 (f : Key → Fact) :
    evaluate check_7972025b1b45_31 f = .opposed ↔ Opposed check_7972025b1b45_31 f :=
  opposed_iff _ _
example : probes check_7972025b1b45_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第四十条（节选）　在城市道路红线与临街建筑边界之间的公共区域依法设置机动车停车位的，应当明确新能源汽车充电设施的设置比例和管理要求。
条件义务
-/
def check_5e1a84009411_40 : Clause := .duty "在城市道路红线与临街建筑边界之间的公共区域依法设置机动车停车位的" "" "明确新能源汽车充电设施的设置比例和管理要求"
theorem rule_5e1a84009411_40 (f : Key → Fact) :
    evaluate check_5e1a84009411_40 f = .opposed ↔ Opposed check_5e1a84009411_40 f :=
  opposed_iff _ _
example : probes check_5e1a84009411_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第三十八条（节选）　市、辖市（区）人民政府应当将符合规划要求的重点旅游项目、重要旅游基础设施和旅游公共服务项目优先列为年度重点项目，并给予相关政策支持。
并列义务
-/
def check_e3a47bcb1548_38 : Clause := .both "市、辖市（区）人民政府" "将符合规划要求的重点旅游项目、重要旅游基础设施和旅游公共服务项目优先列为年度重点项目" "给予相关政策支持"
theorem rule_e3a47bcb1548_38 (f : Key → Fact) :
    evaluate check_e3a47bcb1548_38 f = .opposed ↔ Opposed check_e3a47bcb1548_38 f :=
  opposed_iff _ _
example : probes check_e3a47bcb1548_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第四十一条（节选）　市、辖市（区）人民政府应当制定旅游人才中长期发展规划和旅游专业人才引进、培养政策措施，并将旅游高层次经营管理人员、专业技术人员和技能人员的引进和培养纳入市级人才计划。
并列义务
-/
def check_e3a47bcb1548_41 : Clause := .both "市、辖市（区）人民政府" "制定旅游人才中长期发展规划和旅游专业人才引进、培养政策措施" "将旅游高层次经营管理人员、专业技术人员和技能人员的引进和培养纳入市级人才计划"
theorem rule_e3a47bcb1548_41 (f : Key → Fact) :
    evaluate check_e3a47bcb1548_41 f = .opposed ↔ Opposed check_e3a47bcb1548_41 f :=
  opposed_iff _ _
example : probes check_e3a47bcb1548_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第四十三条（节选）　以赠送形式向消费者提供包价旅游服务的，应当向依法设立的旅行社采购。
条件义务
-/
def check_e3a47bcb1548_43 : Clause := .duty "以赠送形式向消费者提供包价旅游服务的" "" "向依法设立的旅行社采购"
theorem rule_e3a47bcb1548_43 (f : Key → Fact) :
    evaluate check_e3a47bcb1548_43 f = .opposed ↔ Opposed check_e3a47bcb1548_43 f :=
  opposed_iff _ _
example : probes check_e3a47bcb1548_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第三十三条（节选）　县级市（区）人民政府未提出或者未落实区域削减方案的，市生态环境主管部门应当视情采取通报、约谈等措施。
条件义务
-/
def check_16696d088346_33 : Clause := .duty "县级市（区）人民政府未提出或者未落实区域削减方案的" "市生态环境主管部门" "视情采取通报、约谈等措施"
theorem rule_16696d088346_33 (f : Key → Fact) :
    evaluate check_16696d088346_33 f = .opposed ↔ Opposed check_16696d088346_33 f :=
  opposed_iff _ _
example : probes check_16696d088346_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第四十条（节选）　商业综合体、综合市场、农贸市场等集中管理的建筑或者单位内有多个排水户的，应当依法向城镇排水主管部门申请领取污水排入排水管网许可证。
条件义务
-/
def check_16696d088346_40 : Clause := .duty "商业综合体、综合市场、农贸市场等集中管理的建筑或者单位内有多个排水户的" "" "依法向城镇排水主管部门申请领取污水排入排水管网许可证"
theorem rule_16696d088346_40 (f : Key → Fact) :
    evaluate check_16696d088346_40 f = .opposed ↔ Opposed check_16696d088346_40 f :=
  opposed_iff _ _
example : probes check_16696d088346_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第四十二条（节选）　自行建设污水处理设施的，应当确保设施正常运行并达标排放。
条件义务
-/
def check_16696d088346_42 : Clause := .duty "自行建设污水处理设施的" "" "确保设施正常运行并达标排放"
theorem rule_16696d088346_42 (f : Key → Fact) :
    evaluate check_16696d088346_42 f = .opposed ↔ Opposed check_16696d088346_42 f :=
  opposed_iff _ _
example : probes check_16696d088346_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第十二条（节选）　经批准的河道专业规划确需修改的，应当按照编制程序报经原批准机关批准。
条件义务
-/
def check_9009cfd5370c_12 : Clause := .duty "经批准的河道专业规划确需修改的" "" "按照编制程序报经原批准机关批准"
theorem rule_9009cfd5370c_12 (f : Key → Fact) :
    evaluate check_9009cfd5370c_12 f = .opposed ↔ Opposed check_9009cfd5370c_12 f :=
  opposed_iff _ _
example : probes check_9009cfd5370c_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第三十五条（节选）　依法批准的涉河建设与活动占用河道管理范围的，应当依法有偿使用。
条件义务
-/
def check_9009cfd5370c_35 : Clause := .duty "依法批准的涉河建设与活动占用河道管理范围的" "" "依法有偿使用"
theorem rule_9009cfd5370c_35 (f : Key → Fact) :
    evaluate check_9009cfd5370c_35 f = .opposed ↔ Opposed check_9009cfd5370c_35 f :=
  opposed_iff _ _
example : probes check_9009cfd5370c_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第三十七条（节选）　公示的信息发生变化的，应当及时予以更新。
条件义务
-/
def check_9009cfd5370c_37 : Clause := .duty "公示的信息发生变化的" "" "及时予以更新"
theorem rule_9009cfd5370c_37 (f : Key → Fact) :
    evaluate check_9009cfd5370c_37 f = .opposed ↔ Opposed check_9009cfd5370c_37 f :=
  opposed_iff _ _
example : probes check_9009cfd5370c_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第四十四条（节选）　有关部门在涉河行政执法中发现违法行为不属于本部门查处职责的，应当及时移交有查处职责的部门处理。
条件义务
-/
def check_9009cfd5370c_44 : Clause := .duty "有关部门在涉河行政执法中发现违法行为不属于本部门查处职责的" "" "及时移交有查处职责的部门处理"
theorem rule_9009cfd5370c_44 (f : Key → Fact) :
    evaluate check_9009cfd5370c_44 f = .opposed ↔ Opposed check_9009cfd5370c_44 f :=
  opposed_iff _ _
example : probes check_9009cfd5370c_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市焦溪古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
原文节选
第十九条（节选）　无法使用原工艺、原材料修缮的，应当标注或者记录修缮信息。
条件义务
-/
def check_26eddc1a7457_19 : Clause := .duty "无法使用原工艺、原材料修缮的" "" "标注或者记录修缮信息"
theorem rule_26eddc1a7457_19 (f : Key → Fact) :
    evaluate check_26eddc1a7457_19 f = .opposed ↔ Opposed check_26eddc1a7457_19 f :=
  opposed_iff _ _
example : probes check_26eddc1a7457_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第三十条（节选）　管理责任人发现生活垃圾收集、运输单位作业时不符合分类收集、运输要求的，应当及时报告城市管理主管部门或者所在地镇人民政府、街道办事处。
条件义务
-/
def check_677d81819e91_30 : Clause := .duty "管理责任人发现生活垃圾收集、运输单位作业时不符合分类收集、运输要求的" "" "及时报告城市管理主管部门或者所在地镇人民政府、街道办事处"
theorem rule_677d81819e91_30 (f : Key → Fact) :
    evaluate check_677d81819e91_30 f = .opposed ↔ Opposed check_677d81819e91_30 f :=
  opposed_iff _ _
example : probes check_677d81819e91_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第五十条（节选）　城市管理主管部门应当向社会公布投诉、举报电话，并提供网络投诉、举报途径。
并列义务
-/
def check_677d81819e91_50 : Clause := .both "城市管理主管部门" "向社会公布投诉、举报电话" "提供网络投诉、举报途径"
theorem rule_677d81819e91_50 (f : Key → Fact) :
    evaluate check_677d81819e91_50 f = .opposed ↔ Opposed check_677d81819e91_50 f :=
  opposed_iff _ _
example : probes check_677d81819e91_50 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第二十一条（节选）　电梯使用单位应当配合开展电梯检验、检测工作，并及时对电梯检验、检测中发现的不合格项目进行整改。
并列义务
-/
def check_31a59af7b458_21 : Clause := .both "电梯使用单位" "配合开展电梯检验、检测工作" "及时对电梯检验、检测中发现的不合格项目进行整改"
theorem rule_31a59af7b458_21 (f : Key → Fact) :
    evaluate check_31a59af7b458_21 f = .opposed ↔ Opposed check_31a59af7b458_21 f :=
  opposed_iff _ _
example : probes check_31a59af7b458_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第二十三条（节选）　可能影响电梯使用安全的，应当在电梯制造单位的指导下进行。
条件义务
-/
def check_31a59af7b458_23 : Clause := .duty "可能影响电梯使用安全的" "" "在电梯制造单位的指导下进行"
theorem rule_31a59af7b458_23 (f : Key → Fact) :
    evaluate check_31a59af7b458_23 f = .opposed ↔ Opposed check_31a59af7b458_23 f :=
  opposed_iff _ _
example : probes check_31a59af7b458_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市网络餐饮服务食品安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca41b98003b7a
原文节选
第四条（节选）　相关信息发生变更的，应当及时更新。
条件义务
-/
def check_83b57a8ffa29_4 : Clause := .duty "相关信息发生变更的" "" "及时更新"
theorem rule_83b57a8ffa29_4 (f : Key → Fact) :
    evaluate check_83b57a8ffa29_4 f = .opposed ↔ Opposed check_83b57a8ffa29_4 f :=
  opposed_iff _ _
example : probes check_83b57a8ffa29_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第十四条（节选）　轨道交通建设使用地下空间的，不得损害上方土地使用功能。
条件禁止
-/
def check_29712bb6cde3_14 : Clause := .ban "轨道交通建设使用地下空间的" "" "损害上方土地使用功能"
theorem rule_29712bb6cde3_14 (f : Key → Fact) :
    evaluate check_29712bb6cde3_14 f = .opposed ↔ Opposed check_29712bb6cde3_14 f :=
  opposed_iff _ _
example : probes check_29712bb6cde3_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第二十四条（节选）　施工活动或者相关作业可能危害轨道交通高压电缆管沟安全的，应当征求轨道交通经营单位的意见。
条件义务
-/
def check_29712bb6cde3_24 : Clause := .duty "施工活动或者相关作业可能危害轨道交通高压电缆管沟安全的" "" "征求轨道交通经营单位的意见"
theorem rule_29712bb6cde3_24 (f : Key → Fact) :
    evaluate check_29712bb6cde3_24 f = .opposed ↔ Opposed check_29712bb6cde3_24 f :=
  opposed_iff _ _
example : probes check_29712bb6cde3_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第三十三条（节选）　乘客越站乘车的，应当补交超过部分的票款。
条件义务
-/
def check_29712bb6cde3_33 : Clause := .duty "乘客越站乘车的" "" "补交超过部分的票款"
theorem rule_29712bb6cde3_33 (f : Key → Fact) :
    evaluate check_29712bb6cde3_33 f = .opposed ↔ Opposed check_29712bb6cde3_33 f :=
  opposed_iff _ _
example : probes check_29712bb6cde3_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第四十四条（节选）　公安机关应当对轨道交通安全检查工作进行指导、检查和监督，并依法处理安全检查中发现的违法行为。
并列义务
-/
def check_29712bb6cde3_44 : Clause := .both "公安机关" "对轨道交通安全检查工作进行指导、检查和监督" "依法处理安全检查中发现的违法行为"
theorem rule_29712bb6cde3_44 (f : Key → Fact) :
    evaluate check_29712bb6cde3_44 f = .opposed ↔ Opposed check_29712bb6cde3_44 f :=
  opposed_iff _ _
example : probes check_29712bb6cde3_44 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第十二条（节选）　具备条件的，应当将交通技术监控设备、交通流量采集系统、交通信息发布系统等智能交通设备纳入主体工程同步实施。
条件义务
-/
def check_924585373bff_12 : Clause := .duty "具备条件的" "" "将交通技术监控设备、交通流量采集系统、交通信息发布系统等智能交通设备纳入主体工程同步实施"
theorem rule_924585373bff_12 (f : Key → Fact) :
    evaluate check_924585373bff_12 f = .opposed ↔ Opposed check_924585373bff_12 f :=
  opposed_iff _ _
example : probes check_924585373bff_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第二十九条（节选）　需要上道路行驶的，应当申领机动车号牌。
条件义务
-/
def check_924585373bff_29 : Clause := .duty "需要上道路行驶的" "" "申领机动车号牌"
theorem rule_924585373bff_29 (f : Key → Fact) :
    evaluate check_924585373bff_29 f = .opposed ↔ Opposed check_924585373bff_29 f :=
  opposed_iff _ _
example : probes check_924585373bff_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第四十二条（节选）　当事人一致申请行政调解的，公安机关交通管理部门应当按照规定进行调解。
条件义务
-/
def check_924585373bff_42 : Clause := .duty "当事人一致申请行政调解的" "公安机关交通管理部门" "按照规定进行调解"
theorem rule_924585373bff_42 (f : Key → Fact) :
    evaluate check_924585373bff_42 f = .opposed ↔ Opposed check_924585373bff_42 f :=
  opposed_iff _ _
example : probes check_924585373bff_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb
原文节选
第二十一条（节选）　历史文化名镇名村、历史文化街区和历史地段的管理机构应当支持锡剧的传播和展示，并设置相关场所。
并列义务
-/
def check_ed37d0668b9d_21 : Clause := .both "历史文化名镇名村、历史文化街区和历史地段的管理机构" "支持锡剧的传播和展示" "设置相关场所"
theorem rule_ed37d0668b9d_21 (f : Key → Fact) :
    evaluate check_ed37d0668b9d_21 f = .opposed ↔ Opposed check_ed37d0668b9d_21 f :=
  opposed_iff _ _
example : probes check_ed37d0668b9d_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
