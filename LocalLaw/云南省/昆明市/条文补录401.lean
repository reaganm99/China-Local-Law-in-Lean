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

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文节选
第八条（节选）　有住校学生的，应当按照国家规定的标准增加建筑和用地的面积。
条件义务
-/
def check_2bcc2f292a39_8 : Clause := .duty "有住校学生的" "" "按照国家规定的标准增加建筑和用地的面积"
theorem rule_2bcc2f292a39_8 (f : Key → Fact) :
    evaluate check_2bcc2f292a39_8 f = .opposed ↔ Opposed check_2bcc2f292a39_8 f :=
  opposed_iff _ _
example : probes check_2bcc2f292a39_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第三十六条（节选）　法制委员会、法制工作委员会和有关委员会之间对地方性法规草案的重要问题意见不一致的，应当向主任会议报告。
条件义务
-/
def check_ad2f08168a05_36 : Clause := .duty "法制委员会、法制工作委员会和有关委员会之间对地方性法规草案的重要问题意见不一致的" "" "向主任会议报告"
theorem rule_ad2f08168a05_36 (f : Key → Fact) :
    evaluate check_ad2f08168a05_36 f = .opposed ↔ Opposed check_ad2f08168a05_36 f :=
  opposed_iff _ _
example : probes check_ad2f08168a05_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第五十二条（节选）　地方性法规明确要求有关机关对专门事项作出配套具体规定的，有关机关应当自地方性法规施行之日起1年内作出规定。
条件义务
-/
def check_ad2f08168a05_52 : Clause := .duty "地方性法规明确要求有关机关对专门事项作出配套具体规定的" "有关机关" "自地方性法规施行之日起1年内作出规定"
theorem rule_ad2f08168a05_52 (f : Key → Fact) :
    evaluate check_ad2f08168a05_52 f = .opposed ↔ Opposed check_ad2f08168a05_52 f :=
  opposed_iff _ _
example : probes check_ad2f08168a05_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第二十五条（节选）　列席会议的人员因病或者其他特殊原因不能列席会议的，应当向大会秘书长书面请假。
条件义务
-/
def check_2a43a59234a9_25 : Clause := .duty "列席会议的人员因病或者其他特殊原因不能列席会议的" "" "向大会秘书长书面请假"
theorem rule_2a43a59234a9_25 (f : Key → Fact) :
    evaluate check_2a43a59234a9_25 f = .opposed ↔ Opposed check_2a43a59234a9_25 f :=
  opposed_iff _ _
example : probes check_2a43a59234a9_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第六十七条（节选）　在专门委员会会议上答复的，有关的专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_2a43a59234a9_67 : Clause := .duty "在专门委员会会议上答复的" "有关的专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_2a43a59234a9_67 (f : Key → Fact) :
    evaluate check_2a43a59234a9_67 f = .opposed ↔ Opposed check_2a43a59234a9_67 f :=
  opposed_iff _ _
example : probes check_2a43a59234a9_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第七十条（节选）　提供材料的公民要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_2a43a59234a9_70 : Clause := .duty "提供材料的公民要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_2a43a59234a9_70 (f : Key → Fact) :
    evaluate check_2a43a59234a9_70 f = .opposed ↔ Opposed check_2a43a59234a9_70 f :=
  opposed_iff _ _
example : probes check_2a43a59234a9_70 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市人民防空工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c909689477dbf
原文节选
第七条（节选）　变更施工图设计的，不得降低防护类别和抗力等级。
条件禁止
-/
def check_f9dae1a85e8b_7 : Clause := .ban "变更施工图设计的" "" "降低防护类别和抗力等级"
theorem rule_f9dae1a85e8b_7 (f : Key → Fact) :
    evaluate check_f9dae1a85e8b_7 f = .opposed ↔ Opposed check_f9dae1a85e8b_7 f :=
  opposed_iff _ _
example : probes check_f9dae1a85e8b_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第二十一条（节选）　期限届满后需要延续的，应当重新提出申请。
条件义务
-/
def check_d63762267307_21 : Clause := .duty "期限届满后需要延续的" "" "重新提出申请"
theorem rule_d63762267307_21 (f : Key → Fact) :
    evaluate check_d63762267307_21 f = .opposed ↔ Opposed check_d63762267307_21 f :=
  opposed_iff _ _
example : probes check_d63762267307_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2
原文节选
第六条（节选）　经批准的公园发展规划确需调整的，应当按照原审批程序报批。
条件义务
-/
def check_e033b96895f6_6 : Clause := .duty "经批准的公园发展规划确需调整的" "" "按照原审批程序报批"
theorem rule_e033b96895f6_6 (f : Key → Fact) :
    evaluate check_e033b96895f6_6 f = .opposed ↔ Opposed check_e033b96895f6_6 f :=
  opposed_iff _ _
example : probes check_e033b96895f6_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第十四条（节选）　经法定程序批准改变养老服务设施建设用地用途、养老服务设施用途或者拆除养老服务设施的，应当及时按照不低于原有规模和标准就近补建或者置换。
条件义务
-/
def check_314241a8136c_14 : Clause := .duty "经法定程序批准改变养老服务设施建设用地用途、养老服务设施用途或者拆除养老服务设施的" "" "及时按照不低于原有规模和标准就近补建或者置换"
theorem rule_314241a8136c_14 (f : Key → Fact) :
    evaluate check_314241a8136c_14 f = .opposed ↔ Opposed check_314241a8136c_14 f :=
  opposed_iff _ _
example : probes check_314241a8136c_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第四十五条（节选）　民政、市场监管、住房城乡建设等部门应当依法制定养老服务设施、服务、管理、技术、安全等规范，并依照标准和规范实施监督管理。
并列义务
-/
def check_314241a8136c_45 : Clause := .both "民政、市场监管、住房城乡建设等部门" "依法制定养老服务设施、服务、管理、技术、安全等规范" "依照标准和规范实施监督管理"
theorem rule_314241a8136c_45 (f : Key → Fact) :
    evaluate check_314241a8136c_45 f = .opposed ↔ Opposed check_314241a8136c_45 f :=
  opposed_iff _ _
