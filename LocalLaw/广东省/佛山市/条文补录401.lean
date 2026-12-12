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

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第四条（节选）　各区人民政府应当制定有关行政主管部门在物业管理区域内的行政执法事项清单，并向社会公开。
并列义务
-/
def check_d79d5dd38fd4_4 : Clause := .both "各区人民政府" "制定有关行政主管部门在物业管理区域内的行政执法事项清单" "向社会公开"
theorem rule_d79d5dd38fd4_4 (f : Key → Fact) :
    evaluate check_d79d5dd38fd4_4 f = .opposed ↔ Opposed check_d79d5dd38fd4_4 f :=
  opposed_iff _ _
example : probes check_d79d5dd38fd4_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第二十七条（节选）　物业管理区域内未成立业主大会或者未能选举产生业主委员会的，街道办事处、镇人民政府应当指导、协助全体业主依法共同决定物业管理事项。
条件义务
-/
def check_d79d5dd38fd4_27 : Clause := .duty "物业管理区域内未成立业主大会或者未能选举产生业主委员会的" "街道办事处、镇人民政府" "指导、协助全体业主依法共同决定物业管理事项"
theorem rule_d79d5dd38fd4_27 (f : Key → Fact) :
    evaluate check_d79d5dd38fd4_27 f = .opposed ↔ Opposed check_d79d5dd38fd4_27 f :=
  opposed_iff _ _
example : probes check_d79d5dd38fd4_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第三十二条（节选）　分期开发的物业划定为一个物业管理区域的，应当按照一个物业管理区域统一招标。
条件义务
-/
def check_d79d5dd38fd4_32 : Clause := .duty "分期开发的物业划定为一个物业管理区域的" "" "按照一个物业管理区域统一招标"
theorem rule_d79d5dd38fd4_32 (f : Key → Fact) :
    evaluate check_d79d5dd38fd4_32 f = .opposed ↔ Opposed check_d79d5dd38fd4_32 f :=
  opposed_iff _ _
example : probes check_d79d5dd38fd4_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第三十三条（节选）　新建住宅小区物业服务用房为本物业管理区域提供服务的物业服务人用于员工饭堂、员工宿舍的，应当公告。
条件义务
-/
def check_d79d5dd38fd4_33 : Clause := .duty "新建住宅小区物业服务用房为本物业管理区域提供服务的物业服务人用于员工饭堂、员工宿舍的" "" "公告"
theorem rule_d79d5dd38fd4_33 (f : Key → Fact) :
    evaluate check_d79d5dd38fd4_33 f = .opposed ↔ Opposed check_d79d5dd38fd4_33 f :=
  opposed_iff _ _
example : probes check_d79d5dd38fd4_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第三十五条（节选）　全体业主依法决定终止前期物业合同的，物业服务人应当在收到解聘决定当日起三个月内向新选聘的物业服务人或业主委员会依法移交有关资料、财物。
条件义务
-/
def check_d79d5dd38fd4_35 : Clause := .duty "全体业主依法决定终止前期物业合同的" "物业服务人" "在收到解聘决定当日起三个月内向新选聘的物业服务人或业主委员会依法移交有关资料、财物"
theorem rule_d79d5dd38fd4_35 (f : Key → Fact) :
    evaluate check_d79d5dd38fd4_35 f = .opposed ↔ Opposed check_d79d5dd38fd4_35 f :=
  opposed_iff _ _
example : probes check_d79d5dd38fd4_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第四十五条（节选）　业主对物业进行装修的，应当依法进行申报登记。
条件义务
-/
def check_d79d5dd38fd4_45 : Clause := .duty "业主对物业进行装修的" "" "依法进行申报登记"
theorem rule_d79d5dd38fd4_45 (f : Key → Fact) :
    evaluate check_d79d5dd38fd4_45 f = .opposed ↔ Opposed check_d79d5dd38fd4_45 f :=
  opposed_iff _ _
example : probes check_d79d5dd38fd4_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第六十三条（节选）　物业管理区域内供电、供水、供气、通讯、有线电视等专业经营单位应当服务到最终用户，并向其收取有关费用。
并列义务
-/
def check_d79d5dd38fd4_63 : Clause := .both "物业管理区域内供电、供水、供气、通讯、有线电视等专业经营单位" "服务到最终用户" "向其收取有关费用"
theorem rule_d79d5dd38fd4_63 (f : Key → Fact) :
    evaluate check_d79d5dd38fd4_63 f = .opposed ↔ Opposed check_d79d5dd38fd4_63 f :=
  opposed_iff _ _
