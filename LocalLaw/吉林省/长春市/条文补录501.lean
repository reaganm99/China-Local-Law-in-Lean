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

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
原文节选
第十条（节选）　常务委员会会议听取和审议专项工作报告后，有关专门委员会应当及时汇总整理常务委员会组成人员对专项工作报告的审议意见。
阶段义务
-/
def check_0aaffe2a5415_10 : Clause := .duty "常务委员会会议听取和审议专项工作报告后" "有关专门委员会" "及时汇总整理常务委员会组成人员对专项工作报告的审议意见"
theorem rule_0aaffe2a5415_10 (f : Key → Fact) :
    evaluate check_0aaffe2a5415_10 f = .opposed ↔ Opposed check_0aaffe2a5415_10 f :=
  opposed_iff _ _
example : probes check_0aaffe2a5415_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第十六条（节选）　人事任免案如果涉及到同一人选或者同一职务有任免时，提请机关应当同时分别提请。
阶段义务
-/
def check_ca8334b4bb06_16 : Clause := .duty "人事任免案如果涉及到同一人选或者同一职务有任免时" "提请机关" "同时分别提请"
theorem rule_ca8334b4bb06_16 (f : Key → Fact) :
    evaluate check_ca8334b4bb06_16 f = .opposed ↔ Opposed check_ca8334b4bb06_16 f :=
  opposed_iff _ _
example : probes check_ca8334b4bb06_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第四十条（节选）　审议工作报告时，报告机关应当派有关负责人到会听取意见并回答代表提出的询问。
阶段义务
-/
def check_ba56b5dabdff_40 : Clause := .duty "审议工作报告时" "报告机关" "派有关负责人到会听取意见并回答代表提出的询问"
theorem rule_ba56b5dabdff_40 (f : Key → Fact) :
    evaluate check_ba56b5dabdff_40 f = .opposed ↔ Opposed check_ba56b5dabdff_40 f :=
  opposed_iff _ _
example : probes check_ba56b5dabdff_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市伊通河城区段管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f
原文节选
第十条（节选）　建设项目经批准后，建设单位应当在施工前将施工方案及其调整方案告知市水行政主管部门。
阶段义务
-/
def check_e9fe6c53d35b_10 : Clause := .duty "建设项目经批准后" "建设单位" "在施工前将施工方案及其调整方案告知市水行政主管部门"
theorem rule_e9fe6c53d35b_10 (f : Key → Fact) :
    evaluate check_e9fe6c53d35b_10 f = .opposed ↔ Opposed check_e9fe6c53d35b_10 f :=
  opposed_iff _ _
example : probes check_e9fe6c53d35b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第二十九条（节选）　在办理政务服务、公用事业服务事项时，应当优先应用政务共享数据。
阶段义务
-/
def check_45549668c7df_29 : Clause := .duty "在办理政务服务、公用事业服务事项时" "" "优先应用政务共享数据"
theorem rule_45549668c7df_29 (f : Key → Fact) :
    evaluate check_45549668c7df_29 f = .opposed ↔ Opposed check_45549668c7df_29 f :=
  opposed_iff _ _
example : probes check_45549668c7df_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第二十二条（节选）　涉及城市供水设施的建设工程开工前，建设单位或者施工单位应当向城市供水企业查明地下供水管网情况。
阶段义务
-/
def check_7b8391d0e3f8_22 : Clause := .duty "涉及城市供水设施的建设工程开工前" "建设单位或者施工单位" "向城市供水企业查明地下供水管网情况"
theorem rule_7b8391d0e3f8_22 (f : Key → Fact) :
    evaluate check_7b8391d0e3f8_22 f = .opposed ↔ Opposed check_7b8391d0e3f8_22 f :=
  opposed_iff _ _
example : probes check_7b8391d0e3f8_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第十五条（节选）　工程项目验收合格后，建设单位应当及时向建设主管部门移交建设项目档案。
阶段义务
-/
def check_5dd8178d2b35_15 : Clause := .duty "工程项目验收合格后" "建设单位" "及时向建设主管部门移交建设项目档案"
theorem rule_5dd8178d2b35_15 (f : Key → Fact) :
    evaluate check_5dd8178d2b35_15 f = .opposed ↔ Opposed check_5dd8178d2b35_15 f :=
  opposed_iff _ _
example : probes check_5dd8178d2b35_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第十条（节选）　编制详细规划时，应当落实国土空间总体规划关于养老服务设施的相关要求。
阶段义务
-/
def check_1f7058b70cb9_10 : Clause := .duty "编制详细规划时" "" "落实国土空间总体规划关于养老服务设施的相关要求"
theorem rule_1f7058b70cb9_10 (f : Key → Fact) :
    evaluate check_1f7058b70cb9_10 f = .opposed ↔ Opposed check_1f7058b70cb9_10 f :=
  opposed_iff _ _
