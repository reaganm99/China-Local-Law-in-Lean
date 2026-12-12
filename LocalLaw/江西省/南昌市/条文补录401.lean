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

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第十四条（节选）　农贸市场未按照验收规范进行竣工验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_738bdd90df0a_14 : Clause := .ban "农贸市场未按照验收规范进行竣工验收或者验收不合格的" "" "投入使用"
theorem rule_738bdd90df0a_14 (f : Key → Fact) :
    evaluate check_738bdd90df0a_14 f = .opposed ↔ Opposed check_738bdd90df0a_14 f :=
  opposed_iff _ _
example : probes check_738bdd90df0a_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第五十二条（节选）　有关部门应当及时受理、处理，并向投诉人、举报人反馈处理结果。
并列义务
-/
def check_738bdd90df0a_52 : Clause := .both "有关部门" "及时受理、处理" "向投诉人、举报人反馈处理结果"
theorem rule_738bdd90df0a_52 (f : Key → Fact) :
    evaluate check_738bdd90df0a_52 f = .opposed ↔ Opposed check_738bdd90df0a_52 f :=
  opposed_iff _ _
example : probes check_738bdd90df0a_52 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第六十二条（节选）　提供证明材料的公民要求对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_04048ecbfdd0_62 : Clause := .duty "提供证明材料的公民要求对材料来源保密的" "调查委员会" "予以保密"
theorem rule_04048ecbfdd0_62 (f : Key → Fact) :
    evaluate check_04048ecbfdd0_62 f = .opposed ↔ Opposed check_04048ecbfdd0_62 f :=
  opposed_iff _ _
example : probes check_04048ecbfdd0_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第十七条（节选）　电网企业应当支持太阳能、风能、生物质能等新能源发电站和余热发电站与电网并网，并按照国家、省政策落实补贴。
并列义务
-/
def check_ee196aaff2f9_17 : Clause := .both "电网企业" "支持太阳能、风能、生物质能等新能源发电站和余热发电站与电网并网" "按照国家、省政策落实补贴"
theorem rule_ee196aaff2f9_17 (f : Key → Fact) :
    evaluate check_ee196aaff2f9_17 f = .opposed ↔ Opposed check_ee196aaff2f9_17 f :=
  opposed_iff _ _
example : probes check_ee196aaff2f9_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第三十九条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_3147a4f1ca12_39 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_3147a4f1ca12_39 (f : Key → Fact) :
    evaluate check_3147a4f1ca12_39 f = .opposed ↔ Opposed check_3147a4f1ca12_39 f :=
  opposed_iff _ _
example : probes check_3147a4f1ca12_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第十五条（节选）　因保护对象发生重大变化需要调整保护名录的，市人民政府应当及时调整公布。
条件义务
-/
def check_1b54e1fab548_15 : Clause := .duty "因保护对象发生重大变化需要调整保护名录的" "市人民政府" "及时调整公布"
theorem rule_1b54e1fab548_15 (f : Key → Fact) :
    evaluate check_1b54e1fab548_15 f = .opposed ↔ Opposed check_1b54e1fab548_15 f :=
  opposed_iff _ _
example : probes check_1b54e1fab548_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第三十二条（节选）　历史建筑有损毁危险、保护责任人不具备维护和修缮能力的，市、县（区）人民政府应当采取措施进行保护。
条件义务
-/
def check_1b54e1fab548_32 : Clause := .duty "历史建筑有损毁危险、保护责任人不具备维护和修缮能力的" "市、县（区）人民政府" "采取措施进行保护"
theorem rule_1b54e1fab548_32 (f : Key → Fact) :
    evaluate check_1b54e1fab548_32 f = .opposed ↔ Opposed check_1b54e1fab548_32 f :=
  opposed_iff _ _
example : probes check_1b54e1fab548_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0169498714a3
原文节选
第八条（节选）　供水、排水、燃气、热力、电力、电讯等地下管线专业管理单位应当将更改、报废、漏测部分的地下管线档案及时修改补充到本单位的地下管线专业图上，并在三个月内将修改补充的地下管线专业图及有关资料向城建档案馆移交。
并列义务
-/
def check_0749bcf5a78d_8 : Clause := .both "供水、排水、燃气、热力、电力、电讯等地下管线专业管理单位" "将更改、报废、漏测部分的地下管线档案及时修改补充到本单位的地下管线专业图上" "在三个月内将修改补充的地下管线专业图及有关资料向城建档案馆移交"
theorem rule_0749bcf5a78d_8 (f : Key → Fact) :
    evaluate check_0749bcf5a78d_8 f = .opposed ↔ Opposed check_0749bcf5a78d_8 f :=
  opposed_iff _ _
example : probes check_0749bcf5a78d_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0169498714a3
原文节选
第十二条（节选）　建设工程档案不符合要求的，建设单位应当按照要求修改、补充建设工程档案。
条件义务
-/
def check_0749bcf5a78d_12 : Clause := .duty "建设工程档案不符合要求的" "建设单位" "按照要求修改、补充建设工程档案"
theorem rule_0749bcf5a78d_12 (f : Key → Fact) :
    evaluate check_0749bcf5a78d_12 f = .opposed ↔ Opposed check_0749bcf5a78d_12 f :=
  opposed_iff _ _