example : probes check_314241a8136c_45 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第五十条（节选）　公安、金融监管、市场监管、民政等部门应当对养老服务领域非法集资、诈骗等违法行为进行监测、分析和风险警示，并依法予以查处。
并列义务
-/
def check_314241a8136c_50 : Clause := .both "公安、金融监管、市场监管、民政等部门" "对养老服务领域非法集资、诈骗等违法行为进行监测、分析和风险警示" "依法予以查处"
theorem rule_314241a8136c_50 (f : Key → Fact) :
    evaluate check_314241a8136c_50 f = .opposed ↔ Opposed check_314241a8136c_50 f :=
  opposed_iff _ _
example : probes check_314241a8136c_50 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市区（市）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d93f2cd3aa4
原文节选
第十一条（节选）　不属于街道职权范围的，应当向区（市）人大常委会报告。
条件义务
-/
def check_40cac6144dfc_11 : Clause := .duty "不属于街道职权范围的" "" "向区（市）人大常委会报告"
theorem rule_40cac6144dfc_11 (f : Key → Fact) :
    evaluate check_40cac6144dfc_11 f = .opposed ↔ Opposed check_40cac6144dfc_11 f :=
  opposed_iff _ _
example : probes check_40cac6144dfc_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第十七条（节选）　因预先保护对有关单位或者个人的合法权益造成损失的，县（市、区）人民政府应当给予补偿。
条件义务
-/
def check_1fb030bb8a9d_17 : Clause := .duty "因预先保护对有关单位或者个人的合法权益造成损失的" "县（市、区）人民政府" "给予补偿"
theorem rule_1fb030bb8a9d_17 (f : Key → Fact) :
    evaluate check_1fb030bb8a9d_17 f = .opposed ↔ Opposed check_1fb030bb8a9d_17 f :=
  opposed_iff _ _
example : probes check_1fb030bb8a9d_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第二十一条（节选）　修改控制性详细规划、城市天际线控制规划涉及城市、镇总体规划强制性内容的，应当先修改总体规划。
条件义务
-/
def check_56aa018d56cd_21 : Clause := .duty "修改控制性详细规划、城市天际线控制规划涉及城市、镇总体规划强制性内容的" "" "先修改总体规划"
theorem rule_56aa018d56cd_21 (f : Key → Fact) :
    evaluate check_56aa018d56cd_21 f = .opposed ↔ Opposed check_56aa018d56cd_21 f :=
  opposed_iff _ _
example : probes check_56aa018d56cd_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第二十四条（节选）　未取得规划许可的，不得进行建设。
条件禁止
-/
def check_56aa018d56cd_24 : Clause := .ban "未取得规划许可的" "" "进行建设"
theorem rule_56aa018d56cd_24 (f : Key → Fact) :
    evaluate check_56aa018d56cd_24 f = .opposed ↔ Opposed check_56aa018d56cd_24 f :=
  opposed_iff _ _
example : probes check_56aa018d56cd_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第三十三条（节选）　对符合条件的，应当发放建设用地规划许可证。
条件义务
-/
def check_56aa018d56cd_33 : Clause := .duty "对符合条件的" "" "发放建设用地规划许可证"
theorem rule_56aa018d56cd_33 (f : Key → Fact) :
    evaluate check_56aa018d56cd_33 f = .opposed ↔ Opposed check_56aa018d56cd_33 f :=
  opposed_iff _ _
example : probes check_56aa018d56cd_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第三十五条（节选）　对符合条件的，城乡规划主管部门应当核发建设工程规划许可证。
条件义务
-/
def check_56aa018d56cd_35 : Clause := .duty "对符合条件的" "城乡规划主管部门" "核发建设工程规划许可证"
theorem rule_56aa018d56cd_35 (f : Key → Fact) :
    evaluate check_56aa018d56cd_35 f = .opposed ↔ Opposed check_56aa018d56cd_35 f :=
  opposed_iff _ _
example : probes check_56aa018d56cd_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第三十九条（节选）　需要建设临时建筑物、构筑物或者临时市政管线工程的，建设单位或者个人应当向城乡规划主管部门申请核发临时建设工程规划许可证。
条件义务
-/
def check_56aa018d56cd_39 : Clause := .duty "需要建设临时建筑物、构筑物或者临时市政管线工程的" "建设单位或者个人" "向城乡规划主管部门申请核发临时建设工程规划许可证"
theorem rule_56aa018d56cd_39 (f : Key → Fact) :
    evaluate check_56aa018d56cd_39 f = .opposed ↔ Opposed check_56aa018d56cd_39 f :=
  opposed_iff _ _
example : probes check_56aa018d56cd_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第四十二条（节选）　建设工程规划许可变更涉及总平面图修改的，城乡规划主管部门应当向社会公告。
条件义务
-/
def check_56aa018d56cd_42 : Clause := .duty "建设工程规划许可变更涉及总平面图修改的" "城乡规划主管部门" "向社会公告"
theorem rule_56aa018d56cd_42 (f : Key → Fact) :
    evaluate check_56aa018d56cd_42 f = .opposed ↔ Opposed check_56aa018d56cd_42 f :=
  opposed_iff _ _
example : probes check_56aa018d56cd_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第四十七条（节选）　市、县（市）、东川区人民政府应当每年向本级人民代表大会常务委员会报告城乡规划的实施情况，并接受监督。
并列义务
-/
def check_56aa018d56cd_47 : Clause := .both "市、县（市）、东川区人民政府" "每年向本级人民代表大会常务委员会报告城乡规划的实施情况" "接受监督"
theorem rule_56aa018d56cd_47 (f : Key → Fact) :
    evaluate check_56aa018d56cd_47 f = .opposed ↔ Opposed check_56aa018d56cd_47 f :=
  opposed_iff _ _