example : probes check_1f7058b70cb9_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第三十七条（节选）　实行牌证管理的农业机械或者驾驶、操作农业机械的人员发生转籍、变更时，应当到原发证机关办理有关手续。
阶段义务
-/
def check_9a302beea501_37 : Clause := .duty "实行牌证管理的农业机械或者驾驶、操作农业机械的人员发生转籍、变更时" "" "到原发证机关办理有关手续"
theorem rule_9a302beea501_37 (f : Key → Fact) :
    evaluate check_9a302beea501_37 f = .opposed ↔ Opposed check_9a302beea501_37 f :=
  opposed_iff _ _
example : probes check_9a302beea501_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第三十二条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_3808b0159140_32 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_3808b0159140_32 (f : Key → Fact) :
    evaluate check_3808b0159140_32 f = .opposed ↔ Opposed check_3808b0159140_32 f :=
  opposed_iff _ _
example : probes check_3808b0159140_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第十五条（节选）　市、县（市）区人民政府作出房屋征收决定前，应当组织规划和自然资源、建设、住房保障和房屋管理、城市管理、市场监督管理、税务等有关部门依法对征收范围内未经登记的建筑进行调查、认定和处理。
阶段义务
-/
def check_71d2fef7b361_15 : Clause := .duty "市、县（市）区人民政府作出房屋征收决定前" "" "组织规划和自然资源、建设、住房保障和房屋管理、城市管理、市场监督管理、税务等有关部门依法对征收范围内未经登记的建筑进行调查、认定和处理"
theorem rule_71d2fef7b361_15 (f : Key → Fact) :
    evaluate check_71d2fef7b361_15 f = .opposed ↔ Opposed check_71d2fef7b361_15 f :=
  opposed_iff _ _
example : probes check_71d2fef7b361_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第二十一条（节选）　房屋征收范围公布后，房屋征收部门应当通过本级人民政府或者部门网站公开发布征收评估报名公告。
阶段义务
-/
def check_71d2fef7b361_21 : Clause := .duty "房屋征收范围公布后" "房屋征收部门" "通过本级人民政府或者部门网站公开发布征收评估报名公告"
theorem rule_71d2fef7b361_21 (f : Key → Fact) :
    evaluate check_71d2fef7b361_21 f = .opposed ↔ Opposed check_71d2fef7b361_21 f :=
  opposed_iff _ _
example : probes check_71d2fef7b361_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文节选
第十一条（节选）　报批单位在申报前，应当公开征求意见。
阶段义务
-/
def check_9a81fb0719e0_11 : Clause := .duty "报批单位在申报前" "" "公开征求意见"
theorem rule_9a81fb0719e0_11 (f : Key → Fact) :
    evaluate check_9a81fb0719e0_11 f = .opposed ↔ Opposed check_9a81fb0719e0_11 f :=
  opposed_iff _ _
example : probes check_9a81fb0719e0_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第十三条（节选）　社区居民委员会、村民委员会设立或者调整后，应当及时依法选举产生社区居民委员会、村民委员会成员。
阶段义务
-/
def check_913c11d90d70_13 : Clause := .duty "社区居民委员会、村民委员会设立或者调整后" "" "及时依法选举产生社区居民委员会、村民委员会成员"
theorem rule_913c11d90d70_13 (f : Key → Fact) :
    evaluate check_913c11d90d70_13 f = .opposed ↔ Opposed check_913c11d90d70_13 f :=
  opposed_iff _ _
example : probes check_913c11d90d70_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第十六条（节选）　村庄规划在报送审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_5152916e18a2_16 : Clause := .duty "村庄规划在报送审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_5152916e18a2_16 (f : Key → Fact) :
    evaluate check_5152916e18a2_16 f = .opposed ↔ Opposed check_5152916e18a2_16 f :=
  opposed_iff _ _
example : probes check_5152916e18a2_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第三十五条（节选）　本市土地储备机构在实施土地储备前，应当向城乡规划主管部门了解相关用地的规划条件。
阶段义务
-/
def check_5152916e18a2_35 : Clause := .duty "本市土地储备机构在实施土地储备前" "" "向城乡规划主管部门了解相关用地的规划条件"
theorem rule_5152916e18a2_35 (f : Key → Fact) :
    evaluate check_5152916e18a2_35 f = .opposed ↔ Opposed check_5152916e18a2_35 f :=
  opposed_iff _ _
example : probes check_5152916e18a2_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第五十五条（节选）　建设单位在建设项目的工程放线前，应当在施工现场醒目位置设置建设工程规划公示牌。
阶段义务
-/
def check_5152916e18a2_55 : Clause := .duty "建设单位在建设项目的工程放线前" "" "在施工现场醒目位置设置建设工程规划公示牌"
theorem rule_5152916e18a2_55 (f : Key → Fact) :
    evaluate check_5152916e18a2_55 f = .opposed ↔ Opposed check_5152916e18a2_55 f :=
  opposed_iff _ _