example : probes check_0749bcf5a78d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第九条（节选）　确需变更的，应当向原许可机关申请办理变更手续。
条件义务
-/
def check_452da1ed019b_9 : Clause := .duty "确需变更的" "" "向原许可机关申请办理变更手续"
theorem rule_452da1ed019b_9 (f : Key → Fact) :
    evaluate check_452da1ed019b_9 f = .opposed ↔ Opposed check_452da1ed019b_9 f :=
  opposed_iff _ _
example : probes check_452da1ed019b_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第十五条（节选）　国有土地使用权依法转让的，不得改变规划条件。
条件禁止
-/
def check_452da1ed019b_15 : Clause := .ban "国有土地使用权依法转让的" "" "改变规划条件"
theorem rule_452da1ed019b_15 (f : Key → Fact) :
    evaluate check_452da1ed019b_15 f = .opposed ↔ Opposed check_452da1ed019b_15 f :=
  opposed_iff _ _
example : probes check_452da1ed019b_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第二十七条（节选）　在城市、镇规划区内需要临时使用土地的，建设单位或者个人应当向城乡规划主管部门申请办理建设用地规划许可证。
条件义务
-/
def check_452da1ed019b_27 : Clause := .duty "在城市、镇规划区内需要临时使用土地的" "建设单位或者个人" "向城乡规划主管部门申请办理建设用地规划许可证"
theorem rule_452da1ed019b_27 (f : Key → Fact) :
    evaluate check_452da1ed019b_27 f = .opposed ↔ Opposed check_452da1ed019b_27 f :=
  opposed_iff _ _
example : probes check_452da1ed019b_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第三十五条（节选）　市城市管理行政执法部门、县城乡规划主管部门在监督检查中发现违反本规定的行为需要其他相关部门协助查处的，应当及时告知相关部门。
条件义务
-/
def check_452da1ed019b_35 : Clause := .duty "市城市管理行政执法部门、县城乡规划主管部门在监督检查中发现违反本规定的行为需要其他相关部门协助查处的" "" "及时告知相关部门"
theorem rule_452da1ed019b_35 (f : Key → Fact) :
    evaluate check_452da1ed019b_35 f = .opposed ↔ Opposed check_452da1ed019b_35 f :=
  opposed_iff _ _
example : probes check_452da1ed019b_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第七条（节选）　城市公共供水企业应当根据城市供水应急预案编制本企业供水应急预案，并报城市供水和节约用水主管部门备案。
并列义务
-/
def check_76fc65901529_7 : Clause := .both "城市公共供水企业" "根据城市供水应急预案编制本企业供水应急预案" "报城市供水和节约用水主管部门备案"
theorem rule_76fc65901529_7 (f : Key → Fact) :
    evaluate check_76fc65901529_7 f = .opposed ↔ Opposed check_76fc65901529_7 f :=
  opposed_iff _ _
example : probes check_76fc65901529_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第十二条（节选）　节约用水设施和二次供水设施未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_76fc65901529_12 : Clause := .ban "节约用水设施和二次供水设施未经验收或者验收不合格的" "" "投入使用"
theorem rule_76fc65901529_12 (f : Key → Fact) :
    evaluate check_76fc65901529_12 f = .opposed ↔ Opposed check_76fc65901529_12 f :=
  opposed_iff _ _
example : probes check_76fc65901529_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第二十四条（节选）　二次供水设施因维修或者清洗消毒等原因确需停止供水的，管理单位应当提前24小时通知用户。
条件义务
-/
def check_76fc65901529_24 : Clause := .duty "二次供水设施因维修或者清洗消毒等原因确需停止供水的" "管理单位" "提前24小时通知用户"
theorem rule_76fc65901529_24 (f : Key → Fact) :
    evaluate check_76fc65901529_24 f = .opposed ↔ Opposed check_76fc65901529_24 f :=
  opposed_iff _ _
example : probes check_76fc65901529_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第四十条（节选）　对经测试发现不符合有关节约用水要求的，应当及时采取措施予以改进。
条件义务
-/
def check_76fc65901529_40 : Clause := .duty "对经测试发现不符合有关节约用水要求的" "" "及时采取措施予以改进"
theorem rule_76fc65901529_40 (f : Key → Fact) :
    evaluate check_76fc65901529_40 f = .opposed ↔ Opposed check_76fc65901529_40 f :=
  opposed_iff _ _
example : probes check_76fc65901529_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第四十一条（节选）　工业用水重复利用率、单位产品取水量、单位产值取水量达不到行业标准的，应当限期完成技术改造工程。
条件义务
-/
def check_76fc65901529_41 : Clause := .duty "工业用水重复利用率、单位产品取水量、单位产值取水量达不到行业标准的" "" "限期完成技术改造工程"
theorem rule_76fc65901529_41 (f : Key → Fact) :
    evaluate check_76fc65901529_41 f = .opposed ↔ Opposed check_76fc65901529_41 f :=
  opposed_iff _ _
