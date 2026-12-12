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

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第二十条（节选）　列席会议的人员因病或者其他原因不能列席会议的，应当向会议秘书处书面请假。
条件义务
-/
def check_cad2e06e1f75_20 : Clause := .duty "列席会议的人员因病或者其他原因不能列席会议的" "" "向会议秘书处书面请假"
theorem rule_cad2e06e1f75_20 (f : Key → Fact) :
    evaluate check_cad2e06e1f75_20 f = .opposed ↔ Opposed check_cad2e06e1f75_20 f :=
  opposed_iff _ _
example : probes check_cad2e06e1f75_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第五十四条（节选）　提供材料的公民要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_cad2e06e1f75_54 : Clause := .duty "提供材料的公民要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_cad2e06e1f75_54 (f : Key → Fact) :
    evaluate check_cad2e06e1f75_54 f = .opposed ↔ Opposed check_cad2e06e1f75_54 f :=
  opposed_iff _ _
example : probes check_cad2e06e1f75_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第四条（节选）　市、县两级人民政府应当建立健全物业纠纷多元化解机制，并将其纳入纠纷多元化解工作平台。
并列义务
-/
def check_60b93c32470a_4 : Clause := .both "市、县两级人民政府" "建立健全物业纠纷多元化解机制" "将其纳入纠纷多元化解工作平台"
theorem rule_60b93c32470a_4 (f : Key → Fact) :
    evaluate check_60b93c32470a_4 f = .opposed ↔ Opposed check_60b93c32470a_4 f :=
  opposed_iff _ _
example : probes check_60b93c32470a_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第四十二条（节选）　物业服务人将物业管理区域内的部分专项服务事项委托给专业性服务组织或者其他第三人的，应当就该部分专项服务事项向业主负责。
条件义务
-/
def check_60b93c32470a_42 : Clause := .duty "物业服务人将物业管理区域内的部分专项服务事项委托给专业性服务组织或者其他第三人的" "" "就该部分专项服务事项向业主负责"
theorem rule_60b93c32470a_42 (f : Key → Fact) :
    evaluate check_60b93c32470a_42 f = .opposed ↔ Opposed check_60b93c32470a_42 f :=
  opposed_iff _ _
example : probes check_60b93c32470a_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第五十条（节选）　经业主大会决定或者业主共同决定对物业实施自行管理的，应当对管理负责人、自行管理的内容、标准、费用、责任和期限等事项作出规定。
条件义务
-/
def check_60b93c32470a_50 : Clause := .duty "经业主大会决定或者业主共同决定对物业实施自行管理的" "" "对管理负责人、自行管理的内容、标准、费用、责任和期限等事项作出规定"
theorem rule_60b93c32470a_50 (f : Key → Fact) :
    evaluate check_60b93c32470a_50 f = .opposed ↔ Opposed check_60b93c32470a_50 f :=
  opposed_iff _ _
example : probes check_60b93c32470a_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第六十一条（节选）　建设单位应当在签订房屋买卖合同时向购房人说明，并将该内容约定为合同条款。
并列义务
-/
def check_60b93c32470a_61 : Clause := .both "建设单位" "在签订房屋买卖合同时向购房人说明" "将该内容约定为合同条款"
theorem rule_60b93c32470a_61 (f : Key → Fact) :
    evaluate check_60b93c32470a_61 f = .opposed ↔ Opposed check_60b93c32470a_61 f :=
  opposed_iff _ _
example : probes check_60b93c32470a_61 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第六十三条（节选）　未建立首期专项维修资金或者专项维修资金余额不足首期筹集金额百分之三十的，市、县（市）专项维修资金管理部门应当通知业主委员会（物业管理委员会）、居（村）民委员会催告业主补建、续交专项维修资金。
条件义务
-/
def check_60b93c32470a_63 : Clause := .duty "未建立首期专项维修资金或者专项维修资金余额不足首期筹集金额百分之三十的" "市、县（市）专项维修资金管理部门" "通知业主委员会（物业管理委员会）、居（村）民委员会催告业主补建、续交专项维修资金"
theorem rule_60b93c32470a_63 (f : Key → Fact) :
    evaluate check_60b93c32470a_63 f = .opposed ↔ Opposed check_60b93c32470a_63 f :=
  opposed_iff _ _
