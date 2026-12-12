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

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第十八条（节选）　诉求办理涉及其他单位的，承办单位应当牵头协调办理。
条件义务
-/
def check_40881c0ebe39_18 : Clause := .duty "诉求办理涉及其他单位的" "承办单位" "牵头协调办理"
theorem rule_40881c0ebe39_18 (f : Key → Fact) :
    evaluate check_40881c0ebe39_18 f = .opposed ↔ Opposed check_40881c0ebe39_18 f :=
  opposed_iff _ _
example : probes check_40881c0ebe39_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第二十条（节选）　经回访发现承办单位应办未办或者诉求人对诉求办理结果不满意且诉求合理的，应当将诉求交承办单位再次办理。
条件义务
-/
def check_40881c0ebe39_20 : Clause := .duty "经回访发现承办单位应办未办或者诉求人对诉求办理结果不满意且诉求合理的" "" "将诉求交承办单位再次办理"
theorem rule_40881c0ebe39_20 (f : Key → Fact) :
    evaluate check_40881c0ebe39_20 f = .opposed ↔ Opposed check_40881c0ebe39_20 f :=
  opposed_iff _ _
example : probes check_40881c0ebe39_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第十三条（节选）　市、县（区）人民政府应当制定促进电子商务发展的具体措施，并向社会公布。
并列义务
-/
def check_4042fff46363_13 : Clause := .both "市、县（区）人民政府" "制定促进电子商务发展的具体措施" "向社会公布"
theorem rule_4042fff46363_13 (f : Key → Fact) :
    evaluate check_4042fff46363_13 f = .opposed ↔ Opposed check_4042fff46363_13 f :=
  opposed_iff _ _
example : probes check_4042fff46363_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第二十三条（节选）　市、县（区）人民政府应当组织编制城市更新指引和更新专项规划，并向社会公布。
并列义务
-/
def check_4042fff46363_23 : Clause := .both "市、县（区）人民政府" "组织编制城市更新指引和更新专项规划" "向社会公布"
theorem rule_4042fff46363_23 (f : Key → Fact) :
    evaluate check_4042fff46363_23 f = .opposed ↔ Opposed check_4042fff46363_23 f :=
  opposed_iff _ _
example : probes check_4042fff46363_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第四十八条（节选）　部门之间职责不清或者有争议的，机构编制部门应当按照有关规定予以协调。
条件义务
-/
def check_4042fff46363_48 : Clause := .duty "部门之间职责不清或者有争议的" "机构编制部门" "按照有关规定予以协调"
theorem rule_4042fff46363_48 (f : Key → Fact) :
    evaluate check_4042fff46363_48 f = .opposed ↔ Opposed check_4042fff46363_48 f :=
  opposed_iff _ _
example : probes check_4042fff46363_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第五十八条（节选）　市、县（区）人民政府及其有关部门应当按照普法责任制的要求开展优化营商环境法治宣传工作，并将其纳入普法责任制考核。
并列义务
-/
def check_4042fff46363_58 : Clause := .both "市、县（区）人民政府及其有关部门" "按照普法责任制的要求开展优化营商环境法治宣传工作" "将其纳入普法责任制考核"
theorem rule_4042fff46363_58 (f : Key → Fact) :
    evaluate check_4042fff46363_58 f = .opposed ↔ Opposed check_4042fff46363_58 f :=
  opposed_iff _ _
example : probes check_4042fff46363_58 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第二十条（节选）　用户具备分户用热计量条件的，供热企业应当按照用热量收费。
条件义务
-/
def check_48a761f06ac4_20 : Clause := .duty "用户具备分户用热计量条件的" "供热企业" "按照用热量收费"
theorem rule_48a761f06ac4_20 (f : Key → Fact) :
    evaluate check_48a761f06ac4_20 f = .opposed ↔ Opposed check_48a761f06ac4_20 f :=
  opposed_iff _ _
example : probes check_48a761f06ac4_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第二十七条（节选）　用户要求暂停或者恢复用热的，应当在每年供热期开始三十日前向供热企业提出并办理相关手续。
条件义务
-/
def check_48a761f06ac4_27 : Clause := .duty "用户要求暂停或者恢复用热的" "" "在每年供热期开始三十日前向供热企业提出并办理相关手续"
theorem rule_48a761f06ac4_27 (f : Key → Fact) :
    evaluate check_48a761f06ac4_27 f = .opposed ↔ Opposed check_48a761f06ac4_27 f :=
  opposed_iff _ _
