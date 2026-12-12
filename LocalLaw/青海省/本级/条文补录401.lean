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

/- 《青海省人大常委会关于预算审查前听取省人大代表和社会各界意见建议的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801801142fb
原文节选
第六条（节选）　省人民政府财政部门应当认真研究预算草案初步审查意见，并在规定时限内将处理情况报告省人大财经委。
并列义务
-/
def check_534bc7be58d3_6 : Clause := .both "省人民政府财政部门" "认真研究预算草案初步审查意见" "在规定时限内将处理情况报告省人大财经委"
theorem rule_534bc7be58d3_6 (f : Key → Fact) :
    evaluate check_534bc7be58d3_6 f = .opposed ↔ Opposed check_534bc7be58d3_6 f :=
  opposed_iff _ _
example : probes check_534bc7be58d3_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第十四条（节选）　确需调整或者变更的，应当按照原审批程序重新报批。
条件义务
-/
def check_ca7e241896f9_14 : Clause := .duty "确需调整或者变更的" "" "按照原审批程序重新报批"
theorem rule_ca7e241896f9_14 (f : Key → Fact) :
    evaluate check_ca7e241896f9_14 f = .opposed ↔ Opposed check_ca7e241896f9_14 f :=
  opposed_iff _ _
example : probes check_ca7e241896f9_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第二十一条（节选）　因实施青海湖景区规划对公民、法人或者其他组织造成财产损失的，应当依法给予补偿。
条件义务
-/
def check_ca7e241896f9_21 : Clause := .duty "因实施青海湖景区规划对公民、法人或者其他组织造成财产损失的" "" "依法给予补偿"
theorem rule_ca7e241896f9_21 (f : Key → Fact) :
    evaluate check_ca7e241896f9_21 f = .opposed ↔ Opposed check_ca7e241896f9_21 f :=
  opposed_iff _ _
example : probes check_ca7e241896f9_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第九条（节选）　省和州、县人民政府应当将青海湖流域自然资源和环境保护、生态建设纳入国民经济和社会发展计划，并组织实施。
并列义务
-/
def check_4ca40e61779d_9 : Clause := .both "省和州、县人民政府" "将青海湖流域自然资源和环境保护、生态建设纳入国民经济和社会发展计划" "组织实施"
theorem rule_4ca40e61779d_9 (f : Key → Fact) :
    evaluate check_4ca40e61779d_9 f = .opposed ↔ Opposed check_4ca40e61779d_9 f :=
  opposed_iff _ _
example : probes check_4ca40e61779d_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第二十四条（节选）　因科学研究、驯养繁殖等特殊情况需要猎捕的，必须依照有关法律、法规规定报有关行政管理部门批准。
条件义务
-/
def check_4ca40e61779d_24 : Clause := .duty "因科学研究、驯养繁殖等特殊情况需要猎捕的" "" "依照有关法律、法规规定报有关行政管理部门批准"
theorem rule_4ca40e61779d_24 (f : Key → Fact) :
    evaluate check_4ca40e61779d_24 f = .opposed ↔ Opposed check_4ca40e61779d_24 f :=
  opposed_iff _ _
example : probes check_4ca40e61779d_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文节选
第二十二条（节选）　中药材经营者应当建立进货查验和购销记录制度，并标明中药材产地。
并列义务
-/
def check_2856aecad94c_22 : Clause := .both "中药材经营者" "建立进货查验和购销记录制度" "标明中药材产地"
theorem rule_2856aecad94c_22 (f : Key → Fact) :
    evaluate check_2856aecad94c_22 f = .opposed ↔ Opposed check_2856aecad94c_22 f :=
  opposed_iff _ _
example : probes check_2856aecad94c_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第二十九条（节选）　主任会议决定不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_e847b4816944_29 : Clause := .duty "主任会议决定不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_e847b4816944_29 (f : Key → Fact) :
    evaluate check_e847b4816944_29 f = .opposed ↔ Opposed check_e847b4816944_29 f :=
  opposed_iff _ _
example : probes check_e847b4816944_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第三十七条（节选）　法制委员会对有关专门委员会的审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_e847b4816944_37 : Clause := .duty "法制委员会对有关专门委员会的审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_e847b4816944_37 (f : Key → Fact) :
    evaluate check_e847b4816944_37 f = .opposed ↔ Opposed check_e847b4816944_37 f :=
  opposed_iff _ _
example : probes check_e847b4816944_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第五十六条（节选）　对不违背上述原则和规定的，应当予以批准。
条件义务
-/
def check_e847b4816944_56 : Clause := .duty "对不违背上述原则和规定的" "" "予以批准"
theorem rule_e847b4816944_56 (f : Key → Fact) :
    evaluate check_e847b4816944_56 f = .opposed ↔ Opposed check_e847b4816944_56 f :=
  opposed_iff _ _
example : probes check_e847b4816944_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第六十五条（节选）　修改地方性法规的，应当提交修改前后的对照文本。
条件义务
-/
def check_e847b4816944_65 : Clause := .duty "修改地方性法规的" "" "提交修改前后的对照文本"
theorem rule_e847b4816944_65 (f : Key → Fact) :
    evaluate check_e847b4816944_65 f = .opposed ↔ Opposed check_e847b4816944_65 f :=
  opposed_iff _ _
example : probes check_e847b4816944_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第六十六条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_e847b4816944_66 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_e847b4816944_66 (f : Key → Fact) :
    evaluate check_e847b4816944_66 f = .opposed ↔ Opposed check_e847b4816944_66 f :=
  opposed_iff _ _
example : probes check_e847b4816944_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第四十四条（节选）　在专门委员会会议上答复的，专门委员会应当向常务委员会或者主任会议提出报告。
条件义务
-/
def check_e2000a668a9f_44 : Clause := .duty "在专门委员会会议上答复的" "专门委员会" "向常务委员会或者主任会议提出报告"
theorem rule_e2000a668a9f_44 (f : Key → Fact) :
    evaluate check_e2000a668a9f_44 f = .opposed ↔ Opposed check_e2000a668a9f_44 f :=
  opposed_iff _ _
example : probes check_e2000a668a9f_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第十九条（节选）　因病或者其他特殊原因不能列席的，应当参照代表请假规定执行。
条件义务
-/
def check_b84ce2eb02a2_19 : Clause := .duty "因病或者其他特殊原因不能列席的" "" "参照代表请假规定执行"
theorem rule_b84ce2eb02a2_19 (f : Key → Fact) :
    evaluate check_b84ce2eb02a2_19 f = .opposed ↔ Opposed check_b84ce2eb02a2_19 f :=
  opposed_iff _ _
example : probes check_b84ce2eb02a2_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第三十二条（节选）　有关机关、组织应当认真研究办理代表建议、批评和意见，并自交办之日起三个月内答复。
并列义务
-/
def check_b84ce2eb02a2_32 : Clause := .both "有关机关、组织" "认真研究办理代表建议、批评和意见" "自交办之日起三个月内答复"
theorem rule_b84ce2eb02a2_32 (f : Key → Fact) :
    evaluate check_b84ce2eb02a2_32 f = .opposed ↔ Opposed check_b84ce2eb02a2_32 f :=
  opposed_iff _ _
example : probes check_b84ce2eb02a2_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第四十六条（节选）　省人民代表大会常务委员会决定接受辞职的，应当报省人民代表大会下次会议备案。
条件义务
-/
def check_b84ce2eb02a2_46 : Clause := .duty "省人民代表大会常务委员会决定接受辞职的" "" "报省人民代表大会下次会议备案"
theorem rule_b84ce2eb02a2_46 (f : Key → Fact) :
    evaluate check_b84ce2eb02a2_46 f = .opposed ↔ Opposed check_b84ce2eb02a2_46 f :=
  opposed_iff _ _
example : probes check_b84ce2eb02a2_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第五十三条（节选）　在省人民代表大会专门委员会会议上答复的，有关的专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_b84ce2eb02a2_53 : Clause := .duty "在省人民代表大会专门委员会会议上答复的" "有关的专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_b84ce2eb02a2_53 (f : Key → Fact) :
    evaluate check_b84ce2eb02a2_53 f = .opposed ↔ Opposed check_b84ce2eb02a2_53 f :=
  opposed_iff _ _
example : probes check_b84ce2eb02a2_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第五十八条（节选）　提供情况和材料的公民要求对情况、材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_b84ce2eb02a2_58 : Clause := .duty "提供情况和材料的公民要求对情况、材料来源保密的" "调查委员会" "予以保密"
theorem rule_b84ce2eb02a2_58 (f : Key → Fact) :
    evaluate check_b84ce2eb02a2_58 f = .opposed ↔ Opposed check_b84ce2eb02a2_58 f :=
  opposed_iff _ _
example : probes check_b84ce2eb02a2_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第二十二条（节选）　当事人对有关调解人员提出回避要求的，人民调解委员会应当另行指派他人调解。
条件义务
-/
def check_b40bb51e2733_22 : Clause := .duty "当事人对有关调解人员提出回避要求的" "人民调解委员会" "另行指派他人调解"
theorem rule_b40bb51e2733_22 (f : Key → Fact) :
    evaluate check_b40bb51e2733_22 f = .opposed ↔ Opposed check_b40bb51e2733_22 f :=
  opposed_iff _ _
example : probes check_b40bb51e2733_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第二十八条（节选）　经延长时限仍不能调结的，应当告知当事人申请相关部门处理。
条件义务
-/
def check_b40bb51e2733_28 : Clause := .duty "经延长时限仍不能调结的" "" "告知当事人申请相关部门处理"
theorem rule_b40bb51e2733_28 (f : Key → Fact) :
    evaluate check_b40bb51e2733_28 f = .opposed ↔ Opposed check_b40bb51e2733_28 f :=
  opposed_iff _ _