example : probes check_5152916e18a2_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第十六条（节选）　规划和自然资源主管部门在审批建设项目用地时，应当保证热源厂、热力站、中继泵站和供热管线的建设用地。
阶段义务
-/
def check_50454684dd2d_16 : Clause := .duty "规划和自然资源主管部门在审批建设项目用地时" "" "保证热源厂、热力站、中继泵站和供热管线的建设用地"
theorem rule_50454684dd2d_16 (f : Key → Fact) :
    evaluate check_50454684dd2d_16 f = .opposed ↔ Opposed check_50454684dd2d_16 f :=
  opposed_iff _ _
example : probes check_50454684dd2d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第二十五条（节选）　供热期内或者热用户的用热权益不能得到有效保障时，供热经营企业不得退出或者部分退出供热经营活动。
阶段禁止
-/
def check_50454684dd2d_25 : Clause := .ban "供热期内或者热用户的用热权益不能得到有效保障时" "供热经营企业" "退出或者部分退出供热经营活动"
theorem rule_50454684dd2d_25 (f : Key → Fact) :
    evaluate check_50454684dd2d_25 f = .opposed ↔ Opposed check_50454684dd2d_25 f :=
  opposed_iff _ _
example : probes check_50454684dd2d_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第三十二条（节选）　检测居民室内温度时，应当以居民卧室、起居室（厅）或者其他部分的门进深二分之一处距地面一点四米高点为检测点进行检测。
阶段义务
-/
def check_50454684dd2d_32 : Clause := .duty "检测居民室内温度时" "" "以居民卧室、起居室（厅）或者其他部分的门进深二分之一处距地面一点四米高点为检测点进行检测"
theorem rule_50454684dd2d_32 (f : Key → Fact) :
    evaluate check_50454684dd2d_32 f = .opposed ↔ Opposed check_50454684dd2d_32 f :=
  opposed_iff _ _
example : probes check_50454684dd2d_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第四十六条（节选）　供热设施发生突发性故障后，供热经营企业应当立即抢修。
阶段义务
-/
def check_50454684dd2d_46 : Clause := .duty "供热设施发生突发性故障后" "供热经营企业" "立即抢修"
theorem rule_50454684dd2d_46 (f : Key → Fact) :
    evaluate check_50454684dd2d_46 f = .opposed ↔ Opposed check_50454684dd2d_46 f :=
  opposed_iff _ _
example : probes check_50454684dd2d_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第五十一条（节选）　市城市供热主管部门在对供热经营企业进行综合评价时，应当将延长供热期限、提高供热温度、居民满意度较高等情形作为奖励的重要依据。
阶段义务
-/
def check_50454684dd2d_51 : Clause := .duty "市城市供热主管部门在对供热经营企业进行综合评价时" "" "将延长供热期限、提高供热温度、居民满意度较高等情形作为奖励的重要依据"
theorem rule_50454684dd2d_51 (f : Key → Fact) :
    evaluate check_50454684dd2d_51 f = .opposed ↔ Opposed check_50454684dd2d_51 f :=
  opposed_iff _ _
example : probes check_50454684dd2d_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文节选
第二十二条（节选）　开发企业在商品房交付使用时，应当向买受人提供《住宅质量保证书》和《住宅使用说明书》。
阶段义务
-/
def check_f1305c0c50b3_22 : Clause := .duty "开发企业在商品房交付使用时" "" "向买受人提供《住宅质量保证书》和《住宅使用说明书》"
theorem rule_f1305c0c50b3_22 (f : Key → Fact) :
    evaluate check_f1305c0c50b3_22 f = .opposed ↔ Opposed check_f1305c0c50b3_22 f :=
  opposed_iff _ _
example : probes check_f1305c0c50b3_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第十七条（节选）　建设工程在办理建设工程规划许可时，应当有市园林绿化主管部门参加审查绿化指标。
阶段义务
-/
def check_6bf7c35e6774_17 : Clause := .duty "建设工程在办理建设工程规划许可时" "" "有市园林绿化主管部门参加审查绿化指标"
theorem rule_6bf7c35e6774_17 (f : Key → Fact) :
    evaluate check_6bf7c35e6774_17 f = .opposed ↔ Opposed check_6bf7c35e6774_17 f :=
  opposed_iff _ _
