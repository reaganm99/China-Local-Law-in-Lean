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

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第五十五条（节选）　登记机构收到查封通知后，应当即时将查封登记事项记载于不动产登记簿。
阶段义务
-/
def check_adf5ac18c003_55 : Clause := .duty "登记机构收到查封通知后" "" "即时将查封登记事项记载于不动产登记簿"
theorem rule_adf5ac18c003_55 (f : Key → Fact) :
    evaluate check_adf5ac18c003_55 f = .opposed ↔ Opposed check_adf5ac18c003_55 f :=
  opposed_iff _ _
example : probes check_adf5ac18c003_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市促进行业协会发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284332e502ab
原文节选
第十四条（节选）　有关国家机关在制定涉及行业利益的地方性法规、政府规章、行政措施或者行业发展规划时，应当听取相关行业协会的意见。
阶段义务
-/
def check_67a330f6da48_14 : Clause := .duty "有关国家机关在制定涉及行业利益的地方性法规、政府规章、行政措施或者行业发展规划时" "" "听取相关行业协会的意见"
theorem rule_67a330f6da48_14 (f : Key → Fact) :
    evaluate check_67a330f6da48_14 f = .opposed ↔ Opposed check_67a330f6da48_14 f :=
  opposed_iff _ _
example : probes check_67a330f6da48_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第二十二条（节选）　新建、改建、扩建公路时，施工单位应当在施工路段两端设置明显的施工标志、安全标志。
阶段义务
-/
def check_583625fa1c80_22 : Clause := .duty "新建、改建、扩建公路时" "施工单位" "在施工路段两端设置明显的施工标志、安全标志"
theorem rule_583625fa1c80_22 (f : Key → Fact) :
    evaluate check_583625fa1c80_22 f = .opposed ↔ Opposed check_583625fa1c80_22 f :=
  opposed_iff _ _
example : probes check_583625fa1c80_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第三十一条（节选）　因严重自然灾害等突发事件致使公路交通中断难以及时恢复时，当地人民政府应当统一组织开展辖区范围内公路的抢修工作。
阶段义务
-/
def check_583625fa1c80_31 : Clause := .duty "因严重自然灾害等突发事件致使公路交通中断难以及时恢复时" "当地人民政府" "统一组织开展辖区范围内公路的抢修工作"
theorem rule_583625fa1c80_31 (f : Key → Fact) :
    evaluate check_583625fa1c80_31 f = .opposed ↔ Opposed check_583625fa1c80_31 f :=
  opposed_iff _ _
example : probes check_583625fa1c80_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第四十三条（节选）　车辆运输易抛洒、滴漏、飞扬、散落、污染等物品时，应当采取有效的防护或者密封措施。
阶段义务
-/
def check_583625fa1c80_43 : Clause := .duty "车辆运输易抛洒、滴漏、飞扬、散落、污染等物品时" "" "采取有效的防护或者密封措施"
theorem rule_583625fa1c80_43 (f : Key → Fact) :
    evaluate check_583625fa1c80_43 f = .opposed ↔ Opposed check_583625fa1c80_43 f :=
  opposed_iff _ _
example : probes check_583625fa1c80_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第四十五条（节选）　公路监督检查人员依法在公路、公路建筑控制区和车辆停放场所等进行监督检查时，任何单位和个人不得阻挠。
阶段禁止
-/
def check_583625fa1c80_45 : Clause := .ban "公路监督检查人员依法在公路、公路建筑控制区和车辆停放场所等进行监督检查时" "任何单位和个人" "阻挠"
theorem rule_583625fa1c80_45 (f : Key → Fact) :
    evaluate check_583625fa1c80_45 f = .opposed ↔ Opposed check_583625fa1c80_45 f :=
  opposed_iff _ _
example : probes check_583625fa1c80_45 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第二十九条（节选）　行政执法人员在执行检查任务时，应当出示执法证件。
阶段义务
-/
def check_75b813b18933_29 : Clause := .duty "行政执法人员在执行检查任务时" "" "出示执法证件"
theorem rule_75b813b18933_29 (f : Key → Fact) :
    evaluate check_75b813b18933_29 f = .opposed ↔ Opposed check_75b813b18933_29 f :=
  opposed_iff _ _