example : probes check_b40bb51e2733_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第二十九条（节选）　经人民调解委员会调解的有民事权利义务内容的纠纷或者当事人要求制作书面调解协议的，应当按照国家规定的文书格式制作调解协议书。
条件义务
-/
def check_b40bb51e2733_29 : Clause := .duty "经人民调解委员会调解的有民事权利义务内容的纠纷或者当事人要求制作书面调解协议的" "" "按照国家规定的文书格式制作调解协议书"
theorem rule_b40bb51e2733_29 (f : Key → Fact) :
    evaluate check_b40bb51e2733_29 f = .opposed ↔ Opposed check_b40bb51e2733_29 f :=
  opposed_iff _ _
example : probes check_b40bb51e2733_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第九条（节选）　法定代表人因故不能参加协商的，应当书面委托本企业其他管理人员代理。
条件义务
-/
def check_2e4dd505878b_9 : Clause := .duty "法定代表人因故不能参加协商的" "" "书面委托本企业其他管理人员代理"
theorem rule_2e4dd505878b_9 (f : Key → Fact) :
    evaluate check_2e4dd505878b_9 f = .opposed ↔ Opposed check_2e4dd505878b_9 f :=
  opposed_iff _ _
example : probes check_2e4dd505878b_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第十二条（节选）　职工代表大会审议、决定的事项需要变更的，应当提请职工代表大会按照规定程序重新审议、决定。
条件义务
-/
def check_33061315807e_12 : Clause := .duty "职工代表大会审议、决定的事项需要变更的" "" "提请职工代表大会按照规定程序重新审议、决定"
theorem rule_33061315807e_12 (f : Key → Fact) :
    evaluate check_33061315807e_12 f = .opposed ↔ Opposed check_33061315807e_12 f :=
  opposed_iff _ _
example : probes check_33061315807e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第四十七条（节选）　未经法制审核或者审核未通过的，不得作出重大行政执法决定。
条件禁止
-/
def check_b0874dab98fa_47 : Clause := .ban "未经法制审核或者审核未通过的" "" "作出重大行政执法决定"
theorem rule_b0874dab98fa_47 (f : Key → Fact) :
    evaluate check_b0874dab98fa_47 f = .opposed ↔ Opposed check_b0874dab98fa_47 f :=
  opposed_iff _ _
example : probes check_b0874dab98fa_47 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第四十九条（节选）　对市场主体的违法行为依法不予行政处罚的，行政执法机关应当对其进行教育。
条件义务
-/
def check_b0874dab98fa_49 : Clause := .duty "对市场主体的违法行为依法不予行政处罚的" "行政执法机关" "对其进行教育"
theorem rule_b0874dab98fa_49 (f : Key → Fact) :
    evaluate check_b0874dab98fa_49 f = .opposed ↔ Opposed check_b0874dab98fa_49 f :=
  opposed_iff _ _
example : probes check_b0874dab98fa_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文节选
第二十七条（节选）　因举办赛事、设施维护、公共卫生事件等特殊情况需要暂时停止开放的，应当提前向社会公告。
条件义务
-/
def check_525242599ec7_27 : Clause := .duty "因举办赛事、设施维护、公共卫生事件等特殊情况需要暂时停止开放的" "" "提前向社会公告"
theorem rule_525242599ec7_27 (f : Key → Fact) :
    evaluate check_525242599ec7_27 f = .opposed ↔ Opposed check_525242599ec7_27 f :=
  opposed_iff _ _
example : probes check_525242599ec7_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文节选
第十五条（节选）　不符合要求的，应当告知信息提供主体在七个工作日内重新报送。
条件义务
-/
def check_5798ff94b3e4_15 : Clause := .duty "不符合要求的" "" "告知信息提供主体在七个工作日内重新报送"
theorem rule_5798ff94b3e4_15 (f : Key → Fact) :
    evaluate check_5798ff94b3e4_15 f = .opposed ↔ Opposed check_5798ff94b3e4_15 f :=
  opposed_iff _ _
example : probes check_5798ff94b3e4_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文节选
第十九条（节选）　自然人查询自身非公开公共信用信息的，应当出具有效身份证件。
条件义务
-/
def check_5798ff94b3e4_19 : Clause := .duty "自然人查询自身非公开公共信用信息的" "" "出具有效身份证件"
theorem rule_5798ff94b3e4_19 (f : Key → Fact) :
    evaluate check_5798ff94b3e4_19 f = .opposed ↔ Opposed check_5798ff94b3e4_19 f :=
  opposed_iff _ _
example : probes check_5798ff94b3e4_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第三十八条（节选）　受理投诉、举报、控告的机关应当及时查处，并按照有关规定将查处结果告知投诉人、举报人、控告人。
并列义务
-/
def check_8259e09b21f0_38 : Clause := .both "受理投诉、举报、控告的机关" "及时查处" "按照有关规定将查处结果告知投诉人、举报人、控告人"
theorem rule_8259e09b21f0_38 (f : Key → Fact) :
    evaluate check_8259e09b21f0_38 f = .opposed ↔ Opposed check_8259e09b21f0_38 f :=
  opposed_iff _ _
example : probes check_8259e09b21f0_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第十七条（节选）　公安机关交通管理等部门需要增设或者变更公路交通标志的，应当征求所在辖区交通运输主管部门及其所属的交通运输综合行政执法机构的意见。
条件义务
-/
def check_15f3f914075c_17 : Clause := .duty "公安机关交通管理等部门需要增设或者变更公路交通标志的" "" "征求所在辖区交通运输主管部门及其所属的交通运输综合行政执法机构的意见"
theorem rule_15f3f914075c_17 (f : Key → Fact) :
    evaluate check_15f3f914075c_17 f = .opposed ↔ Opposed check_15f3f914075c_17 f :=
  opposed_iff _ _
example : probes check_15f3f914075c_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第十八条（节选）　对不符合公路工程技术标准的，应当在交通运输主管部门及其所属的交通运输综合行政执法机构规定的期限内达到标准或者封闭。
条件义务
-/
def check_15f3f914075c_18 : Clause := .duty "对不符合公路工程技术标准的" "" "在交通运输主管部门及其所属的交通运输综合行政执法机构规定的期限内达到标准或者封闭"
theorem rule_15f3f914075c_18 (f : Key → Fact) :
    evaluate check_15f3f914075c_18 f = .opposed ↔ Opposed check_15f3f914075c_18 f :=
  opposed_iff _ _
example : probes check_15f3f914075c_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第二十条（节选）　车辆装载物易掉落、遗洒或者飘散的，应当采取厢式密闭等有效防护措施方可在公路上行驶。
条件义务
-/
def check_15f3f914075c_20 : Clause := .duty "车辆装载物易掉落、遗洒或者飘散的" "" "采取厢式密闭等有效防护措施方可在公路上行驶"
theorem rule_15f3f914075c_20 (f : Key → Fact) :
    evaluate check_15f3f914075c_20 f = .opposed ↔ Opposed check_15f3f914075c_20 f :=
  opposed_iff _ _
example : probes check_15f3f914075c_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第三十四条（节选）　承运人需要固定超限检测站协助卸载或者保管货物的，应当签订保管合同并支付劳务或者保管费用。
条件义务
-/
def check_15f3f914075c_34 : Clause := .duty "承运人需要固定超限检测站协助卸载或者保管货物的" "" "签订保管合同并支付劳务或者保管费用"
theorem rule_15f3f914075c_34 (f : Key → Fact) :
    evaluate check_15f3f914075c_34 f = .opposed ↔ Opposed check_15f3f914075c_34 f :=
  opposed_iff _ _
example : probes check_15f3f914075c_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第四十条（节选）　发现未经批准进行危险作业的，交通运输主管部门及其所属的交通运输综合行政执法机构应当责令责任人立即停止违法行为。
条件义务
-/
def check_15f3f914075c_40 : Clause := .duty "发现未经批准进行危险作业的" "交通运输主管部门及其所属的交通运输综合行政执法机构" "责令责任人立即停止违法行为"
theorem rule_15f3f914075c_40 (f : Key → Fact) :
    evaluate check_15f3f914075c_40 f = .opposed ↔ Opposed check_15f3f914075c_40 f :=
  opposed_iff _ _
example : probes check_15f3f914075c_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第二十一条（节选）　经检测维修质量不合格的，应当免费重新修理。
条件义务
-/
def check_1da674b2f354_21 : Clause := .duty "经检测维修质量不合格的" "" "免费重新修理"
theorem rule_1da674b2f354_21 (f : Key → Fact) :
    evaluate check_1da674b2f354_21 f = .opposed ↔ Opposed check_1da674b2f354_21 f :=
  opposed_iff _ _
example : probes check_1da674b2f354_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第二十七条（节选）　未经检验、审验或者检验、审验不合格的，不得使用或者驾驶、操作。
条件禁止
-/
def check_1da674b2f354_27 : Clause := .ban "未经检验、审验或者检验、审验不合格的" "" "使用或者驾驶、操作"
theorem rule_1da674b2f354_27 (f : Key → Fact) :
    evaluate check_1da674b2f354_27 f = .opposed ↔ Opposed check_1da674b2f354_27 f :=
  opposed_iff _ _
example : probes check_1da674b2f354_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省包虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b09001663f6
原文节选
第十三条（节选）　包虫病流行区的市（州）、县（市、区）人民政府教育主管部门应当组织各级各类学校对学生进行包虫病防治知识教育，并引导学生向家庭传播防治知识。
并列义务
-/
def check_98067b9f4748_13 : Clause := .both "包虫病流行区的市（州）、县（市、区）人民政府教育主管部门" "组织各级各类学校对学生进行包虫病防治知识教育" "引导学生向家庭传播防治知识"
theorem rule_98067b9f4748_13 (f : Key → Fact) :
    evaluate check_98067b9f4748_13 f = .opposed ↔ Opposed check_98067b9f4748_13 f :=
  opposed_iff _ _