example : probes check_48a761f06ac4_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第三十五条（节选）　首次供热的住宅小区延迟供热的，供热企业应当按照延迟的天数减收相应热费。
条件义务
-/
def check_48a761f06ac4_35 : Clause := .duty "首次供热的住宅小区延迟供热的" "供热企业" "按照延迟的天数减收相应热费"
theorem rule_48a761f06ac4_35 (f : Key → Fact) :
    evaluate check_48a761f06ac4_35 f = .opposed ↔ Opposed check_48a761f06ac4_35 f :=
  opposed_iff _ _
example : probes check_48a761f06ac4_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第四十四条（节选）　市、县（区）人民政府民政部门应当督促养老机构实施安置方案，并为其妥善安置老年人提供帮助。
并列义务
-/
def check_dfa819ccc36d_44 : Clause := .both "市、县（区）人民政府民政部门" "督促养老机构实施安置方案" "为其妥善安置老年人提供帮助"
theorem rule_dfa819ccc36d_44 (f : Key → Fact) :
    evaluate check_dfa819ccc36d_44 f = .opposed ↔ Opposed check_dfa819ccc36d_44 f :=
  opposed_iff _ _
example : probes check_dfa819ccc36d_44 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第五十一条（节选）　市、县（区）人民政府应当设立养老服务专项资金，并根据经济发展水平和老年人服务需求逐步加大对养老服务的投入。
并列义务
-/
def check_dfa819ccc36d_51 : Clause := .both "市、县（区）人民政府" "设立养老服务专项资金" "根据经济发展水平和老年人服务需求逐步加大对养老服务的投入"
theorem rule_dfa819ccc36d_51 (f : Key → Fact) :
    evaluate check_dfa819ccc36d_51 f = .opposed ↔ Opposed check_dfa819ccc36d_51 f :=
  opposed_iff _ _
example : probes check_dfa819ccc36d_51 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第二十一条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_a839ff582847_21 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_a839ff582847_21 (f : Key → Fact) :
    evaluate check_a839ff582847_21 f = .opposed ↔ Opposed check_a839ff582847_21 f :=
  opposed_iff _ _
example : probes check_a839ff582847_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第二十八条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_a839ff582847_28 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_a839ff582847_28 (f : Key → Fact) :
    evaluate check_a839ff582847_28 f = .opposed ↔ Opposed check_a839ff582847_28 f :=
  opposed_iff _ _
example : probes check_a839ff582847_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第五十八条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_a839ff582847_58 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_a839ff582847_58 (f : Key → Fact) :
    evaluate check_a839ff582847_58 f = .opposed ↔ Opposed check_a839ff582847_58 f :=
  opposed_iff _ _
example : probes check_a839ff582847_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第六十条（节选）　地方性法规施行满一年的，有关国家机关应当向常务委员会书面报告地方性法规的实施情况。
条件义务
-/
def check_a839ff582847_60 : Clause := .duty "地方性法规施行满一年的" "有关国家机关" "向常务委员会书面报告地方性法规的实施情况"
theorem rule_a839ff582847_60 (f : Key → Fact) :
    evaluate check_a839ff582847_60 f = .opposed ↔ Opposed check_a839ff582847_60 f :=
  opposed_iff _ _
example : probes check_a839ff582847_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第二十一条（节选）　修改控制性详细规划的，应当按照国家、省有关规定执行。
条件义务
-/
def check_d85671a16a8c_21 : Clause := .duty "修改控制性详细规划的" "" "按照国家、省有关规定执行"
theorem rule_d85671a16a8c_21 (f : Key → Fact) :
    evaluate check_d85671a16a8c_21 f = .opposed ↔ Opposed check_d85671a16a8c_21 f :=
  opposed_iff _ _
example : probes check_d85671a16a8c_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第二十二条（节选）　修改专项规划的，相关行业主管部门应当会同城乡规划主管部门对修改的必要性进行论证。
条件义务
-/
def check_d85671a16a8c_22 : Clause := .duty "修改专项规划的" "相关行业主管部门" "会同城乡规划主管部门对修改的必要性进行论证"
theorem rule_d85671a16a8c_22 (f : Key → Fact) :
    evaluate check_d85671a16a8c_22 f = .opposed ↔ Opposed check_d85671a16a8c_22 f :=
  opposed_iff _ _