example : probes check_75b813b18933_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第五十三条（节选）　常务委员会法制工作机构进行研究时，应当征求有关专门委员会、常务委员会工作机构、市人民政府法制机构、有关部门等方面的意见。
阶段义务
-/
def check_277a9dd402aa_53 : Clause := .duty "常务委员会法制工作机构进行研究时" "" "征求有关专门委员会、常务委员会工作机构、市人民政府法制机构、有关部门等方面的意见"
theorem rule_277a9dd402aa_53 (f : Key → Fact) :
    evaluate check_277a9dd402aa_53 f = .opposed ↔ Opposed check_277a9dd402aa_53 f :=
  opposed_iff _ _
example : probes check_277a9dd402aa_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第二十三条（节选）　专项规划、区域规划公布后，规划编制或者拟订部门应当明确实施专项规划、区域规划的责任分工、工作要求和时序进度。
阶段义务
-/
def check_f20523b276f8_23 : Clause := .duty "专项规划、区域规划公布后" "规划编制或者拟订部门" "明确实施专项规划、区域规划的责任分工、工作要求和时序进度"
theorem rule_f20523b276f8_23 (f : Key → Fact) :
    evaluate check_f20523b276f8_23 f = .opposed ↔ Opposed check_f20523b276f8_23 f :=
  opposed_iff _ _
example : probes check_f20523b276f8_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市各级人民代表大会常务委员会监督司法工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e
原文节选
第九条（节选）　在调查委员会调查情况时，有关国家机关、社会团体、企业事业单位和公民应当提供真实情况和材料。
阶段义务
-/
def check_1a3fe46da0c2_9 : Clause := .duty "在调查委员会调查情况时" "有关国家机关、社会团体、企业事业单位和公民" "提供真实情况和材料"
theorem rule_1a3fe46da0c2_9 (f : Key → Fact) :
    evaluate check_1a3fe46da0c2_9 f = .opposed ↔ Opposed check_1a3fe46da0c2_9 f :=
  opposed_iff _ _
example : probes check_1a3fe46da0c2_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第二十四条（节选）　镇人民政府、街道办事处在村庄改造前，应当组织制定杆线架（敷）设方案。
阶段义务
-/
def check_11cef00b7965_24 : Clause := .duty "镇人民政府、街道办事处在村庄改造前" "" "组织制定杆线架（敷）设方案"
theorem rule_11cef00b7965_24 (f : Key → Fact) :
    evaluate check_11cef00b7965_24 f = .opposed ↔ Opposed check_11cef00b7965_24 f :=
  opposed_iff _ _
example : probes check_11cef00b7965_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第二十九条（节选）　城市照明设施维护专用车辆执行紧急抢修任务时，公安、交通等有关部门和单位应当提供便利。
阶段义务
-/
def check_40e31bcb6950_29 : Clause := .duty "城市照明设施维护专用车辆执行紧急抢修任务时" "公安、交通等有关部门和单位" "提供便利"
theorem rule_40e31bcb6950_29 (f : Key → Fact) :
    evaluate check_40e31bcb6950_29 f = .opposed ↔ Opposed check_40e31bcb6950_29 f :=
  opposed_iff _ _
example : probes check_40e31bcb6950_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第十四条（节选）　工程建设项目的附属绿化设计方案按照基本建设程序审批时，应当有市、县级市城市绿化行政主管部门参加审查。
阶段义务
-/
def check_de93a6ce8d7a_14 : Clause := .duty "工程建设项目的附属绿化设计方案按照基本建设程序审批时" "" "有市、县级市城市绿化行政主管部门参加审查"
theorem rule_de93a6ce8d7a_14 (f : Key → Fact) :
    evaluate check_de93a6ce8d7a_14 f = .opposed ↔ Opposed check_de93a6ce8d7a_14 f :=
  opposed_iff _ _
example : probes check_de93a6ce8d7a_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第十二条（节选）　市自然资源规划部门对滨水公共空间建设项目的规划设计方案进行审查时，应当落实专项规划控制要求。
阶段义务
-/
def check_411d801f030f_12 : Clause := .duty "市自然资源规划部门对滨水公共空间建设项目的规划设计方案进行审查时" "" "落实专项规划控制要求"
theorem rule_411d801f030f_12 (f : Key → Fact) :
    evaluate check_411d801f030f_12 f = .opposed ↔ Opposed check_411d801f030f_12 f :=
  opposed_iff _ _