example : probes check_98067b9f4748_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文节选
第十九条（节选）　代表建议内容不属于本级国家机关职权范围的，应当转交有关机关或者组织研究处理并告知代表。
条件义务
-/
def check_19b73bc83fbb_19 : Clause := .duty "代表建议内容不属于本级国家机关职权范围的" "" "转交有关机关或者组织研究处理并告知代表"
theorem rule_19b73bc83fbb_19 (f : Key → Fact) :
    evaluate check_19b73bc83fbb_19 f = .opposed ↔ Opposed check_19b73bc83fbb_19 f :=
  opposed_iff _ _
example : probes check_19b73bc83fbb_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第四条（节选）　未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者遭受家庭暴力的，应当给予特殊保护。
条件义务
-/
def check_a22419e101fd_4 : Clause := .duty "未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者遭受家庭暴力的" "" "给予特殊保护"
theorem rule_a22419e101fd_4 (f : Key → Fact) :
    evaluate check_a22419e101fd_4 f = .opposed ↔ Opposed check_a22419e101fd_4 f :=
  opposed_iff _ _
example : probes check_a22419e101fd_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第十七条（节选）　其他密切接触未成年人的单位及其工作人员在工作中发现未成年人遭受或者疑似遭受家庭暴力的，应当及时向公安机关报案。
条件义务
-/
def check_a22419e101fd_17 : Clause := .duty "其他密切接触未成年人的单位及其工作人员在工作中发现未成年人遭受或者疑似遭受家庭暴力的" "" "及时向公安机关报案"
theorem rule_a22419e101fd_17 (f : Key → Fact) :
    evaluate check_a22419e101fd_17 f = .opposed ↔ Opposed check_a22419e101fd_17 f :=
  opposed_iff _ _
example : probes check_a22419e101fd_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第十九条（节选）　司法鉴定机构变更原登记事项的，应当通过所在地设区的市、自治州人民政府司法行政部门向省人民政府司法行政部门申请变更登记。
条件义务
-/
def check_10e746c3e530_19 : Clause := .duty "司法鉴定机构变更原登记事项的" "" "通过所在地设区的市、自治州人民政府司法行政部门向省人民政府司法行政部门申请变更登记"
theorem rule_10e746c3e530_19 (f : Key → Fact) :
    evaluate check_10e746c3e530_19 f = .opposed ↔ Opposed check_10e746c3e530_19 f :=
  opposed_iff _ _
example : probes check_10e746c3e530_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第二十七条（节选）　备案登记的司法鉴定机构、司法鉴定人备案登记情况发生变化的，主管机关应当及时书面告知省人民政府司法行政部门。
条件义务
-/
def check_10e746c3e530_27 : Clause := .duty "备案登记的司法鉴定机构、司法鉴定人备案登记情况发生变化的" "主管机关" "及时书面告知省人民政府司法行政部门"
theorem rule_10e746c3e530_27 (f : Key → Fact) :
    evaluate check_10e746c3e530_27 f = .opposed ↔ Opposed check_10e746c3e530_27 f :=
  opposed_iff _ _
example : probes check_10e746c3e530_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第二十八条（节选）　诉讼活动中需要进行司法鉴定的，办案机关应当委托司法行政部门编入名册中的司法鉴定机构和司法鉴定人鉴定。
条件义务
-/
def check_10e746c3e530_28 : Clause := .duty "诉讼活动中需要进行司法鉴定的" "办案机关" "委托司法行政部门编入名册中的司法鉴定机构和司法鉴定人鉴定"
theorem rule_10e746c3e530_28 (f : Key → Fact) :
    evaluate check_10e746c3e530_28 f = .opposed ↔ Opposed check_10e746c3e530_28 f :=
  opposed_iff _ _
example : probes check_10e746c3e530_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第四十一条（节选）　司法鉴定人经人民法院依法通知出庭作证的，应当出庭作证。
条件义务
-/
def check_10e746c3e530_41 : Clause := .duty "司法鉴定人经人民法院依法通知出庭作证的" "" "出庭作证"
theorem rule_10e746c3e530_41 (f : Key → Fact) :
    evaluate check_10e746c3e530_41 f = .opposed ↔ Opposed check_10e746c3e530_41 f :=
  opposed_iff _ _
example : probes check_10e746c3e530_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第五十四条（节选）　司法鉴定机构不是法人的，设立司法鉴定机构的法人或者其他组织应当承担连带责任。
条件义务
-/
def check_10e746c3e530_54 : Clause := .duty "司法鉴定机构不是法人的" "设立司法鉴定机构的法人或者其他组织" "承担连带责任"
theorem rule_10e746c3e530_54 (f : Key → Fact) :
    evaluate check_10e746c3e530_54 f = .opposed ↔ Opposed check_10e746c3e530_54 f :=
  opposed_iff _ _
example : probes check_10e746c3e530_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第三十四条（节选）　制定机关同意对规范性文件予以修改或者废止的，应当提出书面处理计划。
条件义务
-/
def check_b29b9a103b77_34 : Clause := .duty "制定机关同意对规范性文件予以修改或者废止的" "" "提出书面处理计划"
theorem rule_b29b9a103b77_34 (f : Key → Fact) :
    evaluate check_b29b9a103b77_34 f = .opposed ↔ Opposed check_b29b9a103b77_34 f :=
  opposed_iff _ _
example : probes check_b29b9a103b77_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第四十二条（节选）　对移送的规范性文件开展审查的，备案审查工作机构应当及时将存在问题的规范性文件的审查结果反馈制定机关和移送机关。
条件义务
-/
def check_b29b9a103b77_42 : Clause := .duty "对移送的规范性文件开展审查的" "备案审查工作机构" "及时将存在问题的规范性文件的审查结果反馈制定机关和移送机关"
theorem rule_b29b9a103b77_42 (f : Key → Fact) :
    evaluate check_b29b9a103b77_42 f = .opposed ↔ Opposed check_b29b9a103b77_42 f :=
  opposed_iff _ _
example : probes check_b29b9a103b77_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c019071327f8d2570
原文节选
第十一条（节选）　对不符合国土空间用途管制要求的，县级以上人民政府自然资源主管部门不得办理规划许可。
条件禁止
-/
def check_725980c6b219_11 : Clause := .ban "对不符合国土空间用途管制要求的" "县级以上人民政府自然资源主管部门" "办理规划许可"
theorem rule_725980c6b219_11 (f : Key → Fact) :
    evaluate check_725980c6b219_11 f = .opposed ↔ Opposed check_725980c6b219_11 f :=
  opposed_iff _ _
example : probes check_725980c6b219_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第六条（节选）　房屋征收部门应当监督房屋征收实施单位在委托范围内实施的房屋征收与补偿行为，并对其行为后果承担法律责任。
并列义务
-/
def check_4379b9a28128_6 : Clause := .both "房屋征收部门" "监督房屋征收实施单位在委托范围内实施的房屋征收与补偿行为" "对其行为后果承担法律责任"
theorem rule_4379b9a28128_6 (f : Key → Fact) :
    evaluate check_4379b9a28128_6 f = .opposed ↔ Opposed check_4379b9a28128_6 f :=
  opposed_iff _ _
example : probes check_4379b9a28128_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第十八条（节选）　房屋征收决定涉及被征收人数量较多的，应当经政府常务会议讨论决定。
条件义务
-/
def check_4379b9a28128_18 : Clause := .duty "房屋征收决定涉及被征收人数量较多的" "" "经政府常务会议讨论决定"
theorem rule_4379b9a28128_18 (f : Key → Fact) :
    evaluate check_4379b9a28128_18 f = .opposed ↔ Opposed check_4379b9a28128_18 f :=
  opposed_iff _ _
example : probes check_4379b9a28128_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第三十四条（节选）　被征收人符合住房保障条件的，作出房屋征收决定的市、县级人民政府应当优先给予住房保障。
条件义务
-/
def check_4379b9a28128_34 : Clause := .duty "被征收人符合住房保障条件的" "作出房屋征收决定的市、县级人民政府" "优先给予住房保障"
theorem rule_4379b9a28128_34 (f : Key → Fact) :
    evaluate check_4379b9a28128_34 f = .opposed ↔ Opposed check_4379b9a28128_34 f :=
  opposed_iff _ _
example : probes check_4379b9a28128_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第三十五条（节选）　征收房屋造成搬迁的，房屋征收部门应当向被征收人支付搬迁费。
条件义务
-/
def check_4379b9a28128_35 : Clause := .duty "征收房屋造成搬迁的" "房屋征收部门" "向被征收人支付搬迁费"
theorem rule_4379b9a28128_35 (f : Key → Fact) :
    evaluate check_4379b9a28128_35 f = .opposed ↔ Opposed check_4379b9a28128_35 f :=
  opposed_iff _ _
example : probes check_4379b9a28128_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第三十三条（节选）　对个别确实难以达成征地补偿安置协议的，设区的市、县级人民政府应当在申请征收土地时如实说明。
条件义务
-/
def check_97e01ac587f5_33 : Clause := .duty "对个别确实难以达成征地补偿安置协议的" "设区的市、县级人民政府" "在申请征收土地时如实说明"
theorem rule_97e01ac587f5_33 (f : Key → Fact) :
    evaluate check_97e01ac587f5_33 f = .opposed ↔ Opposed check_97e01ac587f5_33 f :=
  opposed_iff _ _
example : probes check_97e01ac587f5_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第三十四条（节选）　有关费用未足额到位的，不得批准征收土地。
条件禁止
-/
def check_97e01ac587f5_34 : Clause := .ban "有关费用未足额到位的" "" "批准征收土地"
theorem rule_97e01ac587f5_34 (f : Key → Fact) :
    evaluate check_97e01ac587f5_34 f = .opposed ↔ Opposed check_97e01ac587f5_34 f :=
  opposed_iff _ _
example : probes check_97e01ac587f5_34 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第四十九条（节选）　涉及占用农用地或者未利用地的，应当依法办理用地审批手续。
条件义务
-/
def check_97e01ac587f5_49 : Clause := .duty "涉及占用农用地或者未利用地的" "" "依法办理用地审批手续"
theorem rule_97e01ac587f5_49 (f : Key → Fact) :
    evaluate check_97e01ac587f5_49 f = .opposed ↔ Opposed check_97e01ac587f5_49 f :=
  opposed_iff _ _
