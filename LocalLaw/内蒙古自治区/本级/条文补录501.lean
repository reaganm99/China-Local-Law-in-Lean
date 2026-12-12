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

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文节选
第三十七条（节选）　展会举办者接到投诉后，应当及时告知被投诉人。
阶段义务
-/
def check_732d5ae21aba_37 : Clause := .duty "展会举办者接到投诉后" "" "及时告知被投诉人"
theorem rule_732d5ae21aba_37 (f : Key → Fact) :
    evaluate check_732d5ae21aba_37 f = .opposed ↔ Opposed check_732d5ae21aba_37 f :=
  opposed_iff _ _
example : probes check_732d5ae21aba_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文节选
第十七条（节选）　作业期间，实施人工影响天气作业单位应当在作业点显著位置设置警示标志。
阶段义务
-/
def check_7472505594c4_17 : Clause := .duty "作业期间" "实施人工影响天气作业单位" "在作业点显著位置设置警示标志"
theorem rule_7472505594c4_17 (f : Key → Fact) :
    evaluate check_7472505594c4_17 f = .opposed ↔ Opposed check_7472505594c4_17 f :=
  opposed_iff _ _
example : probes check_7472505594c4_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文节选
第二十条（节选）　飞行管制部门、旗县级以上气象主管机构发出停止作业的指令或者出现作业安全隐患时，人工影响天气作业单位应当立即停止作业。
阶段义务
-/
def check_7472505594c4_20 : Clause := .duty "飞行管制部门、旗县级以上气象主管机构发出停止作业的指令或者出现作业安全隐患时" "人工影响天气作业单位" "立即停止作业"
theorem rule_7472505594c4_20 (f : Key → Fact) :
    evaluate check_7472505594c4_20 f = .opposed ↔ Opposed check_7472505594c4_20 f :=
  opposed_iff _ _
example : probes check_7472505594c4_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第二十六条（节选）　承办单位在代表建议、批评和意见全部办理并答复代表后，应当向常务委员会代表工作委员会综合报告年度办理情况。
阶段义务
-/
def check_9fc243516b90_26 : Clause := .duty "承办单位在代表建议、批评和意见全部办理并答复代表后" "" "向常务委员会代表工作委员会综合报告年度办理情况"
theorem rule_9fc243516b90_26 (f : Key → Fact) :
    evaluate check_9fc243516b90_26 f = .opposed ↔ Opposed check_9fc243516b90_26 f :=
  opposed_iff _ _
example : probes check_9fc243516b90_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e056b0cbb
原文节选
第九条（节选）　代表视察前，应当针对视察内容进行必要的准备。
阶段义务
-/
def check_353ec9772371_9 : Clause := .duty "代表视察前" "" "针对视察内容进行必要的准备"
theorem rule_353ec9772371_9 (f : Key → Fact) :
    evaluate check_353ec9772371_9 f = .opposed ↔ Opposed check_353ec9772371_9 f :=
  opposed_iff _ _
example : probes check_353ec9772371_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e056b0cbb
原文节选
第十三条（节选）　代表集中视察和专题视察结束后，组织代表视察的单位应当向自治区人民代表大会常务委员会提出视察报告。
阶段义务
-/
def check_353ec9772371_13 : Clause := .duty "代表集中视察和专题视察结束后" "组织代表视察的单位" "向自治区人民代表大会常务委员会提出视察报告"
theorem rule_353ec9772371_13 (f : Key → Fact) :
    evaluate check_353ec9772371_13 f = .opposed ↔ Opposed check_353ec9772371_13 f :=
  opposed_iff _ _
example : probes check_353ec9772371_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e056b0cbb
原文节选
第十五条（节选）　少数民族代表视察时，有关部门应当在使用民族语言文字、尊重其生活习惯等方面提供条件和服务。
阶段义务
-/
def check_353ec9772371_15 : Clause := .duty "少数民族代表视察时" "有关部门" "在使用民族语言文字、尊重其生活习惯等方面提供条件和服务"
theorem rule_353ec9772371_15 (f : Key → Fact) :
    evaluate check_353ec9772371_15 f = .opposed ↔ Opposed check_353ec9772371_15 f :=
  opposed_iff _ _
example : probes check_353ec9772371_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第十一条（节选）　各有关机关或者部门提出立法建议项目时，应当同时提出建议项目草案及其说明。
阶段义务
-/
def check_da16ed88b4cb_11 : Clause := .duty "各有关机关或者部门提出立法建议项目时" "" "同时提出建议项目草案及其说明"
theorem rule_da16ed88b4cb_11 (f : Key → Fact) :
    evaluate check_da16ed88b4cb_11 f = .opposed ↔ Opposed check_da16ed88b4cb_11 f :=
  opposed_iff _ _
example : probes check_da16ed88b4cb_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第三十一条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的自治区人民代表大会代表列席会议。
阶段义务
-/
def check_da16ed88b4cb_31 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的自治区人民代表大会代表列席会议"
theorem rule_da16ed88b4cb_31 (f : Key → Fact) :
    evaluate check_da16ed88b4cb_31 f = .opposed ↔ Opposed check_da16ed88b4cb_31 f :=
  opposed_iff _ _
example : probes check_da16ed88b4cb_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a681865373
原文节选
第十五条（节选）　盟行政公署决定重大事项时，应当听取盟工作委员会的建议和意见。
阶段义务
-/
def check_74bbc57e69f8_15 : Clause := .duty "盟行政公署决定重大事项时" "" "听取盟工作委员会的建议和意见"
theorem rule_74bbc57e69f8_15 (f : Key → Fact) :
    evaluate check_74bbc57e69f8_15 f = .opposed ↔ Opposed check_74bbc57e69f8_15 f :=
  opposed_iff _ _
example : probes check_74bbc57e69f8_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a467c95326
原文节选
第九条（节选）　年度讨论决定重大事项计划确定后，应当及时向社会公布。
阶段义务
-/
def check_6adf3da2e57b_9 : Clause := .duty "年度讨论决定重大事项计划确定后" "" "及时向社会公布"
theorem rule_6adf3da2e57b_9 (f : Key → Fact) :
    evaluate check_6adf3da2e57b_9 f = .opposed ↔ Opposed check_6adf3da2e57b_9 f :=
  opposed_iff _ _
example : probes check_6adf3da2e57b_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第二十四条（节选）　在自治区人民代表大会闭会期间，自治区人民政府、监察委员会、高级人民法院、人民检察院应当向常务委员会会议报告工作。
阶段义务
-/
def check_b034799a37f9_24 : Clause := .duty "在自治区人民代表大会闭会期间" "自治区人民政府、监察委员会、高级人民法院、人民检察院" "向常务委员会会议报告工作"
theorem rule_b034799a37f9_24 (f : Key → Fact) :
    evaluate check_b034799a37f9_24 f = .opposed ↔ Opposed check_b034799a37f9_24 f :=
  opposed_iff _ _
example : probes check_b034799a37f9_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区人民代表大会常务委员会询问和质询的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e362e52267
原文节选
第七条（节选）　受询问机关接受询问时，有关负责人应当按照询问人要求回答询问。
阶段义务
-/
def check_84ac6b8d23b8_7 : Clause := .duty "受询问机关接受询问时" "有关负责人" "按照询问人要求回答询问"
theorem rule_84ac6b8d23b8_7 (f : Key → Fact) :
    evaluate check_84ac6b8d23b8_7 f = .opposed ↔ Opposed check_84ac6b8d23b8_7 f :=
  opposed_iff _ _