example : probes check_411d801f030f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第六十九条（节选）　生产安全事故应急救援预案演练结束后，组织单位应当对演练效果进行评估并形成评估报告。
阶段义务
-/
def check_3f1138a69e6d_69 : Clause := .duty "生产安全事故应急救援预案演练结束后" "组织单位" "对演练效果进行评估并形成评估报告"
theorem rule_3f1138a69e6d_69 (f : Key → Fact) :
    evaluate check_3f1138a69e6d_69 f = .opposed ↔ Opposed check_3f1138a69e6d_69 f :=
  opposed_iff _ _
example : probes check_3f1138a69e6d_69 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第十五条（节选）　验收合格后，建设单位应当将社区居家养老服务设施移交给所在地镇人民政府、街道办事处。
阶段义务
-/
def check_61d4f2868fa2_15 : Clause := .duty "验收合格后" "建设单位" "将社区居家养老服务设施移交给所在地镇人民政府、街道办事处"
theorem rule_61d4f2868fa2_15 (f : Key → Fact) :
    evaluate check_61d4f2868fa2_15 f = .opposed ↔ Opposed check_61d4f2868fa2_15 f :=
  opposed_iff _ _
example : probes check_61d4f2868fa2_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第九条（节选）　市、县级市城市管理部门会同自然资源规划、住房城乡建设等部门编制本级环境卫生设施专项规划时，应当将建筑垃圾处理设施和场所布局及建设等作为重要内容。
阶段义务
-/
def check_48608b8dc31b_9 : Clause := .duty "市、县级市城市管理部门会同自然资源规划、住房城乡建设等部门编制本级环境卫生设施专项规划时" "" "将建筑垃圾处理设施和场所布局及建设等作为重要内容"
theorem rule_48608b8dc31b_9 (f : Key → Fact) :
    evaluate check_48608b8dc31b_9 f = .opposed ↔ Opposed check_48608b8dc31b_9 f :=
  opposed_iff _ _
example : probes check_48608b8dc31b_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第二十一条（节选）　城市管理部门作出建筑垃圾处置（运输）核准许可决定时，应当同时为运输单位具有的符合核准条件的运输车辆（船舶）发放标识。
阶段义务
-/
def check_48608b8dc31b_21 : Clause := .duty "城市管理部门作出建筑垃圾处置（运输）核准许可决定时" "" "同时为运输单位具有的符合核准条件的运输车辆（船舶）发放标识"
theorem rule_48608b8dc31b_21 (f : Key → Fact) :
    evaluate check_48608b8dc31b_21 f = .opposed ↔ Opposed check_48608b8dc31b_21 f :=
  opposed_iff _ _
example : probes check_48608b8dc31b_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第十九条（节选）　建筑起重机械在首次安装前，产权单位应当向本单位市场主体登记所在地建设工程安全生产监督机构进行信息登记。
阶段义务
-/
def check_ba9e1a2068c9_19 : Clause := .duty "建筑起重机械在首次安装前" "产权单位" "向本单位市场主体登记所在地建设工程安全生产监督机构进行信息登记"
theorem rule_ba9e1a2068c9_19 (f : Key → Fact) :
    evaluate check_ba9e1a2068c9_19 f = .opposed ↔ Opposed check_ba9e1a2068c9_19 f :=
  opposed_iff _ _
example : probes check_ba9e1a2068c9_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第三十七条（节选）　施工单位发生建设工程生产安全事故后，事故现场有关人员应当立即报告本单位负责人。
阶段义务
-/
def check_ba9e1a2068c9_37 : Clause := .duty "施工单位发生建设工程生产安全事故后" "事故现场有关人员" "立即报告本单位负责人"
theorem rule_ba9e1a2068c9_37 (f : Key → Fact) :
    evaluate check_ba9e1a2068c9_37 f = .opposed ↔ Opposed check_ba9e1a2068c9_37 f :=
  opposed_iff _ _
example : probes check_ba9e1a2068c9_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第四十二条（节选）　住宅工程竣工验收前，建设单位应当组织施工、监理等单位进行分户验收。
阶段义务
-/
def check_baea46f1855e_42 : Clause := .duty "住宅工程竣工验收前" "建设单位" "组织施工、监理等单位进行分户验收"
theorem rule_baea46f1855e_42 (f : Key → Fact) :
    evaluate check_baea46f1855e_42 f = .opposed ↔ Opposed check_baea46f1855e_42 f :=
  opposed_iff _ _