example : probes check_97e01ac587f5_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第十条（节选）　省人民政府生态环境主管部门应当定期组织有关部门、行业协会、专家对本省制定的大气环境质量标准和大气污染物排放标准执行情况进行评估，并根据评估结果适时修订。
并列义务
-/
def check_938f4dc14bcd_10 : Clause := .both "省人民政府生态环境主管部门" "定期组织有关部门、行业协会、专家对本省制定的大气环境质量标准和大气污染物排放标准执行情况进行评估" "根据评估结果适时修订"
theorem rule_938f4dc14bcd_10 (f : Key → Fact) :
    evaluate check_938f4dc14bcd_10 f = .opposed ↔ Opposed check_938f4dc14bcd_10 f :=
  opposed_iff _ _
example : probes check_938f4dc14bcd_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第十六条（节选）　未取得排污许可证的，不得排放污染物。
条件禁止
-/
def check_938f4dc14bcd_16 : Clause := .ban "未取得排污许可证的" "" "排放污染物"
theorem rule_938f4dc14bcd_16 (f : Key → Fact) :
    evaluate check_938f4dc14bcd_16 f = .opposed ↔ Opposed check_938f4dc14bcd_16 f :=
  opposed_iff _ _
example : probes check_938f4dc14bcd_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第五十五条（节选）　造成人员伤害需要抢救治疗的，生产经营单位应当支付医疗救治费。
条件义务
-/
def check_4a0c77326696_55 : Clause := .duty "造成人员伤害需要抢救治疗的" "生产经营单位" "支付医疗救治费"
theorem rule_4a0c77326696_55 (f : Key → Fact) :
    evaluate check_4a0c77326696_55 f = .opposed ↔ Opposed check_4a0c77326696_55 f :=
  opposed_iff _ _
example : probes check_4a0c77326696_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第三十四条（节选）　未取得或者已丧失宗教教职人员资格的，不得以宗教教职人员身份从事活动。
条件禁止
-/
def check_f3c20823b84a_34 : Clause := .ban "未取得或者已丧失宗教教职人员资格的" "" "以宗教教职人员身份从事活动"
theorem rule_f3c20823b84a_34 (f : Key → Fact) :
    evaluate check_f3c20823b84a_34 f = .opposed ↔ Opposed check_f3c20823b84a_34 f :=
  opposed_iff _ _
example : probes check_f3c20823b84a_34 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文节选
第十八条（节选）　经检验、鉴定符合产品质量要求或者产品生产者、销售者能够证明其产品质量不属于质量违法的，应当立即解除查封、扣押。
条件义务
-/
def check_21f017c20b8f_18 : Clause := .duty "经检验、鉴定符合产品质量要求或者产品生产者、销售者能够证明其产品质量不属于质量违法的" "" "立即解除查封、扣押"
theorem rule_21f017c20b8f_18 (f : Key → Fact) :
    evaluate check_21f017c20b8f_18 f = .opposed ↔ Opposed check_21f017c20b8f_18 f :=
  opposed_iff _ _
example : probes check_21f017c20b8f_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943af66f9e3e19
原文节选
第七条（节选）　县级以上人民政府应当将人民防空经费列入本级财政预算，并与当地经济和社会发展水平相适应。
并列义务
-/
def check_68c14068fbf3_7 : Clause := .both "县级以上人民政府" "将人民防空经费列入本级财政预算" "与当地经济和社会发展水平相适应"
theorem rule_68c14068fbf3_7 (f : Key → Fact) :
    evaluate check_68c14068fbf3_7 f = .opposed ↔ Opposed check_68c14068fbf3_7 f :=
  opposed_iff _ _
example : probes check_68c14068fbf3_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943af66f9e3e19
原文节选
第二十一条（节选）　因条件限制不能补建的，拆除单位应当向人民防空主管部门缴纳补建所需的经费。
条件义务
-/
def check_68c14068fbf3_21 : Clause := .duty "因条件限制不能补建的" "拆除单位" "向人民防空主管部门缴纳补建所需的经费"
theorem rule_68c14068fbf3_21 (f : Key → Fact) :
    evaluate check_68c14068fbf3_21 f = .opposed ↔ Opposed check_68c14068fbf3_21 f :=
  opposed_iff _ _
example : probes check_68c14068fbf3_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943af66f9e3e19
原文节选
第二十九条（节选）　被处罚的个人或者单位要求听证的，拟作出罚款处罚决定的人民防空主管部门应当组织听证。
条件义务
-/
def check_68c14068fbf3_29 : Clause := .duty "被处罚的个人或者单位要求听证的" "拟作出罚款处罚决定的人民防空主管部门" "组织听证"
theorem rule_68c14068fbf3_29 (f : Key → Fact) :
    evaluate check_68c14068fbf3_29 f = .opposed ↔ Opposed check_68c14068fbf3_29 f :=
  opposed_iff _ _
example : probes check_68c14068fbf3_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第五十八条（节选）　代表迁出、调离本行政区域或者居住地、工作单位、联系方式等发生变化的，应当及时告知本级和原选举单位的人民代表大会常务委员会工作机构或者乡、民族乡、镇的人民代表大会主席团。
条件义务
-/
def check_934efe060df5_58 : Clause := .duty "代表迁出、调离本行政区域或者居住地、工作单位、联系方式等发生变化的" "" "及时告知本级和原选举单位的人民代表大会常务委员会工作机构或者乡、民族乡、镇的人民代表大会主席团"
theorem rule_934efe060df5_58 (f : Key → Fact) :
    evaluate check_934efe060df5_58 f = .opposed ↔ Opposed check_934efe060df5_58 f :=
  opposed_iff _ _
example : probes check_934efe060df5_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第二十七条（节选）　选民经登记后迁出原选区的，应当列入新迁入的选区的选民名单。
条件义务
-/
def check_3f133be2ef77_27 : Clause := .duty "选民经登记后迁出原选区的" "" "列入新迁入的选区的选民名单"
theorem rule_3f133be2ef77_27 (f : Key → Fact) :
    evaluate check_3f133be2ef77_27 f = .opposed ↔ Opposed check_3f133be2ef77_27 f :=
  opposed_iff _ _
example : probes check_3f133be2ef77_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第六十三条（节选）　接受辞职的，应当予以公告。
条件义务
-/
def check_3f133be2ef77_63 : Clause := .duty "接受辞职的" "" "予以公告"
theorem rule_3f133be2ef77_63 (f : Key → Fact) :
    evaluate check_3f133be2ef77_63 f = .opposed ↔ Opposed check_3f133be2ef77_63 f :=
  opposed_iff _ _
example : probes check_3f133be2ef77_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第十八条（节选）　国民经济和社会发展计划、预算在执行过程中需要作部分调整的，人民政府应当将调整方案于当年十一月底前提请本级人民代表大会常务委员会审查和批准。
条件义务
-/
def check_29cdf146ee94_18 : Clause := .duty "国民经济和社会发展计划、预算在执行过程中需要作部分调整的" "人民政府" "将调整方案于当年十一月底前提请本级人民代表大会常务委员会审查和批准"
theorem rule_29cdf146ee94_18 (f : Key → Fact) :
    evaluate check_29cdf146ee94_18 f = .opposed ↔ Opposed check_29cdf146ee94_18 f :=
  opposed_iff _ _
example : probes check_29cdf146ee94_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第二十七条（节选）　规划经中期评估需要调整的，人民政府应当将调整方案提请本级人民代表大会常务委员会审查和批准。
条件义务
-/
def check_29cdf146ee94_27 : Clause := .duty "规划经中期评估需要调整的" "人民政府" "将调整方案提请本级人民代表大会常务委员会审查和批准"
theorem rule_29cdf146ee94_27 (f : Key → Fact) :
    evaluate check_29cdf146ee94_27 f = .opposed ↔ Opposed check_29cdf146ee94_27 f :=
  opposed_iff _ _
example : probes check_29cdf146ee94_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第四十七条（节选）　提供材料的公民要求对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_29cdf146ee94_47 : Clause := .duty "提供材料的公民要求对材料来源保密的" "调查委员会" "予以保密"
theorem rule_29cdf146ee94_47 (f : Key → Fact) :
    evaluate check_29cdf146ee94_47 f = .opposed ↔ Opposed check_29cdf146ee94_47 f :=
  opposed_iff _ _
example : probes check_29cdf146ee94_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第四十八条（节选）　调查委员会成员对调查结论有不同意见的，应当在调查报告中写明。
条件义务
-/
def check_29cdf146ee94_48 : Clause := .duty "调查委员会成员对调查结论有不同意见的" "" "在调查报告中写明"
theorem rule_29cdf146ee94_48 (f : Key → Fact) :
    evaluate check_29cdf146ee94_48 f = .opposed ↔ Opposed check_29cdf146ee94_48 f :=
  opposed_iff _ _
example : probes check_29cdf146ee94_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第五十三条（节选）　城市、县、镇人民政府修改近期建设规划的，应当将修改后的近期建设规划报总体规划审批机关备案。
条件义务
-/
def check_06da40a84176_53 : Clause := .duty "城市、县、镇人民政府修改近期建设规划的" "" "将修改后的近期建设规划报总体规划审批机关备案"
theorem rule_06da40a84176_53 (f : Key → Fact) :
    evaluate check_06da40a84176_53 f = .opposed ↔ Opposed check_06da40a84176_53 f :=
  opposed_iff _ _
