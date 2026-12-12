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
第十一条（节选）　市、县（区）人民政府在实施新城区建设和旧城区改造时，应当将农贸市场作为公共服务设施一并规划建设。
阶段义务
-/
def check_738bdd90df0a_11 : Clause := .duty "市、县（区）人民政府在实施新城区建设和旧城区改造时" "" "将农贸市场作为公共服务设施一并规划建设"
theorem rule_738bdd90df0a_11 (f : Key → Fact) :
    evaluate check_738bdd90df0a_11 f = .opposed ↔ Opposed check_738bdd90df0a_11 f :=
  opposed_iff _ _
example : probes check_738bdd90df0a_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第八条（节选）　常务委员会举行会议时，常务委员会组成人员、会议列席人员应当按时出席会议。
阶段义务
-/
def check_07f4f70e32f7_8 : Clause := .duty "常务委员会举行会议时" "常务委员会组成人员、会议列席人员" "按时出席会议"
theorem rule_07f4f70e32f7_8 (f : Key → Fact) :
    evaluate check_07f4f70e32f7_8 f = .opposed ↔ Opposed check_07f4f70e32f7_8 f :=
  opposed_iff _ _
example : probes check_07f4f70e32f7_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第三十四条（节选）　管委会在拟订住房公积金的缴存比例、确定住房公积金的最高贷款额度、最长贷款期限等重大事项时，应当采取座谈会、听证会或者通过新闻媒体公布等形式广泛听取单位和职工的意见。
阶段义务
-/
def check_f9e05c0efb2a_34 : Clause := .duty "管委会在拟订住房公积金的缴存比例、确定住房公积金的最高贷款额度、最长贷款期限等重大事项时" "" "采取座谈会、听证会或者通过新闻媒体公布等形式广泛听取单位和职工的意见"
theorem rule_f9e05c0efb2a_34 (f : Key → Fact) :
    evaluate check_f9e05c0efb2a_34 f = .opposed ↔ Opposed check_f9e05c0efb2a_34 f :=
  opposed_iff _ _
example : probes check_f9e05c0efb2a_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第二十七条（节选）　重点管理区内养犬人在办理养犬登记或者登记续期时，应当向公安机关缴纳养犬管理费。
阶段义务
-/
def check_9646b249413f_27 : Clause := .duty "重点管理区内养犬人在办理养犬登记或者登记续期时" "" "向公安机关缴纳养犬管理费"
theorem rule_9646b249413f_27 (f : Key → Fact) :
    evaluate check_9646b249413f_27 f = .opposed ↔ Opposed check_9646b249413f_27 f :=
  opposed_iff _ _
example : probes check_9646b249413f_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第三十五条（节选）　房屋征收主管部门在对征收范围内房屋的权属、用途、建筑面积等情况组织调查登记时，应当就征收范围内是否涉及历史建筑等事宜征求城乡规划主管部门的意见。
阶段义务
-/
def check_1b54e1fab548_35 : Clause := .duty "房屋征收主管部门在对征收范围内房屋的权属、用途、建筑面积等情况组织调查登记时" "" "就征收范围内是否涉及历史建筑等事宜征求城乡规划主管部门的意见"
theorem rule_1b54e1fab548_35 (f : Key → Fact) :
    evaluate check_1b54e1fab548_35 f = .opposed ↔ Opposed check_1b54e1fab548_35 f :=
  opposed_iff _ _
example : probes check_1b54e1fab548_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市国有企业法定代表人任期经济责任审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128094dc14b36
原文节选
第八条（节选）　当财务隶属关系与干部任免权限不一致时，应当按照财务隶属关系实施审计。
阶段义务
-/
def check_6ffb79feadb0_8 : Clause := .duty "当财务隶属关系与干部任免权限不一致时" "" "按照财务隶属关系实施审计"
theorem rule_6ffb79feadb0_8 (f : Key → Fact) :
    evaluate check_6ffb79feadb0_8 f = .opposed ↔ Opposed check_6ffb79feadb0_8 f :=
  opposed_iff _ _