example : probes check_6bf7c35e6774_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第二十八条（节选）　用人单位在录（聘）用女职工时，应当依法与其签订劳动（聘用）合同或者服务协议。
阶段义务
-/
def check_9f45e7c83c59_28 : Clause := .duty "用人单位在录（聘）用女职工时" "" "依法与其签订劳动（聘用）合同或者服务协议"
theorem rule_9f45e7c83c59_28 (f : Key → Fact) :
    evaluate check_9f45e7c83c59_28 f = .opposed ↔ Opposed check_9f45e7c83c59_28 f :=
  opposed_iff _ _
example : probes check_9f45e7c83c59_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第三十二条（节选）　妇女在申请保障性住房时，任何部门和单位不得歧视、限制、排斥。
阶段禁止
-/
def check_9f45e7c83c59_32 : Clause := .ban "妇女在申请保障性住房时" "任何部门和单位" "歧视、限制、排斥"
theorem rule_9f45e7c83c59_32 (f : Key → Fact) :
    evaluate check_9f45e7c83c59_32 f = .opposed ↔ Opposed check_9f45e7c83c59_32 f :=
  opposed_iff _ _
example : probes check_9f45e7c83c59_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第八条（节选）　出让居住用地时，规划和自然资源主管部门应当在出具规划条件和划拨决定书中明确幼儿园配建要求、产权归属等内容。
阶段义务
-/
def check_d9106782bc39_8 : Clause := .duty "出让居住用地时" "规划和自然资源主管部门" "在出具规划条件和划拨决定书中明确幼儿园配建要求、产权归属等内容"
theorem rule_d9106782bc39_8 (f : Key → Fact) :
    evaluate check_d9106782bc39_8 f = .opposed ↔ Opposed check_d9106782bc39_8 f :=
  opposed_iff _ _
example : probes check_d9106782bc39_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第九条（节选）　民族乡人民政府在配备工作人员时，应当配备与少数民族人口比例相适应的少数民族人员。
阶段义务
-/
def check_0f14257b68c7_9 : Clause := .duty "民族乡人民政府在配备工作人员时" "" "配备与少数民族人口比例相适应的少数民族人员"
theorem rule_0f14257b68c7_9 (f : Key → Fact) :
    evaluate check_0f14257b68c7_9 f = .opposed ↔ Opposed check_0f14257b68c7_9 f :=
  opposed_iff _ _
example : probes check_0f14257b68c7_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第十三条（节选）　直接为少数民族生产、生活服务的或者以少数民族职工为主体的企业事业单位在招工时，应当招收适当数量的少数民族公民。
阶段义务
-/
def check_0f14257b68c7_13 : Clause := .duty "直接为少数民族生产、生活服务的或者以少数民族职工为主体的企业事业单位在招工时" "" "招收适当数量的少数民族公民"
theorem rule_0f14257b68c7_13 (f : Key → Fact) :
    evaluate check_0f14257b68c7_13 f = .opposed ↔ Opposed check_0f14257b68c7_13 f :=
  opposed_iff _ _
example : probes check_0f14257b68c7_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第十八条（节选）　市、县（市）、区人民政府在分配支援经济不发达地区专项资金及其他固定或者临时专项资金时，应当对经济发展水平较低的民族乡、少数民族聚居村给予照顾。
阶段义务
-/
def check_0f14257b68c7_18 : Clause := .duty "市、县（市）、区人民政府在分配支援经济不发达地区专项资金及其他固定或者临时专项资金时" "" "对经济发展水平较低的民族乡、少数民族聚居村给予照顾"
theorem rule_0f14257b68c7_18 (f : Key → Fact) :
    evaluate check_0f14257b68c7_18 f = .opposed ↔ Opposed check_0f14257b68c7_18 f :=
  opposed_iff _ _
example : probes check_0f14257b68c7_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第三十七条（节选）　在分配或调整职工住房时，不得使具有清真饮食习惯的少数民族和其他民族共同使用一个厨房。
阶段禁止
-/
def check_0f14257b68c7_37 : Clause := .ban "在分配或调整职工住房时" "" "使具有清真饮食习惯的少数民族和其他民族共同使用一个厨房"
theorem rule_0f14257b68c7_37 (f : Key → Fact) :
    evaluate check_0f14257b68c7_37 f = .opposed ↔ Opposed check_0f14257b68c7_37 f :=
  opposed_iff _ _
example : probes check_0f14257b68c7_37 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第十九条（节选）　道路两侧临街的建筑物前，应当按照有关规定进行绿化。
阶段义务
-/
def check_19bd959a2791_19 : Clause := .duty "道路两侧临街的建筑物前" "" "按照有关规定进行绿化"
theorem rule_19bd959a2791_19 (f : Key → Fact) :
    evaluate check_19bd959a2791_19 f = .opposed ↔ Opposed check_19bd959a2791_19 f :=
  opposed_iff _ _