example : probes check_06da40a84176_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第五十四条（节选）　修建性详细规划、建设工程设计方案的总平面图确需修改的，城乡规划主管部门应当采取听证会、论证会、座谈会、公示等形式听取利害关系人的意见。
条件义务
-/
def check_06da40a84176_54 : Clause := .duty "修建性详细规划、建设工程设计方案的总平面图确需修改的" "城乡规划主管部门" "采取听证会、论证会、座谈会、公示等形式听取利害关系人的意见"
theorem rule_06da40a84176_54 (f : Key → Fact) :
    evaluate check_06da40a84176_54 f = .opposed ↔ Opposed check_06da40a84176_54 f :=
  opposed_iff _ _
example : probes check_06da40a84176_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第五十五条（节选）　因修改修建性详细规划、建设工程设计方案的总平面图给利害关系人合法权益造成损失的，应当依法给予补偿。
条件义务
-/
def check_06da40a84176_55 : Clause := .duty "因修改修建性详细规划、建设工程设计方案的总平面图给利害关系人合法权益造成损失的" "" "依法给予补偿"
theorem rule_06da40a84176_55 (f : Key → Fact) :
    evaluate check_06da40a84176_55 f = .opposed ↔ Opposed check_06da40a84176_55 f :=
  opposed_iff _ _
example : probes check_06da40a84176_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第六十条（节选）　派驻地人民政府应当根据督察意见书进行整改，并报告整改情况。
并列义务
-/
def check_06da40a84176_60 : Clause := .both "派驻地人民政府" "根据督察意见书进行整改" "报告整改情况"
theorem rule_06da40a84176_60 (f : Key → Fact) :
    evaluate check_06da40a84176_60 f = .opposed ↔ Opposed check_06da40a84176_60 f :=
  opposed_iff _ _
example : probes check_06da40a84176_60 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7052379266f
原文节选
第十四条（节选）　居民委员会成员不称职或有违法乱纪行为的，应当及时予以撤换。
条件义务
-/
def check_2e3d8934cd13_14 : Clause := .duty "居民委员会成员不称职或有违法乱纪行为的" "" "及时予以撤换"
theorem rule_2e3d8934cd13_14 (f : Key → Fact) :
    evaluate check_2e3d8934cd13_14 f = .opposed ↔ Opposed check_2e3d8934cd13_14 f :=
  opposed_iff _ _
example : probes check_2e3d8934cd13_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第十条（节选）　环境影响报告书（表）未经环境保护行政主管部门审查批准的，计划、土地、建设等行政管理部门不得办理有关手续。
条件禁止
-/
def check_3bce4ed058a1_10 : Clause := .ban "环境影响报告书（表）未经环境保护行政主管部门审查批准的" "计划、土地、建设等行政管理部门" "办理有关手续"
theorem rule_3bce4ed058a1_10 (f : Key → Fact) :
    evaluate check_3bce4ed058a1_10 f = .opposed ↔ Opposed check_3bce4ed058a1_10 f :=
  opposed_iff _ _
example : probes check_3bce4ed058a1_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943aee38bc51e8
原文节选
第八条（节选）　具有专业、技术职称的，应当在同等条件下优先聘任。
条件义务
-/
def check_34be0b939556_8 : Clause := .duty "具有专业、技术职称的" "" "在同等条件下优先聘任"
theorem rule_34be0b939556_8 (f : Key → Fact) :
    evaluate check_34be0b939556_8 f = .opposed ↔ Opposed check_34be0b939556_8 f :=
  opposed_iff _ _
example : probes check_34be0b939556_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第十条（节选）　招标人拟限制投标人数量的，应当在招标公告中声明。
条件义务
-/
def check_d9776e78a871_10 : Clause := .duty "招标人拟限制投标人数量的" "" "在招标公告中声明"
theorem rule_d9776e78a871_10 (f : Key → Fact) :
    evaluate check_d9776e78a871_10 f = .opposed ↔ Opposed check_d9776e78a871_10 f :=
  opposed_iff _ _
example : probes check_d9776e78a871_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第十四条（节选）　招标项目设有标底的，应当保密。
条件义务
-/
def check_d9776e78a871_14 : Clause := .duty "招标项目设有标底的" "" "保密"
theorem rule_d9776e78a871_14 (f : Key → Fact) :
    evaluate check_d9776e78a871_14 f = .opposed ↔ Opposed check_d9776e78a871_14 f :=
  opposed_iff _ _
example : probes check_d9776e78a871_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第十五条（节选）　招标人应当及时予以书面答复，并通知所有投标人。
并列义务
-/
def check_d9776e78a871_15 : Clause := .both "招标人" "及时予以书面答复" "通知所有投标人"
theorem rule_d9776e78a871_15 (f : Key → Fact) :
    evaluate check_d9776e78a871_15 f = .opposed ↔ Opposed check_d9776e78a871_15 f :=
  opposed_iff _ _
example : probes check_d9776e78a871_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第十七条（节选）　施工单位和建设监理单位之间存在隶属关系的，不得同时参加同一建设工程项目的投标。
条件禁止
-/
def check_d9776e78a871_17 : Clause := .ban "施工单位和建设监理单位之间存在隶属关系的" "" "同时参加同一建设工程项目的投标"
theorem rule_d9776e78a871_17 (f : Key → Fact) :
    evaluate check_d9776e78a871_17 f = .opposed ↔ Opposed check_d9776e78a871_17 f :=
  opposed_iff _ _
example : probes check_d9776e78a871_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第三十一条（节选）　考古工作单位确需保留少量出土文物作为科研标本的，应当经省人民政府文物行政部门批准并限定保留时限。
条件义务
-/
def check_b050fcd417b2_31 : Clause := .duty "考古工作单位确需保留少量出土文物作为科研标本的" "" "经省人民政府文物行政部门批准并限定保留时限"
theorem rule_b050fcd417b2_31 (f : Key → Fact) :
    evaluate check_b050fcd417b2_31 f = .opposed ↔ Opposed check_b050fcd417b2_31 f :=
  opposed_iff _ _
example : probes check_b050fcd417b2_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第三十七条（节选）　调拨、借用国有馆藏一级文物的，应当同时报国务院文物行政部门备案。
条件义务
-/
def check_b050fcd417b2_37 : Clause := .duty "调拨、借用国有馆藏一级文物的" "" "同时报国务院文物行政部门备案"
theorem rule_b050fcd417b2_37 (f : Key → Fact) :
    evaluate check_b050fcd417b2_37 f = .opposed ↔ Opposed check_b050fcd417b2_37 f :=
  opposed_iff _ _
example : probes check_b050fcd417b2_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第四十七条（节选）　国内新闻单位对考古发掘现场进行专题类拍摄或者电视直播的，应当经省人民政府文物行政部门批准。
条件义务
-/
def check_b050fcd417b2_47 : Clause := .duty "国内新闻单位对考古发掘现场进行专题类拍摄或者电视直播的" "" "经省人民政府文物行政部门批准"
theorem rule_b050fcd417b2_47 (f : Key → Fact) :
    evaluate check_b050fcd417b2_47 f = .opposed ↔ Opposed check_b050fcd417b2_47 f :=
  opposed_iff _ _
example : probes check_b050fcd417b2_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第五十条（节选）　依法设立的拍卖企业经营文物拍卖的，应当取得省人民政府文物行政部门颁发的文物拍卖许可证。
条件义务
-/
def check_b050fcd417b2_50 : Clause := .duty "依法设立的拍卖企业经营文物拍卖的" "" "取得省人民政府文物行政部门颁发的文物拍卖许可证"
theorem rule_b050fcd417b2_50 (f : Key → Fact) :
    evaluate check_b050fcd417b2_50 f = .opposed ↔ Opposed check_b050fcd417b2_50 f :=
  opposed_iff _ _
example : probes check_b050fcd417b2_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第四十一条（节选）　村民对审计结果有异议的，应当通过村务监督委员会要求审计单位作出解释、说明。
条件义务
-/
def check_655de84c6799_41 : Clause := .duty "村民对审计结果有异议的" "" "通过村务监督委员会要求审计单位作出解释、说明"
theorem rule_655de84c6799_41 (f : Key → Fact) :
    evaluate check_655de84c6799_41 f = .opposed ↔ Opposed check_655de84c6799_41 f :=
  opposed_iff _ _
example : probes check_655de84c6799_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文节选
第二十三条（节选）　开办生产建设项目或者从事其他生产建设活动造成水土流失的，应当进行治理。
条件义务
-/
def check_c2d07e3a94ca_23 : Clause := .duty "开办生产建设项目或者从事其他生产建设活动造成水土流失的" "" "进行治理"
theorem rule_c2d07e3a94ca_23 (f : Key → Fact) :
    evaluate check_c2d07e3a94ca_23 f = .opposed ↔ Opposed check_c2d07e3a94ca_23 f :=
  opposed_iff _ _
example : probes check_c2d07e3a94ca_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第二十条（节选）　测绘单位名称、地址、法定代表人变更的，应当向颁发资质证书的测绘行政主管部门办理变更登记。
条件义务
-/
def check_21a7bf31c675_20 : Clause := .duty "测绘单位名称、地址、法定代表人变更的" "" "向颁发资质证书的测绘行政主管部门办理变更登记"
theorem rule_21a7bf31c675_20 (f : Key → Fact) :
    evaluate check_21a7bf31c675_20 f = .opposed ↔ Opposed check_21a7bf31c675_20 f :=
  opposed_iff _ _
example : probes check_21a7bf31c675_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第三十条（节选）　需要使用基础测绘成果的，应当向测绘行政主管部门提出申请。
条件义务
-/
def check_21a7bf31c675_30 : Clause := .duty "需要使用基础测绘成果的" "" "向测绘行政主管部门提出申请"
theorem rule_21a7bf31c675_30 (f : Key → Fact) :
    evaluate check_21a7bf31c675_30 f = .opposed ↔ Opposed check_21a7bf31c675_30 f :=
  opposed_iff _ _