example : probes check_76fc65901529_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第四十五条（节选）　从事洗浴、游泳、水上娱乐等业务的，应当安装使用节约用水设施。
条件义务
-/
def check_76fc65901529_45 : Clause := .duty "从事洗浴、游泳、水上娱乐等业务的" "" "安装使用节约用水设施"
theorem rule_76fc65901529_45 (f : Key → Fact) :
    evaluate check_76fc65901529_45 f = .opposed ↔ Opposed check_76fc65901529_45 f :=
  opposed_iff _ _
example : probes check_76fc65901529_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第四十条（节选）　凡被取消出租汽车经营资质的，市交通运输主管部门应当提请市工商行政、税务、技术监督等部门注销或者变更其有关证件。
条件义务
-/
def check_0f9b0e745a36_40 : Clause := .duty "凡被取消出租汽车经营资质的" "市交通运输主管部门" "提请市工商行政、税务、技术监督等部门注销或者变更其有关证件"
theorem rule_0f9b0e745a36_40 (f : Key → Fact) :
    evaluate check_0f9b0e745a36_40 f = .opposed ↔ Opposed check_0f9b0e745a36_40 f :=
  opposed_iff _ _
example : probes check_0f9b0e745a36_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第十二条（节选）　既有地下管线分布复杂或者现状资料不符合地下管线现状的，建设单位应当委托有相应资质的单位进行现场探测。
条件义务
-/
def check_34d68d0bc6cb_12 : Clause := .duty "既有地下管线分布复杂或者现状资料不符合地下管线现状的" "建设单位" "委托有相应资质的单位进行现场探测"
theorem rule_34d68d0bc6cb_12 (f : Key → Fact) :
    evaluate check_34d68d0bc6cb_12 f = .opposed ↔ Opposed check_34d68d0bc6cb_12 f :=
  opposed_iff _ _
example : probes check_34d68d0bc6cb_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第十三条（节选）　地下管线工程建设单位应当在办理建设工程规划许可证前委托有相应资质的设计单位编制工程地下管线综合规划方案，并听取相关管线单位意见。
并列义务
-/
def check_34d68d0bc6cb_13 : Clause := .both "地下管线工程建设单位" "在办理建设工程规划许可证前委托有相应资质的设计单位编制工程地下管线综合规划方案" "听取相关管线单位意见"
theorem rule_34d68d0bc6cb_13 (f : Key → Fact) :
    evaluate check_34d68d0bc6cb_13 f = .opposed ↔ Opposed check_34d68d0bc6cb_13 f :=
  opposed_iff _ _
example : probes check_34d68d0bc6cb_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第十四条（节选）　确实不能同步建设的，应当按照地下管线综合规划方案要求预建管道或者预留地下管线位置。
条件义务
-/
def check_34d68d0bc6cb_14 : Clause := .duty "确实不能同步建设的" "" "按照地下管线综合规划方案要求预建管道或者预留地下管线位置"
theorem rule_34d68d0bc6cb_14 (f : Key → Fact) :
    evaluate check_34d68d0bc6cb_14 f = .opposed ↔ Opposed check_34d68d0bc6cb_14 f :=
  opposed_iff _ _
example : probes check_34d68d0bc6cb_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第二十条（节选）　确需挖掘城市道路又没有申报年度道路占用挖掘计划的，建设、管线单位应当在占用挖掘前三个月将道路占用挖掘计划告知城市管理主管部门统筹安排。
条件义务
-/
def check_34d68d0bc6cb_20 : Clause := .duty "确需挖掘城市道路又没有申报年度道路占用挖掘计划的" "建设、管线单位" "在占用挖掘前三个月将道路占用挖掘计划告知城市管理主管部门统筹安排"
theorem rule_34d68d0bc6cb_20 (f : Key → Fact) :
    evaluate check_34d68d0bc6cb_20 f = .opposed ↔ Opposed check_34d68d0bc6cb_20 f :=
  opposed_iff _ _
example : probes check_34d68d0bc6cb_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第二十二条（节选）　未经验线或者验线不合格的，不得开工建设。
条件禁止
-/
def check_34d68d0bc6cb_22 : Clause := .ban "未经验线或者验线不合格的" "" "开工建设"
theorem rule_34d68d0bc6cb_22 (f : Key → Fact) :
    evaluate check_34d68d0bc6cb_22 f = .opposed ↔ Opposed check_34d68d0bc6cb_22 f :=
  opposed_iff _ _
example : probes check_34d68d0bc6cb_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第二十四条（节选）　以非开挖方式敷设地下管线的，应当设置地面永久性标志。
条件义务
-/
def check_34d68d0bc6cb_24 : Clause := .duty "以非开挖方式敷设地下管线的" "" "设置地面永久性标志"
theorem rule_34d68d0bc6cb_24 (f : Key → Fact) :
    evaluate check_34d68d0bc6cb_24 f = .opposed ↔ Opposed check_34d68d0bc6cb_24 f :=
  opposed_iff _ _