example : probes check_19bd959a2791_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第十一条（节选）　新建、改建、扩建市政设施竣工后，建设单位应当及时组织竣工验收。
阶段义务
-/
def check_232aed0c9b24_11 : Clause := .duty "新建、改建、扩建市政设施竣工后" "建设单位" "及时组织竣工验收"
theorem rule_232aed0c9b24_11 (f : Key → Fact) :
    evaluate check_232aed0c9b24_11 f = .opposed ↔ Opposed check_232aed0c9b24_11 f :=
  opposed_iff _ _
example : probes check_232aed0c9b24_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第三十三条（节选）　城市桥涵改建、扩建时，架设管线及附属物的单位应当拆除、迁移管线及附属物。
阶段义务
-/
def check_232aed0c9b24_33 : Clause := .duty "城市桥涵改建、扩建时" "架设管线及附属物的单位" "拆除、迁移管线及附属物"
theorem rule_232aed0c9b24_33 (f : Key → Fact) :
    evaluate check_232aed0c9b24_33 f = .opposed ↔ Opposed check_232aed0c9b24_33 f :=
  opposed_iff _ _
example : probes check_232aed0c9b24_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第四十五条（节选）　工程竣工后，应当立即恢复城市功能照明设施。
阶段义务
-/
def check_232aed0c9b24_45 : Clause := .duty "工程竣工后" "" "立即恢复城市功能照明设施"
theorem rule_232aed0c9b24_45 (f : Key → Fact) :
    evaluate check_232aed0c9b24_45 f = .opposed ↔ Opposed check_232aed0c9b24_45 f :=
  opposed_iff _ _
example : probes check_232aed0c9b24_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第五十六条（节选）　建设工程开工前，建设单位应当查明工程建设范围内城市排水设施的相关情况。
阶段义务
-/
def check_232aed0c9b24_56 : Clause := .duty "建设工程开工前" "建设单位" "查明工程建设范围内城市排水设施的相关情况"
theorem rule_232aed0c9b24_56 (f : Key → Fact) :
    evaluate check_232aed0c9b24_56 f = .opposed ↔ Opposed check_232aed0c9b24_56 f :=
  opposed_iff _ _
example : probes check_232aed0c9b24_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第十五条（节选）　登记机构实地查看时，申请人应当予以配合。
阶段义务
-/
def check_d00e61dcbfa1_15 : Clause := .duty "登记机构实地查看时" "申请人" "予以配合"
theorem rule_d00e61dcbfa1_15 (f : Key → Fact) :
    evaluate check_d00e61dcbfa1_15 f = .opposed ↔ Opposed check_d00e61dcbfa1_15 f :=
  opposed_iff _ _
example : probes check_d00e61dcbfa1_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第二十二条（节选）　在补发集体土地范围内村民住房的房屋权属证书、登记证明前，登记机构应当就补发事项在房屋所在地农村集体经济组织内公告。
阶段义务
-/
def check_d00e61dcbfa1_22 : Clause := .duty "在补发集体土地范围内村民住房的房屋权属证书、登记证明前" "登记机构" "就补发事项在房屋所在地农村集体经济组织内公告"
theorem rule_d00e61dcbfa1_22 (f : Key → Fact) :
    evaluate check_d00e61dcbfa1_22 f = .opposed ↔ Opposed check_d00e61dcbfa1_22 f :=
  opposed_iff _ _
example : probes check_d00e61dcbfa1_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第六十九条（节选）　依法对房屋进行查封、预查封前，人民法院应当向登记机构查询该房屋的权属及相关信息。
阶段义务
-/
def check_d00e61dcbfa1_69 : Clause := .duty "依法对房屋进行查封、预查封前" "人民法院" "向登记机构查询该房屋的权属及相关信息"
theorem rule_d00e61dcbfa1_69 (f : Key → Fact) :
    evaluate check_d00e61dcbfa1_69 f = .opposed ↔ Opposed check_d00e61dcbfa1_69 f :=
  opposed_iff _ _
example : probes check_d00e61dcbfa1_69 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第二十条（节选）　不可移动文物在修缮、保养时，不得改变其外观风貌、结构体系和基本空间布局。
阶段禁止
-/
def check_5308d29a92f2_20 : Clause := .ban "不可移动文物在修缮、保养时" "" "改变其外观风貌、结构体系和基本空间布局"
theorem rule_5308d29a92f2_20 (f : Key → Fact) :
    evaluate check_5308d29a92f2_20 f = .opposed ↔ Opposed check_5308d29a92f2_20 f :=
  opposed_iff _ _
example : probes check_5308d29a92f2_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第二十二条（节选）　当温湿度高于或者低于规定标准时，应当采取措施予以调节。
阶段义务
-/
def check_9ee2f44c6a15_22 : Clause := .duty "当温湿度高于或者低于规定标准时" "" "采取措施予以调节"
theorem rule_9ee2f44c6a15_22 (f : Key → Fact) :
    evaluate check_9ee2f44c6a15_22 f = .opposed ↔ Opposed check_9ee2f44c6a15_22 f :=
  opposed_iff _ _