example : probes check_d85671a16a8c_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第三十六条（节选）　确需变更的，建设单位或者个人应当向城乡规划主管部门提出申请。
条件义务
-/
def check_d85671a16a8c_36 : Clause := .duty "确需变更的" "建设单位或者个人" "向城乡规划主管部门提出申请"
theorem rule_d85671a16a8c_36 (f : Key → Fact) :
    evaluate check_d85671a16a8c_36 f = .opposed ↔ Opposed check_d85671a16a8c_36 f :=
  opposed_iff _ _
example : probes check_d85671a16a8c_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第三十八条（节选）　在国有土地上进行临时建设的，应当取得市、县城乡规划主管部门核发的临时建设工程规划许可证。
条件义务
-/
def check_d85671a16a8c_38 : Clause := .duty "在国有土地上进行临时建设的" "" "取得市、县城乡规划主管部门核发的临时建设工程规划许可证"
theorem rule_d85671a16a8c_38 (f : Key → Fact) :
    evaluate check_d85671a16a8c_38 f = .opposed ↔ Opposed check_d85671a16a8c_38 f :=
  opposed_iff _ _
example : probes check_d85671a16a8c_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第四十一条（节选）　确需变更的，应当向原核发机关提出申请。
条件义务
-/
def check_d85671a16a8c_41 : Clause := .duty "确需变更的" "" "向原核发机关提出申请"
theorem rule_d85671a16a8c_41 (f : Key → Fact) :
    evaluate check_d85671a16a8c_41 f = .opposed ↔ Opposed check_d85671a16a8c_41 f :=
  opposed_iff _ _
example : probes check_d85671a16a8c_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第四十六条（节选）　实行相对集中行政处罚权的，应当函告城市管理主管部门依法查处。
条件义务
-/
def check_d85671a16a8c_46 : Clause := .duty "实行相对集中行政处罚权的" "" "函告城市管理主管部门依法查处"
theorem rule_d85671a16a8c_46 (f : Key → Fact) :
    evaluate check_d85671a16a8c_46 f = .opposed ↔ Opposed check_d85671a16a8c_46 f :=
  opposed_iff _ _
example : probes check_d85671a16a8c_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第四十一条（节选）　从事城镇临街树木、花卉、草坪栽培或者修剪等施工作业的，施工或者养护单位应当及时清除施工作业产生的渣土、枝叶等废弃物。
条件义务
-/
def check_0321c164980a_41 : Clause := .duty "从事城镇临街树木、花卉、草坪栽培或者修剪等施工作业的" "施工或者养护单位" "及时清除施工作业产生的渣土、枝叶等废弃物"
theorem rule_0321c164980a_41 (f : Key → Fact) :
    evaluate check_0321c164980a_41 f = .opposed ↔ Opposed check_0321c164980a_41 f :=
  opposed_iff _ _
example : probes check_0321c164980a_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第六条（节选）　市、县（区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，并将文明行为促进工作经费纳入年度财政预算。
并列义务
-/
def check_73eaa93fea6d_6 : Clause := .both "市、县（区）人民政府" "将文明行为促进工作纳入国民经济和社会发展规划" "将文明行为促进工作经费纳入年度财政预算"
theorem rule_73eaa93fea6d_6 (f : Key → Fact) :
    evaluate check_73eaa93fea6d_6 f = .opposed ↔ Opposed check_73eaa93fea6d_6 f :=
  opposed_iff _ _
example : probes check_73eaa93fea6d_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第二十二条（节选）　市、县（区）人民政府应当落实一村一法律顾问制度，并将法律顾问信息向社会公示。
并列义务
-/
def check_a625f311ba97_22 : Clause := .both "市、县（区）人民政府" "落实一村一法律顾问制度" "将法律顾问信息向社会公示"
theorem rule_a625f311ba97_22 (f : Key → Fact) :
    evaluate check_a625f311ba97_22 f = .opposed ↔ Opposed check_a625f311ba97_22 f :=
  opposed_iff _ _
