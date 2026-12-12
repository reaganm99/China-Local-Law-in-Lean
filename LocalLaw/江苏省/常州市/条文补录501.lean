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

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第十六条（节选）　在数据汇聚共享和开发利用过程中，数据提供单位和使用单位应当依法保护国家秘密、商业秘密和个人隐私。
阶段义务
-/
def check_1b1079f1390b_16 : Clause := .duty "在数据汇聚共享和开发利用过程中" "数据提供单位和使用单位" "依法保护国家秘密、商业秘密和个人隐私"
theorem rule_1b1079f1390b_16 (f : Key → Fact) :
    evaluate check_1b1079f1390b_16 f = .opposed ↔ Opposed check_1b1079f1390b_16 f :=
  opposed_iff _ _
example : probes check_1b1079f1390b_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第三十九条（节选）　物业服务企业承接物业前，应当与建设单位共同对物业共用部位、共用设施设备进行查验。
阶段义务
-/
def check_b8e68550ffb2_39 : Clause := .duty "物业服务企业承接物业前" "" "与建设单位共同对物业共用部位、共用设施设备进行查验"
theorem rule_b8e68550ffb2_39 (f : Key → Fact) :
    evaluate check_b8e68550ffb2_39 f = .opposed ↔ Opposed check_b8e68550ffb2_39 f :=
  opposed_iff _ _
example : probes check_b8e68550ffb2_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第四十五条（节选）　物业服务企业在派出项目经理后，应当按照规定报物业所在地的县级市（区）物业管理主管部门备案。
阶段义务
-/
def check_b8e68550ffb2_45 : Clause := .duty "物业服务企业在派出项目经理后" "" "按照规定报物业所在地的县级市（区）物业管理主管部门备案"
theorem rule_b8e68550ffb2_45 (f : Key → Fact) :
    evaluate check_b8e68550ffb2_45 f = .opposed ↔ Opposed check_b8e68550ffb2_45 f :=
  opposed_iff _ _
example : probes check_b8e68550ffb2_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第四十八条（节选）　业主在转让物业时，应当结清物业费等相关费用。
阶段义务
-/
def check_b8e68550ffb2_48 : Clause := .duty "业主在转让物业时" "" "结清物业费等相关费用"
theorem rule_b8e68550ffb2_48 (f : Key → Fact) :
    evaluate check_b8e68550ffb2_48 f = .opposed ↔ Opposed check_b8e68550ffb2_48 f :=
  opposed_iff _ _
example : probes check_b8e68550ffb2_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第十六条（节选）　低效用地、闲置用地开发利用时，应当优先配建儿童友好空间。
阶段义务
-/
def check_d3c245e3de8e_16 : Clause := .duty "低效用地、闲置用地开发利用时" "" "优先配建儿童友好空间"
theorem rule_d3c245e3de8e_16 (f : Key → Fact) :
    evaluate check_d3c245e3de8e_16 f = .opposed ↔ Opposed check_d3c245e3de8e_16 f :=
  opposed_iff _ _
example : probes check_d3c245e3de8e_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第十五条（节选）　立法规划和年度立法计划在主任会议通过前，应当报省人民代表大会常务委员会法制工作委员会征求意见。
阶段义务
-/
def check_35f278c2ae71_15 : Clause := .duty "立法规划和年度立法计划在主任会议通过前" "" "报省人民代表大会常务委员会法制工作委员会征求意见"
theorem rule_35f278c2ae71_15 (f : Key → Fact) :
    evaluate check_35f278c2ae71_15 f = .opposed ↔ Opposed check_35f278c2ae71_15 f :=
  opposed_iff _ _
example : probes check_35f278c2ae71_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第七十一条（节选）　法制工作委员会进行研究时，应当征求有关专门委员会或者常务委员会工作机构、市人民政府有关部门和单位的意见。
阶段义务
-/
def check_35f278c2ae71_71 : Clause := .duty "法制工作委员会进行研究时" "" "征求有关专门委员会或者常务委员会工作机构、市人民政府有关部门和单位的意见"
theorem rule_35f278c2ae71_71 (f : Key → Fact) :
    evaluate check_35f278c2ae71_71 f = .opposed ↔ Opposed check_35f278c2ae71_71 f :=
  opposed_iff _ _
example : probes check_35f278c2ae71_71 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第十二条（节选）　建设单位在组织编制地下管线建设工程设计方案前，应当通过地下管线综合管理信息系统、城建档案等途径查询既有地下管线现状资料。
阶段义务
-/
def check_365cc74902ec_12 : Clause := .duty "建设单位在组织编制地下管线建设工程设计方案前" "" "通过地下管线综合管理信息系统、城建档案等途径查询既有地下管线现状资料"
theorem rule_365cc74902ec_12 (f : Key → Fact) :
    evaluate check_365cc74902ec_12 f = .opposed ↔ Opposed check_365cc74902ec_12 f :=
  opposed_iff _ _