example : probes check_60b93c32470a_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第十三条（节选）　水质状况未达到国家规定标准的，属地县、区人民政府应当在市人民政府规定的期限内达到规定标准。
条件义务
-/
def check_b376b9c9558a_13 : Clause := .duty "水质状况未达到国家规定标准的" "属地县、区人民政府" "在市人民政府规定的期限内达到规定标准"
theorem rule_b376b9c9558a_13 (f : Key → Fact) :
    evaluate check_b376b9c9558a_13 f = .opposed ↔ Opposed check_b376b9c9558a_13 f :=
  opposed_iff _ _
example : probes check_b376b9c9558a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第二十八条（节选）　生态环境主管部门发现水源的水质未达到国家规定标准的，应当及时向本级人民政府报告。
条件义务
-/
def check_b376b9c9558a_28 : Clause := .duty "生态环境主管部门发现水源的水质未达到国家规定标准的" "" "及时向本级人民政府报告"
theorem rule_b376b9c9558a_28 (f : Key → Fact) :
    evaluate check_b376b9c9558a_28 f = .opposed ↔ Opposed check_b376b9c9558a_28 f :=
  opposed_iff _ _
example : probes check_b376b9c9558a_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第十七条（节选）　未经社会稳定风险评估或者评估结论为不可实施的，不得作出房屋征收决定。
条件禁止
-/
def check_bd5c2bb2fe08_17 : Clause := .ban "未经社会稳定风险评估或者评估结论为不可实施的" "" "作出房屋征收决定"
theorem rule_bd5c2bb2fe08_17 (f : Key → Fact) :
    evaluate check_bd5c2bb2fe08_17 f = .opposed ↔ Opposed check_bd5c2bb2fe08_17 f :=
  opposed_iff _ _
example : probes check_bd5c2bb2fe08_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第三十二条（节选）　被征收人选择房屋产权调换的，市、区人民政府应当提供用于产权调换的房屋。
条件义务
-/
def check_bd5c2bb2fe08_32 : Clause := .duty "被征收人选择房屋产权调换的" "市、区人民政府" "提供用于产权调换的房屋"
theorem rule_bd5c2bb2fe08_32 (f : Key → Fact) :
    evaluate check_bd5c2bb2fe08_32 f = .opposed ↔ Opposed check_bd5c2bb2fe08_32 f :=
  opposed_iff _ _
example : probes check_bd5c2bb2fe08_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第四十九条（节选）　在签约期限内签约并在约定期限内搬迁的，应当给予奖励。
条件义务
-/
def check_bd5c2bb2fe08_49 : Clause := .duty "在签约期限内签约并在约定期限内搬迁的" "" "给予奖励"
theorem rule_bd5c2bb2fe08_49 (f : Key → Fact) :
    evaluate check_bd5c2bb2fe08_49 f = .opposed ↔ Opposed check_bd5c2bb2fe08_49 f :=
  opposed_iff _ _
example : probes check_bd5c2bb2fe08_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第三十二条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_1eeca84e8c15_32 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_1eeca84e8c15_32 (f : Key → Fact) :
    evaluate check_1eeca84e8c15_32 f = .opposed ↔ Opposed check_1eeca84e8c15_32 f :=
  opposed_iff _ _
example : probes check_1eeca84e8c15_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第四十四条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_1eeca84e8c15_44 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_1eeca84e8c15_44 (f : Key → Fact) :
    evaluate check_1eeca84e8c15_44 f = .opposed ↔ Opposed check_1eeca84e8c15_44 f :=
  opposed_iff _ _
example : probes check_1eeca84e8c15_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第六十条（节选）　地方性法规明确规定有关国家机关对专门事项作出配套的具体规定的，有关国家机关应当在法规施行之日起一年内作出规定。
条件义务
-/
def check_1eeca84e8c15_60 : Clause := .duty "地方性法规明确规定有关国家机关对专门事项作出配套的具体规定的" "有关国家机关" "在法规施行之日起一年内作出规定"
theorem rule_1eeca84e8c15_60 (f : Key → Fact) :
    evaluate check_1eeca84e8c15_60 f = .opposed ↔ Opposed check_1eeca84e8c15_60 f :=
  opposed_iff _ _