example : probes check_34d68d0bc6cb_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第三十六条（节选）　地下管线确需迁移的，建设、管线单位应当依法办理规划、施工、开挖、验收等手续。
条件义务
-/
def check_34d68d0bc6cb_36 : Clause := .duty "地下管线确需迁移的" "建设、管线单位" "依法办理规划、施工、开挖、验收等手续"
theorem rule_34d68d0bc6cb_36 (f : Key → Fact) :
    evaluate check_34d68d0bc6cb_36 f = .opposed ↔ Opposed check_34d68d0bc6cb_36 f :=
  opposed_iff _ _
example : probes check_34d68d0bc6cb_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第四十六条（节选）　与主体工程同步建设的，主体工程建设单位应当统一报送。
条件义务
-/
def check_34d68d0bc6cb_46 : Clause := .duty "与主体工程同步建设的" "主体工程建设单位" "统一报送"
theorem rule_34d68d0bc6cb_46 (f : Key → Fact) :
    evaluate check_34d68d0bc6cb_46 f = .opposed ↔ Opposed check_34d68d0bc6cb_46 f :=
  opposed_iff _ _
example : probes check_34d68d0bc6cb_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第十条（节选）　已经设置的，应当逐步改造。
条件义务
-/
def check_839286ba6fc9_10 : Clause := .duty "已经设置的" "" "逐步改造"
theorem rule_839286ba6fc9_10 (f : Key → Fact) :
    evaluate check_839286ba6fc9_10 f = .opposed ↔ Opposed check_839286ba6fc9_10 f :=
  opposed_iff _ _
example : probes check_839286ba6fc9_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第三十六条（节选）　建设工程施工需要封闭城市道路的，市公安交通管理部门应当发布通告。
条件义务
-/
def check_40c423ded152_36 : Clause := .duty "建设工程施工需要封闭城市道路的" "市公安交通管理部门" "发布通告"
theorem rule_40c423ded152_36 (f : Key → Fact) :
    evaluate check_40c423ded152_36 f = .opposed ↔ Opposed check_40c423ded152_36 f :=
  opposed_iff _ _
example : probes check_40c423ded152_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市娱乐场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea
原文节选
第二十三条（节选）　市、县（区）公安机关应当加强对公安派出所娱乐场所治安管理工作的监督检查，并根据监督检查情况对公安派出所主要负责人和有关责任人员的工作情况进行考核。
并列义务
-/
def check_5a1376be7a81_23 : Clause := .both "市、县（区）公安机关" "加强对公安派出所娱乐场所治安管理工作的监督检查" "根据监督检查情况对公安派出所主要负责人和有关责任人员的工作情况进行考核"
theorem rule_5a1376be7a81_23 (f : Key → Fact) :
    evaluate check_5a1376be7a81_23 f = .opposed ↔ Opposed check_5a1376be7a81_23 f :=
  opposed_iff _ _
example : probes check_5a1376be7a81_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第二十六条（节选）　居家养老服务机构（助餐站、点）为符合条件的居家高龄、孤寡、空巢、残疾老年人提供社区老年餐桌、定点餐饮配送等助餐服务的，市、县（区）人民政府应当给予补贴。
条件义务
-/
def check_4883b5fc2504_26 : Clause := .duty "居家养老服务机构（助餐站、点）为符合条件的居家高龄、孤寡、空巢、残疾老年人提供社区老年餐桌、定点餐饮配送等助餐服务的" "市、县（区）人民政府" "给予补贴"
theorem rule_4883b5fc2504_26 (f : Key → Fact) :
    evaluate check_4883b5fc2504_26 f = .opposed ↔ Opposed check_4883b5fc2504_26 f :=
  opposed_iff _ _
example : probes check_4883b5fc2504_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第三十六条（节选）　市、县（区）人民政府民政主管部门应当在居家养老服务综合信息平台定期公布和更新政府购买服务指导目录、居家养老服务机构名录等信息，并依托信息平台做好养老服务评估、考核、监督工作。
并列义务
-/
def check_4883b5fc2504_36 : Clause := .both "市、县（区）人民政府民政主管部门" "在居家养老服务综合信息平台定期公布和更新政府购买服务指导目录、居家养老服务机构名录等信息" "依托信息平台做好养老服务评估、考核、监督工作"
theorem rule_4883b5fc2504_36 (f : Key → Fact) :
    evaluate check_4883b5fc2504_36 f = .opposed ↔ Opposed check_4883b5fc2504_36 f :=
  opposed_iff _ _