example : probes check_84ac6b8d23b8_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第四十条（节选）　财政经济委员会进行初步审查时，应当邀请自治区人民代表大会有关代表参加。
阶段义务
-/
def check_f3c0ede61e6b_40 : Clause := .duty "财政经济委员会进行初步审查时" "" "邀请自治区人民代表大会有关代表参加"
theorem rule_f3c0ede61e6b_40 (f : Key → Fact) :
    evaluate check_f3c0ede61e6b_40 f = .opposed ↔ Opposed check_f3c0ede61e6b_40 f :=
  opposed_iff _ _
example : probes check_f3c0ede61e6b_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第二十七条（节选）　国家出资企业发生需要进行资产评估的事项时，应当按照国家和自治区有关规定将资产评估结果向出资人报告。
阶段义务
-/
def check_f2e590ff8ada_27 : Clause := .duty "国家出资企业发生需要进行资产评估的事项时" "" "按照国家和自治区有关规定将资产评估结果向出资人报告"
theorem rule_f2e590ff8ada_27 (f : Key → Fact) :
    evaluate check_f2e590ff8ada_27 f = .opposed ↔ Opposed check_f2e590ff8ada_27 f :=
  opposed_iff _ _
example : probes check_f2e590ff8ada_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第三十七条（节选）　国家出资企业讨论、决定经营管理重大事项前，应当听取法律顾问的法律意见。
阶段义务
-/
def check_f2e590ff8ada_37 : Clause := .duty "国家出资企业讨论、决定经营管理重大事项前" "" "听取法律顾问的法律意见"
theorem rule_f2e590ff8ada_37 (f : Key → Fact) :
    evaluate check_f2e590ff8ada_37 f = .opposed ↔ Opposed check_f2e590ff8ada_37 f :=
  opposed_iff _ _
example : probes check_f2e590ff8ada_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80
原文节选
第二十条（节选）　平台企业与平台用工合作企业在制定或者修改直接涉及新就业形态劳动者切身利益的用工制度、算法规则时，应当通过适当方式听取新就业形态劳动者的意见。
阶段义务
-/
def check_29dc5e47fe27_20 : Clause := .duty "平台企业与平台用工合作企业在制定或者修改直接涉及新就业形态劳动者切身利益的用工制度、算法规则时" "" "通过适当方式听取新就业形态劳动者的意见"
theorem rule_29dc5e47fe27_20 (f : Key → Fact) :
    evaluate check_29dc5e47fe27_20 f = .opposed ↔ Opposed check_29dc5e47fe27_20 f :=
  opposed_iff _ _
example : probes check_29dc5e47fe27_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第六十三条（节选）　机关、企业事业单位录用、聘用工作人员时，应当执行国家和自治区有关政策。
阶段义务
-/
def check_097263a8fa0a_63 : Clause := .duty "机关、企业事业单位录用、聘用工作人员时" "" "执行国家和自治区有关政策"
theorem rule_097263a8fa0a_63 (f : Key → Fact) :
    evaluate check_097263a8fa0a_63 f = .opposed ↔ Opposed check_097263a8fa0a_63 f :=
  opposed_iff _ _
example : probes check_097263a8fa0a_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第十二条（节选）　用人单位向农民工支付工资时，应当提供农民工本人的工资清单。
阶段义务
-/
def check_fc13c1e6f29c_12 : Clause := .duty "用人单位向农民工支付工资时" "" "提供农民工本人的工资清单"
theorem rule_fc13c1e6f29c_12 (f : Key → Fact) :
    evaluate check_fc13c1e6f29c_12 f = .opposed ↔ Opposed check_fc13c1e6f29c_12 f :=
  opposed_iff _ _
example : probes check_fc13c1e6f29c_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第十五条（节选）　建设单位在领取施工许可证或者开工报告前，应当办理公路工程质量监督手续。
阶段义务
-/
def check_a1c634755d37_15 : Clause := .duty "建设单位在领取施工许可证或者开工报告前" "" "办理公路工程质量监督手续"
theorem rule_a1c634755d37_15 (f : Key → Fact) :
    evaluate check_a1c634755d37_15 f = .opposed ↔ Opposed check_a1c634755d37_15 f :=
  opposed_iff _ _
example : probes check_a1c634755d37_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文节选
第九条（节选）　在制定农业节水灌溉规划时，应当征求同级发展和改革、自然资源、林业和草原等部门的意见。
阶段义务
-/
def check_39abc3102604_9 : Clause := .duty "在制定农业节水灌溉规划时" "" "征求同级发展和改革、自然资源、林业和草原等部门的意见"
theorem rule_39abc3102604_9 (f : Key → Fact) :
    evaluate check_39abc3102604_9 f = .opposed ↔ Opposed check_39abc3102604_9 f :=
  opposed_iff _ _
example : probes check_39abc3102604_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文节选
第十条（节选）　农村牧区饮用水供水工程需要穿越铁路、公路、电力和电信等设施时，相关部门应当给予必要的支持。
阶段义务
-/
def check_0448ab8b6778_10 : Clause := .duty "农村牧区饮用水供水工程需要穿越铁路、公路、电力和电信等设施时" "相关部门" "给予必要的支持"
theorem rule_0448ab8b6778_10 (f : Key → Fact) :
    evaluate check_0448ab8b6778_10 f = .opposed ↔ Opposed check_0448ab8b6778_10 f :=
  opposed_iff _ _
example : probes check_0448ab8b6778_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文节选
第十三条（节选）　农村牧区饮用水供水工程竣工验收合格后，建设单位应当按照规定及时向有关档案机构移交供水工程档案。
阶段义务
-/
def check_0448ab8b6778_13 : Clause := .duty "农村牧区饮用水供水工程竣工验收合格后" "建设单位" "按照规定及时向有关档案机构移交供水工程档案"
theorem rule_0448ab8b6778_13 (f : Key → Fact) :
    evaluate check_0448ab8b6778_13 f = .opposed ↔ Opposed check_0448ab8b6778_13 f :=
  opposed_iff _ _
example : probes check_0448ab8b6778_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第二十六条（节选）　在重大动物疫情报告期间，旗县级以上人民政府农牧主管部门应当立即采取临时隔离控制等相关措施。
阶段义务
-/
def check_5ece0de69ede_26 : Clause := .duty "在重大动物疫情报告期间" "旗县级以上人民政府农牧主管部门" "立即采取临时隔离控制等相关措施"
theorem rule_5ece0de69ede_26 (f : Key → Fact) :
    evaluate check_5ece0de69ede_26 f = .opposed ↔ Opposed check_5ece0de69ede_26 f :=
  opposed_iff _ _
example : probes check_5ece0de69ede_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第二十八条（节选）　司法鉴定机构受理司法鉴定委托后，应当指定本机构两名以上具有该鉴定事项执业资格的司法鉴定人进行鉴定。
阶段义务
-/
def check_0db48b5bed72_28 : Clause := .duty "司法鉴定机构受理司法鉴定委托后" "" "指定本机构两名以上具有该鉴定事项执业资格的司法鉴定人进行鉴定"
theorem rule_0db48b5bed72_28 (f : Key → Fact) :
    evaluate check_0db48b5bed72_28 f = .opposed ↔ Opposed check_0db48b5bed72_28 f :=
  opposed_iff _ _