example : probes check_9ee2f44c6a15_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第三十七条（节选）　乡镇人民政府、街道办事处、居民委员会、村民委员会收到当地气象台站发布的气象灾害预警信息后，应当利用微信短信、有线广播、高音喇叭、鸣锣吹哨、上门告知等方式及时传播气象灾害预警信息。
阶段义务
-/
def check_496f77c7568f_37 : Clause := .duty "乡镇人民政府、街道办事处、居民委员会、村民委员会收到当地气象台站发布的气象灾害预警信息后" "" "利用微信短信、有线广播、高音喇叭、鸣锣吹哨、上门告知等方式及时传播气象灾害预警信息"
theorem rule_496f77c7568f_37 (f : Key → Fact) :
    evaluate check_496f77c7568f_37 f = .opposed ↔ Opposed check_496f77c7568f_37 f :=
  opposed_iff _ _
example : probes check_496f77c7568f_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第十五条（节选）　划定永久基本农田时，不得擅自改变原承包者的承包经营权。
阶段禁止
-/
def check_ed6aa9107147_15 : Clause := .ban "划定永久基本农田时" "" "擅自改变原承包者的承包经营权"
theorem rule_ed6aa9107147_15 (f : Key → Fact) :
    evaluate check_ed6aa9107147_15 f = .opposed ↔ Opposed check_ed6aa9107147_15 f :=
  opposed_iff _ _
example : probes check_ed6aa9107147_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文节选
第十七条（节选）　海绵城市设施竣工验收合格后，建设单位应当及时将海绵城市设施以及相关工程档案、运行维护要求等资料移交给海绵城市设施的运行维护责任人。
阶段义务
-/
def check_8538a111b5d9_17 : Clause := .duty "海绵城市设施竣工验收合格后" "建设单位" "及时将海绵城市设施以及相关工程档案、运行维护要求等资料移交给海绵城市设施的运行维护责任人"
theorem rule_8538a111b5d9_17 (f : Key → Fact) :
    evaluate check_8538a111b5d9_17 f = .opposed ↔ Opposed check_8538a111b5d9_17 f :=
  opposed_iff _ _
example : probes check_8538a111b5d9_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市燃放烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f9f63887
原文节选
第七条（节选）　未经市公安部门许可，任何单位和个人不得举办焰火晚会以及其他大型焰火燃放活动。
批准或同意等前提
-/
def check_6ec4b6f58f1c_7 : Clause := .ban "未经市公安部门许可" "任何单位和个人" "举办焰火晚会以及其他大型焰火燃放活动"
theorem rule_6ec4b6f58f1c_7 (f : Key → Fact) :
    evaluate check_6ec4b6f58f1c_7 f = .opposed ↔ Opposed check_6ec4b6f58f1c_7 f :=
  opposed_iff _ _
example : probes check_6ec4b6f58f1c_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第五十七条（节选）　燃气安全事故发生后，燃气经营企业应当立即启动本单位燃气安全事故应急预案组织抢险、抢修。
阶段义务
-/
def check_efdbfeede6b7_57 : Clause := .duty "燃气安全事故发生后" "燃气经营企业" "立即启动本单位燃气安全事故应急预案组织抢险、抢修"
theorem rule_efdbfeede6b7_57 (f : Key → Fact) :
    evaluate check_efdbfeede6b7_57 f = .opposed ↔ Opposed check_efdbfeede6b7_57 f :=
  opposed_iff _ _
example : probes check_efdbfeede6b7_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第十二条（节选）　建设单位向电梯使用管理单位移交电梯时，应当移交完整的电梯安全技术档案和电梯使用标志。
阶段义务
-/
def check_e17ad2032e30_12 : Clause := .duty "建设单位向电梯使用管理单位移交电梯时" "" "移交完整的电梯安全技术档案和电梯使用标志"
theorem rule_e17ad2032e30_12 (f : Key → Fact) :
    evaluate check_e17ad2032e30_12 f = .opposed ↔ Opposed check_e17ad2032e30_12 f :=
  opposed_iff _ _
example : probes check_e17ad2032e30_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第三十六条（节选）　住宅小区电梯经安全评估后，电梯使用管理单位应当将评估结论张贴在电梯轿厢内或者出入口的显著位置。
阶段义务
-/
def check_e17ad2032e30_36 : Clause := .duty "住宅小区电梯经安全评估后" "电梯使用管理单位" "将评估结论张贴在电梯轿厢内或者出入口的显著位置"
theorem rule_e17ad2032e30_36 (f : Key → Fact) :
    evaluate check_e17ad2032e30_36 f = .opposed ↔ Opposed check_e17ad2032e30_36 f :=
  opposed_iff _ _