example : probes check_21a7bf31c675_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第四十一条（节选）　测绘行政主管部门应当建立健全本行政区域内永久性测量标志档案，并对境内测量标志实行定期巡查和维护。
并列义务
-/
def check_21a7bf31c675_41 : Clause := .both "测绘行政主管部门" "建立健全本行政区域内永久性测量标志档案" "对境内测量标志实行定期巡查和维护"
theorem rule_21a7bf31c675_41 (f : Key → Fact) :
    evaluate check_21a7bf31c675_41 f = .opposed ↔ Opposed check_21a7bf31c675_41 f :=
  opposed_iff _ _
example : probes check_21a7bf31c675_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第四十六条（节选）　涉及军用控制点的，应当征得有关军事部门同意。
条件义务
-/
def check_21a7bf31c675_46 : Clause := .duty "涉及军用控制点的" "" "征得有关军事部门同意"
theorem rule_21a7bf31c675_46 (f : Key → Fact) :
    evaluate check_21a7bf31c675_46 f = .opposed ↔ Opposed check_21a7bf31c675_46 f :=
  opposed_iff _ _
example : probes check_21a7bf31c675_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第十六条（节选）　政府投资项目不符合强制性节能标准的，依法负责项目审批的机关不得批准建设。
条件禁止
-/
def check_c7cf16e358ea_16 : Clause := .ban "政府投资项目不符合强制性节能标准的" "依法负责项目审批的机关" "批准建设"
theorem rule_c7cf16e358ea_16 (f : Key → Fact) :
    evaluate check_c7cf16e358ea_16 f = .opposed ↔ Opposed check_c7cf16e358ea_16 f :=
  opposed_iff _ _
example : probes check_c7cf16e358ea_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第四十三条（节选）　超额完成自愿协议节能目标的，县级以上人民政府应当按照协议给予奖励。
条件义务
-/
def check_c7cf16e358ea_43 : Clause := .duty "超额完成自愿协议节能目标的" "县级以上人民政府" "按照协议给予奖励"
theorem rule_c7cf16e358ea_43 (f : Key → Fact) :
    evaluate check_c7cf16e358ea_43 f = .opposed ↔ Opposed check_c7cf16e358ea_43 f :=
  opposed_iff _ _
example : probes check_c7cf16e358ea_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第十四条（节选）　尚未登记的机动车需要临时上道路行驶的，应当取得临时通行牌证。
条件义务
-/
def check_066e86fbdc3a_14 : Clause := .duty "尚未登记的机动车需要临时上道路行驶的" "" "取得临时通行牌证"
theorem rule_066e86fbdc3a_14 (f : Key → Fact) :
    evaluate check_066e86fbdc3a_14 f = .opposed ↔ Opposed check_066e86fbdc3a_14 f :=
  opposed_iff _ _
example : probes check_066e86fbdc3a_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第四十三条（节选）　搭载学龄前儿童的，应当在固定座椅上加装安全装置。
条件义务
-/
def check_066e86fbdc3a_43 : Clause := .duty "搭载学龄前儿童的" "" "在固定座椅上加装安全装置"
theorem rule_066e86fbdc3a_43 (f : Key → Fact) :
    evaluate check_066e86fbdc3a_43 f = .opposed ↔ Opposed check_066e86fbdc3a_43 f :=
  opposed_iff _ _
example : probes check_066e86fbdc3a_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第十一条（节选）　造成环境破坏的，应当依法惩处。
条件义务
-/
def check_af9bf155eacf_11 : Clause := .duty "造成环境破坏的" "" "依法惩处"
theorem rule_af9bf155eacf_11 (f : Key → Fact) :
    evaluate check_af9bf155eacf_11 f = .opposed ↔ Opposed check_af9bf155eacf_11 f :=
  opposed_iff _ _
example : probes check_af9bf155eacf_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第十六条（节选）　猎捕非重点保护野生动物的，应当向县级野生动物行政主管部门申请办理狩猎证。
条件义务
-/
def check_af9bf155eacf_16 : Clause := .duty "猎捕非重点保护野生动物的" "" "向县级野生动物行政主管部门申请办理狩猎证"
theorem rule_af9bf155eacf_16 (f : Key → Fact) :
    evaluate check_af9bf155eacf_16 f = .opposed ↔ Opposed check_af9bf155eacf_16 f :=
  opposed_iff _ _
example : probes check_af9bf155eacf_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第十八条（节选）　外国人到本省境内猎捕的，必须在林业部批准的狩猎场内进行。
条件义务
-/
def check_af9bf155eacf_18 : Clause := .duty "外国人到本省境内猎捕的" "" "在林业部批准的狩猎场内进行"
theorem rule_af9bf155eacf_18 (f : Key → Fact) :
    evaluate check_af9bf155eacf_18 f = .opposed ↔ Opposed check_af9bf155eacf_18 f :=
  opposed_iff _ _
example : probes check_af9bf155eacf_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87ce92b6160b
原文节选
第七条（节选）　负责人为两人以上的，应当确定主要负责人。
条件义务
-/
def check_50a0708a700a_7 : Clause := .duty "负责人为两人以上的" "" "确定主要负责人"
theorem rule_50a0708a700a_7 (f : Key → Fact) :
    evaluate check_50a0708a700a_7 f = .opposed ↔ Opposed check_50a0708a700a_7 f :=
  opposed_iff _ _
example : probes check_50a0708a700a_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87ce92b6160b
原文节选
第八条（节选）　以国家机关、社会团体、企事业组织的名义组织或者参加集会、游行、示威的，必须经本单位负责人批准。
条件义务
-/
def check_50a0708a700a_8 : Clause := .duty "以国家机关、社会团体、企事业组织的名义组织或者参加集会、游行、示威的" "" "经本单位负责人批准"
theorem rule_50a0708a700a_8 (f : Key → Fact) :
    evaluate check_50a0708a700a_8 f = .opposed ↔ Opposed check_50a0708a700a_8 f :=
  opposed_iff _ _
example : probes check_50a0708a700a_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87ce92b6160b
原文节选
第九条（节选）　不许可的，应当说明理由。
条件义务
-/
def check_50a0708a700a_9 : Clause := .duty "不许可的" "" "说明理由"
theorem rule_50a0708a700a_9 (f : Key → Fact) :
    evaluate check_50a0708a700a_9 f = .opposed ↔ Opposed check_50a0708a700a_9 f :=
  opposed_iff _ _
example : probes check_50a0708a700a_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87ce92b6160b
原文节选
第十八条（节选）　举行集会、游行、示威的负责人必须负责维持秩序，并佩戴明显标志。
并列义务
-/
def check_50a0708a700a_18 : Clause := .both "举行集会、游行、示威的负责人" "负责维持秩序" "佩戴明显标志"
theorem rule_50a0708a700a_18 (f : Key → Fact) :
    evaluate check_50a0708a700a_18 f = .opposed ↔ Opposed check_50a0708a700a_18 f :=
  opposed_iff _ _
example : probes check_50a0708a700a_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cbb96557807c0
原文节选
第二十四条（节选）　公示牌信息发生变化的，应当及时更新。
条件义务
-/
def check_64ca5f05315d_24 : Clause := .duty "公示牌信息发生变化的" "" "及时更新"
theorem rule_64ca5f05315d_24 (f : Key → Fact) :
    evaluate check_64ca5f05315d_24 f = .opposed ↔ Opposed check_64ca5f05315d_24 f :=
  opposed_iff _ _
example : probes check_64ca5f05315d_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第十二条（节选）　广告经营者、广告发布者设置和发布非广告信息的，应当持有政府有关部门的批准文件。
条件义务
-/
def check_0466b24a3275_12 : Clause := .duty "广告经营者、广告发布者设置和发布非广告信息的" "" "持有政府有关部门的批准文件"
theorem rule_0466b24a3275_12 (f : Key → Fact) :
    evaluate check_0466b24a3275_12 f = .opposed ↔ Opposed check_0466b24a3275_12 f :=
  opposed_iff _ _
example : probes check_0466b24a3275_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第十三条（节选）　举办单位或参加者自行设置户外广告的，应当向当地工商行政管理机关办理临时广告经营许可证。
条件义务
-/
def check_0466b24a3275_13 : Clause := .duty "举办单位或参加者自行设置户外广告的" "" "向当地工商行政管理机关办理临时广告经营许可证"
theorem rule_0466b24a3275_13 (f : Key → Fact) :
    evaluate check_0466b24a3275_13 f = .opposed ↔ Opposed check_0466b24a3275_13 f :=
  opposed_iff _ _
example : probes check_0466b24a3275_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第十六条（节选）　利用市政设施、公共场地作为户外广告媒体的，应当通过公开竞争的方式选择确定户外广告经营者。
条件义务
-/
def check_0466b24a3275_16 : Clause := .duty "利用市政设施、公共场地作为户外广告媒体的" "" "通过公开竞争的方式选择确定户外广告经营者"
theorem rule_0466b24a3275_16 (f : Key → Fact) :
    evaluate check_0466b24a3275_16 f = .opposed ↔ Opposed check_0466b24a3275_16 f :=
  opposed_iff _ _
example : probes check_0466b24a3275_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第二十一条（节选）　户外广告框架、支撑物和其他附属设施临时空置有碍观瞻的，应当予以装饰或者遮隐。
条件义务
-/
def check_0466b24a3275_21 : Clause := .duty "户外广告框架、支撑物和其他附属设施临时空置有碍观瞻的" "" "予以装饰或者遮隐"
theorem rule_0466b24a3275_21 (f : Key → Fact) :
    evaluate check_0466b24a3275_21 f = .opposed ↔ Opposed check_0466b24a3275_21 f :=
  opposed_iff _ _
example : probes check_0466b24a3275_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第二十九条（节选）　学校、幼儿园周边开展生产、经营及其他活动的，应当符合法律、法规的规定。
条件义务
-/
def check_d6fcc620bbf9_29 : Clause := .duty "学校、幼儿园周边开展生产、经营及其他活动的" "" "符合法律、法规的规定"
theorem rule_d6fcc620bbf9_29 (f : Key → Fact) :
    evaluate check_d6fcc620bbf9_29 f = .opposed ↔ Opposed check_d6fcc620bbf9_29 f :=
  opposed_iff _ _