example : probes check_0db48b5bed72_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区各级人民代表大会常务委员会执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e
原文节选
第十三条（节选）　执法检查前，常务委员会应当向社会公布投诉举报电话和其他联系方式。
阶段义务
-/
def check_1c0ce60d7837_13 : Clause := .duty "执法检查前" "常务委员会" "向社会公布投诉举报电话和其他联系方式"
theorem rule_1c0ce60d7837_13 (f : Key → Fact) :
    evaluate check_1c0ce60d7837_13 f = .opposed ↔ Opposed check_1c0ce60d7837_13 f :=
  opposed_iff _ _
example : probes check_1c0ce60d7837_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区各级人民代表大会常务委员会执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e
原文节选
第十七条（节选）　常务委员会会议审议执法检查报告时，法律、法规实施主管机关主要负责人应当到会听取意见、回答询问。
阶段义务
-/
def check_1c0ce60d7837_17 : Clause := .duty "常务委员会会议审议执法检查报告时" "法律、法规实施主管机关主要负责人" "到会听取意见、回答询问"
theorem rule_1c0ce60d7837_17 (f : Key → Fact) :
    evaluate check_1c0ce60d7837_17 f = .opposed ↔ Opposed check_1c0ce60d7837_17 f :=
  opposed_iff _ _
example : probes check_1c0ce60d7837_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第四十一条（节选）　备案审查工作机构根据审查要求、审查建议进行的规范性文件审查工作结束后，应当将审查结果书面或者口头反馈审查要求、审查建议提起人。
阶段义务
-/
def check_db7642a8880c_41 : Clause := .duty "备案审查工作机构根据审查要求、审查建议进行的规范性文件审查工作结束后" "" "将审查结果书面或者口头反馈审查要求、审查建议提起人"
theorem rule_db7642a8880c_41 (f : Key → Fact) :
    evaluate check_db7642a8880c_41 f = .opposed ↔ Opposed check_db7642a8880c_41 f :=
  opposed_iff _ _
example : probes check_db7642a8880c_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文节选
第二十八条（节选）　旗县级以上人民政府有关部门对列入目录的建设项目进行规划和立项时，应当符合国防要求。
阶段义务
-/
def check_12c85ed2d521_28 : Clause := .duty "旗县级以上人民政府有关部门对列入目录的建设项目进行规划和立项时" "" "符合国防要求"
theorem rule_12c85ed2d521_28 (f : Key → Fact) :
    evaluate check_12c85ed2d521_28 f = .opposed ↔ Opposed check_12c85ed2d521_28 f :=
  opposed_iff _ _
example : probes check_12c85ed2d521_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文节选
第三十四条（节选）　旗县级以上人民政府将征用的民用资源交付使用单位时，应当办理交接手续。
阶段义务
-/
def check_12c85ed2d521_34 : Clause := .duty "旗县级以上人民政府将征用的民用资源交付使用单位时" "" "办理交接手续"
theorem rule_12c85ed2d521_34 (f : Key → Fact) :
    evaluate check_12c85ed2d521_34 f = .opposed ↔ Opposed check_12c85ed2d521_34 f :=
  opposed_iff _ _
example : probes check_12c85ed2d521_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第八条（节选）　有关部门及其工作人员进行地方金融监督管理、风险防范与处置等工作时，不得泄露工作中知悉的国家秘密、商业秘密和个人隐私等保密信息。
阶段禁止
-/
def check_a9879d8c88d0_8 : Clause := .ban "有关部门及其工作人员进行地方金融监督管理、风险防范与处置等工作时" "" "泄露工作中知悉的国家秘密、商业秘密和个人隐私等保密信息"
theorem rule_a9879d8c88d0_8 (f : Key → Fact) :
    evaluate check_a9879d8c88d0_8 f = .opposed ↔ Opposed check_a9879d8c88d0_8 f :=
  opposed_iff _ _
example : probes check_a9879d8c88d0_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第四条（节选）　制定和实施城乡规划时，应当遵循《中华人民共和国城乡规划法》确定的各项原则和要求。
阶段义务
-/
def check_cb61adabdd67_4 : Clause := .duty "制定和实施城乡规划时" "" "遵循《中华人民共和国城乡规划法》确定的各项原则和要求"
theorem rule_cb61adabdd67_4 (f : Key → Fact) :
    evaluate check_cb61adabdd67_4 f = .opposed ↔ Opposed check_cb61adabdd67_4 f :=
  opposed_iff _ _
example : probes check_cb61adabdd67_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第二十一条（节选）　嘎查村庄规划在报送审批前，应当经嘎查村民会议或者嘎查村民代表会议讨论同意。
阶段义务
-/
def check_cb61adabdd67_21 : Clause := .duty "嘎查村庄规划在报送审批前" "" "经嘎查村民会议或者嘎查村民代表会议讨论同意"
theorem rule_cb61adabdd67_21 (f : Key → Fact) :
    evaluate check_cb61adabdd67_21 f = .opposed ↔ Opposed check_cb61adabdd67_21 f :=
  opposed_iff _ _
example : probes check_cb61adabdd67_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第三十七条（节选）　城乡规划编制单位在编制修建性详细规划时，应当按照规划条件编制。
阶段义务
-/
def check_cb61adabdd67_37 : Clause := .duty "城乡规划编制单位在编制修建性详细规划时" "" "按照规划条件编制"
theorem rule_cb61adabdd67_37 (f : Key → Fact) :
    evaluate check_cb61adabdd67_37 f = .opposed ↔ Opposed check_cb61adabdd67_37 f :=
  opposed_iff _ _
example : probes check_cb61adabdd67_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文节选
第二十五条（节选）　房地产开发企业作商品房预售广告和其他方式宣传时，应当载明商品房预售许可证批准文号。
阶段义务
-/
def check_d7887108c40f_25 : Clause := .duty "房地产开发企业作商品房预售广告和其他方式宣传时" "" "载明商品房预售许可证批准文号"
theorem rule_d7887108c40f_25 (f : Key → Fact) :
    evaluate check_d7887108c40f_25 f = .opposed ↔ Opposed check_d7887108c40f_25 f :=
  opposed_iff _ _
example : probes check_d7887108c40f_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文节选
第二十九条（节选）　中介机构销售商品房时，应当向商品房购买人出示商品房的有关证明文件和商品房销售委托书。
阶段义务
-/
def check_d7887108c40f_29 : Clause := .duty "中介机构销售商品房时" "" "向商品房购买人出示商品房的有关证明文件和商品房销售委托书"
theorem rule_d7887108c40f_29 (f : Key → Fact) :
    evaluate check_d7887108c40f_29 f = .opposed ↔ Opposed check_d7887108c40f_29 f :=
  opposed_iff _ _