example : probes check_d79d5dd38fd4_63 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第四条（节选）　市、区人民政府应当保障犬只狂犬病免疫经费，并纳入本级政府财政预算。
并列义务
-/
def check_f5c7de060190_4 : Clause := .both "市、区人民政府" "保障犬只狂犬病免疫经费" "纳入本级政府财政预算"
theorem rule_f5c7de060190_4 (f : Key → Fact) :
    evaluate check_f5c7de060190_4 f = .opposed ↔ Opposed check_f5c7de060190_4 f :=
  opposed_iff _ _
example : probes check_f5c7de060190_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第六条（节选）　劝阻、制止无效的，应当及时报告有关主管部门。
条件义务
-/
def check_f5c7de060190_6 : Clause := .duty "劝阻、制止无效的" "" "及时报告有关主管部门"
theorem rule_f5c7de060190_6 (f : Key → Fact) :
    evaluate check_f5c7de060190_6 f = .opposed ↔ Opposed check_f5c7de060190_6 f :=
  opposed_iff _ _
example : probes check_f5c7de060190_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第九条（节选）　举报、投诉内容不属于本部门职责的，收到举报、投诉的主管部门应当移交给有关主管部门处理。
条件义务
-/
def check_f5c7de060190_9 : Clause := .duty "举报、投诉内容不属于本部门职责的" "收到举报、投诉的主管部门" "移交给有关主管部门处理"
theorem rule_f5c7de060190_9 (f : Key → Fact) :
    evaluate check_f5c7de060190_9 f = .opposed ↔ Opposed check_f5c7de060190_9 f :=
  opposed_iff _ _
example : probes check_f5c7de060190_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第二十七条（节选）　任何单位和个人发现犬只患有或者疑似患有狂犬病、其他严重人畜共患传染性疫病的，应当立即通知所在地的区人民政府农业农村主管部门。
条件义务
-/
def check_f5c7de060190_27 : Clause := .duty "任何单位和个人发现犬只患有或者疑似患有狂犬病、其他严重人畜共患传染性疫病的" "" "立即通知所在地的区人民政府农业农村主管部门"
theorem rule_f5c7de060190_27 (f : Key → Fact) :
    evaluate check_f5c7de060190_27 f = .opposed ↔ Opposed check_f5c7de060190_27 f :=
  opposed_iff _ _
example : probes check_f5c7de060190_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第三十一条（节选）　城市管理和综合执法部门发现走失、流浪犬只的，应当将犬只送至犬只留检场所。
条件义务
-/
def check_f5c7de060190_31 : Clause := .duty "城市管理和综合执法部门发现走失、流浪犬只的" "" "将犬只送至犬只留检场所"
theorem rule_f5c7de060190_31 (f : Key → Fact) :
    evaluate check_f5c7de060190_31 f = .opposed ↔ Opposed check_f5c7de060190_31 f :=
  opposed_iff _ _
example : probes check_f5c7de060190_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第三十六条（节选）　举办犬只展览、演出、比赛等大型活动的，应当附有犬只检疫证明。
条件义务
-/
def check_f5c7de060190_36 : Clause := .duty "举办犬只展览、演出、比赛等大型活动的" "" "附有犬只检疫证明"
theorem rule_f5c7de060190_36 (f : Key → Fact) :
    evaluate check_f5c7de060190_36 f = .opposed ↔ Opposed check_f5c7de060190_36 f :=
  opposed_iff _ _
example : probes check_f5c7de060190_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第十三条（节选）　整改意见不被建设单位采纳的，市、区人民政府住房城乡建设部门应当组织协调。
条件义务
-/
def check_cb2e96c044b7_13 : Clause := .duty "整改意见不被建设单位采纳的" "市、区人民政府住房城乡建设部门" "组织协调"
theorem rule_cb2e96c044b7_13 (f : Key → Fact) :
    evaluate check_cb2e96c044b7_13 f = .opposed ↔ Opposed check_cb2e96c044b7_13 f :=
  opposed_iff _ _
example : probes check_cb2e96c044b7_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第十六条（节选）　市、区人民政府应当支持有老年人居住的多层住宅及养老服务设施依法加装电梯，并按照规定优先给予补助。
并列义务
-/
def check_cb2e96c044b7_16 : Clause := .both "市、区人民政府" "支持有老年人居住的多层住宅及养老服务设施依法加装电梯" "按照规定优先给予补助"
theorem rule_cb2e96c044b7_16 (f : Key → Fact) :
    evaluate check_cb2e96c044b7_16 f = .opposed ↔ Opposed check_cb2e96c044b7_16 f :=
  opposed_iff _ _