example : probes check_6ffb79feadb0_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281853a15907
原文节选
第十九条（节选）　计划需作调整时，市人民政府应当向市人民代表大会常务委员会提出计划调整方案及说明。
阶段义务
-/
def check_16199372f0d1_19 : Clause := .duty "计划需作调整时" "市人民政府" "向市人民代表大会常务委员会提出计划调整方案及说明"
theorem rule_16199372f0d1_19 (f : Key → Fact) :
    evaluate check_16199372f0d1_19 f = .opposed ↔ Opposed check_16199372f0d1_19 f :=
  opposed_iff _ _
example : probes check_16199372f0d1_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第三十四条（节选）　市城市管理行政执法部门查处违反城乡规划的行为后，应当及时将查处情况告知市城乡规划主管部门。
阶段义务
-/
def check_452da1ed019b_34 : Clause := .duty "市城市管理行政执法部门查处违反城乡规划的行为后" "" "及时将查处情况告知市城乡规划主管部门"
theorem rule_452da1ed019b_34 (f : Key → Fact) :
    evaluate check_452da1ed019b_34 f = .opposed ↔ Opposed check_452da1ed019b_34 f :=
  opposed_iff _ _
example : probes check_452da1ed019b_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第九条（节选）　审批部门审批时，应当征求城市供水和节约用水主管部门的意见。
阶段义务
-/
def check_76fc65901529_9 : Clause := .duty "审批部门审批时" "" "征求城市供水和节约用水主管部门的意见"
theorem rule_76fc65901529_9 (f : Key → Fact) :
    evaluate check_76fc65901529_9 f = .opposed ↔ Opposed check_76fc65901529_9 f :=
  opposed_iff _ _
example : probes check_76fc65901529_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第九条（节选）　新建、改建、扩建城市道路时，应当根据公共汽车电车客运线网及客运服务设施建设规划设置港湾式候车站及始发站场。
阶段义务
-/
def check_abe2e8cb0423_9 : Clause := .duty "新建、改建、扩建城市道路时" "" "根据公共汽车电车客运线网及客运服务设施建设规划设置港湾式候车站及始发站场"
theorem rule_abe2e8cb0423_9 (f : Key → Fact) :
    evaluate check_abe2e8cb0423_9 f = .opposed ↔ Opposed check_abe2e8cb0423_9 f :=
  opposed_iff _ _
example : probes check_abe2e8cb0423_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第十八条（节选）　地下管线工程开工前，建设单位应当依法申请领取施工许可证。
阶段义务
-/
def check_34d68d0bc6cb_18 : Clause := .duty "地下管线工程开工前" "建设单位" "依法申请领取施工许可证"
theorem rule_34d68d0bc6cb_18 (f : Key → Fact) :
    evaluate check_34d68d0bc6cb_18 f = .opposed ↔ Opposed check_34d68d0bc6cb_18 f :=
  opposed_iff _ _
example : probes check_34d68d0bc6cb_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第四十四条（节选）　自然资源主管部门在核发地下管线建设工程规划许可证时，应当告知城建档案管理机构。
阶段义务
-/
def check_34d68d0bc6cb_44 : Clause := .duty "自然资源主管部门在核发地下管线建设工程规划许可证时" "" "告知城建档案管理机构"
theorem rule_34d68d0bc6cb_44 (f : Key → Fact) :
    evaluate check_34d68d0bc6cb_44 f = .opposed ↔ Opposed check_34d68d0bc6cb_44 f :=
  opposed_iff _ _
example : probes check_34d68d0bc6cb_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第二十条（节选）　城市道路附属设施缺损时，有关产权单位应当及时补缺、修复。
阶段义务
-/
def check_40c423ded152_20 : Clause := .duty "城市道路附属设施缺损时" "有关产权单位" "及时补缺、修复"
theorem rule_40c423ded152_20 (f : Key → Fact) :
    evaluate check_40c423ded152_20 f = .opposed ↔ Opposed check_40c423ded152_20 f :=
  opposed_iff _ _