example : probes check_a625f311ba97_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第二十三条（节选）　合法权益受到侵害的农村未成年人、残疾人、老年人、妇女因经济困难依法申请法律援助或者具备其他法定情形的，法律援助机构应当提供便捷高效的法律援助服务。
条件义务
-/
def check_a625f311ba97_23 : Clause := .duty "合法权益受到侵害的农村未成年人、残疾人、老年人、妇女因经济困难依法申请法律援助或者具备其他法定情形的" "法律援助机构" "提供便捷高效的法律援助服务"
theorem rule_a625f311ba97_23 (f : Key → Fact) :
    evaluate check_a625f311ba97_23 f = .opposed ↔ Opposed check_a625f311ba97_23 f :=
  opposed_iff _ _
example : probes check_a625f311ba97_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文节选
第二十条（节选）　海绵城市设施未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_8e079a8d6a6a_20 : Clause := .ban "海绵城市设施未经验收或者验收不合格的" "" "交付使用"
theorem rule_8e079a8d6a6a_20 (f : Key → Fact) :
    evaluate check_8e079a8d6a6a_20 f = .opposed ↔ Opposed check_8e079a8d6a6a_20 f :=
  opposed_iff _ _
example : probes check_8e079a8d6a6a_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文节选
第二十三条（节选）　海绵城市设施竣工验收合格的，应当及时移交运行维护单位。
条件义务
-/
def check_8e079a8d6a6a_23 : Clause := .duty "海绵城市设施竣工验收合格的" "" "及时移交运行维护单位"
theorem rule_8e079a8d6a6a_23 (f : Key → Fact) :
    evaluate check_8e079a8d6a6a_23 f = .opposed ↔ Opposed check_8e079a8d6a6a_23 f :=
  opposed_iff _ _
example : probes check_8e079a8d6a6a_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075c612207c6d
原文节选
第十二条（节选）　各级人民政府及有关部门、单位应当组织开展依法燃放烟花爆竹的宣传教育，并在重大节日、重污染天气预警期间加大宣传力度。
并列义务
-/
def check_6699d9b01e21_12 : Clause := .both "各级人民政府及有关部门、单位" "组织开展依法燃放烟花爆竹的宣传教育" "在重大节日、重污染天气预警期间加大宣传力度"
theorem rule_6699d9b01e21_12 (f : Key → Fact) :
    evaluate check_6699d9b01e21_12 f = .opposed ↔ Opposed check_6699d9b01e21_12 f :=
  opposed_iff _ _
example : probes check_6699d9b01e21_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文节选
第十一条（节选）　居民委员会、村民委员会应当派员列席会议，并进行指导和协助。
并列义务
-/
def check_690be2bd64f6_11 : Clause := .both "居民委员会、村民委员会" "派员列席会议" "进行指导和协助"
theorem rule_690be2bd64f6_11 (f : Key → Fact) :
    evaluate check_690be2bd64f6_11 f = .opposed ↔ Opposed check_690be2bd64f6_11 f :=
  opposed_iff _ _
example : probes check_690be2bd64f6_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文节选
第二十二条（节选）　建设单位应当依照法律、法规规定的方式选聘前期物业服务人，并与其签订前期物业服务合同。
并列义务
-/
def check_690be2bd64f6_22 : Clause := .both "建设单位" "依照法律、法规规定的方式选聘前期物业服务人" "与其签订前期物业服务合同"
theorem rule_690be2bd64f6_22 (f : Key → Fact) :
    evaluate check_690be2bd64f6_22 f = .opposed ↔ Opposed check_690be2bd64f6_22 f :=
  opposed_iff _ _
example : probes check_690be2bd64f6_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文节选
第二十四条（节选）　经查验存在质量问题的，应当督促建设单位履行保修责任。
条件义务
-/
def check_690be2bd64f6_24 : Clause := .duty "经查验存在质量问题的" "" "督促建设单位履行保修责任"
theorem rule_690be2bd64f6_24 (f : Key → Fact) :
    evaluate check_690be2bd64f6_24 f = .opposed ↔ Opposed check_690be2bd64f6_24 f :=
  opposed_iff _ _
example : probes check_690be2bd64f6_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文节选
第二十六条（节选）　业主对公示内容提出异议的，物业服务人应当予以答复。
条件义务
-/
def check_690be2bd64f6_26 : Clause := .duty "业主对公示内容提出异议的" "物业服务人" "予以答复"
theorem rule_690be2bd64f6_26 (f : Key → Fact) :
    evaluate check_690be2bd64f6_26 f = .opposed ↔ Opposed check_690be2bd64f6_26 f :=
  opposed_iff _ _