example : probes check_4883b5fc2504_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市工业园区环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d
原文节选
第九条（节选）　未进行工业园区规划环境影响评价的，市人民政府不得批准其规划。
条件禁止
-/
def check_6c695ef1562d_9 : Clause := .ban "未进行工业园区规划环境影响评价的" "市人民政府" "批准其规划"
theorem rule_6c695ef1562d_9 (f : Key → Fact) :
    evaluate check_6c695ef1562d_9 f = .opposed ↔ Opposed check_6c695ef1562d_9 f :=
  opposed_iff _ _
example : probes check_6c695ef1562d_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市工业节约能源监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
原文节选
第十七条（节选）　检测机构应当依法检测，并对检测结论承担责任。
并列义务
-/
def check_91690f3dd64b_17 : Clause := .both "检测机构" "依法检测" "对检测结论承担责任"
theorem rule_91690f3dd64b_17 (f : Key → Fact) :
    evaluate check_91690f3dd64b_17 f = .opposed ↔ Opposed check_91690f3dd64b_17 f :=
  opposed_iff _ _
example : probes check_91690f3dd64b_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市工业节约能源监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
原文节选
第十九条（节选）　实施节能监察需要供电、供气等能源供应单位提供被监察单位的用能数据的，能源供应单位应当予以配合。
条件义务
-/
def check_91690f3dd64b_19 : Clause := .duty "实施节能监察需要供电、供气等能源供应单位提供被监察单位的用能数据的" "能源供应单位" "予以配合"
theorem rule_91690f3dd64b_19 (f : Key → Fact) :
    evaluate check_91690f3dd64b_19 f = .opposed ↔ Opposed check_91690f3dd64b_19 f :=
  opposed_iff _ _
example : probes check_91690f3dd64b_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市工业节约能源监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
原文节选
第二十一条（节选）　被监察单位应当在规定期限内完成整改，并将整改结果报送工业节能主管部门备案。
并列义务
-/
def check_91690f3dd64b_21 : Clause := .both "被监察单位" "在规定期限内完成整改" "将整改结果报送工业节能主管部门备案"
theorem rule_91690f3dd64b_21 (f : Key → Fact) :
    evaluate check_91690f3dd64b_21 f = .opposed ↔ Opposed check_91690f3dd64b_21 f :=
  opposed_iff _ _
example : probes check_91690f3dd64b_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第六条（节选）　建设工程勘察、设计、施工、监理、造价咨询、施工图审查、质量检测等单位应当依法取得资质证书，并在资质许可范围内承接业务。
并列义务
-/
def check_dd59a274bea0_6 : Clause := .both "建设工程勘察、设计、施工、监理、造价咨询、施工图审查、质量检测等单位" "依法取得资质证书" "在资质许可范围内承接业务"
theorem rule_dd59a274bea0_6 (f : Key → Fact) :
    evaluate check_dd59a274bea0_6 f = .opposed ↔ Opposed check_dd59a274bea0_6 f :=
  opposed_iff _ _
example : probes check_dd59a274bea0_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第十九条（节选）　施工图设计文件未经审查或者审查不合格的，不得使用。
条件禁止
-/
def check_dd59a274bea0_19 : Clause := .ban "施工图设计文件未经审查或者审查不合格的" "" "使用"
theorem rule_dd59a274bea0_19 (f : Key → Fact) :
    evaluate check_dd59a274bea0_19 f = .opposed ↔ Opposed check_dd59a274bea0_19 f :=
  opposed_iff _ _
example : probes check_dd59a274bea0_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第六条（节选）　街道办事处、镇（乡）人民政府应当对本辖区内房屋使用安全实行常态化、网格化管理，并协助、配合上级人民政府和有关部门组织实施危险房屋治理与应急处置等工作。
并列义务
-/
def check_b95c3b1f5bf4_6 : Clause := .both "街道办事处、镇（乡）人民政府" "对本辖区内房屋使用安全实行常态化、网格化管理" "协助、配合上级人民政府和有关部门组织实施危险房屋治理与应急处置等工作"
theorem rule_b95c3b1f5bf4_6 (f : Key → Fact) :
    evaluate check_b95c3b1f5bf4_6 f = .opposed ↔ Opposed check_b95c3b1f5bf4_6 f :=
  opposed_iff _ _
example : probes check_b95c3b1f5bf4_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第二十三条（节选）　因风暴、台风、地震、洪水、雷击等自然灾害或者火灾、爆炸、垮塌等突发事件造成一定区域内大量房屋受损的，市、区（县）人民政府应当组织房产主管部门以及所在地街道办事处、镇（乡）人民政府委托房屋安全鉴定机构对受损房屋进行安全鉴定。
条件义务
-/
def check_b95c3b1f5bf4_23 : Clause := .duty "因风暴、台风、地震、洪水、雷击等自然灾害或者火灾、爆炸、垮塌等突发事件造成一定区域内大量房屋受损的" "市、区（县）人民政府" "组织房产主管部门以及所在地街道办事处、镇（乡）人民政府委托房屋安全鉴定机构对受损房屋进行安全鉴定"
theorem rule_b95c3b1f5bf4_23 (f : Key → Fact) :
    evaluate check_b95c3b1f5bf4_23 f = .opposed ↔ Opposed check_b95c3b1f5bf4_23 f :=
  opposed_iff _ _