example : probes check_40c423ded152_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市实施《中华人民共和国集会游行示威法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e
原文节选
第九条（节选）　主管机关送达决定通知书时，集会、游行、示威的负责人应当在送达回执上签字。
阶段义务
-/
def check_372f3d8903c5_9 : Clause := .duty "主管机关送达决定通知书时" "集会、游行、示威的负责人" "在送达回执上签字"
theorem rule_372f3d8903c5_9 (f : Key → Fact) :
    evaluate check_372f3d8903c5_9 f = .opposed ↔ Opposed check_372f3d8903c5_9 f :=
  opposed_iff _ _
example : probes check_372f3d8903c5_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d
原文节选
第二十五条（节选）　企业事业单位发生破产、兼并、转让、改制或者经营困难等情况时，应当优先妥善安置残疾军人、烈士遗属、现役军人配偶。
阶段义务
-/
def check_608bec242744_25 : Clause := .duty "企业事业单位发生破产、兼并、转让、改制或者经营困难等情况时" "" "优先妥善安置残疾军人、烈士遗属、现役军人配偶"
theorem rule_608bec242744_25 (f : Key → Fact) :
    evaluate check_608bec242744_25 f = .opposed ↔ Opposed check_608bec242744_25 f :=
  opposed_iff _ _
example : probes check_608bec242744_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第十三条（节选）　临时停靠时，不得影响正常的交通秩序。
阶段禁止
-/
def check_1f655f44a267_13 : Clause := .ban "临时停靠时" "" "影响正常的交通秩序"
theorem rule_1f655f44a267_13 (f : Key → Fact) :
    evaluate check_1f655f44a267_13 f = .opposed ↔ Opposed check_1f655f44a267_13 f :=
  opposed_iff _ _
example : probes check_1f655f44a267_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第十八条（节选）　建设单位在工程开工前，应当按照工程建设概算预计水泥使用量或者建筑面积预缴专项资金。
阶段义务
-/
def check_1f655f44a267_18 : Clause := .duty "建设单位在工程开工前" "" "按照工程建设概算预计水泥使用量或者建筑面积预缴专项资金"
theorem rule_1f655f44a267_18 (f : Key → Fact) :
    evaluate check_1f655f44a267_18 f = .opposed ↔ Opposed check_1f655f44a267_18 f :=
  opposed_iff _ _
example : probes check_1f655f44a267_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b
原文节选
第七条（节选）　城乡规划主管部门编制城市总体规划、镇总体规划、控制性详细规划时，应当征求市国家安全机关的意见。
阶段义务
-/
def check_34ea27415a29_7 : Clause := .duty "城乡规划主管部门编制城市总体规划、镇总体规划、控制性详细规划时" "" "征求市国家安全机关的意见"
theorem rule_34ea27415a29_7 (f : Key → Fact) :
    evaluate check_34ea27415a29_7 f = .opposed ↔ Opposed check_34ea27415a29_7 f :=
  opposed_iff _ _
example : probes check_34ea27415a29_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第八条（节选）　建设单位在申请办理建设工程规划许可手续时，应当提交管道燃气工程总平面图和工程所在地管道燃气经营企业确认的燃气管线衔接的技术方案。
阶段义务
-/
def check_dfc427545f59_8 : Clause := .duty "建设单位在申请办理建设工程规划许可手续时" "" "提交管道燃气工程总平面图和工程所在地管道燃气经营企业确认的燃气管线衔接的技术方案"
theorem rule_dfc427545f59_8 (f : Key → Fact) :
    evaluate check_dfc427545f59_8 f = .opposed ↔ Opposed check_dfc427545f59_8 f :=
  opposed_iff _ _