example : probes check_d7887108c40f_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第二十四条（节选）　宗教活动场所经批准筹备后，应当依法办理规划和建设等相关手续。
阶段义务
-/
def check_2e018201071f_24 : Clause := .duty "宗教活动场所经批准筹备后" "" "依法办理规划和建设等相关手续"
theorem rule_2e018201071f_24 (f : Key → Fact) :
    evaluate check_2e018201071f_24 f = .opposed ↔ Opposed check_2e018201071f_24 f :=
  opposed_iff _ _
example : probes check_2e018201071f_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第五十六条（节选）　清算期间，不得开展清算以外的活动。
阶段禁止
-/
def check_2e018201071f_56 : Clause := .ban "清算期间" "" "开展清算以外的活动"
theorem rule_2e018201071f_56 (f : Key → Fact) :
    evaluate check_2e018201071f_56 f = .opposed ↔ Opposed check_2e018201071f_56 f :=
  opposed_iff _ _
example : probes check_2e018201071f_56 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第五十六条（节选）　少数民族代表执行代表职务时，有关部门应当在语言文字、生活习惯等方面给予必要的帮助和照顾。
阶段义务
-/
def check_527de15b9cc5_56 : Clause := .duty "少数民族代表执行代表职务时" "有关部门" "在语言文字、生活习惯等方面给予必要的帮助和照顾"
theorem rule_527de15b9cc5_56 (f : Key → Fact) :
    evaluate check_527de15b9cc5_56 f = .opposed ↔ Opposed check_527de15b9cc5_56 f :=
  opposed_iff _ _
example : probes check_527de15b9cc5_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第五十七条（节选）　身体残疾或者其他行动不便的代表执行代表职务时，有关部门应当根据需要给予必要的帮助和照顾。
阶段义务
-/
def check_527de15b9cc5_57 : Clause := .duty "身体残疾或者其他行动不便的代表执行代表职务时" "有关部门" "根据需要给予必要的帮助和照顾"
theorem rule_527de15b9cc5_57 (f : Key → Fact) :
    evaluate check_527de15b9cc5_57 f = .opposed ↔ Opposed check_527de15b9cc5_57 f :=
  opposed_iff _ _
example : probes check_527de15b9cc5_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第二十条（节选）　永久基本农田经依法划定后，任何单位和个人不得擅自占用或者改变其用途。
阶段禁止
-/
def check_6e04ed47fe64_20 : Clause := .ban "永久基本农田经依法划定后" "任何单位和个人" "擅自占用或者改变其用途"
theorem rule_6e04ed47fe64_20 (f : Key → Fact) :
    evaluate check_6e04ed47fe64_20 f = .opposed ↔ Opposed check_6e04ed47fe64_20 f :=
  opposed_iff _ _
example : probes check_6e04ed47fe64_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第三十二条（节选）　自治区各级国家机关在组织起草或者修改直接涉及职工切身利益的法规、规章时，应当听取同级工会的意见。
阶段义务
-/
def check_f543a1a9dfc6_32 : Clause := .duty "自治区各级国家机关在组织起草或者修改直接涉及职工切身利益的法规、规章时" "" "听取同级工会的意见"
theorem rule_f543a1a9dfc6_32 (f : Key → Fact) :
    evaluate check_f543a1a9dfc6_32 f = .opposed ↔ Opposed check_f543a1a9dfc6_32 f :=
  opposed_iff _ _
example : probes check_f543a1a9dfc6_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第二十五条（节选）　嘎查村民委员会成员候选人产生后，嘎查村民选举委员会应当按照候选人得票多少的顺序在正式选举日五日前张榜公布。
阶段义务
-/
def check_701d4899eb57_25 : Clause := .duty "嘎查村民委员会成员候选人产生后" "嘎查村民选举委员会" "按照候选人得票多少的顺序在正式选举日五日前张榜公布"
theorem rule_701d4899eb57_25 (f : Key → Fact) :
    evaluate check_701d4899eb57_25 f = .opposed ↔ Opposed check_701d4899eb57_25 f :=
  opposed_iff _ _
example : probes check_701d4899eb57_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第三十三条（节选）　规划建设城市生活污水集中排放和处理设施时，应当同时安排污水处理回用设施的建设。
阶段义务
-/
def check_f3810f119ebd_33 : Clause := .duty "规划建设城市生活污水集中排放和处理设施时" "" "同时安排污水处理回用设施的建设"
theorem rule_f3810f119ebd_33 (f : Key → Fact) :
    evaluate check_f3810f119ebd_33 f = .opposed ↔ Opposed check_f3810f119ebd_33 f :=
  opposed_iff _ _
example : probes check_f3810f119ebd_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第六十七条（节选）　违法状态消除后，应当立即发还被扣留的机动车。
阶段义务
-/
def check_01492ff1935c_67 : Clause := .duty "违法状态消除后" "" "立即发还被扣留的机动车"
theorem rule_01492ff1935c_67 (f : Key → Fact) :
    evaluate check_01492ff1935c_67 f = .opposed ↔ Opposed check_01492ff1935c_67 f :=
  opposed_iff _ _
example : probes check_01492ff1935c_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文节选
第二十九条（节选）　旗县级以上人民政府有关部门在处理违反劳动法律法规的重大案件时，应当听取同级工会意见。
阶段义务
-/
def check_2def0354ec73_29 : Clause := .duty "旗县级以上人民政府有关部门在处理违反劳动法律法规的重大案件时" "" "听取同级工会意见"
theorem rule_2def0354ec73_29 (f : Key → Fact) :
    evaluate check_2def0354ec73_29 f = .opposed ↔ Opposed check_2def0354ec73_29 f :=
  opposed_iff _ _
example : probes check_2def0354ec73_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第五十七条（节选）　出入境旅游团队发生重大传染病等突发公共卫生事件时，出入境检验检疫与旅游部门应当共同做好处置工作。
阶段义务
-/
def check_0a3696357db0_57 : Clause := .duty "出入境旅游团队发生重大传染病等突发公共卫生事件时" "出入境检验检疫与旅游部门" "共同做好处置工作"
theorem rule_0a3696357db0_57 (f : Key → Fact) :
    evaluate check_0a3696357db0_57 f = .opposed ↔ Opposed check_0a3696357db0_57 f :=
  opposed_iff _ _
example : probes check_0a3696357db0_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第二十二条（节选）　研制、生产无线电发射设备进行实效发射实验时，应当经自治区无线电管理机构批准。
阶段义务
-/
def check_d214ececace4_22 : Clause := .duty "研制、生产无线电发射设备进行实效发射实验时" "" "经自治区无线电管理机构批准"
theorem rule_d214ececace4_22 (f : Key → Fact) :
    evaluate check_d214ececace4_22 f = .opposed ↔ Opposed check_d214ececace4_22 f :=
  opposed_iff _ _
example : probes check_d214ececace4_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第二十九条（节选）　未经无线电管理机构批准，任何单位或者个人不得从事无线电监测工作。
批准或同意等前提
-/
def check_d214ececace4_29 : Clause := .ban "未经无线电管理机构批准" "任何单位或者个人" "从事无线电监测工作"
theorem rule_d214ececace4_29 (f : Key → Fact) :
    evaluate check_d214ececace4_29 f = .opposed ↔ Opposed check_d214ececace4_29 f :=
  opposed_iff _ _
