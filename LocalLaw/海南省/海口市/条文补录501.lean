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

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
原文节选
第二十二条（节选）　市人大常委会组织对市人民政府及其所属部门、市监察委员会、市中级人民法院、市人民检察院进行工作评议时，应当将办理代表建议、批评和意见的情况列为评议的内容。
阶段义务
-/
def check_d452c2f4128a_22 : Clause := .duty "市人大常委会组织对市人民政府及其所属部门、市监察委员会、市中级人民法院、市人民检察院进行工作评议时" "" "将办理代表建议、批评和意见的情况列为评议的内容"
theorem rule_d452c2f4128a_22 (f : Key → Fact) :
    evaluate check_d452c2f4128a_22 f = .opposed ↔ Opposed check_d452c2f4128a_22 f :=
  opposed_iff _ _
example : probes check_d452c2f4128a_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第十五条（节选）　市规划行政主管部门在审定公园设计方案前，应当征求市园林绿化行政主管部门的意见。
阶段义务
-/
def check_91a3e2e534f7_15 : Clause := .duty "市规划行政主管部门在审定公园设计方案前" "" "征求市园林绿化行政主管部门的意见"
theorem rule_91a3e2e534f7_15 (f : Key → Fact) :
    evaluate check_91a3e2e534f7_15 f = .opposed ↔ Opposed check_91a3e2e534f7_15 f :=
  opposed_iff _ _
example : probes check_91a3e2e534f7_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第三十三条（节选）　市交通部门依法进行处理后，应当及时通知当事人领回有关车辆或证件。
阶段义务
-/
def check_eb2336caf7cb_33 : Clause := .duty "市交通部门依法进行处理后" "" "及时通知当事人领回有关车辆或证件"
theorem rule_eb2336caf7cb_33 (f : Key → Fact) :
    evaluate check_eb2336caf7cb_33 f = .opposed ↔ Opposed check_eb2336caf7cb_33 f :=
  opposed_iff _ _
example : probes check_eb2336caf7cb_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第三十二条（节选）　市人大常委会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_8857ef91bd5b_32 : Clause := .duty "市人大常委会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_8857ef91bd5b_32 (f : Key → Fact) :
    evaluate check_8857ef91bd5b_32 f = .opposed ↔ Opposed check_8857ef91bd5b_32 f :=
  opposed_iff _ _
example : probes check_8857ef91bd5b_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第二十三条（节选）　村庄规划在报送审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_bfbbf9ab7d58_23 : Clause := .duty "村庄规划在报送审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_bfbbf9ab7d58_23 (f : Key → Fact) :
    evaluate check_bfbbf9ab7d58_23 f = .opposed ↔ Opposed check_bfbbf9ab7d58_23 f :=
  opposed_iff _ _
example : probes check_bfbbf9ab7d58_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第二十五条（节选）　总体规划、控制性详细规划、修建性详细规划和专项规划批准、审定前，批准、审定机关应当组织有关部门和专家进行审查。
阶段义务
-/
def check_bfbbf9ab7d58_25 : Clause := .duty "总体规划、控制性详细规划、修建性详细规划和专项规划批准、审定前" "批准、审定机关" "组织有关部门和专家进行审查"
theorem rule_bfbbf9ab7d58_25 (f : Key → Fact) :
    evaluate check_bfbbf9ab7d58_25 f = .opposed ↔ Opposed check_bfbbf9ab7d58_25 f :=
  opposed_iff _ _
example : probes check_bfbbf9ab7d58_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第五十七条（节选）　建设单位或者个人在建设工程放线之前，应当在项目建设现场醒目位置设工程公示牌。
阶段义务
-/
def check_bfbbf9ab7d58_57 : Clause := .duty "建设单位或者个人在建设工程放线之前" "" "在项目建设现场醒目位置设工程公示牌"
theorem rule_bfbbf9ab7d58_57 (f : Key → Fact) :
    evaluate check_bfbbf9ab7d58_57 f = .opposed ↔ Opposed check_bfbbf9ab7d58_57 f :=
  opposed_iff _ _