example : probes check_d6fcc620bbf9_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第三十二条（节选）　对难以判明是否是未成年人的，应当要求其出示身份证件。
条件义务
-/
def check_d6fcc620bbf9_32 : Clause := .duty "对难以判明是否是未成年人的" "" "要求其出示身份证件"
theorem rule_d6fcc620bbf9_32 (f : Key → Fact) :
    evaluate check_d6fcc620bbf9_32 f = .opposed ↔ Opposed check_d6fcc620bbf9_32 f :=
  opposed_iff _ _
example : probes check_d6fcc620bbf9_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第二十四条（节选）　在流动票箱投票的，应当有验证员、监票员和代书员等三名以上选举工作人员在场组织。
条件义务
-/
def check_a93a589f7836_24 : Clause := .duty "在流动票箱投票的" "" "有验证员、监票员和代书员等三名以上选举工作人员在场组织"
theorem rule_a93a589f7836_24 (f : Key → Fact) :
    evaluate check_a93a589f7836_24 f = .opposed ↔ Opposed check_a93a589f7836_24 f :=
  opposed_iff _ _
example : probes check_a93a589f7836_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第三十四条（节选）　村民选举委员会不公布的，乡（镇）人民政府村民委员会选举工作指导机构应当予以公布。
条件义务
-/
def check_a93a589f7836_34 : Clause := .duty "村民选举委员会不公布的" "乡（镇）人民政府村民委员会选举工作指导机构" "予以公布"
theorem rule_a93a589f7836_34 (f : Key → Fact) :
    evaluate check_a93a589f7836_34 f = .opposed ↔ Opposed check_a93a589f7836_34 f :=
  opposed_iff _ _
example : probes check_a93a589f7836_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第三十七条（节选）　逾期不组织的，乡（镇）人民政府应当在期满后的三十日内指导、帮助、组织召开村民会议进行投票表决。
条件义务
-/
def check_a93a589f7836_37 : Clause := .duty "逾期不组织的" "乡（镇）人民政府" "在期满后的三十日内指导、帮助、组织召开村民会议进行投票表决"
theorem rule_a93a589f7836_37 (f : Key → Fact) :
    evaluate check_a93a589f7836_37 f = .opposed ↔ Opposed check_a93a589f7836_37 f :=
  opposed_iff _ _
example : probes check_a93a589f7836_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第二十四条（节选）　在第三产业安排残疾人就业的，所在地县级人民政府应当予以扶持。
条件义务
-/
def check_73df013f4bfe_24 : Clause := .duty "在第三产业安排残疾人就业的" "所在地县级人民政府" "予以扶持"
theorem rule_73df013f4bfe_24 (f : Key → Fact) :
    evaluate check_73df013f4bfe_24 f = .opposed ↔ Opposed check_73df013f4bfe_24 f :=
  opposed_iff _ _
example : probes check_73df013f4bfe_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第二十五条（节选）　用人单位安排残疾人就业达不到规定的就业比例的，应当缴纳残疾人就业保障金。
条件义务
-/
def check_73df013f4bfe_25 : Clause := .duty "用人单位安排残疾人就业达不到规定的就业比例的" "" "缴纳残疾人就业保障金"
theorem rule_73df013f4bfe_25 (f : Key → Fact) :
    evaluate check_73df013f4bfe_25 f = .opposed ↔ Opposed check_73df013f4bfe_25 f :=
  opposed_iff _ _
example : probes check_73df013f4bfe_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第四十七条（节选）　盲人携带导盲犬出入公共场所和搭乘公共交通工具的，相关单位和个人应当给予便利。
条件义务
-/
def check_73df013f4bfe_47 : Clause := .duty "盲人携带导盲犬出入公共场所和搭乘公共交通工具的" "相关单位和个人" "给予便利"
theorem rule_73df013f4bfe_47 (f : Key → Fact) :
    evaluate check_73df013f4bfe_47 f = .opposed ↔ Opposed check_73df013f4bfe_47 f :=
  opposed_iff _ _
example : probes check_73df013f4bfe_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第十九条（节选）　航空运输企业以及其他驻场单位发生影响运输机场安全运营情况的，应当立即报告机场管理机构。
条件义务
-/
def check_a87929740bc3_19 : Clause := .duty "航空运输企业以及其他驻场单位发生影响运输机场安全运营情况的" "" "立即报告机场管理机构"
theorem rule_a87929740bc3_19 (f : Key → Fact) :
    evaluate check_a87929740bc3_19 f = .opposed ↔ Opposed check_a87929740bc3_19 f :=
  opposed_iff _ _
example : probes check_a87929740bc3_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第二十五条（节选）　在施工中变更或者修改雷电防护装置设计方案的，应当报原审查机构同意。
条件义务
-/
def check_88d50fc3e043_25 : Clause := .duty "在施工中变更或者修改雷电防护装置设计方案的" "" "报原审查机构同意"
theorem rule_88d50fc3e043_25 (f : Key → Fact) :
    evaluate check_88d50fc3e043_25 f = .opposed ↔ Opposed check_88d50fc3e043_25 f :=
  opposed_iff _ _
example : probes check_88d50fc3e043_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第十七条（节选）　开展气候可行性论证和气象灾害风险评估的单位应当具备国务院气象主管机构确认的相应能力，并对编制的气候可行性论证报告和气象灾害风险评估报告的真实性、科学性负责。
并列义务
-/
def check_6da46b3c6fbf_17 : Clause := .both "开展气候可行性论证和气象灾害风险评估的单位" "具备国务院气象主管机构确认的相应能力" "对编制的气候可行性论证报告和气象灾害风险评估报告的真实性、科学性负责"
theorem rule_6da46b3c6fbf_17 (f : Key → Fact) :
    evaluate check_6da46b3c6fbf_17 f = .opposed ↔ Opposed check_6da46b3c6fbf_17 f :=
  opposed_iff _ _
example : probes check_6da46b3c6fbf_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文节选
第十四条（节选）　未经验收或者验收不合格的，不得交付使用或者进行后续工程施工。
条件禁止
-/
def check_a5ccae2ed23d_14 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用或者进行后续工程施工"
theorem rule_a5ccae2ed23d_14 (f : Key → Fact) :
    evaluate check_a5ccae2ed23d_14 f = .opposed ↔ Opposed check_a5ccae2ed23d_14 f :=
  opposed_iff _ _
example : probes check_a5ccae2ed23d_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2abba814df4
原文节选
第十五条（节选）　公证机构、司法鉴定机构对法律援助受援人申请公证、司法鉴定的，应当依法减收或者免收公证费、鉴定费。
条件义务
-/
def check_b5aace081283_15 : Clause := .duty "公证机构、司法鉴定机构对法律援助受援人申请公证、司法鉴定的" "" "依法减收或者免收公证费、鉴定费"
theorem rule_b5aace081283_15 (f : Key → Fact) :
    evaluate check_b5aace081283_15 f = .opposed ↔ Opposed check_b5aace081283_15 f :=
  opposed_iff _ _
example : probes check_b5aace081283_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第二十六条（节选）　施工图设计文件实行联合审查的，应当将建设工程消防设计的技术审查并入联合审查并同时出具审查意见。
条件义务
-/
def check_355d2b53d59e_26 : Clause := .duty "施工图设计文件实行联合审查的" "" "将建设工程消防设计的技术审查并入联合审查并同时出具审查意见"
theorem rule_355d2b53d59e_26 (f : Key → Fact) :
    evaluate check_355d2b53d59e_26 f = .opposed ↔ Opposed check_355d2b53d59e_26 f :=
  opposed_iff _ _
example : probes check_355d2b53d59e_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第三十四条（节选）　生产、储存、装卸、销售、运输、携带、使用或者销毁易燃易爆危险品的，应当符合消防技术标准和管理规定。
条件义务
-/
def check_355d2b53d59e_34 : Clause := .duty "生产、储存、装卸、销售、运输、携带、使用或者销毁易燃易爆危险品的" "" "符合消防技术标准和管理规定"
theorem rule_355d2b53d59e_34 (f : Key → Fact) :
    evaluate check_355d2b53d59e_34 f = .opposed ↔ Opposed check_355d2b53d59e_34 f :=
  opposed_iff _ _
example : probes check_355d2b53d59e_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第三十九条（节选）　消防控制室、消火栓、消防水池及其他固定消防设施确需拆除或者移位的，应当经当地消防救援机构同意。
条件义务
-/
def check_355d2b53d59e_39 : Clause := .duty "消防控制室、消火栓、消防水池及其他固定消防设施确需拆除或者移位的" "" "经当地消防救援机构同意"
theorem rule_355d2b53d59e_39 (f : Key → Fact) :
    evaluate check_355d2b53d59e_39 f = .opposed ↔ Opposed check_355d2b53d59e_39 f :=
  opposed_iff _ _
example : probes check_355d2b53d59e_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第五十条（节选）　社会救援力量参加火灾扑救、应急救援的，应当接受现场总指挥的统一指挥调度。
条件义务
-/
def check_355d2b53d59e_50 : Clause := .duty "社会救援力量参加火灾扑救、应急救援的" "" "接受现场总指挥的统一指挥调度"
theorem rule_355d2b53d59e_50 (f : Key → Fact) :
    evaluate check_355d2b53d59e_50 f = .opposed ↔ Opposed check_355d2b53d59e_50 f :=
  opposed_iff _ _
example : probes check_355d2b53d59e_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ec77061089e
原文节选
第十三条（节选）　申请人取得涉及国家安全事项的建设项目许可的，应当按照确定的事项开展建设。
条件义务
-/
def check_74002ef5e9ea_13 : Clause := .duty "申请人取得涉及国家安全事项的建设项目许可的" "" "按照确定的事项开展建设"
theorem rule_74002ef5e9ea_13 (f : Key → Fact) :
    evaluate check_74002ef5e9ea_13 f = .opposed ↔ Opposed check_74002ef5e9ea_13 f :=
  opposed_iff _ _