example : probes check_d214ececace4_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第二十二条（节选）　林木种子行政执法人员依法进行现场检查或者依法查处违法生产、经营和使用林木种子的行为时，应当出示行政执法证件。
阶段义务
-/
def check_740fc5c5dd7d_22 : Clause := .duty "林木种子行政执法人员依法进行现场检查或者依法查处违法生产、经营和使用林木种子的行为时" "" "出示行政执法证件"
theorem rule_740fc5c5dd7d_22 (f : Key → Fact) :
    evaluate check_740fc5c5dd7d_22 f = .opposed ↔ Opposed check_740fc5c5dd7d_22 f :=
  opposed_iff _ _
example : probes check_740fc5c5dd7d_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第四十五条（节选）　机关、团体、企业事业单位和其他组织向档案馆移交传统载体档案时，应当同步移交档案数字化成果。
阶段义务
-/
def check_83290b3f8b79_45 : Clause := .duty "机关、团体、企业事业单位和其他组织向档案馆移交传统载体档案时" "" "同步移交档案数字化成果"
theorem rule_83290b3f8b79_45 (f : Key → Fact) :
    evaluate check_83290b3f8b79_45 f = .opposed ↔ Opposed check_83290b3f8b79_45 f :=
  opposed_iff _ _
example : probes check_83290b3f8b79_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第五十四条（节选）　森林草原火灾扑灭后，当地人民政府有关部门应当做好火烧迹地的有害生物防治和火灾地区人畜疫病的防治、检疫。
阶段义务
-/
def check_462d6246078b_54 : Clause := .duty "森林草原火灾扑灭后" "当地人民政府有关部门" "做好火烧迹地的有害生物防治和火灾地区人畜疫病的防治、检疫"
theorem rule_462d6246078b_54 (f : Key → Fact) :
    evaluate check_462d6246078b_54 f = .opposed ↔ Opposed check_462d6246078b_54 f :=
  opposed_iff _ _
example : probes check_462d6246078b_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第五十五条（节选）　森林草原火灾扑灭后，当地人民政府应当组织有关部门及时制定并实施森林草原植被恢复方案。
阶段义务
-/
def check_462d6246078b_55 : Clause := .duty "森林草原火灾扑灭后" "当地人民政府" "组织有关部门及时制定并实施森林草原植被恢复方案"
theorem rule_462d6246078b_55 (f : Key → Fact) :
    evaluate check_462d6246078b_55 f = .opposed ↔ Opposed check_462d6246078b_55 f :=
  opposed_iff _ _
example : probes check_462d6246078b_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第二十一条（节选）　政府投资新建的公共建筑和既有大型公共建筑实施节能改造时，应当选择应用一种以上可再生能源。
阶段义务
-/
def check_10b765ff0dd5_21 : Clause := .duty "政府投资新建的公共建筑和既有大型公共建筑实施节能改造时" "" "选择应用一种以上可再生能源"
theorem rule_10b765ff0dd5_21 (f : Key → Fact) :
    evaluate check_10b765ff0dd5_21 f = .opposed ↔ Opposed check_10b765ff0dd5_21 f :=
  opposed_iff _ _
example : probes check_10b765ff0dd5_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第二十八条（节选）　建设单位在组织建设工程竣工验收前，应当对民用建筑节能进行专项验收。
阶段义务
-/
def check_10b765ff0dd5_28 : Clause := .duty "建设单位在组织建设工程竣工验收前" "" "对民用建筑节能进行专项验收"
theorem rule_10b765ff0dd5_28 (f : Key → Fact) :
    evaluate check_10b765ff0dd5_28 f = .opposed ↔ Opposed check_10b765ff0dd5_28 f :=
  opposed_iff _ _
example : probes check_10b765ff0dd5_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第三十条（节选）　施工图审查机构审查施工图设计文件时，应当对其是否符合民用建筑节能强制性标准、绿色建筑标准进行审查。
阶段义务
-/
def check_10b765ff0dd5_30 : Clause := .duty "施工图审查机构审查施工图设计文件时" "" "对其是否符合民用建筑节能强制性标准、绿色建筑标准进行审查"
theorem rule_10b765ff0dd5_30 (f : Key → Fact) :
    evaluate check_10b765ff0dd5_30 f = .opposed ↔ Opposed check_10b765ff0dd5_30 f :=
  opposed_iff _ _
example : probes check_10b765ff0dd5_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第四十三条（节选）　建设单位在进行设计招标或者委托设计时，应当明确绿色建筑的等级以及相关指标要求。
阶段义务
-/
def check_10b765ff0dd5_43 : Clause := .duty "建设单位在进行设计招标或者委托设计时" "" "明确绿色建筑的等级以及相关指标要求"
theorem rule_10b765ff0dd5_43 (f : Key → Fact) :
    evaluate check_10b765ff0dd5_43 f = .opposed ↔ Opposed check_10b765ff0dd5_43 f :=
  opposed_iff _ _
example : probes check_10b765ff0dd5_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
原文节选
第二十条（节选）　苏木乡镇人民政府、街道办事处在收到气象主管机构所属的气象台站直接提供的适时气象灾害预报、警报和预警信号后，应当及时告知本辖区公众。
阶段义务
-/
def check_4fe28eddcb00_20 : Clause := .duty "苏木乡镇人民政府、街道办事处在收到气象主管机构所属的气象台站直接提供的适时气象灾害预报、警报和预警信号后" "" "及时告知本辖区公众"
theorem rule_4fe28eddcb00_20 (f : Key → Fact) :
    evaluate check_4fe28eddcb00_20 f = .opposed ↔ Opposed check_4fe28eddcb00_20 f :=
  opposed_iff _ _
example : probes check_4fe28eddcb00_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
原文节选
第二十三条（节选）　气象台站监测到气象灾害已经发生或者可能发生时，应当立即报告同级气象主管机构。
阶段义务
-/
def check_4fe28eddcb00_23 : Clause := .duty "气象台站监测到气象灾害已经发生或者可能发生时" "" "立即报告同级气象主管机构"
theorem rule_4fe28eddcb00_23 (f : Key → Fact) :
    evaluate check_4fe28eddcb00_23 f = .opposed ↔ Opposed check_4fe28eddcb00_23 f :=
  opposed_iff _ _
example : probes check_4fe28eddcb00_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
原文节选
第二十四条（节选）　任何单位和个人发现气象灾害后，应当及时向当地气象主管机构报告。
阶段义务
-/
def check_4fe28eddcb00_24 : Clause := .duty "任何单位和个人发现气象灾害后" "" "及时向当地气象主管机构报告"
theorem rule_4fe28eddcb00_24 (f : Key → Fact) :
    evaluate check_4fe28eddcb00_24 f = .opposed ↔ Opposed check_4fe28eddcb00_24 f :=
  opposed_iff _ _
example : probes check_4fe28eddcb00_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
原文节选
第二十九条（节选）　气象灾害发生后，旗县级以上人民政府应当组织气象主管机构和其他有关部门及时开展灾情调查。
阶段义务
-/
def check_4fe28eddcb00_29 : Clause := .duty "气象灾害发生后" "旗县级以上人民政府" "组织气象主管机构和其他有关部门及时开展灾情调查"
theorem rule_4fe28eddcb00_29 (f : Key → Fact) :
    evaluate check_4fe28eddcb00_29 f = .opposed ↔ Opposed check_4fe28eddcb00_29 f :=
  opposed_iff _ _