example : probes check_cb2e96c044b7_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第三十八条（节选）　对有关的专门委员会的审议意见或者常务委员会工作机构的初步审查意见没有采纳的，应当向其反馈。
条件义务
-/
def check_2dca31dee04a_38 : Clause := .duty "对有关的专门委员会的审议意见或者常务委员会工作机构的初步审查意见没有采纳的" "" "向其反馈"
theorem rule_2dca31dee04a_38 (f : Key → Fact) :
    evaluate check_2dca31dee04a_38 f = .opposed ↔ Opposed check_2dca31dee04a_38 f :=
  opposed_iff _ _
example : probes check_2dca31dee04a_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第五十条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
条件义务
-/
def check_2dca31dee04a_50 : Clause := .duty "地方性法规被修改的" "" "公布新的地方性法规文本"
theorem rule_2dca31dee04a_50 (f : Key → Fact) :
    evaluate check_2dca31dee04a_50 f = .opposed ↔ Opposed check_2dca31dee04a_50 f :=
  opposed_iff _ _
example : probes check_2dca31dee04a_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第五十八条（节选）　有关国家机关未能在期限内作出配套规定的，应当向常务委员会说明情况。
条件义务
-/
def check_2dca31dee04a_58 : Clause := .duty "有关国家机关未能在期限内作出配套规定的" "" "向常务委员会说明情况"
theorem rule_2dca31dee04a_58 (f : Key → Fact) :
    evaluate check_2dca31dee04a_58 f = .opposed ↔ Opposed check_2dca31dee04a_58 f :=
  opposed_iff _ _
example : probes check_2dca31dee04a_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文节选
第二十五条（节选）　市、区人民政府部门职能调整的，应当及时向社会公开职能调整有关信息。
条件义务
-/
def check_72e00d8bb50e_25 : Clause := .duty "市、区人民政府部门职能调整的" "" "及时向社会公开职能调整有关信息"
theorem rule_72e00d8bb50e_25 (f : Key → Fact) :
    evaluate check_72e00d8bb50e_25 f = .opposed ↔ Opposed check_72e00d8bb50e_25 f :=
  opposed_iff _ _
example : probes check_72e00d8bb50e_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文节选
第十五条（节选）　建设工程施工单位不能在四十八小时内开工建设的，应当采取有效扬尘污染防治措施。
条件义务
-/
def check_c1a3000fc9b2_15 : Clause := .duty "建设工程施工单位不能在四十八小时内开工建设的" "" "采取有效扬尘污染防治措施"
theorem rule_c1a3000fc9b2_15 (f : Key → Fact) :
    evaluate check_c1a3000fc9b2_15 f = .opposed ↔ Opposed check_c1a3000fc9b2_15 f :=
  opposed_iff _ _
example : probes check_c1a3000fc9b2_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市批发市场消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2
原文节选
第五条（节选）　市场开办者委托市场服务管理机构服务管理的，应当在合同中明确消防安全责任。
条件义务
-/
def check_19ca93178b8b_5 : Clause := .duty "市场开办者委托市场服务管理机构服务管理的" "" "在合同中明确消防安全责任"
theorem rule_19ca93178b8b_5 (f : Key → Fact) :
    evaluate check_19ca93178b8b_5 f = .opposed ↔ Opposed check_19ca93178b8b_5 f :=
  opposed_iff _ _
example : probes check_19ca93178b8b_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市批发市场消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2
原文节选
第十一条（节选）　不及时消除隐患可能严重威胁公共安全的，消防救援机构应当依照规定对危险部位或者场所采取临时查封措施。
条件义务
-/
def check_19ca93178b8b_11 : Clause := .duty "不及时消除隐患可能严重威胁公共安全的" "消防救援机构" "依照规定对危险部位或者场所采取临时查封措施"
theorem rule_19ca93178b8b_11 (f : Key → Fact) :
    evaluate check_19ca93178b8b_11 f = .opposed ↔ Opposed check_19ca93178b8b_11 f :=
  opposed_iff _ _
example : probes check_19ca93178b8b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市批发市场消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2
原文节选
第十六条（节选）　建设、施工、工程监理等有关单位应当按照各自职责对施工现场消防产品查验合格证明并存档备查，并依法对涉及结构安全、主要使用功能的建筑材料、建筑构配件和设备见证取样检测。
并列义务
-/
def check_19ca93178b8b_16 : Clause := .both "建设、施工、工程监理等有关单位" "按照各自职责对施工现场消防产品查验合格证明并存档备查" "依法对涉及结构安全、主要使用功能的建筑材料、建筑构配件和设备见证取样检测"
theorem rule_19ca93178b8b_16 (f : Key → Fact) :
    evaluate check_19ca93178b8b_16 f = .opposed ↔ Opposed check_19ca93178b8b_16 f :=
  opposed_iff _ _