example : probes check_b95c3b1f5bf4_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第三十一条（节选）　市、区（县）人民政府应当将成片危险房屋优先纳入旧城改造范围，并有计划地组织实施。
并列义务
-/
def check_b95c3b1f5bf4_31 : Clause := .both "市、区（县）人民政府" "将成片危险房屋优先纳入旧城改造范围" "有计划地组织实施"
theorem rule_b95c3b1f5bf4_31 (f : Key → Fact) :
    evaluate check_b95c3b1f5bf4_31 f = .opposed ↔ Opposed check_b95c3b1f5bf4_31 f :=
  opposed_iff _ _
example : probes check_b95c3b1f5bf4_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d
原文节选
第二十四条（节选）　驻军所在地的公共就业服务机构应当为随军家属提供职业介绍、职业指导和职业培训等就业服务，并根据用工单位的需求在同等条件下优先推荐随军家属就业。
并列义务
-/
def check_608bec242744_24 : Clause := .both "驻军所在地的公共就业服务机构" "为随军家属提供职业介绍、职业指导和职业培训等就业服务" "根据用工单位的需求在同等条件下优先推荐随军家属就业"
theorem rule_608bec242744_24 (f : Key → Fact) :
    evaluate check_608bec242744_24 f = .opposed ↔ Opposed check_608bec242744_24 f :=
  opposed_iff _ _
example : probes check_608bec242744_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第七条（节选）　前两款规定范围内的工程建设项目使用普通干混砂浆的，应当使用散装普通干混砂浆。
条件义务
-/
def check_1f655f44a267_7 : Clause := .duty "前两款规定范围内的工程建设项目使用普通干混砂浆的" "" "使用散装普通干混砂浆"
theorem rule_1f655f44a267_7 (f : Key → Fact) :
    evaluate check_1f655f44a267_7 f = .opposed ↔ Opposed check_1f655f44a267_7 f :=
  opposed_iff _ _
example : probes check_1f655f44a267_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第三十二条（节选）　机关、社会团体、企业事业单位应当将文明行为规范纳入职业规范要求，并将文明行为培训纳入入职培训、岗位培训内容。
并列义务
-/
def check_ba6bf778f9ca_32 : Clause := .both "机关、社会团体、企业事业单位" "将文明行为规范纳入职业规范要求" "将文明行为培训纳入入职培训、岗位培训内容"
theorem rule_ba6bf778f9ca_32 (f : Key → Fact) :
    evaluate check_ba6bf778f9ca_32 f = .opposed ↔ Opposed check_ba6bf778f9ca_32 f :=
  opposed_iff _ _
example : probes check_ba6bf778f9ca_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第三十八条（节选）　投诉人、举报人有保密要求的，应当予以保密。
条件义务
-/
def check_ba6bf778f9ca_38 : Clause := .duty "投诉人、举报人有保密要求的" "" "予以保密"
theorem rule_ba6bf778f9ca_38 (f : Key → Fact) :
    evaluate check_ba6bf778f9ca_38 f = .opposed ↔ Opposed check_ba6bf778f9ca_38 f :=
  opposed_iff _ _
example : probes check_ba6bf778f9ca_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市机动车和非道路移动机械排放污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a21fe7254981
原文节选
第七条（节选）　非道路移动机械报废或者登记信息发生变化的，应当及时申请注销或者变更登记信息。
条件义务
-/
def check_f786fecdf63c_7 : Clause := .duty "非道路移动机械报废或者登记信息发生变化的" "" "及时申请注销或者变更登记信息"
theorem rule_f786fecdf63c_7 (f : Key → Fact) :
    evaluate check_f786fecdf63c_7 f = .opposed ↔ Opposed check_f786fecdf63c_7 f :=
  opposed_iff _ _
example : probes check_f786fecdf63c_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第二十六条（节选）　市、县（区）人民政府应当在本行政区域内的饮用水水源保护区设立保护标牌和警示标识，并依法实行保护。
并列义务
-/
def check_05eb593f5e0d_26 : Clause := .both "市、县（区）人民政府" "在本行政区域内的饮用水水源保护区设立保护标牌和警示标识" "依法实行保护"
theorem rule_05eb593f5e0d_26 (f : Key → Fact) :
    evaluate check_05eb593f5e0d_26 f = .opposed ↔ Opposed check_05eb593f5e0d_26 f :=
  opposed_iff _ _
example : probes check_05eb593f5e0d_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第三十七条（节选）　机关、团体、企业、事业等单位应当加强本单位消防安全教育，并对本单位职工进行消防安全知识培训。
并列义务
-/
def check_41fd782ea5b0_37 : Clause := .both "机关、团体、企业、事业等单位" "加强本单位消防安全教育" "对本单位职工进行消防安全知识培训"
theorem rule_41fd782ea5b0_37 (f : Key → Fact) :
    evaluate check_41fd782ea5b0_37 f = .opposed ↔ Opposed check_41fd782ea5b0_37 f :=
  opposed_iff _ _