example : probes check_56aa018d56cd_47 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第十八条（节选）　卫生健康行政管理部门应当加强生活饮用水的卫生监督监测工作，并建立居民生活饮用水卫生监测信息公示制度。
并列义务
-/
def check_bc9b53592022_18 : Clause := .both "卫生健康行政管理部门" "加强生活饮用水的卫生监督监测工作" "建立居民生活饮用水卫生监测信息公示制度"
theorem rule_bc9b53592022_18 (f : Key → Fact) :
    evaluate check_bc9b53592022_18 f = .opposed ↔ Opposed check_bc9b53592022_18 f :=
  opposed_iff _ _
example : probes check_bc9b53592022_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第三十五条（节选）　新建、改建、扩建的建筑物对水压要求超过城市供水管网水压标准的，建设单位应当配套建设二次供水设施设备。
条件义务
-/
def check_bc9b53592022_35 : Clause := .duty "新建、改建、扩建的建筑物对水压要求超过城市供水管网水压标准的" "建设单位" "配套建设二次供水设施设备"
theorem rule_bc9b53592022_35 (f : Key → Fact) :
    evaluate check_bc9b53592022_35 f = .opposed ↔ Opposed check_bc9b53592022_35 f :=
  opposed_iff _ _
example : probes check_bc9b53592022_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第十六条（节选）　以非开挖方式敷设城市地下管线的，建设单位应当在地面设置永久性标识。
条件义务
-/
def check_7ada2b8e38d2_16 : Clause := .duty "以非开挖方式敷设城市地下管线的" "建设单位" "在地面设置永久性标识"
theorem rule_7ada2b8e38d2_16 (f : Key → Fact) :
    evaluate check_7ada2b8e38d2_16 f = .opposed ↔ Opposed check_7ada2b8e38d2_16 f :=
  opposed_iff _ _
example : probes check_7ada2b8e38d2_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第十七条（节选）　因场地条件或者地下空间占用等原因需变动地下管线平面位置、标高和规格的，建设单位应当按照程序办理变更手续。
条件义务
-/
def check_7ada2b8e38d2_17 : Clause := .duty "因场地条件或者地下空间占用等原因需变动地下管线平面位置、标高和规格的" "建设单位" "按照程序办理变更手续"
theorem rule_7ada2b8e38d2_17 (f : Key → Fact) :
    evaluate check_7ada2b8e38d2_17 f = .opposed ↔ Opposed check_7ada2b8e38d2_17 f :=
  opposed_iff _ _
example : probes check_7ada2b8e38d2_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第二十一条（节选）　无地下管线资料或者不能确认地下管线准确位置的，建设单位应当探明地下管线情况后方可施工。
条件义务
-/
def check_7ada2b8e38d2_21 : Clause := .duty "无地下管线资料或者不能确认地下管线准确位置的" "建设单位" "探明地下管线情况后方可施工"
theorem rule_7ada2b8e38d2_21 (f : Key → Fact) :
    evaluate check_7ada2b8e38d2_21 f = .opposed ↔ Opposed check_7ada2b8e38d2_21 f :=
  opposed_iff _ _
example : probes check_7ada2b8e38d2_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第二十五条（节选）　确需迁移、变更的，应当经城乡规划行政管理部门批准。
条件义务
-/
def check_7ada2b8e38d2_25 : Clause := .duty "确需迁移、变更的" "" "经城乡规划行政管理部门批准"
theorem rule_7ada2b8e38d2_25 (f : Key → Fact) :
    evaluate check_7ada2b8e38d2_25 f = .opposed ↔ Opposed check_7ada2b8e38d2_25 f :=
  opposed_iff _ _
example : probes check_7ada2b8e38d2_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第三十条（节选）　市政基础设施建设中城市地下管线因紧急抢修后发生管位变化或者管线迁改的，地下管线权属、使用单位应当在工程完成后1个月内将有关管线档案资料报送市政基础设施建设单位。
条件义务
-/
def check_7ada2b8e38d2_30 : Clause := .duty "市政基础设施建设中城市地下管线因紧急抢修后发生管位变化或者管线迁改的" "地下管线权属、使用单位" "在工程完成后1个月内将有关管线档案资料报送市政基础设施建设单位"
theorem rule_7ada2b8e38d2_30 (f : Key → Fact) :
    evaluate check_7ada2b8e38d2_30 f = .opposed ↔ Opposed check_7ada2b8e38d2_30 f :=
  opposed_iff _ _
example : probes check_7ada2b8e38d2_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第三十一条（节选）　管线权属、使用单位增加或者减少管沟中管线数量的，应当向城乡规划行政管理部门备案。
条件义务
-/
def check_7ada2b8e38d2_31 : Clause := .duty "管线权属、使用单位增加或者减少管沟中管线数量的" "" "向城乡规划行政管理部门备案"
theorem rule_7ada2b8e38d2_31 (f : Key → Fact) :
    evaluate check_7ada2b8e38d2_31 f = .opposed ↔ Opposed check_7ada2b8e38d2_31 f :=
  opposed_iff _ _
example : probes check_7ada2b8e38d2_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第十四条（节选）　未取得行政执法资格的，不得从事行政执法活动。
条件禁止
-/
def check_e0b7f11ad147_14 : Clause := .ban "未取得行政执法资格的" "" "从事行政执法活动"
theorem rule_e0b7f11ad147_14 (f : Key → Fact) :
    evaluate check_e0b7f11ad147_14 f = .opposed ↔ Opposed check_e0b7f11ad147_14 f :=
  opposed_iff _ _
example : probes check_e0b7f11ad147_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第十二条（节选）　需要增加用水量的，应当向市节约用水管理机构提出增加计划用水指标的申请。
条件义务
-/
def check_07a174633bef_12 : Clause := .duty "需要增加用水量的" "" "向市节约用水管理机构提出增加计划用水指标的申请"
theorem rule_07a174633bef_12 (f : Key → Fact) :
    evaluate check_07a174633bef_12 f = .opposed ↔ Opposed check_07a174633bef_12 f :=
  opposed_iff _ _