example : probes check_baea46f1855e_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第四十三条（节选）　单位工程质量竣工验收合格并具备法律、法规规定的其他条件后，建设单位应当组织勘察、设计、施工、监理等单位进行建设工程竣工验收。
阶段义务
-/
def check_baea46f1855e_43 : Clause := .duty "单位工程质量竣工验收合格并具备法律、法规规定的其他条件后" "建设单位" "组织勘察、设计、施工、监理等单位进行建设工程竣工验收"
theorem rule_baea46f1855e_43 (f : Key → Fact) :
    evaluate check_baea46f1855e_43 f = .opposed ↔ Opposed check_baea46f1855e_43 f :=
  opposed_iff _ _
example : probes check_baea46f1855e_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第四十六条（节选）　建设工程竣工验收合格后，建设单位应当按照规定将建设工程档案移送档案管理机构。
阶段义务
-/
def check_baea46f1855e_46 : Clause := .duty "建设工程竣工验收合格后" "建设单位" "按照规定将建设工程档案移送档案管理机构"
theorem rule_baea46f1855e_46 (f : Key → Fact) :
    evaluate check_baea46f1855e_46 f = .opposed ↔ Opposed check_baea46f1855e_46 f :=
  opposed_iff _ _
example : probes check_baea46f1855e_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第四十九条（节选）　建设工程承包单位在向建设单位提交建设工程竣工验收报告时，应当向建设单位出具质量保修书。
阶段义务
-/
def check_baea46f1855e_49 : Clause := .duty "建设工程承包单位在向建设单位提交建设工程竣工验收报告时" "" "向建设单位出具质量保修书"
theorem rule_baea46f1855e_49 (f : Key → Fact) :
    evaluate check_baea46f1855e_49 f = .opposed ↔ Opposed check_baea46f1855e_49 f :=
  opposed_iff _ _
example : probes check_baea46f1855e_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市开发区人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4
原文节选
第八条（节选）　在市、县级市、区人民代表大会闭会期间，本级人民代表大会常务委员会应当定期听取开发区委员会工作报告。
阶段义务
-/
def check_c940665d0840_8 : Clause := .duty "在市、县级市、区人民代表大会闭会期间" "本级人民代表大会常务委员会" "定期听取开发区委员会工作报告"
theorem rule_c940665d0840_8 (f : Key → Fact) :
    evaluate check_c940665d0840_8 f = .opposed ↔ Opposed check_c940665d0840_8 f :=
  opposed_iff _ _
example : probes check_c940665d0840_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第十七条（节选）　房屋安全责任人在住宅装修开工前，应当向物业服务人申报登记。
阶段义务
-/
def check_f073d67d341c_17 : Clause := .duty "房屋安全责任人在住宅装修开工前" "" "向物业服务人申报登记"
theorem rule_f073d67d341c_17 (f : Key → Fact) :
    evaluate check_f073d67d341c_17 f = .opposed ↔ Opposed check_f073d67d341c_17 f :=
  opposed_iff _ _
example : probes check_f073d67d341c_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第三十四条（节选）　发生污水外溢、管道堵塞等情况后，排水设施的运行维护责任单位应当及时进行抢修和疏通。
阶段义务
-/
def check_949201351e5f_34 : Clause := .duty "发生污水外溢、管道堵塞等情况后" "排水设施的运行维护责任单位" "及时进行抢修和疏通"
theorem rule_949201351e5f_34 (f : Key → Fact) :
    evaluate check_949201351e5f_34 f = .opposed ↔ Opposed check_949201351e5f_34 f :=
  opposed_iff _ _
example : probes check_949201351e5f_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第四十一条（节选）　排水、生态环境行政主管部门接到报告后，应当及时核查处理。
阶段义务
-/
def check_949201351e5f_41 : Clause := .duty "排水、生态环境行政主管部门接到报告后" "" "及时核查处理"
theorem rule_949201351e5f_41 (f : Key → Fact) :
    evaluate check_949201351e5f_41 f = .opposed ↔ Opposed check_949201351e5f_41 f :=
  opposed_iff _ _