example : probes check_dfc427545f59_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第三十八条（节选）　建设单位在开工前，应当查明施工区域内地下燃气管道设施情况。
阶段义务
-/
def check_dfc427545f59_38 : Clause := .duty "建设单位在开工前" "" "查明施工区域内地下燃气管道设施情况"
theorem rule_dfc427545f59_38 (f : Key → Fact) :
    evaluate check_dfc427545f59_38 f = .opposed ↔ Opposed check_dfc427545f59_38 f :=
  opposed_iff _ _
example : probes check_dfc427545f59_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第三十条（节选）　城市管理主管部门在接到报告后，应当及时处理。
阶段义务
-/
def check_fc47150c1b83_30 : Clause := .duty "城市管理主管部门在接到报告后" "" "及时处理"
theorem rule_fc47150c1b83_30 (f : Key → Fact) :
    evaluate check_fc47150c1b83_30 f = .opposed ↔ Opposed check_fc47150c1b83_30 f :=
  opposed_iff _ _
example : probes check_fc47150c1b83_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第四十七条（节选）　当事人接受处理后，应当及时发还车辆。
阶段义务
-/
def check_fc47150c1b83_47 : Clause := .duty "当事人接受处理后" "" "及时发还车辆"
theorem rule_fc47150c1b83_47 (f : Key → Fact) :
    evaluate check_fc47150c1b83_47 f = .opposed ↔ Opposed check_fc47150c1b83_47 f :=
  opposed_iff _ _
example : probes check_fc47150c1b83_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f405769b436ec
原文节选
第五条（节选）　受理部门收到申报材料后，应当会同有关部门对申报对象的资格条件进行审查。
阶段义务
-/
def check_84a2604601ac_5 : Clause := .duty "受理部门收到申报材料后" "" "会同有关部门对申报对象的资格条件进行审查"
theorem rule_84a2604601ac_5 (f : Key → Fact) :
    evaluate check_84a2604601ac_5 f = .opposed ↔ Opposed check_84a2604601ac_5 f :=
  opposed_iff _ _
example : probes check_84a2604601ac_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第十条（节选）　市规划部门在规划轨道交通车站周边用地时，应当根据轨道交通规划预留换乘枢纽、公共汽车和出租汽车站点、机动车和非机动车停车场、公共厕所等公共设施和紧急疏散用地。
阶段义务
-/
def check_28c96519ed73_10 : Clause := .duty "市规划部门在规划轨道交通车站周边用地时" "" "根据轨道交通规划预留换乘枢纽、公共汽车和出租汽车站点、机动车和非机动车停车场、公共厕所等公共设施和紧急疏散用地"
theorem rule_28c96519ed73_10 (f : Key → Fact) :
    evaluate check_28c96519ed73_10 f = .opposed ↔ Opposed check_28c96519ed73_10 f :=
  opposed_iff _ _
example : probes check_28c96519ed73_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第二十七条（节选）　饮用水水源保护区确定后，生态环境主管部门应当及时通报同级公安机关和交通运输主管部门。
阶段义务
-/
def check_acf80030145a_27 : Clause := .duty "饮用水水源保护区确定后" "生态环境主管部门" "及时通报同级公安机关和交通运输主管部门"
theorem rule_acf80030145a_27 (f : Key → Fact) :
    evaluate check_acf80030145a_27 f = .opposed ↔ Opposed check_acf80030145a_27 f :=
  opposed_iff _ _
example : probes check_acf80030145a_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第三十九条（节选）　市、县（区）人民政府在向本级人民代表大会或者其常务委员会报告本级人民政府生态环境状况和生态环境保护目标完成情况时，应当报告饮用水水源保护情况。
阶段义务
-/
def check_acf80030145a_39 : Clause := .duty "市、县（区）人民政府在向本级人民代表大会或者其常务委员会报告本级人民政府生态环境状况和生态环境保护目标完成情况时" "" "报告饮用水水源保护情况"
theorem rule_acf80030145a_39 (f : Key → Fact) :
    evaluate check_acf80030145a_39 f = .opposed ↔ Opposed check_acf80030145a_39 f :=
  opposed_iff _ _
example : probes check_acf80030145a_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