example : probes check_07a174633bef_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第十五条（节选）　城市轨道交通建设经营单位或者施工单位对已有的建（构）筑物、管线及其他设施造成实际损害的，应当承担法律责任。
条件义务
-/
def check_9fe057337e06_15 : Clause := .duty "城市轨道交通建设经营单位或者施工单位对已有的建（构）筑物、管线及其他设施造成实际损害的" "" "承担法律责任"
theorem rule_9fe057337e06_15 (f : Key → Fact) :
    evaluate check_9fe057337e06_15 f = .opposed ↔ Opposed check_9fe057337e06_15 f :=
  opposed_iff _ _
example : probes check_9fe057337e06_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第三十一条（节选）　乘客越站乘车的，应当补交超过部分的票款。
条件义务
-/
def check_9fe057337e06_31 : Clause := .duty "乘客越站乘车的" "" "补交超过部分的票款"
theorem rule_9fe057337e06_31 (f : Key → Fact) :
    evaluate check_9fe057337e06_31 f = .opposed ↔ Opposed check_9fe057337e06_31 f :=
  opposed_iff _ _
example : probes check_9fe057337e06_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第五十条（节选）　城市轨道交通建设经营单位应当制定突发事件具体应急预案，并组织演练。
并列义务
-/
def check_9fe057337e06_50 : Clause := .both "城市轨道交通建设经营单位" "制定突发事件具体应急预案" "组织演练"
theorem rule_9fe057337e06_50 (f : Key → Fact) :
    evaluate check_9fe057337e06_50 f = .opposed ↔ Opposed check_9fe057337e06_50 f :=
  opposed_iff _ _
example : probes check_9fe057337e06_50 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第五十二条（节选）　因节假日、大型活动等原因引起客流量上升的，城市轨道交通建设经营单位应当及时增加运力。
条件义务
-/
def check_9fe057337e06_52 : Clause := .duty "因节假日、大型活动等原因引起客流量上升的" "城市轨道交通建设经营单位" "及时增加运力"
theorem rule_9fe057337e06_52 (f : Key → Fact) :
    evaluate check_9fe057337e06_52 f = .opposed ↔ Opposed check_9fe057337e06_52 f :=
  opposed_iff _ _
example : probes check_9fe057337e06_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第九条（节选）　投资建设城市道路的，应当依法办理相关审批手续。
条件义务
-/
def check_683f3652a228_9 : Clause := .duty "投资建设城市道路的" "" "依法办理相关审批手续"
theorem rule_683f3652a228_9 (f : Key → Fact) :
    evaluate check_683f3652a228_9 f = .opposed ↔ Opposed check_683f3652a228_9 f :=
  opposed_iff _ _
example : probes check_683f3652a228_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第四条（节选）　市、县（市、区）人民政府应当将城镇排水与污水处理工作纳入国民经济和社会发展规划，并将所需经费纳入本级财政预算。
并列义务
-/
def check_b731d81dfe0d_4 : Clause := .both "市、县（市、区）人民政府" "将城镇排水与污水处理工作纳入国民经济和社会发展规划" "将所需经费纳入本级财政预算"
theorem rule_b731d81dfe0d_4 (f : Key → Fact) :
    evaluate check_b731d81dfe0d_4 f = .opposed ↔ Opposed check_b731d81dfe0d_4 f :=
  opposed_iff _ _
example : probes check_b731d81dfe0d_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第二十一条（节选）　从事工业、建筑、餐饮、医疗、洗涤、洗车等活动的企业事业单位、个体工商户（以下称排水户）向城镇排水设施排水的，应当向城镇排水主管部门申请办理污水排入排水管网许可证（以下称排水许可证）。
条件义务
-/
def check_b731d81dfe0d_21 : Clause := .duty "从事工业、建筑、餐饮、医疗、洗涤、洗车等活动的企业事业单位、个体工商户（以下称排水户）向城镇排水设施排水的" "" "向城镇排水主管部门申请办理污水排入排水管网许可证（以下称排水许可证）"
theorem rule_b731d81dfe0d_21 (f : Key → Fact) :
    evaluate check_b731d81dfe0d_21 f = .opposed ↔ Opposed check_b731d81dfe0d_21 f :=
  opposed_iff _ _
example : probes check_b731d81dfe0d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第十条（节选）　绿地系统规划确需调整的，应当按照原批准程序审批。
条件义务
-/
def check_9068056a7dfd_10 : Clause := .duty "绿地系统规划确需调整的" "" "按照原批准程序审批"
theorem rule_9068056a7dfd_10 (f : Key → Fact) :
    evaluate check_9068056a7dfd_10 f = .opposed ↔ Opposed check_9068056a7dfd_10 f :=
  opposed_iff _ _
example : probes check_9068056a7dfd_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第三十一条（节选）　城镇重大建设项目涉及占用绿地、砍伐或者移栽树木的，应当由县（市、区）绿化行政管理部门组织绿化环境咨询评估。
条件义务
-/
def check_9068056a7dfd_31 : Clause := .duty "城镇重大建设项目涉及占用绿地、砍伐或者移栽树木的" "" "由县（市、区）绿化行政管理部门组织绿化环境咨询评估"
theorem rule_9068056a7dfd_31 (f : Key → Fact) :
    evaluate check_9068056a7dfd_31 f = .opposed ↔ Opposed check_9068056a7dfd_31 f :=
  opposed_iff _ _
example : probes check_9068056a7dfd_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第三十二条（节选）　确需砍伐、移植的，应当报县（市、区）绿化行政管理部门按照程序审批。
条件义务
-/
def check_9068056a7dfd_32 : Clause := .duty "确需砍伐、移植的" "" "报县（市、区）绿化行政管理部门按照程序审批"
theorem rule_9068056a7dfd_32 (f : Key → Fact) :
    evaluate check_9068056a7dfd_32 f = .opposed ↔ Opposed check_9068056a7dfd_32 f :=
  opposed_iff _ _