example : probes check_bfbbf9ab7d58_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第十四条（节选）　新建、改建、扩建城市道路时，市交通部门应当会同有关部门合理设置公共汽车专用道、公共汽车优先通行标志、信号装置。
阶段义务
-/
def check_11d0d8697cc2_14 : Clause := .duty "新建、改建、扩建城市道路时" "市交通部门" "会同有关部门合理设置公共汽车专用道、公共汽车优先通行标志、信号装置"
theorem rule_11d0d8697cc2_14 (f : Key → Fact) :
    evaluate check_11d0d8697cc2_14 f = .opposed ↔ Opposed check_11d0d8697cc2_14 f :=
  opposed_iff _ _
example : probes check_11d0d8697cc2_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文节选
第二十四条（节选）　未经许可，任何单位和个人不得设置大型户外广告设施。
批准或同意等前提
-/
def check_383742da7f32_24 : Clause := .ban "未经许可" "任何单位和个人" "设置大型户外广告设施"
theorem rule_383742da7f32_24 (f : Key → Fact) :
    evaluate check_383742da7f32_24 f = .opposed ↔ Opposed check_383742da7f32_24 f :=
  opposed_iff _ _
example : probes check_383742da7f32_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第二十三条（节选）　临时占用期满后，占用单位应当及时清场退地并恢复原状。
阶段义务
-/
def check_3b0caa63b752_23 : Clause := .duty "临时占用期满后" "占用单位" "及时清场退地并恢复原状"
theorem rule_3b0caa63b752_23 (f : Key → Fact) :
    evaluate check_3b0caa63b752_23 f = .opposed ↔ Opposed check_3b0caa63b752_23 f :=
  opposed_iff _ _
example : probes check_3b0caa63b752_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b99e50ca1319
原文节选
第十条（节选）　新建住宅小区配套建设的居家养老服务用房经验收合格后，建设单位应当按照国有土地使用权出让合同等约定移交给区人民政府。
阶段义务
-/
def check_53b99561f587_10 : Clause := .duty "新建住宅小区配套建设的居家养老服务用房经验收合格后" "建设单位" "按照国有土地使用权出让合同等约定移交给区人民政府"
theorem rule_53b99561f587_10 (f : Key → Fact) :
    evaluate check_53b99561f587_10 f = .opposed ↔ Opposed check_53b99561f587_10 f :=
  opposed_iff _ _
example : probes check_53b99561f587_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第二十三条（节选）　因维修或者其他原因造成地下管线及相关设施发生易位或者其他变更时，应当及时将变更图纸和技术资料存入城建档案管理机构备查。
阶段义务
-/
def check_49e1a0e23cd7_23 : Clause := .duty "因维修或者其他原因造成地下管线及相关设施发生易位或者其他变更时" "" "及时将变更图纸和技术资料存入城建档案管理机构备查"
theorem rule_49e1a0e23cd7_23 (f : Key → Fact) :
    evaluate check_49e1a0e23cd7_23 f = .opposed ↔ Opposed check_49e1a0e23cd7_23 f :=
  opposed_iff _ _
example : probes check_49e1a0e23cd7_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第三十五条（节选）　挖掘施工完成后，施工单位应当在规定的时间内按照有关技术规范完成修复。
阶段义务
-/
def check_49e1a0e23cd7_35 : Clause := .duty "挖掘施工完成后" "施工单位" "在规定的时间内按照有关技术规范完成修复"
theorem rule_49e1a0e23cd7_35 (f : Key → Fact) :
    evaluate check_49e1a0e23cd7_35 f = .opposed ↔ Opposed check_49e1a0e23cd7_35 f :=
  opposed_iff _ _
example : probes check_49e1a0e23cd7_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第二十三条（节选）　房屋安全鉴定单位进行鉴定时，应当有两名以上鉴定人员参加。
阶段义务
-/
def check_60382a2061a4_23 : Clause := .duty "房屋安全鉴定单位进行鉴定时" "" "有两名以上鉴定人员参加"
theorem rule_60382a2061a4_23 (f : Key → Fact) :
    evaluate check_60382a2061a4_23 f = .opposed ↔ Opposed check_60382a2061a4_23 f :=
  opposed_iff _ _
example : probes check_60382a2061a4_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第三十三条（节选）　危险房屋在治理期间或者恢复正常使用前，房屋安全责任人不得自行使用或者将其出租、出借给他人使用。
阶段禁止
-/
def check_60382a2061a4_33 : Clause := .ban "危险房屋在治理期间或者恢复正常使用前" "房屋安全责任人" "自行使用或者将其出租、出借给他人使用"
theorem rule_60382a2061a4_33 (f : Key → Fact) :
    evaluate check_60382a2061a4_33 f = .opposed ↔ Opposed check_60382a2061a4_33 f :=
  opposed_iff _ _