example : probes check_74002ef5e9ea_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第十二条（节选）　新建、改建、扩建建设项目和其他水上设施的环境影响评价文件未依法经审批部门审查或者审查后未予批准的，建设单位不得开工建设。
条件禁止
-/
def check_886bc59cec07_12 : Clause := .ban "新建、改建、扩建建设项目和其他水上设施的环境影响评价文件未依法经审批部门审查或者审查后未予批准的" "建设单位" "开工建设"
theorem rule_886bc59cec07_12 (f : Key → Fact) :
    evaluate check_886bc59cec07_12 f = .opposed ↔ Opposed check_886bc59cec07_12 f :=
  opposed_iff _ _
example : probes check_886bc59cec07_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第十八条（节选）　直接或者间接排放水污染物进入城镇污水集中处理设施的，应当在接管处设置采样口。
条件义务
-/
def check_886bc59cec07_18 : Clause := .duty "直接或者间接排放水污染物进入城镇污水集中处理设施的" "" "在接管处设置采样口"
theorem rule_886bc59cec07_18 (f : Key → Fact) :
    evaluate check_886bc59cec07_18 f = .opposed ↔ Opposed check_886bc59cec07_18 f :=
  opposed_iff _ _
example : probes check_886bc59cec07_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第四十二条（节选）　属于危险废物的，应当委托有资质的单位处置。
条件义务
-/
def check_886bc59cec07_42 : Clause := .duty "属于危险废物的" "" "委托有资质的单位处置"
theorem rule_886bc59cec07_42 (f : Key → Fact) :
    evaluate check_886bc59cec07_42 f = .opposed ↔ Opposed check_886bc59cec07_42 f :=
  opposed_iff _ _
example : probes check_886bc59cec07_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第十九条（节选）　物业所在地街道办事处、乡（镇）人民政府应当会同县级人民政府房地产行政主管部门指导本辖区的物业管理区域成立业主大会，并选举产生业主委员会。
并列义务
-/
def check_e5747f0801cf_19 : Clause := .both "物业所在地街道办事处、乡（镇）人民政府" "会同县级人民政府房地产行政主管部门指导本辖区的物业管理区域成立业主大会" "选举产生业主委员会"
theorem rule_e5747f0801cf_19 (f : Key → Fact) :
    evaluate check_e5747f0801cf_19 f = .opposed ↔ Opposed check_e5747f0801cf_19 f :=
  opposed_iff _ _
example : probes check_e5747f0801cf_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第三十条（节选）　采用集体讨论形式的，应当有专有部分占建筑物总面积过半数的业主且占总人数过半数的业主参加。
条件义务
-/
def check_e5747f0801cf_30 : Clause := .duty "采用集体讨论形式的" "" "有专有部分占建筑物总面积过半数的业主且占总人数过半数的业主参加"
theorem rule_e5747f0801cf_30 (f : Key → Fact) :
    evaluate check_e5747f0801cf_30 f = .opposed ↔ Opposed check_e5747f0801cf_30 f :=
  opposed_iff _ _
example : probes check_e5747f0801cf_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第三十九条（节选）　逾期未换届选举的，街道办事处、乡（镇）人民政府应当协调、督促或者组织召开业主大会会议进行换届选举。
条件义务
-/
def check_e5747f0801cf_39 : Clause := .duty "逾期未换届选举的" "街道办事处、乡（镇）人民政府" "协调、督促或者组织召开业主大会会议进行换届选举"
theorem rule_e5747f0801cf_39 (f : Key → Fact) :
    evaluate check_e5747f0801cf_39 f = .opposed ↔ Opposed check_e5747f0801cf_39 f :=
  opposed_iff _ _
example : probes check_e5747f0801cf_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第六十一条（节选）　业主共同决定对物业实施自行管理的，应当就管理事项、管理实施方式、管理责任的承担、人员雇佣、管理费用等事项共同作出约定。
条件义务
-/
def check_e5747f0801cf_61 : Clause := .duty "业主共同决定对物业实施自行管理的" "" "就管理事项、管理实施方式、管理责任的承担、人员雇佣、管理费用等事项共同作出约定"
theorem rule_e5747f0801cf_61 (f : Key → Fact) :
    evaluate check_e5747f0801cf_61 f = .opposed ↔ Opposed check_e5747f0801cf_61 f :=
  opposed_iff _ _
example : probes check_e5747f0801cf_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第六十八条（节选）　住宅改变为经营性用房的，业主应当及时告知业主委员会、物业服务企业。
条件义务
-/
def check_e5747f0801cf_68 : Clause := .duty "住宅改变为经营性用房的" "业主" "及时告知业主委员会、物业服务企业"
theorem rule_e5747f0801cf_68 (f : Key → Fact) :
    evaluate check_e5747f0801cf_68 f = .opposed ↔ Opposed check_e5747f0801cf_68 f :=
  opposed_iff _ _
example : probes check_e5747f0801cf_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第六十九条（节选）　业主对车辆停放有保管要求的，应当与物业服务企业另行签订保管合同。
条件义务
-/
def check_e5747f0801cf_69 : Clause := .duty "业主对车辆停放有保管要求的" "" "与物业服务企业另行签订保管合同"
theorem rule_e5747f0801cf_69 (f : Key → Fact) :
    evaluate check_e5747f0801cf_69 f = .opposed ↔ Opposed check_e5747f0801cf_69 f :=
  opposed_iff _ _
example : probes check_e5747f0801cf_69 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第十三条（节选）　电信设施建设单位在国有、集体土地上建设通信机房、铁塔等电信设施的，应当依法办理用地手续。
条件义务
-/
def check_78c568db1442_13 : Clause := .duty "电信设施建设单位在国有、集体土地上建设通信机房、铁塔等电信设施的" "" "依法办理用地手续"
theorem rule_78c568db1442_13 (f : Key → Fact) :
    evaluate check_78c568db1442_13 f = .opposed ↔ Opposed check_78c568db1442_13 f :=
  opposed_iff _ _
example : probes check_78c568db1442_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文节选
第十二条（节选）　畜禽定点屠宰厂（场）点停业、歇业预计超过三十日的，应当自停业、歇业十日前向所在地市（州）人民政府农业农村主管部门备案。
条件义务
-/
def check_0c10d2f0eeb1_12 : Clause := .duty "畜禽定点屠宰厂（场）点停业、歇业预计超过三十日的" "" "自停业、歇业十日前向所在地市（州）人民政府农业农村主管部门备案"
theorem rule_0c10d2f0eeb1_12 (f : Key → Fact) :
    evaluate check_0c10d2f0eeb1_12 f = .opposed ↔ Opposed check_0c10d2f0eeb1_12 f :=
  opposed_iff _ _
example : probes check_0c10d2f0eeb1_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省盐湖产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4900b75bf1
原文节选
第三十六条（节选）　县级以上人民政府工业和信息化、科技、教育、人力资源和社会保障等部门应当加强对盐湖产业高质量发展人才的培养、引进和使用，并按照规定给予激励支持。
并列义务
-/
def check_39a728ffefc6_36 : Clause := .both "县级以上人民政府工业和信息化、科技、教育、人力资源和社会保障等部门" "加强对盐湖产业高质量发展人才的培养、引进和使用" "按照规定给予激励支持"
theorem rule_39a728ffefc6_36 (f : Key → Fact) :
    evaluate check_39a728ffefc6_36 f = .opposed ↔ Opposed check_39a728ffefc6_36 f :=
  opposed_iff _ _
example : probes check_39a728ffefc6_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第五十一条（节选）　戒毒康复场所组织戒毒人员参加生产劳动的，应当参照国家劳动用工制度的规定支付劳动报酬。
条件义务
-/
def check_dc3f6704bba5_51 : Clause := .duty "戒毒康复场所组织戒毒人员参加生产劳动的" "" "参照国家劳动用工制度的规定支付劳动报酬"
theorem rule_dc3f6704bba5_51 (f : Key → Fact) :
    evaluate check_dc3f6704bba5_51 f = .opposed ↔ Opposed check_dc3f6704bba5_51 f :=
  opposed_iff _ _
example : probes check_dc3f6704bba5_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省罚款和没收财物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b48ae810e90
原文节选
第六条（节选）　法律、行政法规、地方性法规及规章没有规定的，执法机关及其工作人员不得进行罚没处罚。
条件禁止
-/
def check_0ae117306670_6 : Clause := .ban "法律、行政法规、地方性法规及规章没有规定的" "执法机关及其工作人员" "进行罚没处罚"
theorem rule_0ae117306670_6 (f : Key → Fact) :
    evaluate check_0ae117306670_6 f = .opposed ↔ Opposed check_0ae117306670_6 f :=
  opposed_iff _ _
example : probes check_0ae117306670_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省罚款和没收财物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b48ae810e90
原文节选
第八条（节选）　执法人员实施当场处罚的，必须出具统一制发、编有号码并由执罚人员签名的罚款收据。
条件义务
-/
def check_0ae117306670_8 : Clause := .duty "执法人员实施当场处罚的" "" "出具统一制发、编有号码并由执罚人员签名的罚款收据"
theorem rule_0ae117306670_8 (f : Key → Fact) :
    evaluate check_0ae117306670_8 f = .opposed ↔ Opposed check_0ae117306670_8 f :=
  opposed_iff _ _
example : probes check_0ae117306670_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文节选
第十四条（节选）　行政机构名称变更的，应当报上一级机构编制工作部门批准。
条件义务
-/
def check_889904a46535_14 : Clause := .duty "行政机构名称变更的" "" "报上一级机构编制工作部门批准"
theorem rule_889904a46535_14 (f : Key → Fact) :
    evaluate check_889904a46535_14 f = .opposed ↔ Opposed check_889904a46535_14 f :=
  opposed_iff _ _
example : probes check_889904a46535_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