example : probes check_9068056a7dfd_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第三十六条（节选）　城镇绿地遭受地震、冰雪、雷电等自然灾害的，市、县（市、区）人民政府及有关部门应当及时采取补救措施。
条件义务
-/
def check_9068056a7dfd_36 : Clause := .duty "城镇绿地遭受地震、冰雪、雷电等自然灾害的" "市、县（市、区）人民政府及有关部门" "及时采取补救措施"
theorem rule_9068056a7dfd_36 (f : Key → Fact) :
    evaluate check_9068056a7dfd_36 f = .opposed ↔ Opposed check_9068056a7dfd_36 f :=
  opposed_iff _ _
example : probes check_9068056a7dfd_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第十二条（节选）　市人民政府应当将省人民政府确定的重点大气污染物排放总量控制任务分解到各县（市、区）人民政府、开发（度假）园区管委会，并督促落实。
并列义务
-/
def check_2de1d706e95b_12 : Clause := .both "市人民政府" "将省人民政府确定的重点大气污染物排放总量控制任务分解到各县（市、区）人民政府、开发（度假）园区管委会" "督促落实"
theorem rule_2de1d706e95b_12 (f : Key → Fact) :
    evaluate check_2de1d706e95b_12 f = .opposed ↔ Opposed check_2de1d706e95b_12 f :=
  opposed_iff _ _
example : probes check_2de1d706e95b_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第十八条（节选）　生态环境主管部门应当及时对突发环境污染事件产生的大气污染物进行监测，并向社会公开监测信息。
并列义务
-/
def check_2de1d706e95b_18 : Clause := .both "生态环境主管部门" "及时对突发环境污染事件产生的大气污染物进行监测" "向社会公开监测信息"
theorem rule_2de1d706e95b_18 (f : Key → Fact) :
    evaluate check_2de1d706e95b_18 f = .opposed ↔ Opposed check_2de1d706e95b_18 f :=
  opposed_iff _ _
example : probes check_2de1d706e95b_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第三十一条（节选）　生态环境主管部门应当会同交通运输、住房城乡建设、农业农村、水行政等有关部门对非道路移动机械组织编码登记，并进行监督检查。
并列义务
-/
def check_2de1d706e95b_31 : Clause := .both "生态环境主管部门" "会同交通运输、住房城乡建设、农业农村、水行政等有关部门对非道路移动机械组织编码登记" "进行监督检查"
theorem rule_2de1d706e95b_31 (f : Key → Fact) :
    evaluate check_2de1d706e95b_31 f = .opposed ↔ Opposed check_2de1d706e95b_31 f :=
  opposed_iff _ _
example : probes check_2de1d706e95b_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第四十四条（节选）　企业事业单位和其他生产经营者在生产经营活动中产生恶臭气体的，应当安装净化装置或者采取其他措施防止恶臭气体排放。
条件义务
-/
def check_2de1d706e95b_44 : Clause := .duty "企业事业单位和其他生产经营者在生产经营活动中产生恶臭气体的" "" "安装净化装置或者采取其他措施防止恶臭气体排放"
theorem rule_2de1d706e95b_44 (f : Key → Fact) :
    evaluate check_2de1d706e95b_44 f = .opposed ↔ Opposed check_2de1d706e95b_44 f :=
  opposed_iff _ _
example : probes check_2de1d706e95b_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第四十八条（节选）　可能发生污染天气的，应当及时向市人民政府报告。
条件义务
-/
def check_2de1d706e95b_48 : Clause := .duty "可能发生污染天气的" "" "及时向市人民政府报告"
theorem rule_2de1d706e95b_48 (f : Key → Fact) :
    evaluate check_2de1d706e95b_48 f = .opposed ↔ Opposed check_2de1d706e95b_48 f :=
  opposed_iff _ _
example : probes check_2de1d706e95b_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a7ba0602864
原文节选
第十八条（节选）　收到举报的部门应当及时组织核查、处理，并为举报人保密。
并列义务
-/
def check_805215e0c397_18 : Clause := .both "收到举报的部门" "及时组织核查、处理" "为举报人保密"
theorem rule_805215e0c397_18 (f : Key → Fact) :
    evaluate check_805215e0c397_18 f = .opposed ↔ Opposed check_805215e0c397_18 f :=
  opposed_iff _ _
example : probes check_805215e0c397_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文节选
第十条（节选）　从事客运出租汽车经营服务的，应当依法取得本市客运出租汽车经营许可。
条件义务
-/
def check_b8e5cba23f30_10 : Clause := .duty "从事客运出租汽车经营服务的" "" "依法取得本市客运出租汽车经营许可"
theorem rule_b8e5cba23f30_10 (f : Key → Fact) :
    evaluate check_b8e5cba23f30_10 f = .opposed ↔ Opposed check_b8e5cba23f30_10 f :=
  opposed_iff _ _
example : probes check_b8e5cba23f30_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
原文节选
第二十四条（节选）　工会劳动法律监督工作成绩显著的，应当表彰奖励。
条件义务
-/
def check_34dc228e38ec_24 : Clause := .duty "工会劳动法律监督工作成绩显著的" "" "表彰奖励"
theorem rule_34dc228e38ec_24 (f : Key → Fact) :
    evaluate check_34dc228e38ec_24 f = .opposed ↔ Opposed check_34dc228e38ec_24 f :=
  opposed_iff _ _
example : probes check_34dc228e38ec_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第十一条（节选）　用人单位通过银行发放工资的，应当按时将工资划入劳动者本人账户。
条件义务
-/
def check_3aa9a383fe68_11 : Clause := .duty "用人单位通过银行发放工资的" "" "按时将工资划入劳动者本人账户"
theorem rule_3aa9a383fe68_11 (f : Key → Fact) :
    evaluate check_3aa9a383fe68_11 f = .opposed ↔ Opposed check_3aa9a383fe68_11 f :=
  opposed_iff _ _