example : probes check_41fd782ea5b0_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第十四条（节选）　未取得特许经营权的，不得从事管道燃气经营业务。
条件禁止
-/
def check_dfc427545f59_14 : Clause := .ban "未取得特许经营权的" "" "从事管道燃气经营业务"
theorem rule_dfc427545f59_14 (f : Key → Fact) :
    evaluate check_dfc427545f59_14 f = .opposed ↔ Opposed check_dfc427545f59_14 f :=
  opposed_iff _ _
example : probes check_dfc427545f59_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第十六条（节选）　公安机关交通管理部门应当明确和规范数字化号牌的样式、种类、用途等，并向社会公布。
并列义务
-/
def check_fc47150c1b83_16 : Clause := .both "公安机关交通管理部门" "明确和规范数字化号牌的样式、种类、用途等" "向社会公布"
theorem rule_fc47150c1b83_16 (f : Key → Fact) :
    evaluate check_fc47150c1b83_16 f = .opposed ↔ Opposed check_fc47150c1b83_16 f :=
  opposed_iff _ _
example : probes check_fc47150c1b83_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第二十九条（节选）　无固定停放场所的，应当停放在不妨碍其他车辆和行人通行的地点。
条件义务
-/
def check_fc47150c1b83_29 : Clause := .duty "无固定停放场所的" "" "停放在不妨碍其他车辆和行人通行的地点"
theorem rule_fc47150c1b83_29 (f : Key → Fact) :
    evaluate check_fc47150c1b83_29 f = .opposed ↔ Opposed check_fc47150c1b83_29 f :=
  opposed_iff _ _
example : probes check_fc47150c1b83_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文节选
第九条（节选）　建设项目设置电梯的，项目建设单位应当保证建筑结构设计符合电梯安装、使用国家安全技术规范。
条件义务
-/
def check_0b990ed5de5e_9 : Clause := .duty "建设项目设置电梯的" "项目建设单位" "保证建筑结构设计符合电梯安装、使用国家安全技术规范"
theorem rule_0b990ed5de5e_9 (f : Key → Fact) :
    evaluate check_0b990ed5de5e_9 f = .opposed ↔ Opposed check_0b990ed5de5e_9 f :=
  opposed_iff _ _
example : probes check_0b990ed5de5e_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文节选
第十一条（节选）　拒不采取粉煤灰综合利用措施或者不配合粉煤灰综合利用主管部门和使用单位开展粉煤灰综合利用工作的，不得扩建贮灰场。
条件禁止
-/
def check_9c8449e245f8_11 : Clause := .ban "拒不采取粉煤灰综合利用措施或者不配合粉煤灰综合利用主管部门和使用单位开展粉煤灰综合利用工作的" "" "扩建贮灰场"
theorem rule_9c8449e245f8_11 (f : Key → Fact) :
    evaluate check_9c8449e245f8_11 f = .opposed ↔ Opposed check_9c8449e245f8_11 f :=
  opposed_iff _ _
example : probes check_9c8449e245f8_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文节选
第十二条（节选）　单位或者个人自行取用火力发电企业贮灰场原状粉煤灰的，火力发电企业应当给予每吨十元的装运补助费。
条件义务
-/
def check_9c8449e245f8_12 : Clause := .duty "单位或者个人自行取用火力发电企业贮灰场原状粉煤灰的" "火力发电企业" "给予每吨十元的装运补助费"
theorem rule_9c8449e245f8_12 (f : Key → Fact) :
    evaluate check_9c8449e245f8_12 f = .opposed ↔ Opposed check_9c8449e245f8_12 f :=
  opposed_iff _ _
example : probes check_9c8449e245f8_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文节选
第十七条（节选）　粉煤灰综合利用主管部门、质量技术监督主管部门和其他相关部门应当按照各自职责对利用的粉煤灰及其制品定期抽样检测，并将抽样检测结果向社会公布。
并列义务
-/
def check_9c8449e245f8_17 : Clause := .both "粉煤灰综合利用主管部门、质量技术监督主管部门和其他相关部门" "按照各自职责对利用的粉煤灰及其制品定期抽样检测" "将抽样检测结果向社会公布"
theorem rule_9c8449e245f8_17 (f : Key → Fact) :
    evaluate check_9c8449e245f8_17 f = .opposed ↔ Opposed check_9c8449e245f8_17 f :=
  opposed_iff _ _
example : probes check_9c8449e245f8_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第十一条（节选）　职业学校和职业培训机构分立、合并、终止或者变更举办者的，应当依法进行清算。
条件义务
-/
def check_d4e08f31507b_11 : Clause := .duty "职业学校和职业培训机构分立、合并、终止或者变更举办者的" "" "依法进行清算"
theorem rule_d4e08f31507b_11 (f : Key → Fact) :
    evaluate check_d4e08f31507b_11 f = .opposed ↔ Opposed check_d4e08f31507b_11 f :=
  opposed_iff _ _