example : probes check_1eeca84e8c15_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第六十三条（节选）　地方性法规实施满两年的，法规实施机关应当将法规实施情况书面报送有关的专门委员会、常务委员会工作机构。
条件义务
-/
def check_1eeca84e8c15_63 : Clause := .duty "地方性法规实施满两年的" "法规实施机关" "将法规实施情况书面报送有关的专门委员会、常务委员会工作机构"
theorem rule_1eeca84e8c15_63 (f : Key → Fact) :
    evaluate check_1eeca84e8c15_63 f = .opposed ↔ Opposed check_1eeca84e8c15_63 f :=
  opposed_iff _ _
example : probes check_1eeca84e8c15_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第二十条（节选）　项目建设可能影响其他建筑日照时数的，建设单位应当提交日照分析报告书。
条件义务
-/
def check_b6e1b55a61ba_20 : Clause := .duty "项目建设可能影响其他建筑日照时数的" "建设单位" "提交日照分析报告书"
theorem rule_b6e1b55a61ba_20 (f : Key → Fact) :
    evaluate check_b6e1b55a61ba_20 f = .opposed ↔ Opposed check_b6e1b55a61ba_20 f :=
  opposed_iff _ _
example : probes check_b6e1b55a61ba_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第三十二条（节选）　修改控制性详细规划涉及城市总体规划、镇总体规划的强制性内容的，应当先修改总体规划。
条件义务
-/
def check_b6e1b55a61ba_32 : Clause := .duty "修改控制性详细规划涉及城市总体规划、镇总体规划的强制性内容的" "" "先修改总体规划"
theorem rule_b6e1b55a61ba_32 (f : Key → Fact) :
    evaluate check_b6e1b55a61ba_32 f = .opposed ↔ Opposed check_b6e1b55a61ba_32 f :=
  opposed_iff _ _
example : probes check_b6e1b55a61ba_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第三十三条（节选）　变更内容不符合控制性详细规划的，城乡规划主管部门不得批准。
条件禁止
-/
def check_b6e1b55a61ba_33 : Clause := .ban "变更内容不符合控制性详细规划的" "城乡规划主管部门" "批准"
theorem rule_b6e1b55a61ba_33 (f : Key → Fact) :
    evaluate check_b6e1b55a61ba_33 f = .opposed ↔ Opposed check_b6e1b55a61ba_33 f :=
  opposed_iff _ _
example : probes check_b6e1b55a61ba_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第五条（节选）　热生产企业、热经营企业应当建立供热信息系统，并与城市供热监管和服务信息平台对接。
并列义务
-/
def check_46eb281add11_5 : Clause := .both "热生产企业、热经营企业" "建立供热信息系统" "与城市供热监管和服务信息平台对接"
theorem rule_46eb281add11_5 (f : Key → Fact) :
    evaluate check_46eb281add11_5 f = .opposed ↔ Opposed check_46eb281add11_5 f :=
  opposed_iff _ _
example : probes check_46eb281add11_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第十二条（节选）　供热设施未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_46eb281add11_12 : Clause := .ban "供热设施未经验收或者验收不合格的" "" "交付使用"
theorem rule_46eb281add11_12 (f : Key → Fact) :
    evaluate check_46eb281add11_12 f = .opposed ↔ Opposed check_46eb281add11_12 f :=
  opposed_iff _ _
example : probes check_46eb281add11_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第十八条（节选）　热经营企业发生名称变更、法定代表人变更、分立、合并等情形的，应当到市城市供热主管部门办理供热经营许可证变更手续。
条件义务
-/
def check_46eb281add11_18 : Clause := .duty "热经营企业发生名称变更、法定代表人变更、分立、合并等情形的" "" "到市城市供热主管部门办理供热经营许可证变更手续"
theorem rule_46eb281add11_18 (f : Key → Fact) :
    evaluate check_46eb281add11_18 f = .opposed ↔ Opposed check_46eb281add11_18 f :=
  opposed_iff _ _