example : probes check_60382a2061a4_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第三十四条（节选）　房屋危险排除后，房屋安全责任人应当及时通知房屋使用人迁回。
阶段义务
-/
def check_60382a2061a4_34 : Clause := .duty "房屋危险排除后" "房屋安全责任人" "及时通知房屋使用人迁回"
theorem rule_60382a2061a4_34 (f : Key → Fact) :
    evaluate check_60382a2061a4_34 f = .opposed ↔ Opposed check_60382a2061a4_34 f :=
  opposed_iff _ _
example : probes check_60382a2061a4_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第四十二条（节选）　白蚁危害在一定区域集中发生时，市、区人民政府应当组织白蚁防治单位进行灭治。
阶段义务
-/
def check_60382a2061a4_42 : Clause := .duty "白蚁危害在一定区域集中发生时" "市、区人民政府" "组织白蚁防治单位进行灭治"
theorem rule_60382a2061a4_42 (f : Key → Fact) :
    evaluate check_60382a2061a4_42 f = .opposed ↔ Opposed check_60382a2061a4_42 f :=
  opposed_iff _ _
example : probes check_60382a2061a4_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第五十二条（节选）　建设单位实施隧道、桩基、开挖深基坑等建设工程施工作业时，房屋行政管理部门应当督促其采取有效措施保障周边区域房屋的安全。
阶段义务
-/
def check_60382a2061a4_52 : Clause := .duty "建设单位实施隧道、桩基、开挖深基坑等建设工程施工作业时" "房屋行政管理部门" "督促其采取有效措施保障周边区域房屋的安全"
theorem rule_60382a2061a4_52 (f : Key → Fact) :
    evaluate check_60382a2061a4_52 f = .opposed ↔ Opposed check_60382a2061a4_52 f :=
  opposed_iff _ _
example : probes check_60382a2061a4_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第二十八条（节选）　房屋租赁行政管理部门的工作人员采集房屋租赁信息、巡查或者执法时，应当出示工作证件。
阶段义务
-/
def check_817aa7a2d896_28 : Clause := .duty "房屋租赁行政管理部门的工作人员采集房屋租赁信息、巡查或者执法时" "" "出示工作证件"
theorem rule_817aa7a2d896_28 (f : Key → Fact) :
    evaluate check_817aa7a2d896_28 f = .opposed ↔ Opposed check_817aa7a2d896_28 f :=
  opposed_iff _ _
example : probes check_817aa7a2d896_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第十二条（节选）　建设工程开工前，施工单位应当在施工工地设置硬质密闭围挡。
阶段义务
-/
def check_11e05a88ce23_12 : Clause := .duty "建设工程开工前" "施工单位" "在施工工地设置硬质密闭围挡"
theorem rule_11e05a88ce23_12 (f : Key → Fact) :
    evaluate check_11e05a88ce23_12 f = .opposed ↔ Opposed check_11e05a88ce23_12 f :=
  opposed_iff _ _
example : probes check_11e05a88ce23_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4e22b49310e
原文节选
第三条（节选）　法律援助机构向法律援助人员支付法律援助补贴时，应当为获得法律援助补贴的法律援助人员办理个人所得税劳务报酬所得免税申报。
阶段义务
-/
def check_bae2b395882f_3 : Clause := .duty "法律援助机构向法律援助人员支付法律援助补贴时" "" "为获得法律援助补贴的法律援助人员办理个人所得税劳务报酬所得免税申报"
theorem rule_bae2b395882f_3 (f : Key → Fact) :
    evaluate check_bae2b395882f_3 f = .opposed ↔ Opposed check_bae2b395882f_3 f :=
  opposed_iff _ _
example : probes check_bae2b395882f_3 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第八条（节选）　消防供水设施竣工后，水行政主管部门应当会同住房和城乡建设行政主管部门、消防救援机构进行验收。
阶段义务
-/
def check_bb1b3e249e94_8 : Clause := .duty "消防供水设施竣工后" "水行政主管部门" "会同住房和城乡建设行政主管部门、消防救援机构进行验收"
theorem rule_bb1b3e249e94_8 (f : Key → Fact) :
    evaluate check_bb1b3e249e94_8 f = .opposed ↔ Opposed check_bb1b3e249e94_8 f :=
  opposed_iff _ _