example : probes check_19ca93178b8b_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文节选
第九条（节选）　市、区排水主管部门应当定期对排水规划实施情况进行评估，并将评估结果向本级人民政府报告。
并列义务
-/
def check_a285240b510d_9 : Clause := .both "市、区排水主管部门" "定期对排水规划实施情况进行评估" "将评估结果向本级人民政府报告"
theorem rule_a285240b510d_9 (f : Key → Fact) :
    evaluate check_a285240b510d_9 f = .opposed ↔ Opposed check_a285240b510d_9 f :=
  opposed_iff _ _
example : probes check_a285240b510d_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文节选
第十二条（节选）　已建成住宅的阳台（露台）未单独设置污水管道的，市、区人民政府应当进行改造或者整治。
条件义务
-/
def check_a285240b510d_12 : Clause := .duty "已建成住宅的阳台（露台）未单独设置污水管道的" "市、区人民政府" "进行改造或者整治"
theorem rule_a285240b510d_12 (f : Key → Fact) :
    evaluate check_a285240b510d_12 f = .opposed ↔ Opposed check_a285240b510d_12 f :=
  opposed_iff _ _
example : probes check_a285240b510d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文节选
第十四条（节选）　已建成建筑与小区排水未能接入市政排水管网的，市、区人民政府应当分类推进改造整治。
条件义务
-/
def check_a285240b510d_14 : Clause := .duty "已建成建筑与小区排水未能接入市政排水管网的" "市、区人民政府" "分类推进改造整治"
theorem rule_a285240b510d_14 (f : Key → Fact) :
    evaluate check_a285240b510d_14 f = .opposed ↔ Opposed check_a285240b510d_14 f :=
  opposed_iff _ _
example : probes check_a285240b510d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文节选
第三十一条（节选）　可能影响正常运行的，应当及时向所在镇（街道）排水主管部门或者排水设施养护责任主体报告。
条件义务
-/
def check_a285240b510d_31 : Clause := .duty "可能影响正常运行的" "" "及时向所在镇（街道）排水主管部门或者排水设施养护责任主体报告"
theorem rule_a285240b510d_31 (f : Key → Fact) :
    evaluate check_a285240b510d_31 f = .opposed ↔ Opposed check_a285240b510d_31 f :=
  opposed_iff _ _
example : probes check_a285240b510d_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第十一条（节选）　市人民政府卫生健康部门应当将残疾人基本康复服务项目纳入家庭医生签约服务范围，并根据残疾人治疗、康复等实际需求提供有针对性的服务。
并列义务
-/
def check_ad368ed28607_11 : Clause := .both "市人民政府卫生健康部门" "将残疾人基本康复服务项目纳入家庭医生签约服务范围" "根据残疾人治疗、康复等实际需求提供有针对性的服务"
theorem rule_ad368ed28607_11 (f : Key → Fact) :
    evaluate check_ad368ed28607_11 f = .opposed ↔ Opposed check_ad368ed28607_11 f :=
  opposed_iff _ _
example : probes check_ad368ed28607_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第十六条（节选）　精神障碍患者因精神疾病到指定医疗机构就诊、领取精神科药物、住院治疗的，各区人民政府应当给予财政补贴。
条件义务
-/
def check_ad368ed28607_16 : Clause := .duty "精神障碍患者因精神疾病到指定医疗机构就诊、领取精神科药物、住院治疗的" "各区人民政府" "给予财政补贴"
theorem rule_ad368ed28607_16 (f : Key → Fact) :
    evaluate check_ad368ed28607_16 f = .opposed ↔ Opposed check_ad368ed28607_16 f :=
  opposed_iff _ _
example : probes check_ad368ed28607_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第二十二条（节选）　实施义务教育的普通学校应当依法接收具有接受普通教育能力的适龄残疾儿童、少年随班就读，并为其学习生活提供便利条件。
并列义务
-/
def check_ad368ed28607_22 : Clause := .both "实施义务教育的普通学校" "依法接收具有接受普通教育能力的适龄残疾儿童、少年随班就读" "为其学习生活提供便利条件"
theorem rule_ad368ed28607_22 (f : Key → Fact) :
    evaluate check_ad368ed28607_22 f = .opposed ↔ Opposed check_ad368ed28607_22 f :=
  opposed_iff _ _
