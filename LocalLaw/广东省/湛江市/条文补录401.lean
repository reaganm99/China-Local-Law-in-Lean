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

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第十三条（节选）　市、县（市、区）人民政府应当组织相关部门开展关联许可事项集中办理，并主动公开关联事项及其材料清单。
并列义务
-/
def check_5f37970b3d5d_13 : Clause := .both "市、县（市、区）人民政府" "组织相关部门开展关联许可事项集中办理" "主动公开关联事项及其材料清单"
theorem rule_5f37970b3d5d_13 (f : Key → Fact) :
    evaluate check_5f37970b3d5d_13 f = .opposed ↔ Opposed check_5f37970b3d5d_13 f :=
  opposed_iff _ _
example : probes check_5f37970b3d5d_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第三十三条（节选）　园区管理运营单位通过函件等方式为园区企业办事提供证明、保证等服务的，相关部门应当予以支持。
条件义务
-/
def check_5f37970b3d5d_33 : Clause := .duty "园区管理运营单位通过函件等方式为园区企业办事提供证明、保证等服务的" "相关部门" "予以支持"
theorem rule_5f37970b3d5d_33 (f : Key → Fact) :
    evaluate check_5f37970b3d5d_33 f = .opposed ↔ Opposed check_5f37970b3d5d_33 f :=
  opposed_iff _ _
example : probes check_5f37970b3d5d_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文节选
第四条（节选）　市、县（市、区）人民政府应当将公园事业纳入国民经济和社会发展规划，并将所需经费列入本级财政预算。
并列义务
-/
def check_ef5102b19337_4 : Clause := .both "市、县（市、区）人民政府" "将公园事业纳入国民经济和社会发展规划" "将所需经费列入本级财政预算"
theorem rule_ef5102b19337_4 (f : Key → Fact) :
    evaluate check_ef5102b19337_4 f = .opposed ↔ Opposed check_ef5102b19337_4 f :=
  opposed_iff _ _
example : probes check_ef5102b19337_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第四十五条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_8f14e4ea4198_45 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_8f14e4ea4198_45 (f : Key → Fact) :
    evaluate check_8f14e4ea4198_45 f = .opposed ↔ Opposed check_8f14e4ea4198_45 f :=
  opposed_iff _ _
example : probes check_8f14e4ea4198_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第五十三条（节选）　对有关专门委员会或者常务委员会有关工作机构的重要意见没有采纳的，应当向有关专门委员会或者常务委员会有关工作机构反馈。
条件义务
-/
def check_8f14e4ea4198_53 : Clause := .duty "对有关专门委员会或者常务委员会有关工作机构的重要意见没有采纳的" "" "向有关专门委员会或者常务委员会有关工作机构反馈"
theorem rule_8f14e4ea4198_53 (f : Key → Fact) :
    evaluate check_8f14e4ea4198_53 f = .opposed ↔ Opposed check_8f14e4ea4198_53 f :=
  opposed_iff _ _
example : probes check_8f14e4ea4198_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第八十四条（节选）　有关单位未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_8f14e4ea4198_84 : Clause := .duty "有关单位未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_8f14e4ea4198_84 (f : Key → Fact) :
    evaluate check_8f14e4ea4198_84 f = .opposed ↔ Opposed check_8f14e4ea4198_84 f :=
  opposed_iff _ _
example : probes check_8f14e4ea4198_84 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文节选
第二十六条（节选）　保护责任人不具备修缮能力的，市、县（市、区）人民政府应当采取措施进行保护。
条件义务
-/
def check_80df0ed8ef3c_26 : Clause := .duty "保护责任人不具备修缮能力的" "市、县（市、区）人民政府" "采取措施进行保护"
theorem rule_80df0ed8ef3c_26 (f : Key → Fact) :
    evaluate check_80df0ed8ef3c_26 f = .opposed ↔ Opposed check_80df0ed8ef3c_26 f :=
  opposed_iff _ _
example : probes check_80df0ed8ef3c_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当鼓励、支持企业事业单位、社会组织和个人依法参与历史建筑的保护和活化利用工作，并加强对合理利用情况的监督检查。
并列义务
-/
def check_80df0ed8ef3c_27 : Clause := .both "市、县（市、区）人民政府" "鼓励、支持企业事业单位、社会组织和个人依法参与历史建筑的保护和活化利用工作" "加强对合理利用情况的监督检查"
theorem rule_80df0ed8ef3c_27 (f : Key → Fact) :
    evaluate check_80df0ed8ef3c_27 f = .opposed ↔ Opposed check_80df0ed8ef3c_27 f :=
  opposed_iff _ _
example : probes check_80df0ed8ef3c_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第十条（节选）　市容环境卫生主管部门应当设立举报电话、举报网络平台，并向社会公布。
并列义务
-/
def check_da9342de2aa1_10 : Clause := .both "市容环境卫生主管部门" "设立举报电话、举报网络平台" "向社会公布"
theorem rule_da9342de2aa1_10 (f : Key → Fact) :
    evaluate check_da9342de2aa1_10 f = .opposed ↔ Opposed check_da9342de2aa1_10 f :=
  opposed_iff _ _
example : probes check_da9342de2aa1_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文节选
第八条（节选）　确需修改的，应当按照法定程序办理。
条件义务
-/
def check_d16a7ba4c34c_8 : Clause := .duty "确需修改的" "" "按照法定程序办理"
theorem rule_d16a7ba4c34c_8 (f : Key → Fact) :
    evaluate check_d16a7ba4c34c_8 f = .opposed ↔ Opposed check_d16a7ba4c34c_8 f :=
  opposed_iff _ _
example : probes check_d16a7ba4c34c_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文节选
第十九条（节选）　在湖光岩景区进行建设活动的，建设单位、施工单位应当制定污染防治和水土保持方案。
条件义务
-/
def check_d16a7ba4c34c_19 : Clause := .duty "在湖光岩景区进行建设活动的" "建设单位、施工单位" "制定污染防治和水土保持方案"
theorem rule_d16a7ba4c34c_19 (f : Key → Fact) :
    evaluate check_d16a7ba4c34c_19 f = .opposed ↔ Opposed check_d16a7ba4c34c_19 f :=
  opposed_iff _ _
example : probes check_d16a7ba4c34c_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文节选
第十二条（节选）　申请电动自行车登记的，应当提交电动自行车所有人身份证明、车辆来历证明、合格证明或者进口凭证。
条件义务
-/
def check_78d00f07eaef_12 : Clause := .duty "申请电动自行车登记的" "" "提交电动自行车所有人身份证明、车辆来历证明、合格证明或者进口凭证"
theorem rule_78d00f07eaef_12 (f : Key → Fact) :
    evaluate check_78d00f07eaef_12 f = .opposed ↔ Opposed check_78d00f07eaef_12 f :=
  opposed_iff _ _
example : probes check_78d00f07eaef_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文节选
第三十条（节选）　企业事业单位和其他经营者收集、贮存、利用和处置电动自行车废铅蓄电池等危险废物的，应当依法取得危险废物经营资质。
条件义务
-/
def check_78d00f07eaef_30 : Clause := .duty "企业事业单位和其他经营者收集、贮存、利用和处置电动自行车废铅蓄电池等危险废物的" "" "依法取得危险废物经营资质"
theorem rule_78d00f07eaef_30 (f : Key → Fact) :
    evaluate check_78d00f07eaef_30 f = .opposed ↔ Opposed check_78d00f07eaef_30 f :=
  opposed_iff _ _
example : probes check_78d00f07eaef_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