example : probes check_365cc74902ec_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第十四条（节选）　地下管线工程开工前，建设单位应当委托具有相应测绘资质的单位进行放线。
阶段义务
-/
def check_365cc74902ec_14 : Clause := .duty "地下管线工程开工前" "建设单位" "委托具有相应测绘资质的单位进行放线"
theorem rule_365cc74902ec_14 (f : Key → Fact) :
    evaluate check_365cc74902ec_14 f = .opposed ↔ Opposed check_365cc74902ec_14 f :=
  opposed_iff _ _
example : probes check_365cc74902ec_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第十七条（节选）　道路主管部门在制定道路年度建设计划时，应当征求地下管线综合管理部门、管线行业主管部门和地下管线建设单位意见。
阶段义务
-/
def check_365cc74902ec_17 : Clause := .duty "道路主管部门在制定道路年度建设计划时" "" "征求地下管线综合管理部门、管线行业主管部门和地下管线建设单位意见"
theorem rule_365cc74902ec_17 (f : Key → Fact) :
    evaluate check_365cc74902ec_17 f = .opposed ↔ Opposed check_365cc74902ec_17 f :=
  opposed_iff _ _
example : probes check_365cc74902ec_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第三十三条（节选）　抢修结束后，应当按照不低于该段道路原有的技术标准恢复路面及其附属设施。
阶段义务
-/
def check_365cc74902ec_33 : Clause := .duty "抢修结束后" "" "按照不低于该段道路原有的技术标准恢复路面及其附属设施"
theorem rule_365cc74902ec_33 (f : Key → Fact) :
    evaluate check_365cc74902ec_33 f = .opposed ↔ Opposed check_365cc74902ec_33 f :=
  opposed_iff _ _
example : probes check_365cc74902ec_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第十四条（节选）　绿化工程竣工后，建设单位应当在居住区显著位置永久公示绿地平面图。
阶段义务
-/
def check_262b98132db9_14 : Clause := .duty "绿化工程竣工后" "建设单位" "在居住区显著位置永久公示绿地平面图"
theorem rule_262b98132db9_14 (f : Key → Fact) :
    evaluate check_262b98132db9_14 f = .opposed ↔ Opposed check_262b98132db9_14 f :=
  opposed_iff _ _
example : probes check_262b98132db9_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第三十七条（节选）　相关部门在扶持产业发展和安排资金时，应当对与旅游融合的项目给予支持。
阶段义务
-/
def check_e3a47bcb1548_37 : Clause := .duty "相关部门在扶持产业发展和安排资金时" "" "对与旅游融合的项目给予支持"
theorem rule_e3a47bcb1548_37 (f : Key → Fact) :
    evaluate check_e3a47bcb1548_37 f = .opposed ↔ Opposed check_e3a47bcb1548_37 f :=
  opposed_iff _ _
example : probes check_e3a47bcb1548_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第五十五条（节选）　市、县级市（区）人民政府每年在向本级人民代表大会或者其常务委员会报告生态环境状况和生态环境保护目标完成情况时，应当含有水生态环境保护、水生态环境监测相关内容。
阶段义务
-/
def check_16696d088346_55 : Clause := .duty "市、县级市（区）人民政府每年在向本级人民代表大会或者其常务委员会报告生态环境状况和生态环境保护目标完成情况时" "" "含有水生态环境保护、水生态环境监测相关内容"
theorem rule_16696d088346_55 (f : Key → Fact) :
    evaluate check_16696d088346_55 f = .opposed ↔ Opposed check_16696d088346_55 f :=
  opposed_iff _ _
example : probes check_16696d088346_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第七条（节选）　在编制实施重大战略规划、制定重要科技创新政策、作出重大科技项目决策前，应当咨询科技创新决策咨询委员会和相关企业的意见。
阶段义务
-/
def check_b13862ed2e0b_7 : Clause := .duty "在编制实施重大战略规划、制定重要科技创新政策、作出重大科技项目决策前" "" "咨询科技创新决策咨询委员会和相关企业的意见"
theorem rule_b13862ed2e0b_7 (f : Key → Fact) :
    evaluate check_b13862ed2e0b_7 f = .opposed ↔ Opposed check_b13862ed2e0b_7 f :=
  opposed_iff _ _
example : probes check_b13862ed2e0b_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第十九条（节选）　轨道交通工程开工后，应当设立轨道交通控制保护区和特别保护区。
阶段义务
-/
def check_29712bb6cde3_19 : Clause := .duty "轨道交通工程开工后" "" "设立轨道交通控制保护区和特别保护区"
theorem rule_29712bb6cde3_19 (f : Key → Fact) :
    evaluate check_29712bb6cde3_19 f = .opposed ↔ Opposed check_29712bb6cde3_19 f :=
  opposed_iff _ _
example : probes check_29712bb6cde3_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