example : probes check_e17ad2032e30_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第三十一条（节选）　发生重大灾害、事故、疾病流行或者其他意外情况时，院前医疗急救机构及其急救人员应当服从卫生健康主管部门的调遣。
阶段义务
-/
def check_ce4d30c74586_31 : Clause := .duty "发生重大灾害、事故、疾病流行或者其他意外情况时" "院前医疗急救机构及其急救人员" "服从卫生健康主管部门的调遣"
theorem rule_ce4d30c74586_31 (f : Key → Fact) :
    evaluate check_ce4d30c74586_31 f = .opposed ↔ Opposed check_ce4d30c74586_31 f :=
  opposed_iff _ _
example : probes check_ce4d30c74586_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第十四条（节选）　老年人与子女或者其他亲属共同购买、建造房屋以及改建共有房屋时，应当优先满足老年人的住房需求。
阶段义务
-/
def check_9463d9cc8fa7_14 : Clause := .duty "老年人与子女或者其他亲属共同购买、建造房屋以及改建共有房屋时" "" "优先满足老年人的住房需求"
theorem rule_9463d9cc8fa7_14 (f : Key → Fact) :
    evaluate check_9463d9cc8fa7_14 f = .opposed ↔ Opposed check_9463d9cc8fa7_14 f :=
  opposed_iff _ _
example : probes check_9463d9cc8fa7_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第二十七条（节选）　养老服务设施用地因城市建设需要被依法征收时，应当为养老服务设施优先安排不少于原用地面积的建设用地。
阶段义务
-/
def check_9463d9cc8fa7_27 : Clause := .duty "养老服务设施用地因城市建设需要被依法征收时" "" "为养老服务设施优先安排不少于原用地面积的建设用地"
theorem rule_9463d9cc8fa7_27 (f : Key → Fact) :
    evaluate check_9463d9cc8fa7_27 f = .opposed ↔ Opposed check_9463d9cc8fa7_27 f :=
  opposed_iff _ _
example : probes check_9463d9cc8fa7_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第六条（节选）　屠宰畜禽以及生产、加工、贮存、运输、销售等经营肉品过程中，应当尊重少数民族传统习俗。
阶段义务
-/
def check_d77b6c85b624_6 : Clause := .duty "屠宰畜禽以及生产、加工、贮存、运输、销售等经营肉品过程中" "" "尊重少数民族传统习俗"
theorem rule_d77b6c85b624_6 (f : Key → Fact) :
    evaluate check_d77b6c85b624_6 f = .opposed ↔ Opposed check_d77b6c85b624_6 f :=
  opposed_iff _ _
example : probes check_d77b6c85b624_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第二十四条（节选）　当产品结构或者生产、用水工艺发生变化时，应当在半年内进行复测。
阶段义务
-/
def check_3cc866b87cd9_24 : Clause := .duty "当产品结构或者生产、用水工艺发生变化时" "" "在半年内进行复测"
theorem rule_3cc866b87cd9_24 (f : Key → Fact) :
    evaluate check_3cc866b87cd9_24 f = .opposed ↔ Opposed check_3cc866b87cd9_24 f :=
  opposed_iff _ _
example : probes check_3cc866b87cd9_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第二十八条（节选）　未经市交通运输主管部门批准，轨道交通运营单位不得擅自暂停线路运行。
批准或同意等前提
-/
def check_2ed894ca30c5_28 : Clause := .ban "未经市交通运输主管部门批准" "轨道交通运营单位" "擅自暂停线路运行"
theorem rule_2ed894ca30c5_28 (f : Key → Fact) :
    evaluate check_2ed894ca30c5_28 f = .opposed ↔ Opposed check_2ed894ca30c5_28 f :=
  opposed_iff _ _
example : probes check_2ed894ca30c5_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文节选
第八条（节选）　建设城市新区、开发区、工业园区时，各级政府应当建设配套的提供邮政普遍服务的邮政设施。
阶段义务
-/
def check_ecc38452e79c_8 : Clause := .duty "建设城市新区、开发区、工业园区时" "各级政府" "建设配套的提供邮政普遍服务的邮政设施"
theorem rule_ecc38452e79c_8 (f : Key → Fact) :
    evaluate check_ecc38452e79c_8 f = .opposed ↔ Opposed check_ecc38452e79c_8 f :=
  opposed_iff _ _