example : probes check_949201351e5f_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第十六条（节选）　收集个人信息相关数据时，应当限于实现处理目的的最小必要范围。
阶段义务
-/
def check_e2b87a45285a_16 : Clause := .duty "收集个人信息相关数据时" "" "限于实现处理目的的最小必要范围"
theorem rule_e2b87a45285a_16 (f : Key → Fact) :
    evaluate check_e2b87a45285a_16 f = .opposed ↔ Opposed check_e2b87a45285a_16 f :=
  opposed_iff _ _
example : probes check_e2b87a45285a_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第二十三条（节选）　受理举报的工作人员在调查时，不得出示举报材料或者其复印件。
阶段禁止
-/
def check_814abf84965b_23 : Clause := .ban "受理举报的工作人员在调查时" "" "出示举报材料或者其复印件"
theorem rule_814abf84965b_23 (f : Key → Fact) :
    evaluate check_814abf84965b_23 f = .opposed ↔ Opposed check_814abf84965b_23 f :=
  opposed_iff _ _
example : probes check_814abf84965b_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第五十三条（节选）　公共建设项目无障碍设施审查、审批或者验收时，有关行政主管部门或者建设单位应当听取残疾人代表和残疾人组织的意见。
阶段义务
-/
def check_cd04728146cd_53 : Clause := .duty "公共建设项目无障碍设施审查、审批或者验收时" "有关行政主管部门或者建设单位" "听取残疾人代表和残疾人组织的意见"
theorem rule_cd04728146cd_53 (f : Key → Fact) :
    evaluate check_cd04728146cd_53 f = .opposed ↔ Opposed check_cd04728146cd_53 f :=
  opposed_iff _ _
example : probes check_cd04728146cd_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第二十六条（节选）　排水、生态环境部门接到报告后，应当及时核查处理。
阶段义务
-/
def check_163d6b0a7b41_26 : Clause := .duty "排水、生态环境部门接到报告后" "" "及时核查处理"
theorem rule_163d6b0a7b41_26 (f : Key → Fact) :
    evaluate check_163d6b0a7b41_26 f = .opposed ↔ Opposed check_163d6b0a7b41_26 f :=
  opposed_iff _ _
example : probes check_163d6b0a7b41_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第十二条（节选）　计划用水户的取用水量可能超出用水计划时，水行政主管部门应当给予预警提示。
阶段义务
-/
def check_27c77244cd8b_12 : Clause := .duty "计划用水户的取用水量可能超出用水计划时" "水行政主管部门" "给予预警提示"
theorem rule_27c77244cd8b_12 (f : Key → Fact) :
    evaluate check_27c77244cd8b_12 f = .opposed ↔ Opposed check_27c77244cd8b_12 f :=
  opposed_iff _ _
example : probes check_27c77244cd8b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第二十八条（节选）　河道管理范围划定后，水行政主管部门应当设立标志。
阶段义务
-/
def check_5aba2b9d4b26_28 : Clause := .duty "河道管理范围划定后" "水行政主管部门" "设立标志"
theorem rule_5aba2b9d4b26_28 (f : Key → Fact) :
    evaluate check_5aba2b9d4b26_28 f = .opposed ↔ Opposed check_5aba2b9d4b26_28 f :=
  opposed_iff _ _
example : probes check_5aba2b9d4b26_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第十五条（节选）　编制方案设计、施工图设计时，应当编制海绵城市设计专篇。
阶段义务
-/
def check_7af869af640b_15 : Clause := .duty "编制方案设计、施工图设计时" "" "编制海绵城市设计专篇"
theorem rule_7af869af640b_15 (f : Key → Fact) :
    evaluate check_7af869af640b_15 f = .opposed ↔ Opposed check_7af869af640b_15 f :=
  opposed_iff _ _
example : probes check_7af869af640b_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第十六条（节选）　住房城乡建设部门对建设项目用地出具地块建设条件意见书时，应当载明项目年径流总量控制率等海绵城市建设管控指标。
阶段义务
-/
def check_7af869af640b_16 : Clause := .duty "住房城乡建设部门对建设项目用地出具地块建设条件意见书时" "" "载明项目年径流总量控制率等海绵城市建设管控指标"
theorem rule_7af869af640b_16 (f : Key → Fact) :
    evaluate check_7af869af640b_16 f = .opposed ↔ Opposed check_7af869af640b_16 f :=
  opposed_iff _ _