example : probes check_46eb281add11_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第二十二条（节选）　热经营企业按照市人民政府的决定提前供热或者延期停热的，市人民政府应当给予政策支持。
条件义务
-/
def check_46eb281add11_22 : Clause := .duty "热经营企业按照市人民政府的决定提前供热或者延期停热的" "市人民政府" "给予政策支持"
theorem rule_46eb281add11_22 (f : Key → Fact) :
    evaluate check_46eb281add11_22 f = .opposed ↔ Opposed check_46eb281add11_22 f :=
  opposed_iff _ _
example : probes check_46eb281add11_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第二十五条（节选）　双方对测温结果没有异议的，应当共同签字确认。
条件义务
-/
def check_46eb281add11_25 : Clause := .duty "双方对测温结果没有异议的" "" "共同签字确认"
theorem rule_46eb281add11_25 (f : Key → Fact) :
    evaluate check_46eb281add11_25 f = .opposed ↔ Opposed check_46eb281add11_25 f :=
  opposed_iff _ _
example : probes check_46eb281add11_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文节选
第九条（节选）　城市市容和环境卫生主管部门应当依法及时处理举报事项，并为举报人保密。
并列义务
-/
def check_9af5cc345bba_9 : Clause := .both "城市市容和环境卫生主管部门" "依法及时处理举报事项" "为举报人保密"
theorem rule_9af5cc345bba_9 (f : Key → Fact) :
    evaluate check_9af5cc345bba_9 f = .opposed ↔ Opposed check_9af5cc345bba_9 f :=
  opposed_iff _ _
example : probes check_9af5cc345bba_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文节选
第四十四条（节选）　原有公共厕所设置不足或者损坏严重、年久失修的，应当按照城市市容和环境卫生主管部门的规划进行新建、改造。
条件义务
-/
def check_9af5cc345bba_44 : Clause := .duty "原有公共厕所设置不足或者损坏严重、年久失修的" "" "按照城市市容和环境卫生主管部门的规划进行新建、改造"
theorem rule_9af5cc345bba_44 (f : Key → Fact) :
    evaluate check_9af5cc345bba_44 f = .opposed ↔ Opposed check_9af5cc345bba_44 f :=
  opposed_iff _ _
example : probes check_9af5cc345bba_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第九条（节选）　市、县两级人民政府应当将浑江流域水环境保护纳入国土空间规划，并编制有关专项规划。
并列义务
-/
def check_8f5c0d76b74b_9 : Clause := .both "市、县两级人民政府" "将浑江流域水环境保护纳入国土空间规划" "编制有关专项规划"
theorem rule_8f5c0d76b74b_9 (f : Key → Fact) :
    evaluate check_8f5c0d76b74b_9 f = .opposed ↔ Opposed check_8f5c0d76b74b_9 f :=
  opposed_iff _ _
example : probes check_8f5c0d76b74b_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第十六条（节选）　省人民政府制定的水污染物排放标准高于国家标准的，应当执行省人民政府制定的水污染物排放标准。
条件义务
-/
def check_8f5c0d76b74b_16 : Clause := .duty "省人民政府制定的水污染物排放标准高于国家标准的" "" "执行省人民政府制定的水污染物排放标准"
theorem rule_8f5c0d76b74b_16 (f : Key → Fact) :
    evaluate check_8f5c0d76b74b_16 f = .opposed ↔ Opposed check_8f5c0d76b74b_16 f :=
  opposed_iff _ _
example : probes check_8f5c0d76b74b_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第十八条（节选）　属于社区协助事项的，应当通过书面委托并提供相应的经费和必要的工作条件。
条件义务
-/
def check_4c18786bd49a_18 : Clause := .duty "属于社区协助事项的" "" "通过书面委托并提供相应的经费和必要的工作条件"
theorem rule_4c18786bd49a_18 (f : Key → Fact) :
    evaluate check_4c18786bd49a_18 f = .opposed ↔ Opposed check_4c18786bd49a_18 f :=
  opposed_iff _ _
example : probes check_4c18786bd49a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