example : probes check_3aa9a383fe68_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第十五条（节选）　用人单位根据实际需要依法安排劳动者在法定标准工作时间以外工作的，应当按照国家有关规定支付工资报酬。
条件义务
-/
def check_3aa9a383fe68_15 : Clause := .duty "用人单位根据实际需要依法安排劳动者在法定标准工作时间以外工作的" "" "按照国家有关规定支付工资报酬"
theorem rule_3aa9a383fe68_15 (f : Key → Fact) :
    evaluate check_3aa9a383fe68_15 f = .opposed ↔ Opposed check_3aa9a383fe68_15 f :=
  opposed_iff _ _
example : probes check_3aa9a383fe68_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第十八条（节选）　工资支付专用账户内资金少于应发劳动者工资总额的，开户单位应当按时补足。
条件义务
-/
def check_3aa9a383fe68_18 : Clause := .duty "工资支付专用账户内资金少于应发劳动者工资总额的" "开户单位" "按时补足"
theorem rule_3aa9a383fe68_18 (f : Key → Fact) :
    evaluate check_3aa9a383fe68_18 f = .opposed ↔ Opposed check_3aa9a383fe68_18 f :=
  opposed_iff _ _
example : probes check_3aa9a383fe68_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第三十五条（节选）　涉嫌犯罪的，人力资源社会保障部门应当依法移交公安机关。
条件义务
-/
def check_3aa9a383fe68_35 : Clause := .duty "涉嫌犯罪的" "人力资源社会保障部门" "依法移交公安机关"
theorem rule_3aa9a383fe68_35 (f : Key → Fact) :
    evaluate check_3aa9a383fe68_35 f = .opposed ↔ Opposed check_3aa9a383fe68_35 f :=
  opposed_iff _ _
example : probes check_3aa9a383fe68_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第四十条（节选）　因用人单位拖欠、克扣工资等引发严重影响公共秩序事件的，用人单位法定代表人或者主要负责人应当按照人力资源社会保障部门的要求及时到现场协助处理。
条件义务
-/
def check_3aa9a383fe68_40 : Clause := .duty "因用人单位拖欠、克扣工资等引发严重影响公共秩序事件的" "用人单位法定代表人或者主要负责人" "按照人力资源社会保障部门的要求及时到现场协助处理"
theorem rule_3aa9a383fe68_40 (f : Key → Fact) :
    evaluate check_3aa9a383fe68_40 f = .opposed ↔ Opposed check_3aa9a383fe68_40 f :=
  opposed_iff _ _
example : probes check_3aa9a383fe68_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第三十二条（节选）　志愿者、志愿者组织在志愿服务过程中对志愿服务对象造成损害的，应当依法承担责任。
条件义务
-/
def check_1c29325dfb70_32 : Clause := .duty "志愿者、志愿者组织在志愿服务过程中对志愿服务对象造成损害的" "" "依法承担责任"
theorem rule_1c29325dfb70_32 (f : Key → Fact) :
    evaluate check_1c29325dfb70_32 f = .opposed ↔ Opposed check_1c29325dfb70_32 f :=
  opposed_iff _ _
example : probes check_1c29325dfb70_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第三十三条（节选）　志愿服务对象在接受志愿服务过程中对志愿者、志愿者组织造成损害的，应当依法承担责任。
条件义务
-/
def check_1c29325dfb70_33 : Clause := .duty "志愿服务对象在接受志愿服务过程中对志愿者、志愿者组织造成损害的" "" "依法承担责任"
theorem rule_1c29325dfb70_33 (f : Key → Fact) :
    evaluate check_1c29325dfb70_33 f = .opposed ↔ Opposed check_1c29325dfb70_33 f :=
  opposed_iff _ _
example : probes check_1c29325dfb70_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文节选
第十二条（节选）　户外广告发布者需要改变户外广告发布内容、期限、形式、数量、规格的，应当向原登记机关申请变更登记。
条件义务
-/
def check_9ba129a496f0_12 : Clause := .duty "户外广告发布者需要改变户外广告发布内容、期限、形式、数量、规格的" "" "向原登记机关申请变更登记"
theorem rule_9ba129a496f0_12 (f : Key → Fact) :
    evaluate check_9ba129a496f0_12 f = .opposed ↔ Opposed check_9ba129a496f0_12 f :=
  opposed_iff _ _
example : probes check_9ba129a496f0_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文节选
第十三条（节选）　经批准实施的户外广告设施设置专项规划和详细规划确需调整的，应当按规定审核批准。
条件义务
-/
def check_9ba129a496f0_13 : Clause := .duty "经批准实施的户外广告设施设置专项规划和详细规划确需调整的" "" "按规定审核批准"
theorem rule_9ba129a496f0_13 (f : Key → Fact) :
    evaluate check_9ba129a496f0_13 f = .opposed ↔ Opposed check_9ba129a496f0_13 f :=
  opposed_iff _ _
example : probes check_9ba129a496f0_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文节选
第十四条（节选）　建设、改造城市道路和建筑物、构筑物时需设置户外广告设施的，应当将户外广告设施列入建设工程设计方案。
条件义务
-/
def check_9ba129a496f0_14 : Clause := .duty "建设、改造城市道路和建筑物、构筑物时需设置户外广告设施的" "" "将户外广告设施列入建设工程设计方案"
theorem rule_9ba129a496f0_14 (f : Key → Fact) :
    evaluate check_9ba129a496f0_14 f = .opposed ↔ Opposed check_9ba129a496f0_14 f :=
  opposed_iff _ _
example : probes check_9ba129a496f0_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第二十一条（节选）　国家机关、企业事业单位、社会团体应当将文明行为规范纳入本单位职业规范要求，并将文明行为培训纳入本单位入职培训、岗位培训内容。
并列义务
-/
def check_7299504fe63b_21 : Clause := .both "国家机关、企业事业单位、社会团体" "将文明行为规范纳入本单位职业规范要求" "将文明行为培训纳入本单位入职培训、岗位培训内容"
theorem rule_7299504fe63b_21 (f : Key → Fact) :
    evaluate check_7299504fe63b_21 f = .opposed ↔ Opposed check_7299504fe63b_21 f :=
  opposed_iff _ _