example : probes check_d4e08f31507b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f405769b436ec
原文节选
第十三条（节选）　市人民代表大会常务委员会作出撤销或者终止荣誉市民称号决定的，应当向社会公告。
条件义务
-/
def check_84a2604601ac_13 : Clause := .duty "市人民代表大会常务委员会作出撤销或者终止荣誉市民称号决定的" "" "向社会公告"
theorem rule_84a2604601ac_13 (f : Key → Fact) :
    evaluate check_84a2604601ac_13 f = .opposed ↔ Opposed check_84a2604601ac_13 f :=
  opposed_iff _ _
example : probes check_84a2604601ac_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第十四条（节选）　因结合建设给其利益造成损失的，轨道交通经营单位应当依法予以补偿或者赔偿。
条件义务
-/
def check_28c96519ed73_14 : Clause := .duty "因结合建设给其利益造成损失的" "轨道交通经营单位" "依法予以补偿或者赔偿"
theorem rule_28c96519ed73_14 (f : Key → Fact) :
    evaluate check_28c96519ed73_14 f = .opposed ↔ Opposed check_28c96519ed73_14 f :=
  opposed_iff _ _
example : probes check_28c96519ed73_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第十八条（节选）　轨道交通经营单位应当做好轨道交通建设期间的道路维护工作，并负责建成后道路和相关设施的恢复。
并列义务
-/
def check_28c96519ed73_18 : Clause := .both "轨道交通经营单位" "做好轨道交通建设期间的道路维护工作" "负责建成后道路和相关设施的恢复"
theorem rule_28c96519ed73_18 (f : Key → Fact) :
    evaluate check_28c96519ed73_18 f = .opposed ↔ Opposed check_28c96519ed73_18 f :=
  opposed_iff _ _
example : probes check_28c96519ed73_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第二十条（节选）　轨道交通建设需要占用地下、地上空间的，有关单位和个人应当予以支持和配合。
条件义务
-/
def check_28c96519ed73_20 : Clause := .duty "轨道交通建设需要占用地下、地上空间的" "有关单位和个人" "予以支持和配合"
theorem rule_28c96519ed73_20 (f : Key → Fact) :
    evaluate check_28c96519ed73_20 f = .opposed ↔ Opposed check_28c96519ed73_20 f :=
  opposed_iff _ _
example : probes check_28c96519ed73_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第二十一条（节选）　轨道交通建设需要使用供电、供水、排水、供气、通信管线和人防工程及其他建（构）筑物等工程技术及档案资料的，有关部门及单位应当负责协助提供。
条件义务
-/
def check_28c96519ed73_21 : Clause := .duty "轨道交通建设需要使用供电、供水、排水、供气、通信管线和人防工程及其他建（构）筑物等工程技术及档案资料的" "有关部门及单位" "负责协助提供"
theorem rule_28c96519ed73_21 (f : Key → Fact) :
    evaluate check_28c96519ed73_21 f = .opposed ↔ Opposed check_28c96519ed73_21 f :=
  opposed_iff _ _
example : probes check_28c96519ed73_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第三十二条（节选）　乘客越站乘车的，应当补交超过部分的票款。
条件义务
-/
def check_28c96519ed73_32 : Clause := .duty "乘客越站乘车的" "" "补交超过部分的票款"
theorem rule_28c96519ed73_32 (f : Key → Fact) :
    evaluate check_28c96519ed73_32 f = .opposed ↔ Opposed check_28c96519ed73_32 f :=
  opposed_iff _ _
example : probes check_28c96519ed73_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第四十九条（节选）　因节假日、大型群众活动等原因造成客流量上升的，轨道交通经营单位应当及时增加运力。
条件义务
-/
def check_28c96519ed73_49 : Clause := .duty "因节假日、大型群众活动等原因造成客流量上升的" "轨道交通经营单位" "及时增加运力"
theorem rule_28c96519ed73_49 (f : Key → Fact) :
    evaluate check_28c96519ed73_49 f = .opposed ↔ Opposed check_28c96519ed73_49 f :=
  opposed_iff _ _
example : probes check_28c96519ed73_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第三十八条（节选）　法律规定的机关和有关组织依法对破坏饮用水水源的行为提起公益诉讼的，生态环境、水行政、林业等有关部门应当在确定污染源、污染范围以及污染造成的损失等事故调查方面依法提供支持。
条件义务
-/
def check_acf80030145a_38 : Clause := .duty "法律规定的机关和有关组织依法对破坏饮用水水源的行为提起公益诉讼的" "生态环境、水行政、林业等有关部门" "在确定污染源、污染范围以及污染造成的损失等事故调查方面依法提供支持"
theorem rule_acf80030145a_38 (f : Key → Fact) :
    evaluate check_acf80030145a_38 f = .opposed ↔ Opposed check_acf80030145a_38 f :=
  opposed_iff _ _
example : probes check_acf80030145a_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