example : probes check_690be2bd64f6_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文节选
第三十二条（节选）　建设工程项目分期开发建设的，建设单位应当在先期开发的区域按照不少于先期开发项目总建筑面积千分之三的比例配置物业服务用房。
条件义务
-/
def check_690be2bd64f6_32 : Clause := .duty "建设工程项目分期开发建设的" "建设单位" "在先期开发的区域按照不少于先期开发项目总建筑面积千分之三的比例配置物业服务用房"
theorem rule_690be2bd64f6_32 (f : Key → Fact) :
    evaluate check_690be2bd64f6_32 f = .opposed ↔ Opposed check_690be2bd64f6_32 f :=
  opposed_iff _ _
example : probes check_690be2bd64f6_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文节选
第三十三条（节选）　业主、物业使用人要求承租尚未出售、附赠的车位、车库的，建设单位不得以只售不租为由拒绝。
条件禁止
-/
def check_690be2bd64f6_33 : Clause := .ban "业主、物业使用人要求承租尚未出售、附赠的车位、车库的" "建设单位" "以只售不租为由拒绝"
theorem rule_690be2bd64f6_33 (f : Key → Fact) :
    evaluate check_690be2bd64f6_33 f = .opposed ↔ Opposed check_690be2bd64f6_33 f :=
  opposed_iff _ _
example : probes check_690be2bd64f6_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第三十一条（节选）　供电企业对用户用电设施设备及其运行状况进行检查的，应当出示有关文件或者证明。
条件义务
-/
def check_a47a0798b4f2_31 : Clause := .duty "供电企业对用户用电设施设备及其运行状况进行检查的" "" "出示有关文件或者证明"
theorem rule_a47a0798b4f2_31 (f : Key → Fact) :
    evaluate check_a47a0798b4f2_31 f = .opposed ↔ Opposed check_a47a0798b4f2_31 f :=
  opposed_iff _ _
example : probes check_a47a0798b4f2_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第二十八条（节选）　在红色文化物质资源保护单位内举办陈列展览、进行影视拍摄活动的，应当事先征求文化和旅游主管部门的意见。
条件义务
-/
def check_8f262eb76525_28 : Clause := .duty "在红色文化物质资源保护单位内举办陈列展览、进行影视拍摄活动的" "" "事先征求文化和旅游主管部门的意见"
theorem rule_8f262eb76525_28 (f : Key → Fact) :
    evaluate check_8f262eb76525_28 f = .opposed ↔ Opposed check_8f262eb76525_28 f :=
  opposed_iff _ _
example : probes check_8f262eb76525_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第三十六条（节选）　乡镇人民政府、街道办事处和村民委员会应当建设农村公共卫生厕所，并将公共卫生厕所保洁纳入村庄保洁范围。
并列义务
-/
def check_43f16a4da418_36 : Clause := .both "乡镇人民政府、街道办事处和村民委员会" "建设农村公共卫生厕所" "将公共卫生厕所保洁纳入村庄保洁范围"
theorem rule_43f16a4da418_36 (f : Key → Fact) :
    evaluate check_43f16a4da418_36 f = .opposed ↔ Opposed check_43f16a4da418_36 f :=
  opposed_iff _ _
example : probes check_43f16a4da418_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文节选
第十五条（节选）　确需修改的，应当按照法定程序报批或者备案。
条件义务
-/
def check_211ac0401dbe_15 : Clause := .duty "确需修改的" "" "按照法定程序报批或者备案"
theorem rule_211ac0401dbe_15 (f : Key → Fact) :
    evaluate check_211ac0401dbe_15 f = .opposed ↔ Opposed check_211ac0401dbe_15 f :=
  opposed_iff _ _
example : probes check_211ac0401dbe_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文节选
第三十四条（节选）　机动货车、工程车等重型车辆因建设需要进入重点保护区的，应当达到密闭化运输要求。
条件义务
-/
def check_211ac0401dbe_34 : Clause := .duty "机动货车、工程车等重型车辆因建设需要进入重点保护区的" "" "达到密闭化运输要求"
theorem rule_211ac0401dbe_34 (f : Key → Fact) :
    evaluate check_211ac0401dbe_34 f = .opposed ↔ Opposed check_211ac0401dbe_34 f :=
  opposed_iff _ _
example : probes check_211ac0401dbe_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