example : probes check_7299504fe63b_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第三十条（节选）　受理部门应当依法处理、答复，并为投诉、举报人保密。
并列义务
-/
def check_7299504fe63b_30 : Clause := .both "受理部门" "依法处理、答复" "为投诉、举报人保密"
theorem rule_7299504fe63b_30 (f : Key → Fact) :
    evaluate check_7299504fe63b_30 f = .opposed ↔ Opposed check_7299504fe63b_30 f :=
  opposed_iff _ _
example : probes check_7299504fe63b_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第十六条（节选）　因特殊情况改变其原有历史风貌的，应当报核定公布的人民政府批准。
条件义务
-/
def check_1205c19a06f3_16 : Clause := .duty "因特殊情况改变其原有历史风貌的" "" "报核定公布的人民政府批准"
theorem rule_1205c19a06f3_16 (f : Key → Fact) :
    evaluate check_1205c19a06f3_16 f = .opposed ↔ Opposed check_1205c19a06f3_16 f :=
  opposed_iff _ _
example : probes check_1205c19a06f3_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第三十三条（节选）　按照国家法律规定需延长档案开放时限的，应当报上级档案行政主管部门批准。
条件义务
-/
def check_89fe06818301_33 : Clause := .duty "按照国家法律规定需延长档案开放时限的" "" "报上级档案行政主管部门批准"
theorem rule_89fe06818301_33 (f : Key → Fact) :
    evaluate check_89fe06818301_33 f = .opposed ↔ Opposed check_89fe06818301_33 f :=
  opposed_iff _ _
example : probes check_89fe06818301_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第八条（节选）　特殊情况需要将遗体运往异地的，应当经遗体所在地的县（市、区）民政行政主管部门按照相关规定审批。
条件义务
-/
def check_966939bbf22f_8 : Clause := .duty "特殊情况需要将遗体运往异地的" "" "经遗体所在地的县（市、区）民政行政主管部门按照相关规定审批"
theorem rule_966939bbf22f_8 (f : Key → Fact) :
    evaluate check_966939bbf22f_8 f = .opposed ↔ Opposed check_966939bbf22f_8 f :=
  opposed_iff _ _
example : probes check_966939bbf22f_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第二十三条（节选）　未经消防设计审查或者审查不合格的，建设单位、施工单位不得施工。
条件禁止
-/
def check_30b2145e9465_23 : Clause := .ban "未经消防设计审查或者审查不合格的" "建设单位、施工单位" "施工"
theorem rule_30b2145e9465_23 (f : Key → Fact) :
    evaluate check_30b2145e9465_23 f = .opposed ↔ Opposed check_30b2145e9465_23 f :=
  opposed_iff _ _
example : probes check_30b2145e9465_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第四十三条（节选）　修建道路以及停电、停水、截断通信线路等有可能影响灭火救援的，有关单位应当通知当地消防救援机构。
条件义务
-/
def check_30b2145e9465_43 : Clause := .duty "修建道路以及停电、停水、截断通信线路等有可能影响灭火救援的" "有关单位" "通知当地消防救援机构"
theorem rule_30b2145e9465_43 (f : Key → Fact) :
    evaluate check_30b2145e9465_43 f = .opposed ↔ Opposed check_30b2145e9465_43 f :=
  opposed_iff _ _
example : probes check_30b2145e9465_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文节选
第十四条（节选）　低于最低蓄水位取用水的，应当经市人民政府批准。
条件义务
-/
def check_09c65fb6cccb_14 : Clause := .duty "低于最低蓄水位取用水的" "" "经市人民政府批准"
theorem rule_09c65fb6cccb_14 (f : Key → Fact) :
    evaluate check_09c65fb6cccb_14 f = .opposed ↔ Opposed check_09c65fb6cccb_14 f :=
  opposed_iff _ _
example : probes check_09c65fb6cccb_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第十三条（节选）　有效期届满需要延续的，应当在期限届满前30日内向原发证部门提出申请。
条件义务
-/
def check_9134a8b2eaa8_13 : Clause := .duty "有效期届满需要延续的" "" "在期限届满前30日内向原发证部门提出申请"
theorem rule_9134a8b2eaa8_13 (f : Key → Fact) :
    evaluate check_9134a8b2eaa8_13 f = .opposed ↔ Opposed check_9134a8b2eaa8_13 f :=
  opposed_iff _ _
example : probes check_9134a8b2eaa8_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第十五条（节选）　生产经营清真食品的单位和个人变更经营范围或者终止生产经营的，应当到原发证部门办理变更或者注销手续。
条件义务
-/
def check_9134a8b2eaa8_15 : Clause := .duty "生产经营清真食品的单位和个人变更经营范围或者终止生产经营的" "" "到原发证部门办理变更或者注销手续"
theorem rule_9134a8b2eaa8_15 (f : Key → Fact) :
    evaluate check_9134a8b2eaa8_15 f = .opposed ↔ Opposed check_9134a8b2eaa8_15 f :=
  opposed_iff _ _
example : probes check_9134a8b2eaa8_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文节选
第十条（节选）　新建、改建、扩建城市道路具备条件的，应当将天然气工程管线纳入城市综合管廊的规划建设。
条件义务
-/
def check_e1db376a4822_10 : Clause := .duty "新建、改建、扩建城市道路具备条件的" "" "将天然气工程管线纳入城市综合管廊的规划建设"
theorem rule_e1db376a4822_10 (f : Key → Fact) :
    evaluate check_e1db376a4822_10 f = .opposed ↔ Opposed check_e1db376a4822_10 f :=
  opposed_iff _ _