example : probes check_ad368ed28607_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第四十条（节选）　无劳动能力、无扶养人或者扶养人不具有扶养能力、无生活来源的残疾人申请入住公办社会福利机构、养老机构的，民政部门应当优先给予安排。
条件义务
-/
def check_ad368ed28607_40 : Clause := .duty "无劳动能力、无扶养人或者扶养人不具有扶养能力、无生活来源的残疾人申请入住公办社会福利机构、养老机构的" "民政部门" "优先给予安排"
theorem rule_ad368ed28607_40 (f : Key → Fact) :
    evaluate check_ad368ed28607_40 f = .opposed ↔ Opposed check_ad368ed28607_40 f :=
  opposed_iff _ _
example : probes check_ad368ed28607_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第四十二条（节选）　符合条件的残疾人及其配偶、子女申请户口迁移的，公安机关应当优先办理。
条件义务
-/
def check_ad368ed28607_42 : Clause := .duty "符合条件的残疾人及其配偶、子女申请户口迁移的" "公安机关" "优先办理"
theorem rule_ad368ed28607_42 (f : Key → Fact) :
    evaluate check_ad368ed28607_42 f = .opposed ↔ Opposed check_ad368ed28607_42 f :=
  opposed_iff _ _
example : probes check_ad368ed28607_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第四十四条（节选）　停车场管理人员应当进行引导，并提供必要的便利服务。
并列义务
-/
def check_ad368ed28607_44 : Clause := .both "停车场管理人员" "进行引导" "提供必要的便利服务"
theorem rule_ad368ed28607_44 (f : Key → Fact) :
    evaluate check_ad368ed28607_44 f = .opposed ↔ Opposed check_ad368ed28607_44 f :=
  opposed_iff _ _
example : probes check_ad368ed28607_44 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文节选
第二十八条（节选）　未达到本款规定要求的，不得投入生产或者使用。
条件禁止
-/
def check_a0cb29cc9591_28 : Clause := .ban "未达到本款规定要求的" "" "投入生产或者使用"
theorem rule_a0cb29cc9591_28 (f : Key → Fact) :
    evaluate check_a0cb29cc9591_28 f = .opposed ↔ Opposed check_a0cb29cc9591_28 f :=
  opposed_iff _ _
example : probes check_a0cb29cc9591_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd56c1132f9
原文节选
第六条（节选）　市、区住房城乡建设主管部门应当会同自然资源、生态环境、交通运输、水务、城市管理和综合执法、气象等主管部门编制同层级海绵城市专项规划，并报本级人民政府批准后公布实施。
并列义务
-/
def check_8bd2d2edc5cc_6 : Clause := .both "市、区住房城乡建设主管部门" "会同自然资源、生态环境、交通运输、水务、城市管理和综合执法、气象等主管部门编制同层级海绵城市专项规划" "报本级人民政府批准后公布实施"
theorem rule_8bd2d2edc5cc_6 (f : Key → Fact) :
    evaluate check_8bd2d2edc5cc_6 f = .opposed ↔ Opposed check_8bd2d2edc5cc_6 f :=
  opposed_iff _ _
example : probes check_8bd2d2edc5cc_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0184177489
原文节选
第十一条（节选）　经行政调解未达成协议或者达成协议后不履行的，市、区人民政府相关部门应当依法引导当事人通过行政复议、仲裁、诉讼等途径解决。
条件义务
-/
def check_2c8d2bc94a76_11 : Clause := .duty "经行政调解未达成协议或者达成协议后不履行的" "市、区人民政府相关部门" "依法引导当事人通过行政复议、仲裁、诉讼等途径解决"
theorem rule_2c8d2bc94a76_11 (f : Key → Fact) :
    evaluate check_2c8d2bc94a76_11 f = .opposed ↔ Opposed check_2c8d2bc94a76_11 f :=
  opposed_iff _ _
example : probes check_2c8d2bc94a76_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0184177489
原文节选
第十三条（节选）　行业协会、商会、商事仲裁机构等依法申请设立商事调解组织的，市人民政府司法行政部门应当指导其以市场化方式对贸易、投资、金融、运输、房地产、电子商务、知识产权、技术转让、工程建设等商事领域发生的矛盾纠纷进行调解。
条件义务
-/
def check_2c8d2bc94a76_13 : Clause := .duty "行业协会、商会、商事仲裁机构等依法申请设立商事调解组织的" "市人民政府司法行政部门" "指导其以市场化方式对贸易、投资、金融、运输、房地产、电子商务、知识产权、技术转让、工程建设等商事领域发生的矛盾纠纷进行调解"
theorem rule_2c8d2bc94a76_13 (f : Key → Fact) :
    evaluate check_2c8d2bc94a76_13 f = .opposed ↔ Opposed check_2c8d2bc94a76_13 f :=
  opposed_iff _ _
example : probes check_2c8d2bc94a76_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