example : probes check_4fe28eddcb00_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文节选
第三十一条（节选）　生产建设项目停工、停产期间，生产建设单位应当对已经形成的路堤、堑坡、施工场地、材料堆场、堆土弃渣、施工道路等采取防治水土流失的措施。
阶段义务
-/
def check_5119914f213f_31 : Clause := .duty "生产建设项目停工、停产期间" "生产建设单位" "对已经形成的路堤、堑坡、施工场地、材料堆场、堆土弃渣、施工道路等采取防治水土流失的措施"
theorem rule_5119914f213f_31 (f : Key → Fact) :
    evaluate check_5119914f213f_31 f = .opposed ↔ Opposed check_5119914f213f_31 f :=
  opposed_iff _ _
example : probes check_5119914f213f_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第五条（节选）　测绘人员依法进行测绘活动时，有关单位和个人应当为测绘工作提供便利。
阶段义务
-/
def check_4b2772e0d3f8_5 : Clause := .duty "测绘人员依法进行测绘活动时" "有关单位和个人" "为测绘工作提供便利"
theorem rule_4b2772e0d3f8_5 (f : Key → Fact) :
    evaluate check_4b2772e0d3f8_5 f = .opposed ↔ Opposed check_4b2772e0d3f8_5 f :=
  opposed_iff _ _
example : probes check_4b2772e0d3f8_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第十六条（节选）　依法从事测绘活动的单位需要有关部门提供界线、土地权属和房屋产权等资料时，有关部门及相关单位应当予以配合。
阶段义务
-/
def check_4b2772e0d3f8_16 : Clause := .duty "依法从事测绘活动的单位需要有关部门提供界线、土地权属和房屋产权等资料时" "有关部门及相关单位" "予以配合"
theorem rule_4b2772e0d3f8_16 (f : Key → Fact) :
    evaluate check_4b2772e0d3f8_16 f = .opposed ↔ Opposed check_4b2772e0d3f8_16 f :=
  opposed_iff _ _
example : probes check_4b2772e0d3f8_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第十七条（节选）　权属界址线发生变化时，当事人应当及时进行变更测绘。
阶段义务
-/
def check_4b2772e0d3f8_17 : Clause := .duty "权属界址线发生变化时" "当事人" "及时进行变更测绘"
theorem rule_4b2772e0d3f8_17 (f : Key → Fact) :
    evaluate check_4b2772e0d3f8_17 f = .opposed ↔ Opposed check_4b2772e0d3f8_17 f :=
  opposed_iff _ _
example : probes check_4b2772e0d3f8_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第二十三条（节选）　增建、改建或者进行相应技术改造的公共消防设施竣工后，消防救援机构应当参加验收。
阶段义务
-/
def check_f1006d1b24f5_23 : Clause := .duty "增建、改建或者进行相应技术改造的公共消防设施竣工后" "消防救援机构" "参加验收"
theorem rule_f1006d1b24f5_23 (f : Key → Fact) :
    evaluate check_f1006d1b24f5_23 f = .opposed ↔ Opposed check_f1006d1b24f5_23 f :=
  opposed_iff _ _
example : probes check_f1006d1b24f5_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第五十七条（节选）　被征用的车辆、器材和其他物资在灭火救援工作结束后，应当及时返还。
阶段义务
-/
def check_f1006d1b24f5_57 : Clause := .duty "被征用的车辆、器材和其他物资在灭火救援工作结束后" "" "及时返还"
theorem rule_f1006d1b24f5_57 (f : Key → Fact) :
    evaluate check_f1006d1b24f5_57 f = .opposed ↔ Opposed check_f1006d1b24f5_57 f :=
  opposed_iff _ _
example : probes check_f1006d1b24f5_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第三十九条（节选）　林业草原主管部门在批准修复方案前，应当征求自然资源、生态环境、水行政、农牧、住房城乡建设等有关部门的意见。
阶段义务
-/
def check_a1bf5b9fc344_39 : Clause := .duty "林业草原主管部门在批准修复方案前" "" "征求自然资源、生态环境、水行政、农牧、住房城乡建设等有关部门的意见"
theorem rule_a1bf5b9fc344_39 (f : Key → Fact) :
    evaluate check_a1bf5b9fc344_39 f = .opposed ↔ Opposed check_a1bf5b9fc344_39 f :=
  opposed_iff _ _
example : probes check_a1bf5b9fc344_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第四十二条（节选）　自然资源、住房和城乡建设部门在审核新建、改建、扩建工程项目申请时，应当告知建设单位项目施工涉及的燃气设施安全保护范围。
阶段义务
-/
def check_ef5ac17367ca_42 : Clause := .duty "自然资源、住房和城乡建设部门在审核新建、改建、扩建工程项目申请时" "" "告知建设单位项目施工涉及的燃气设施安全保护范围"
theorem rule_ef5ac17367ca_42 (f : Key → Fact) :
    evaluate check_ef5ac17367ca_42 f = .opposed ↔ Opposed check_ef5ac17367ca_42 f :=
  opposed_iff _ _
example : probes check_ef5ac17367ca_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第六十六条（节选）　供水、供电、供热、供气、通信、有线电视等单位对专业经营设施设备进行维修、养护、更新时，业主、物业服务人应当配合。
阶段义务
-/
def check_3a4804a65aff_66 : Clause := .duty "供水、供电、供热、供气、通信、有线电视等单位对专业经营设施设备进行维修、养护、更新时" "业主、物业服务人" "配合"
theorem rule_3a4804a65aff_66 (f : Key → Fact) :
    evaluate check_3a4804a65aff_66 f = .opposed ↔ Opposed check_3a4804a65aff_66 f :=
  opposed_iff _ _
example : probes check_3a4804a65aff_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第七十二条（节选）　应急维修工程竣工验收后，应当将使用住宅专项维修资金总额及业主分摊情况在物业管理区域内显著位置公示。
阶段义务
-/
def check_3a4804a65aff_72 : Clause := .duty "应急维修工程竣工验收后" "" "将使用住宅专项维修资金总额及业主分摊情况在物业管理区域内显著位置公示"
theorem rule_3a4804a65aff_72 (f : Key → Fact) :
    evaluate check_3a4804a65aff_72 f = .opposed ↔ Opposed check_3a4804a65aff_72 f :=
  opposed_iff _ _
example : probes check_3a4804a65aff_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第十四条（节选）　在地下埋设压力管道后，应当在地上设置明确标识。
阶段义务
-/
def check_9e1afc177b30_14 : Clause := .duty "在地下埋设压力管道后" "" "在地上设置明确标识"
theorem rule_9e1afc177b30_14 (f : Key → Fact) :
    evaluate check_9e1afc177b30_14 f = .opposed ↔ Opposed check_9e1afc177b30_14 f :=
  opposed_iff _ _
example : probes check_9e1afc177b30_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第十五条（节选）　建设施工单位在施工前，应当向所在地城建档案管理机构或者特种设备安全监督管理部门查明压力管网分布情况。
阶段义务
-/
def check_9e1afc177b30_15 : Clause := .duty "建设施工单位在施工前" "" "向所在地城建档案管理机构或者特种设备安全监督管理部门查明压力管网分布情况"
theorem rule_9e1afc177b30_15 (f : Key → Fact) :
    evaluate check_9e1afc177b30_15 f = .opposed ↔ Opposed check_9e1afc177b30_15 f :=
  opposed_iff _ _