example : probes check_e1db376a4822_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文节选
第三十四条（节选）　用户整改到位后向燃气经营者申请恢复用气的，燃气经营者应当按照规定及时恢复供气。
条件义务
-/
def check_e1db376a4822_34 : Clause := .duty "用户整改到位后向燃气经营者申请恢复用气的" "燃气经营者" "按照规定及时恢复供气"
theorem rule_e1db376a4822_34 (f : Key → Fact) :
    evaluate check_e1db376a4822_34 f = .opposed ↔ Opposed check_e1db376a4822_34 f :=
  opposed_iff _ _
example : probes check_e1db376a4822_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第二十三条（节选）　已建住房无卫生户厕或者户厕未达到标准要求的，应当进行建造或者改造。
条件义务
-/
def check_52a38d29d67c_23 : Clause := .duty "已建住房无卫生户厕或者户厕未达到标准要求的" "" "进行建造或者改造"
theorem rule_52a38d29d67c_23 (f : Key → Fact) :
    evaluate check_52a38d29d67c_23 f = .opposed ↔ Opposed check_52a38d29d67c_23 f :=
  opposed_iff _ _
example : probes check_52a38d29d67c_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第二十四条（节选）　村（居）民委员会应当根据实际情况合理设置符合环境卫生要求的生活垃圾收集站（点），并引导村（居）民按照规定分类投放生活垃圾。
并列义务
-/
def check_52a38d29d67c_24 : Clause := .both "村（居）民委员会" "根据实际情况合理设置符合环境卫生要求的生活垃圾收集站（点）" "引导村（居）民按照规定分类投放生活垃圾"
theorem rule_52a38d29d67c_24 (f : Key → Fact) :
    evaluate check_52a38d29d67c_24 f = .opposed ↔ Opposed check_52a38d29d67c_24 f :=
  opposed_iff _ _
example : probes check_52a38d29d67c_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee
原文节选
第十条（节选）　从事网约房经营的，应当将经营者身份信息和房源信息向公安机关备案。
条件义务
-/
def check_d2131391aadc_10 : Clause := .duty "从事网约房经营的" "" "将经营者身份信息和房源信息向公安机关备案"
theorem rule_d2131391aadc_10 (f : Key → Fact) :
    evaluate check_d2131391aadc_10 f = .opposed ↔ Opposed check_d2131391aadc_10 f :=
  opposed_iff _ _
example : probes check_d2131391aadc_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee
原文节选
第十七条（节选）　从事公共场所经营的，不得影响周围单位和居民的正常工作、生活。
条件禁止
-/
def check_d2131391aadc_17 : Clause := .ban "从事公共场所经营的" "" "影响周围单位和居民的正常工作、生活"
theorem rule_d2131391aadc_17 (f : Key → Fact) :
    evaluate check_d2131391aadc_17 f = .opposed ↔ Opposed check_d2131391aadc_17 f :=
  opposed_iff _ _
example : probes check_d2131391aadc_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第十四条（节选）　城市管理部门应当参与项目方案审查和竣工验收工作，并加强对生活垃圾处理设施管养维护的监督管理。
并列义务
-/
def check_8e05d4791ce3_14 : Clause := .both "城市管理部门" "参与项目方案审查和竣工验收工作" "加强对生活垃圾处理设施管养维护的监督管理"
theorem rule_8e05d4791ce3_14 (f : Key → Fact) :
    evaluate check_8e05d4791ce3_14 f = .opposed ↔ Opposed check_8e05d4791ce3_14 f :=
  opposed_iff _ _
example : probes check_8e05d4791ce3_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文节选
第十三条（节选）　不符合条件的，应当说明理由和依据。
条件义务
-/
def check_a2b58e7ec9d4_13 : Clause := .duty "不符合条件的" "" "说明理由和依据"
theorem rule_a2b58e7ec9d4_13 (f : Key → Fact) :
    evaluate check_a2b58e7ec9d4_13 f = .opposed ↔ Opposed check_a2b58e7ec9d4_13 f :=
  opposed_iff _ _
example : probes check_a2b58e7ec9d4_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市石寨山大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c
原文节选
第十五条（节选）　出现可能危及文物安全情形的，文物行政部门应当责令停止。
条件义务
-/
def check_f78206499c73_15 : Clause := .duty "出现可能危及文物安全情形的" "文物行政部门" "责令停止"
theorem rule_f78206499c73_15 (f : Key → Fact) :
    evaluate check_f78206499c73_15 f = .opposed ↔ Opposed check_f78206499c73_15 f :=
  opposed_iff _ _
example : probes check_f78206499c73_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第二十九条（节选）　参保人员到定点医药机构就医或者购药的，应当遵守医疗保障法律、法规、规章及有关政策。
条件义务
-/
def check_b32455d340b4_29 : Clause := .duty "参保人员到定点医药机构就医或者购药的" "" "遵守医疗保障法律、法规、规章及有关政策"
theorem rule_b32455d340b4_29 (f : Key → Fact) :
    evaluate check_b32455d340b4_29 f = .opposed ↔ Opposed check_b32455d340b4_29 f :=
  opposed_iff _ _
example : probes check_b32455d340b4_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第十条（节选）　市、县（市、区）人民政府应当将节能工作纳入本地区国民经济和社会发展规划，并组织编制节能专项规划。
并列义务
-/
def check_961704906fb9_10 : Clause := .both "市、县（市、区）人民政府" "将节能工作纳入本地区国民经济和社会发展规划" "组织编制节能专项规划"
theorem rule_961704906fb9_10 (f : Key → Fact) :
    evaluate check_961704906fb9_10 f = .opposed ↔ Opposed check_961704906fb9_10 f :=
  opposed_iff _ _
example : probes check_961704906fb9_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第六十八条（节选）　行人、非机动车驾驶人违反道路交通安全法律法规的，应当接受处罚。
条件义务
-/
def check_fbea430a187b_68 : Clause := .duty "行人、非机动车驾驶人违反道路交通安全法律法规的" "" "接受处罚"
theorem rule_fbea430a187b_68 (f : Key → Fact) :
    evaluate check_fbea430a187b_68 f = .opposed ↔ Opposed check_fbea430a187b_68 f :=
  opposed_iff _ _
example : probes check_fbea430a187b_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