example : probes check_7af869af640b_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第十八条（节选）　发展改革、行政审批、住房城乡建设、市政园林、水利、交通运输等部门审查建设项目初步设计时，应当按照有关规定审查海绵城市建设内容。
阶段义务
-/
def check_7af869af640b_18 : Clause := .duty "发展改革、行政审批、住房城乡建设、市政园林、水利、交通运输等部门审查建设项目初步设计时" "" "按照有关规定审查海绵城市建设内容"
theorem rule_7af869af640b_18 (f : Key → Fact) :
    evaluate check_7af869af640b_18 f = .opposed ↔ Opposed check_7af869af640b_18 f :=
  opposed_iff _ _
example : probes check_7af869af640b_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第二十四条（节选）　建设项目竣工后，建设单位应当按照有关技术规范、标准组织竣工验收。
阶段义务
-/
def check_7af869af640b_24 : Clause := .duty "建设项目竣工后" "建设单位" "按照有关技术规范、标准组织竣工验收"
theorem rule_7af869af640b_24 (f : Key → Fact) :
    evaluate check_7af869af640b_24 f = .opposed ↔ Opposed check_7af869af640b_24 f :=
  opposed_iff _ _
example : probes check_7af869af640b_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第四十八条（节选）　新建、改建、扩建市政道路时，市、县级市、区人民政府应当按照消防专项规划和有关规定统一组织建设市政消火栓。
阶段义务
-/
def check_93335003cc38_48 : Clause := .duty "新建、改建、扩建市政道路时" "市、县级市、区人民政府" "按照消防专项规划和有关规定统一组织建设市政消火栓"
theorem rule_93335003cc38_48 (f : Key → Fact) :
    evaluate check_93335003cc38_48 f = .opposed ↔ Opposed check_93335003cc38_48 f :=
  opposed_iff _ _
example : probes check_93335003cc38_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第三十九条（节选）　交通运输、水利等部门在办理相关手续时，应当根据湿地保护级别征求相应湿地行政主管部门意见。
阶段义务
-/
def check_11af47361a40_39 : Clause := .duty "交通运输、水利等部门在办理相关手续时" "" "根据湿地保护级别征求相应湿地行政主管部门意见"
theorem rule_11af47361a40_39 (f : Key → Fact) :
    evaluate check_11af47361a40_39 f = .opposed ↔ Opposed check_11af47361a40_39 f :=
  opposed_iff _ _
example : probes check_11af47361a40_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第九条（节选）　未经法定程序批准，不得变更燃气设施建设用地性质。
批准或同意等前提
-/
def check_4034f05c8b82_9 : Clause := .ban "未经法定程序批准" "" "变更燃气设施建设用地性质"
theorem rule_4034f05c8b82_9 (f : Key → Fact) :
    evaluate check_4034f05c8b82_9 f = .opposed ↔ Opposed check_4034f05c8b82_9 f :=
  opposed_iff _ _
example : probes check_4034f05c8b82_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第四十三条（节选）　建设工程施工作业前，建设单位、施工单位应当按照燃气设施保护方案的要求提前通知燃气经营企业。
阶段义务
-/
def check_4034f05c8b82_43 : Clause := .duty "建设工程施工作业前" "建设单位、施工单位" "按照燃气设施保护方案的要求提前通知燃气经营企业"
theorem rule_4034f05c8b82_43 (f : Key → Fact) :
    evaluate check_4034f05c8b82_43 f = .opposed ↔ Opposed check_4034f05c8b82_43 f :=
  opposed_iff _ _
example : probes check_4034f05c8b82_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第二十七条（节选）　新建物业在办理商品房预（销）售许可证前，建设单位应当按照规定向物业管理行政主管部门办理物业管理区域划分、前期物业服务合同、临时管理规约等备案手续。
阶段义务
-/
def check_0ff0fc08b1af_27 : Clause := .duty "新建物业在办理商品房预（销）售许可证前" "建设单位" "按照规定向物业管理行政主管部门办理物业管理区域划分、前期物业服务合同、临时管理规约等备案手续"
theorem rule_0ff0fc08b1af_27 (f : Key → Fact) :
    evaluate check_0ff0fc08b1af_27 f = .opposed ↔ Opposed check_0ff0fc08b1af_27 f :=
  opposed_iff _ _