example : probes check_9e1afc177b30_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第二十四条（节选）　新建电信线路确需跨越或者下穿公路、铁路、城市轨道、桥梁、隧道、耕地、林地、草原时，应当事先征得相关管理人或者使用人的同意。
阶段义务
-/
def check_4ec95f7c3ceb_24 : Clause := .duty "新建电信线路确需跨越或者下穿公路、铁路、城市轨道、桥梁、隧道、耕地、林地、草原时" "" "事先征得相关管理人或者使用人的同意"
theorem rule_4ec95f7c3ceb_24 (f : Key → Fact) :
    evaluate check_4ec95f7c3ceb_24 f = .opposed ↔ Opposed check_4ec95f7c3ceb_24 f :=
  opposed_iff _ _
example : probes check_4ec95f7c3ceb_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第二十二条（节选）　未经有关部门依照国家有关规定批准，任何单位和个人不得收购电力设施器材。
批准或同意等前提
-/
def check_cf1ce8b61574_22 : Clause := .ban "未经有关部门依照国家有关规定批准" "任何单位和个人" "收购电力设施器材"
theorem rule_cf1ce8b61574_22 (f : Key → Fact) :
    evaluate check_cf1ce8b61574_22 f = .opposed ↔ Opposed check_cf1ce8b61574_22 f :=
  opposed_iff _ _
example : probes check_cf1ce8b61574_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第二十五条（节选）　自然资源、农牧、林业和草原等有关部门在审批宅基地、建设用地、建设项目选址和植树造林时，应当避开已建的架空线路、电力电缆、输油管道、除灰管道等电力设施。
阶段义务
-/
def check_cf1ce8b61574_25 : Clause := .duty "自然资源、农牧、林业和草原等有关部门在审批宅基地、建设用地、建设项目选址和植树造林时" "" "避开已建的架空线路、电力电缆、输油管道、除灰管道等电力设施"
theorem rule_cf1ce8b61574_25 (f : Key → Fact) :
    evaluate check_cf1ce8b61574_25 f = .opposed ↔ Opposed check_cf1ce8b61574_25 f :=
  opposed_iff _ _
example : probes check_cf1ce8b61574_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第二十九条（节选）　架空电力线路穿过林区时，应当砍伐出通道。
阶段义务
-/
def check_cf1ce8b61574_29 : Clause := .duty "架空电力线路穿过林区时" "" "砍伐出通道"
theorem rule_cf1ce8b61574_29 (f : Key → Fact) :
    evaluate check_cf1ce8b61574_29 f = .opposed ↔ Opposed check_cf1ce8b61574_29 f :=
  opposed_iff _ _
example : probes check_cf1ce8b61574_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第三十九条（节选）　公安机关交通管理部门对电动自行车驾驶人违反道路交通安全法律、法规的行为实施行政处罚时，应当坚持处罚与教育相结合。
阶段义务
-/
def check_9139632c2e46_39 : Clause := .duty "公安机关交通管理部门对电动自行车驾驶人违反道路交通安全法律、法规的行为实施行政处罚时" "" "坚持处罚与教育相结合"
theorem rule_9139632c2e46_39 (f : Key → Fact) :
    evaluate check_9139632c2e46_39 f = .opposed ↔ Opposed check_9139632c2e46_39 f :=
  opposed_iff _ _
example : probes check_9139632c2e46_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第二十五条（节选）　矿业权人进行矿产资源勘查、开采作业前，应当依法办理建设项目核准（备案）、用地、生态环境、安全生产等方面相关手续。
阶段义务
-/
def check_4b2c6d067d90_25 : Clause := .duty "矿业权人进行矿产资源勘查、开采作业前" "" "依法办理建设项目核准（备案）、用地、生态环境、安全生产等方面相关手续"
theorem rule_4b2c6d067d90_25 (f : Key → Fact) :
    evaluate check_4b2c6d067d90_25 f = .opposed ↔ Opposed check_4b2c6d067d90_25 f :=
  opposed_iff _ _
example : probes check_4b2c6d067d90_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第四十三条（节选）　未经本级人民政府批准，任何单位和个人不得擅自动用政府粮食储备。
批准或同意等前提
-/
def check_feef28811da8_43 : Clause := .ban "未经本级人民政府批准" "任何单位和个人" "擅自动用政府粮食储备"
theorem rule_feef28811da8_43 (f : Key → Fact) :
    evaluate check_feef28811da8_43 f = .opposed ↔ Opposed check_feef28811da8_43 f :=
  opposed_iff _ _
example : probes check_feef28811da8_43 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第三十条（节选）　严重精神障碍患者出院时，精神卫生医疗机构应当将患者信息和管理建议转介至居住地社区卫生服务机构、苏木乡镇卫生院、嘎查村卫生室。
阶段义务
-/
def check_b498fa8ea938_30 : Clause := .duty "严重精神障碍患者出院时" "精神卫生医疗机构" "将患者信息和管理建议转介至居住地社区卫生服务机构、苏木乡镇卫生院、嘎查村卫生室"
theorem rule_b498fa8ea938_30 (f : Key → Fact) :
    evaluate check_b498fa8ea938_30 f = .opposed ↔ Opposed check_b498fa8ea938_30 f :=
  opposed_iff _ _
example : probes check_b498fa8ea938_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第九条（节选）　统计人员调离统计岗位时，必须按照调配衔接的原则办理手续。
阶段义务
-/
def check_1ff5b670963e_9 : Clause := .duty "统计人员调离统计岗位时" "" "按照调配衔接的原则办理手续"
theorem rule_1ff5b670963e_9 (f : Key → Fact) :
    evaluate check_1ff5b670963e_9 f = .opposed ↔ Opposed check_1ff5b670963e_9 f :=
  opposed_iff _ _
example : probes check_1ff5b670963e_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef
原文节选
第九条（节选）　自治区敬老活动宣传月期间，有关国家机关、社会团体、企业事业单位和其他组织应当开展形式多样的养老、孝老、敬老、助老主题活动。
阶段义务
-/
def check_bbafc62abd6b_9 : Clause := .duty "自治区敬老活动宣传月期间" "有关国家机关、社会团体、企业事业单位和其他组织" "开展形式多样的养老、孝老、敬老、助老主题活动"
theorem rule_bbafc62abd6b_9 (f : Key → Fact) :
    evaluate check_bbafc62abd6b_9 f = .opposed ↔ Opposed check_bbafc62abd6b_9 f :=
  opposed_iff _ _
example : probes check_bbafc62abd6b_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第十四条（节选）　在草原权属争议解决前，旗县级以上人民政府不得发放权属证书。
阶段禁止
-/
def check_0a9b6a3c3d84_14 : Clause := .ban "在草原权属争议解决前" "旗县级以上人民政府" "发放权属证书"
theorem rule_0a9b6a3c3d84_14 (f : Key → Fact) :
    evaluate check_0a9b6a3c3d84_14 f = .opposed ↔ Opposed check_0a9b6a3c3d84_14 f :=
  opposed_iff _ _