example : probes check_ecc38452e79c_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第十四条（节选）　由于环境影响对野生动物造成危害时，野生动物保护主管部门应当会同有关部门进行调查处理。
阶段义务
-/
def check_0c94c44f86b9_14 : Clause := .duty "由于环境影响对野生动物造成危害时" "野生动物保护主管部门" "会同有关部门进行调查处理"
theorem rule_0c94c44f86b9_14 (f : Key → Fact) :
    evaluate check_0c94c44f86b9_14 f = .opposed ↔ Opposed check_0c94c44f86b9_14 f :=
  opposed_iff _ _
example : probes check_0c94c44f86b9_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第十五条（节选）　国家、省重点保护野生动物受到自然灾害、重大环境污染事故等突发事件威胁时，当地人民政府应当及时采取应急救助措施。
阶段义务
-/
def check_0c94c44f86b9_15 : Clause := .duty "国家、省重点保护野生动物受到自然灾害、重大环境污染事故等突发事件威胁时" "当地人民政府" "及时采取应急救助措施"
theorem rule_0c94c44f86b9_15 (f : Key → Fact) :
    evaluate check_0c94c44f86b9_15 f = .opposed ↔ Opposed check_0c94c44f86b9_15 f :=
  opposed_iff _ _
example : probes check_0c94c44f86b9_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第二十七条（节选）　医疗卫生机构接受家庭暴力受害人就诊时，应当做好诊断、治疗记录。
阶段义务
-/
def check_b285b05dbf89_27 : Clause := .duty "医疗卫生机构接受家庭暴力受害人就诊时" "" "做好诊断、治疗记录"
theorem rule_b285b05dbf89_27 (f : Key → Fact) :
    evaluate check_b285b05dbf89_27 f = .opposed ↔ Opposed check_b285b05dbf89_27 f :=
  opposed_iff _ _
example : probes check_b285b05dbf89_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第二十八条（节选）　家庭暴力受害人及其委托代理人在收集家庭暴力证明材料时，知悉情况的有关单位、组织和个人应当如实提供。
阶段义务
-/
def check_b285b05dbf89_28 : Clause := .duty "家庭暴力受害人及其委托代理人在收集家庭暴力证明材料时" "知悉情况的有关单位、组织和个人" "如实提供"
theorem rule_b285b05dbf89_28 (f : Key → Fact) :
    evaluate check_b285b05dbf89_28 f = .opposed ↔ Opposed check_b285b05dbf89_28 f :=
  opposed_iff _ _
example : probes check_b285b05dbf89_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第十四条（节选）　汽开区分区规划经批准后，任何单位和个人不得擅自变更和调整。
阶段禁止
-/
def check_9a4f77c01dfc_14 : Clause := .ban "汽开区分区规划经批准后" "任何单位和个人" "擅自变更和调整"
theorem rule_9a4f77c01dfc_14 (f : Key → Fact) :
    evaluate check_9a4f77c01dfc_14 f = .opposed ↔ Opposed check_9a4f77c01dfc_14 f :=
  opposed_iff _ _
example : probes check_9a4f77c01dfc_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第八条（节选）　度假区总体规划、土地利用规划、生态环境保护规划等规划经依法批准后，任何单位和个人不得擅自变更和调整。
阶段禁止
-/
def check_1be11c7ab170_8 : Clause := .ban "度假区总体规划、土地利用规划、生态环境保护规划等规划经依法批准后" "任何单位和个人" "擅自变更和调整"
theorem rule_1be11c7ab170_8 (f : Key → Fact) :
    evaluate check_1be11c7ab170_8 f = .opposed ↔ Opposed check_1be11c7ab170_8 f :=
  opposed_iff _ _
example : probes check_1be11c7ab170_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第十条（节选）　项目建设过程中，建设单位应当同时实施环境影响报告书、环境影响报告表以及环境影响评价文件审批部门审批意见中提出的环境保护对策措施。
阶段义务
-/
def check_1be11c7ab170_10 : Clause := .duty "项目建设过程中" "建设单位" "同时实施环境影响报告书、环境影响报告表以及环境影响评价文件审批部门审批意见中提出的环境保护对策措施"
theorem rule_1be11c7ab170_10 (f : Key → Fact) :
    evaluate check_1be11c7ab170_10 f = .opposed ↔ Opposed check_1be11c7ab170_10 f :=
  opposed_iff _ _
example : probes check_1be11c7ab170_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第十八条（节选）　公安机关在审批度假区内举办的大型赛事或者大型游乐等活动时，应当提前征求度假区管委会的意见。
阶段义务
-/
def check_1be11c7ab170_18 : Clause := .duty "公安机关在审批度假区内举办的大型赛事或者大型游乐等活动时" "" "提前征求度假区管委会的意见"
theorem rule_1be11c7ab170_18 (f : Key → Fact) :
    evaluate check_1be11c7ab170_18 f = .opposed ↔ Opposed check_1be11c7ab170_18 f :=
  opposed_iff _ _
example : probes check_1be11c7ab170_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