example : probes check_0ff0fc08b1af_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第二十八条（节选）　建设单位出售物业时，不得承诺或者约定减免物业服务费用。
阶段禁止
-/
def check_0ff0fc08b1af_28 : Clause := .ban "建设单位出售物业时" "" "承诺或者约定减免物业服务费用"
theorem rule_0ff0fc08b1af_28 (f : Key → Fact) :
    evaluate check_0ff0fc08b1af_28 f = .opposed ↔ Opposed check_0ff0fc08b1af_28 f :=
  opposed_iff _ _
example : probes check_0ff0fc08b1af_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第三十条（节选）　建设单位在办理商品房预（销）售许可证时，市、县级市物业管理行政主管部门应当对物业管理区域内的物业服务用房进行核查。
阶段义务
-/
def check_0ff0fc08b1af_30 : Clause := .duty "建设单位在办理商品房预（销）售许可证时" "市、县级市物业管理行政主管部门" "对物业管理区域内的物业服务用房进行核查"
theorem rule_0ff0fc08b1af_30 (f : Key → Fact) :
    evaluate check_0ff0fc08b1af_30 f = .opposed ↔ Opposed check_0ff0fc08b1af_30 f :=
  opposed_iff _ _
example : probes check_0ff0fc08b1af_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第八条（节选）　单位完成年度献血计划后，市、县级市人民政府应当按照省有关规定发放完成献血计划证书。
阶段义务
-/
def check_9dd445fd9ce9_8 : Clause := .duty "单位完成年度献血计划后" "市、县级市人民政府" "按照省有关规定发放完成献血计划证书"
theorem rule_9dd445fd9ce9_8 (f : Key → Fact) :
    evaluate check_9dd445fd9ce9_8 f = .opposed ↔ Opposed check_9dd445fd9ce9_8 f :=
  opposed_iff _ _
example : probes check_9dd445fd9ce9_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第十四条（节选）　新安装的载人电梯交付使用前，建设单位应当完成电梯轿厢和井道的移动通信信号覆盖。
阶段义务
-/
def check_899c1a097606_14 : Clause := .duty "新安装的载人电梯交付使用前" "建设单位" "完成电梯轿厢和井道的移动通信信号覆盖"
theorem rule_899c1a097606_14 (f : Key → Fact) :
    evaluate check_899c1a097606_14 f = .opposed ↔ Opposed check_899c1a097606_14 f :=
  opposed_iff _ _
example : probes check_899c1a097606_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第十五条（节选）　新安装的载人电梯交付使用后，电梯制造单位、维护保养单位应当将电梯安全运行数据实时传输至市人民政府统一建立的物联网智慧监管平台。
阶段义务
-/
def check_899c1a097606_15 : Clause := .duty "新安装的载人电梯交付使用后" "电梯制造单位、维护保养单位" "将电梯安全运行数据实时传输至市人民政府统一建立的物联网智慧监管平台"
theorem rule_899c1a097606_15 (f : Key → Fact) :
    evaluate check_899c1a097606_15 f = .opposed ↔ Opposed check_899c1a097606_15 f :=
  opposed_iff _ _
example : probes check_899c1a097606_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第十八条（节选）　公安机关核实后，应当通知原执行地镇人民政府、街道办事处将有关材料移送至变更后的执行地镇人民政府、街道办事处。
阶段义务
-/
def check_53e35a4c877b_18 : Clause := .duty "公安机关核实后" "" "通知原执行地镇人民政府、街道办事处将有关材料移送至变更后的执行地镇人民政府、街道办事处"
theorem rule_53e35a4c877b_18 (f : Key → Fact) :
    evaluate check_53e35a4c877b_18 f = .opposed ↔ Opposed check_53e35a4c877b_18 f :=
  opposed_iff _ _
example : probes check_53e35a4c877b_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第三十六条（节选）　科技人员兼职期间，应当就兼职期限、保密内容、知识产权保护、收益分配、后续成果归属等与所在本单位、兼职单位进行约定。
阶段义务
-/
def check_89eadd110cc4_36 : Clause := .duty "科技人员兼职期间" "" "就兼职期限、保密内容、知识产权保护、收益分配、后续成果归属等与所在本单位、兼职单位进行约定"
theorem rule_89eadd110cc4_36 (f : Key → Fact) :
    evaluate check_89eadd110cc4_36 f = .opposed ↔ Opposed check_89eadd110cc4_36 f :=
  opposed_iff _ _
example : probes check_89eadd110cc4_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