example : probes check_0a9b6a3c3d84_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第十五条（节选）　经批准的草原保护、建设、利用规划确需调整或者修改时，应当经原批准机关批准。
阶段义务
-/
def check_0a9b6a3c3d84_15 : Clause := .duty "经批准的草原保护、建设、利用规划确需调整或者修改时" "" "经原批准机关批准"
theorem rule_0a9b6a3c3d84_15 (f : Key → Fact) :
    evaluate check_0a9b6a3c3d84_15 f = .opposed ↔ Opposed check_0a9b6a3c3d84_15 f :=
  opposed_iff _ _
example : probes check_0a9b6a3c3d84_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第三十一条（节选）　划定口岸限定区域时，应当为解放军边防部队执勤人员和车辆留出巡逻路线。
阶段义务
-/
def check_bb974b80623e_31 : Clause := .duty "划定口岸限定区域时" "" "为解放军边防部队执勤人员和车辆留出巡逻路线"
theorem rule_bb974b80623e_31 (f : Key → Fact) :
    evaluate check_bb974b80623e_31 f = .opposed ↔ Opposed check_bb974b80623e_31 f :=
  opposed_iff _ _
example : probes check_bb974b80623e_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第三十九条（节选）　治理者完成治理任务后，应当向旗县级以上人民政府受理治理申请的行政主管部门提出验收申请。
阶段义务
-/
def check_25760ed43daa_39 : Clause := .duty "治理者完成治理任务后" "" "向旗县级以上人民政府受理治理申请的行政主管部门提出验收申请"
theorem rule_25760ed43daa_39 (f : Key → Fact) :
    evaluate check_25760ed43daa_39 f = .opposed ↔ Opposed check_25760ed43daa_39 f :=
  opposed_iff _ _
example : probes check_25760ed43daa_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第四十二条（节选）　地震灾害紧急救援队伍实施救援时，应当首先对倒塌建筑物、构筑物埋压人员进行紧急救援。
阶段义务
-/
def check_92768b507d8b_42 : Clause := .duty "地震灾害紧急救援队伍实施救援时" "" "首先对倒塌建筑物、构筑物埋压人员进行紧急救援"
theorem rule_92768b507d8b_42 (f : Key → Fact) :
    evaluate check_92768b507d8b_42 f = .opposed ↔ Opposed check_92768b507d8b_42 f :=
  opposed_iff _ _
example : probes check_92768b507d8b_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第四十三条（节选）　破坏性地震发生后，自治区人民政府应当及时组织对地震灾害损失进行调查评估。
阶段义务
-/
def check_92768b507d8b_43 : Clause := .duty "破坏性地震发生后" "自治区人民政府" "及时组织对地震灾害损失进行调查评估"
theorem rule_92768b507d8b_43 (f : Key → Fact) :
    evaluate check_92768b507d8b_43 f = .opposed ↔ Opposed check_92768b507d8b_43 f :=
  opposed_iff _ _
example : probes check_92768b507d8b_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第二十七条（节选）　旗县级以上人民政府审计部门在研究提出下一年度审计监督重点内容和重点项目时，应当征求本级人民代表大会常务委员会预算工作机构的意见。
阶段义务
-/
def check_2d1d29bf5950_27 : Clause := .duty "旗县级以上人民政府审计部门在研究提出下一年度审计监督重点内容和重点项目时" "" "征求本级人民代表大会常务委员会预算工作机构的意见"
theorem rule_2d1d29bf5950_27 (f : Key → Fact) :
    evaluate check_2d1d29bf5950_27 f = .opposed ↔ Opposed check_2d1d29bf5950_27 f :=
  opposed_iff _ _
example : probes check_2d1d29bf5950_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第十四条（节选）　各部门、各单位在申报项目和编制预算时，应当按照有关规定合理设置整体绩效目标、政策绩效目标、项目绩效目标。
阶段义务
-/
def check_dab818efd14d_14 : Clause := .duty "各部门、各单位在申报项目和编制预算时" "" "按照有关规定合理设置整体绩效目标、政策绩效目标、项目绩效目标"
theorem rule_dab818efd14d_14 (f : Key → Fact) :
    evaluate check_dab818efd14d_14 f = .opposed ↔ Opposed check_dab818efd14d_14 f :=
  opposed_iff _ _
example : probes check_dab818efd14d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第十七条（节选）　旗县级以上人民政府财政部门在预算批复、预算下达、预算调整调剂时，应当同步批复下达绩效目标。
阶段义务
-/
def check_dab818efd14d_17 : Clause := .duty "旗县级以上人民政府财政部门在预算批复、预算下达、预算调整调剂时" "" "同步批复下达绩效目标"
theorem rule_dab818efd14d_17 (f : Key → Fact) :
    evaluate check_dab818efd14d_17 f = .opposed ↔ Opposed check_dab818efd14d_17 f :=
  opposed_iff _ _
example : probes check_dab818efd14d_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第十八条（节选）　绩效目标批复后，不得擅自调整。
阶段禁止
-/
def check_dab818efd14d_18 : Clause := .ban "绩效目标批复后" "" "擅自调整"
theorem rule_dab818efd14d_18 (f : Key → Fact) :
    evaluate check_dab818efd14d_18 f = .opposed ↔ Opposed check_dab818efd14d_18 f :=
  opposed_iff _ _
example : probes check_dab818efd14d_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第二十二条（节选）　旗县级人民政府食品安全监督管理等部门核实食品从业人员健康证明信息时，承担健康检查的医疗卫生机构应当予以配合。
阶段义务
-/
def check_0c1b0e5c5225_22 : Clause := .duty "旗县级人民政府食品安全监督管理等部门核实食品从业人员健康证明信息时" "承担健康检查的医疗卫生机构" "予以配合"
theorem rule_0c1b0e5c5225_22 (f : Key → Fact) :
    evaluate check_0c1b0e5c5225_22 f = .opposed ↔ Opposed check_0c1b0e5c5225_22 f :=
  opposed_iff _ _
example : probes check_0c1b0e5c5225_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第十七条（节选）　高速公路建设项目竣工验收后，高速公路建设项目法人应当依法向盟行政公署、设区的市以上人民政府交通运输主管部门移交建设项目档案资料。
阶段义务
-/
def check_3e52f676acb8_17 : Clause := .duty "高速公路建设项目竣工验收后" "高速公路建设项目法人" "依法向盟行政公署、设区的市以上人民政府交通运输主管部门移交建设项目档案资料"
theorem rule_3e52f676acb8_17 (f : Key → Fact) :
    evaluate check_3e52f676acb8_17 f = .opposed ↔ Opposed check_3e52f676acb8_17 f :=
  opposed_iff _ _
example : probes check_3e52f676acb8_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第五十一条（节选）　接到车辆求助信息后，高速公路经营者应当调度指挥就近的救援车辆和人员及时赶赴现场施救。
阶段义务
-/
def check_3e52f676acb8_51 : Clause := .duty "接到车辆求助信息后" "高速公路经营者" "调度指挥就近的救援车辆和人员及时赶赴现场施救"
theorem rule_3e52f676acb8_51 (f : Key → Fact) :
    evaluate check_3e52f676acb8_51 f = .opposed ↔ Opposed check_3e52f676acb8_51 f :=
  opposed_iff _ _
example : probes check_3e52f676acb8_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