example : probes check_bb1b3e249e94_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第十三条（节选）　新建、改建农村自来水管网时，应当按照规定设置消火栓。
阶段义务
-/
def check_bb1b3e249e94_13 : Clause := .duty "新建、改建农村自来水管网时" "" "按照规定设置消火栓"
theorem rule_bb1b3e249e94_13 (f : Key → Fact) :
    evaluate check_bb1b3e249e94_13 f = .opposed ↔ Opposed check_bb1b3e249e94_13 f :=
  opposed_iff _ _
example : probes check_bb1b3e249e94_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市湿地保护若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af766e670880
原文节选
第十四条（节选）　未经原审批机关批准，不得擅自变更湿地保护小区的性质、范围和界限。
批准或同意等前提
-/
def check_0ce9a4b9a5e4_14 : Clause := .ban "未经原审批机关批准" "" "擅自变更湿地保护小区的性质、范围和界限"
theorem rule_0ce9a4b9a5e4_14 (f : Key → Fact) :
    evaluate check_0ce9a4b9a5e4_14 f = .opposed ↔ Opposed check_0ce9a4b9a5e4_14 f :=
  opposed_iff _ _
example : probes check_0ce9a4b9a5e4_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第四十一条（节选）　爱国卫生监督员在履行职责时，应当主动出示相关证件。
阶段义务
-/
def check_6b5b02c7cf71_41 : Clause := .duty "爱国卫生监督员在履行职责时" "" "主动出示相关证件"
theorem rule_6b5b02c7cf71_41 (f : Key → Fact) :
    evaluate check_6b5b02c7cf71_41 f = .opposed ↔ Opposed check_6b5b02c7cf71_41 f :=
  opposed_iff _ _
example : probes check_6b5b02c7cf71_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第二十五条（节选）　市公安机关交通管理部门在办理注册登记时，应当宣传电动自行车投保的相关内容。
阶段义务
-/
def check_c6156c519629_25 : Clause := .duty "市公安机关交通管理部门在办理注册登记时" "" "宣传电动自行车投保的相关内容"
theorem rule_c6156c519629_25 (f : Key → Fact) :
    evaluate check_c6156c519629_25 f = .opposed ↔ Opposed check_c6156c519629_25 f :=
  opposed_iff _ _
example : probes check_c6156c519629_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市社区居民委员会服务场所建设保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c62144ce2
原文节选
第十二条（节选）　市土地行政主管部门在办理土地出让手续时，应当将规划条件纳入国有建设用地使用权出让合同。
阶段义务
-/
def check_55762765ede7_12 : Clause := .duty "市土地行政主管部门在办理土地出让手续时" "" "将规划条件纳入国有建设用地使用权出让合同"
theorem rule_55762765ede7_12 (f : Key → Fact) :
    evaluate check_55762765ede7_12 f = .opposed ↔ Opposed check_55762765ede7_12 f :=
  opposed_iff _ _
example : probes check_55762765ede7_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文节选
第十八条（节选）　城管执法部门作出强制拆除违法建筑决定前，应当事先催告建设单位或者个人履行限期拆除义务。
阶段义务
-/
def check_8ed4966f512e_18 : Clause := .duty "城管执法部门作出强制拆除违法建筑决定前" "" "事先催告建设单位或者个人履行限期拆除义务"
theorem rule_8ed4966f512e_18 (f : Key → Fact) :
    evaluate check_8ed4966f512e_18 f = .opposed ↔ Opposed check_8ed4966f512e_18 f :=
  opposed_iff _ _
example : probes check_8ed4966f512e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文节选
第二十五条（节选）　城管执法部门在违法建筑处置结束后，应当将违法情节严重或者造成恶劣影响的违法建筑建设单位或者个人名单通过报纸、广播电视、网站等向社会公开。
阶段义务
-/
def check_8ed4966f512e_25 : Clause := .duty "城管执法部门在违法建筑处置结束后" "" "将违法情节严重或者造成恶劣影响的违法建筑建设单位或者个人名单通过报纸、广播电视、网站等向社会公开"
theorem rule_8ed4966f512e_25 (f : Key → Fact) :
    evaluate check_8ed4966f512e_25 f = .opposed ↔ Opposed check_8ed4966f512e_25 f :=
  opposed_iff _ _
example : probes check_8ed4966f512e_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
