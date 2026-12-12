import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第四十八条（节选）　旗县级以上人民政府及其有关部门应当保护中小企业依法公平参与市场竞争的权利，不得对中小企业设定歧视性市场准入条件和市场监管制度。
义务与禁止
-/
def check_f5d37619ae8b_48 : Branch := ⟨.db, "", "旗县级以上人民政府及其有关部门", "保护中小企业依法公平参与市场竞争的权利", "对中小企业设定歧视性市场准入条件和市场监管制度"⟩
theorem rule_f5d37619ae8b_48 (e) :
    evaluate check_f5d37619ae8b_48 e = .opposed ↔ Violated check_f5d37619ae8b_48 e :=
  conflict_iff _ _
example : tests check_f5d37619ae8b_48 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区乌兰牧骑条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc351e73df8
原文节选
第九条（节选）　乌兰牧骑招聘编制外队员的，应当依法签订劳动合同，缴纳社会保险费。
分句条件义务
-/
def check_72351ed1f65a_9 : Branch := ⟨.d, "乌兰牧骑招聘编制外队员的", "", "依法签订劳动合同，缴纳社会保险费", ""⟩
theorem rule_72351ed1f65a_9 (e) :
    evaluate check_72351ed1f65a_9 e = .opposed ↔ Violated check_72351ed1f65a_9 e :=
  conflict_iff _ _
example : tests check_72351ed1f65a_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文节选
第十五条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染。
条件下的两项义务
-/
def check_53686dbd0bf8_15 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", "采取有效覆盖措施防治扬尘污染"⟩
theorem rule_53686dbd0bf8_15 (e) :
    evaluate check_53686dbd0bf8_15 e = .opposed ↔ Violated check_53686dbd0bf8_15 e :=
  conflict_iff _ _
example : tests check_53686dbd0bf8_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第三十二条（节选）　重点督促办理代表建议、批评和意见办理答复后，牵头单位应当及时向负责督促的有关专门委员会和常务委员会代表工作委员会报告办理情况；
分句条件义务
-/
def check_9fc243516b90_32 : Branch := ⟨.d, "重点督促办理代表建议、批评和意见办理答复后", "牵头单位", "及时向负责督促的有关专门委员会和常务委员会代表工作委员会报告办理情况", ""⟩
theorem rule_9fc243516b90_32 (e) :
    evaluate check_9fc243516b90_32 e = .opposed ↔ Violated check_9fc243516b90_32 e :=
  conflict_iff _ _
example : tests check_9fc243516b90_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第二十七条（节选）　代表议案审议结果的报告未能获得常务委员会通过的，应当重新审议，并在常务委员会举行下一次会议时再次提出审议结果的报告。
条件下的两项义务
-/
def check_6e1a6b7767d7_27 : Branch := ⟨.dd, "代表议案审议结果的报告未能获得常务委员会通过的", "", "重新审议", "在常务委员会举行下一次会议时再次提出审议结果的报告"⟩
theorem rule_6e1a6b7767d7_27 (e) :
    evaluate check_6e1a6b7767d7_27 e = .opposed ↔ Violated check_6e1a6b7767d7_27 e :=
  conflict_iff _ _
example : tests check_6e1a6b7767d7_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第十六条（节选）　涉及其他有关方面事项的，应当征求有关机关和部门的意见。
分句条件义务
-/
def check_da16ed88b4cb_16 : Branch := ⟨.d, "涉及其他有关方面事项的", "", "征求有关机关和部门的意见", ""⟩
theorem rule_da16ed88b4cb_16 (e) :
    evaluate check_da16ed88b4cb_16 e = .opposed ↔ Violated check_da16ed88b4cb_16 e :=
  conflict_iff _ _
example : tests check_da16ed88b4cb_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第二十八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告并向提案人说明。
分句条件义务
-/
def check_da16ed88b4cb_28 : Branch := ⟨.d, "不列入常务委员会会议议程的", "", "向常务委员会会议报告并向提案人说明", ""⟩
theorem rule_da16ed88b4cb_28 (e) :
    evaluate check_da16ed88b4cb_28 e = .opposed ↔ Violated check_da16ed88b4cb_28 e :=
  conflict_iff _ _
example : tests check_da16ed88b4cb_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第二十八条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_3f6593e7d9cb_28 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_3f6593e7d9cb_28 (e) :
    evaluate check_3f6593e7d9cb_28 e = .opposed ↔ Violated check_3f6593e7d9cb_28 e :=
  conflict_iff _ _
example : tests check_3f6593e7d9cb_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a467c95326
原文节选
第十九条（节选）　有关国家机关不执行自治区人民代表大会常务委员会作出的重大事项决议、决定的，自治区人民代表大会常务委员会应当依法采取询问、质询等方式予以监督，督促其执行。
分句条件义务
-/
def check_6adf3da2e57b_19 : Branch := ⟨.d, "有关国家机关不执行自治区人民代表大会常务委员会作出的重大事项决议、决定的", "自治区人民代表大会常务委员会", "依法采取询问、质询等方式予以监督，督促其执行", ""⟩
theorem rule_6adf3da2e57b_19 (e) :
    evaluate check_6adf3da2e57b_19 e = .opposed ↔ Violated check_6adf3da2e57b_19 e :=
  conflict_iff _ _
example : tests check_6adf3da2e57b_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第十八条（节选）　常务委员会会议审议任免案时，提请任免的机关应当介绍被任命人员德、能、勤、绩、廉的基本情况；
分句条件义务
-/
def check_b034799a37f9_18 : Branch := ⟨.d, "常务委员会会议审议任免案时", "提请任免的机关", "介绍被任命人员德、能、勤、绩、廉的基本情况", ""⟩
theorem rule_b034799a37f9_18 (e) :
    evaluate check_b034799a37f9_18 e = .opposed ↔ Violated check_b034799a37f9_18 e :=
  conflict_iff _ _
example : tests check_b034799a37f9_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第二十二条（节选）　因病或者其他特殊原因不能出席的，应当向大会秘书处书面请假。
分句条件义务
-/
def check_f3c0ede61e6b_22 : Branch := ⟨.d, "因病或者其他特殊原因不能出席的", "", "向大会秘书处书面请假", ""⟩
theorem rule_f3c0ede61e6b_22 (e) :
    evaluate check_f3c0ede61e6b_22 e = .opposed ↔ Violated check_f3c0ede61e6b_22 e :=
  conflict_iff _ _
example : tests check_f3c0ede61e6b_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第二十六条（节选）　国有资本控股公司、国有资本参股公司发生上述重大事件的，履行出资人职责的机构委派的股东代表应当及时向委派机构报告。
分句条件义务
-/
def check_f2e590ff8ada_26 : Branch := ⟨.d, "国有资本控股公司、国有资本参股公司发生上述重大事件的", "履行出资人职责的机构委派的股东代表", "及时向委派机构报告", ""⟩
theorem rule_f2e590ff8ada_26 (e) :
    evaluate check_f2e590ff8ada_26 e = .opposed ↔ Violated check_f2e590ff8ada_26 e :=
  conflict_iff _ _
example : tests check_f2e590ff8ada_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第三十六条（节选）　由股东会、股东大会决定的，履行出资人职责的机构委派的股东代表应当按照委派机构的指示发表意见，行使表决权。
分句条件义务
-/
def check_f2e590ff8ada_36 : Branch := ⟨.d, "由股东会、股东大会决定的", "履行出资人职责的机构委派的股东代表", "按照委派机构的指示发表意见，行使表决权", ""⟩
theorem rule_f2e590ff8ada_36 (e) :
    evaluate check_f2e590ff8ada_36 e = .opposed ↔ Violated check_f2e590ff8ada_36 e :=
  conflict_iff _ _
example : tests check_f2e590ff8ada_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第十八条（节选）　确因工作需要变更工作岗位的，应当事先征求企业工会和上级工会的意见，并征得协商代表本人同意。
条件下的两项义务
-/
def check_4a1dbb6d9782_18 : Branch := ⟨.dd, "确因工作需要变更工作岗位的", "", "事先征求企业工会和上级工会的意见", "征得协商代表本人同意"⟩
theorem rule_4a1dbb6d9782_18 (e) :
    evaluate check_4a1dbb6d9782_18 e = .opposed ↔ Violated check_4a1dbb6d9782_18 e :=
  conflict_iff _ _
example : tests check_4a1dbb6d9782_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第三十五条（节选）　以作价投资方式转化科技成果的，应当在股权登记或者变更时完成股权奖励。
分句条件义务
-/
def check_f430d07044b0_35 : Branch := ⟨.d, "以作价投资方式转化科技成果的", "", "在股权登记或者变更时完成股权奖励", ""⟩
theorem rule_f430d07044b0_35 (e) :
    evaluate check_f430d07044b0_35 e = .opposed ↔ Violated check_f430d07044b0_35 e :=
  conflict_iff _ _
example : tests check_f430d07044b0_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第四十一条（节选）　人力资源社会保障行政部门对用人单位或者其法定代表人、实际控制人等涉嫌拒不支付劳动报酬罪的，应当及时将案件材料移送公安机关，并抄送同级人民检察院。
条件下的两项义务
-/
def check_fc13c1e6f29c_41 : Branch := ⟨.dd, "人力资源社会保障行政部门对用人单位或者其法定代表人、实际控制人等涉嫌拒不支付劳动报酬罪的", "", "及时将案件材料移送公安机关", "抄送同级人民检察院"⟩
theorem rule_fc13c1e6f29c_41 (e) :
    evaluate check_fc13c1e6f29c_41 e = .opposed ↔ Violated check_fc13c1e6f29c_41 e :=
  conflict_iff _ _
example : tests check_fc13c1e6f29c_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第八条（节选）　确需变更的，应当经原批准机关批准。
分句条件义务
-/
def check_853764cc5acd_8 : Branch := ⟨.d, "确需变更的", "", "经原批准机关批准", ""⟩
theorem rule_853764cc5acd_8 (e) :
    evaluate check_853764cc5acd_8 e = .opposed ↔ Violated check_853764cc5acd_8 e :=
  conflict_iff _ _
example : tests check_853764cc5acd_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第十四条（节选）　确须变更的，应当经元上都文化遗产管理机构同意并报原审批机关批准。
分句条件义务
-/
def check_853764cc5acd_14 : Branch := ⟨.d, "确须变更的", "", "经元上都文化遗产管理机构同意并报原审批机关批准", ""⟩
theorem rule_853764cc5acd_14 (e) :
    evaluate check_853764cc5acd_14 e = .opposed ↔ Violated check_853764cc5acd_14 e :=
  conflict_iff _ _
example : tests check_853764cc5acd_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第八条（节选）　拟纳入公共信用信息目录管理的项目可能减损信息主体权利或者增加信息主体义务、社会影响较大的，应当组织专家进行评估，并向社会公开征求意见。
条件下的两项义务
-/
def check_d3c87271b1e8_8 : Branch := ⟨.dd, "拟纳入公共信用信息目录管理的项目可能减损信息主体权利或者增加信息主体义务、社会影响较大的", "", "组织专家进行评估", "向社会公开征求意见"⟩
theorem rule_d3c87271b1e8_8 (e) :
    evaluate check_d3c87271b1e8_8 e = .opposed ↔ Violated check_d3c87271b1e8_8 e :=
  conflict_iff _ _
example : tests check_d3c87271b1e8_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第三十四条（节选）　监理单位在监理过程中发现施工存在质量问题、质量隐患的，应当要求施工单位限期整改；
分句条件义务
-/
def check_a1c634755d37_34 : Branch := ⟨.d, "监理单位在监理过程中发现施工存在质量问题、质量隐患的", "", "要求施工单位限期整改", ""⟩
theorem rule_a1c634755d37_34 (e) :
    evaluate check_a1c634755d37_34 e = .opposed ↔ Violated check_a1c634755d37_34 e :=
  conflict_iff _ _
example : tests check_a1c634755d37_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第二十六条（节选）　运载不可解体的超限物品的，应当按照指定的时间、路线、时速行驶，并悬挂明显标志。
条件下的两项义务
-/
def check_4efbf2d4673e_26 : Branch := ⟨.dd, "运载不可解体的超限物品的", "", "按照指定的时间、路线、时速行驶", "悬挂明显标志"⟩
theorem rule_4efbf2d4673e_26 (e) :
    evaluate check_4efbf2d4673e_26 e = .opposed ↔ Violated check_4efbf2d4673e_26 e :=
  conflict_iff _ _
example : tests check_4efbf2d4673e_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第十五条（节选）　任何组织或者个人不得擅自改变养老服务设施建设用地用途或者养老服务设施使用性质，不得侵占、损害或者擅自拆除养老服务设施。
两项禁止
-/
def check_91f81fe3da07_15 : Branch := ⟨.bb, "", "任何组织或者个人", "擅自改变养老服务设施建设用地用途或者养老服务设施使用性质", "侵占、损害或者擅自拆除养老服务设施"⟩
theorem rule_91f81fe3da07_15 (e) :
    evaluate check_91f81fe3da07_15 e = .opposed ↔ Violated check_91f81fe3da07_15 e :=
  conflict_iff _ _
example : tests check_91f81fe3da07_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第七十二条（节选）　接到投诉、举报后，应当依法处理，并将处理结果告知投诉人、举报人。
条件下的两项义务
-/
def check_91f81fe3da07_72 : Branch := ⟨.dd, "接到投诉、举报后", "", "依法处理", "将处理结果告知投诉人、举报人"⟩
theorem rule_91f81fe3da07_72 (e) :
    evaluate check_91f81fe3da07_72 e = .opposed ↔ Violated check_91f81fe3da07_72 e :=
  conflict_iff _ _
example : tests check_91f81fe3da07_72 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文节选
第十二条（节选）　农村牧区饮用水供水工程竣工后，应当按照国家有关规定组织验收；
分句条件义务
-/
def check_0448ab8b6778_12 : Branch := ⟨.d, "农村牧区饮用水供水工程竣工后", "", "按照国家有关规定组织验收", ""⟩
theorem rule_0448ab8b6778_12 (e) :
    evaluate check_0448ab8b6778_12 e = .opposed ↔ Violated check_0448ab8b6778_12 e :=
  conflict_iff _ _
example : tests check_0448ab8b6778_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文节选
第三十条（节选）　给他人造成损失的，应当承担赔偿责任。
分句条件义务
-/
def check_0448ab8b6778_30 : Branch := ⟨.d, "给他人造成损失的", "", "承担赔偿责任", ""⟩
theorem rule_0448ab8b6778_30 (e) :
    evaluate check_0448ab8b6778_30 e = .opposed ↔ Violated check_0448ab8b6778_30 e :=
  conflict_iff _ _
example : tests check_0448ab8b6778_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第三十二条（节选）　人民法院作出人身安全保护令后，应当送达申请人、被申请人或者其同住成年家属及公安派出所和居民委员会、嘎查村民委员会等有关组织；
分句条件义务
-/
def check_ac0b4c0a419e_32 : Branch := ⟨.d, "人民法院作出人身安全保护令后", "", "送达申请人、被申请人或者其同住成年家属及公安派出所和居民委员会、嘎查村民委员会等有关组织", ""⟩
theorem rule_ac0b4c0a419e_32 (e) :
    evaluate check_ac0b4c0a419e_32 e = .opposed ↔ Violated check_ac0b4c0a419e_32 e :=
  conflict_iff _ _
example : tests check_ac0b4c0a419e_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第三十四条（节选）　涉嫌犯罪的，公安机关应当依法处理。
分句条件义务
-/
def check_ac0b4c0a419e_34 : Branch := ⟨.d, "涉嫌犯罪的", "公安机关", "依法处理", ""⟩
theorem rule_ac0b4c0a419e_34 (e) :
    evaluate check_ac0b4c0a419e_34 e = .opposed ↔ Violated check_ac0b4c0a419e_34 e :=
  conflict_iff _ _
example : tests check_ac0b4c0a419e_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第十五条（节选）　兼职从事司法鉴定业务的，应当符合法律、法规的规定，并提供所在单位同意的书面意见。
条件下的两项义务
-/
def check_0db48b5bed72_15 : Branch := ⟨.dd, "兼职从事司法鉴定业务的", "", "符合法律、法规的规定", "提供所在单位同意的书面意见"⟩
theorem rule_0db48b5bed72_15 (e) :
    evaluate check_0db48b5bed72_15 e = .opposed ↔ Violated check_0db48b5bed72_15 e :=
  conflict_iff _ _
example : tests check_0db48b5bed72_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第三十四条（节选）　司法鉴定人完成鉴定后，司法鉴定机构应当指定具有相应资质的人员复核；
分句条件义务
-/
def check_0db48b5bed72_34 : Branch := ⟨.d, "司法鉴定人完成鉴定后", "司法鉴定机构", "指定具有相应资质的人员复核", ""⟩
theorem rule_0db48b5bed72_34 (e) :
    evaluate check_0db48b5bed72_34 e = .opposed ↔ Violated check_0db48b5bed72_34 e :=
  conflict_iff _ _
example : tests check_0db48b5bed72_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第四十二条（节选）　人民法院通知司法鉴定人出庭作证的，应当为司法鉴定人出庭设置鉴定人席，并保障司法鉴定人的执业权利、人身安全等合法权益。
条件下的两项义务
-/
def check_0db48b5bed72_42 : Branch := ⟨.dd, "人民法院通知司法鉴定人出庭作证的", "", "为司法鉴定人出庭设置鉴定人席", "保障司法鉴定人的执业权利、人身安全等合法权益"⟩
theorem rule_0db48b5bed72_42 (e) :
    evaluate check_0db48b5bed72_42 e = .opposed ↔ Violated check_0db48b5bed72_42 e :=
  conflict_iff _ _
example : tests check_0db48b5bed72_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第四十三条（节选）　司法鉴定机构应当向委托人、诉讼当事人公开收费项目、收费标准，不得超标准收费、擅自扩大收费范围、分解收费项目、重复收费。
义务与禁止
-/
def check_0db48b5bed72_43 : Branch := ⟨.db, "", "司法鉴定机构", "向委托人、诉讼当事人公开收费项目、收费标准", "超标准收费、擅自扩大收费范围、分解收费项目、重复收费"⟩
theorem rule_0db48b5bed72_43 (e) :
    evaluate check_0db48b5bed72_43 e = .opposed ↔ Violated check_0db48b5bed72_43 e :=
  conflict_iff _ _
example : tests check_0db48b5bed72_43 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第十九条（节选）　新建、改建、扩建经过噪声敏感建筑物集中区域的高速公路、城市高架、城市快速路、铁路和城市轨道交通线路等的，建设单位应当在可能造成噪声污染的重点路段设置声屏障或者采取铺设低噪声路面、建设生态隔离带等减少振动、降低噪声的措施，符合有关交通基础设施工程技术规范以及标准要求。
分句条件义务
-/
def check_66d365ca3cf3_19 : Branch := ⟨.d, "新建、改建、扩建经过噪声敏感建筑物集中区域的高速公路、城市高架、城市快速路、铁路和城市轨道交通线路等的", "建设单位", "在可能造成噪声污染的重点路段设置声屏障或者采取铺设低噪声路面、建设生态隔离带等减少振动、降低噪声的措施，符合有关交通基础设施工程技术规范以及标准要求", ""⟩
theorem rule_66d365ca3cf3_19 (e) :
    evaluate check_66d365ca3cf3_19 e = .opposed ↔ Violated check_66d365ca3cf3_19 e :=
  conflict_iff _ _
example : tests check_66d365ca3cf3_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第十八条（节选）　工业固体废物产生、贮存、利用、处置的单位发现污染物浓度超过国家、地方标准的，应当采取有效措施防止污染环境，并及时报告所在地盟行政公署、设区的市人民政府生态环境主管部门。
条件下的两项义务
-/
def check_36263f3e8730_18 : Branch := ⟨.dd, "工业固体废物产生、贮存、利用、处置的单位发现污染物浓度超过国家、地方标准的", "", "采取有效措施防止污染环境", "及时报告所在地盟行政公署、设区的市人民政府生态环境主管部门"⟩
theorem rule_36263f3e8730_18 (e) :
    evaluate check_36263f3e8730_18 e = .opposed ↔ Violated check_36263f3e8730_18 e :=
  conflict_iff _ _
example : tests check_36263f3e8730_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文节选
第九条（节选）　编制规划涉及取用地下水或者对地下水产生重大影响的，应当进行规划水资源论证，并符合管理单元地下水取用水总量控制指标和水位控制指标要求。
条件下的两项义务
-/
def check_68fb8c479f28_9 : Branch := ⟨.dd, "编制规划涉及取用地下水或者对地下水产生重大影响的", "", "进行规划水资源论证", "符合管理单元地下水取用水总量控制指标和水位控制指标要求"⟩
theorem rule_68fb8c479f28_9 (e) :
    evaluate check_68fb8c479f28_9 e = .opposed ↔ Violated check_68fb8c479f28_9 e :=
  conflict_iff _ _
example : tests check_68fb8c479f28_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第十六条（节选）　地方金融组织解散的，应当依法进行清算，并对相关业务承接以及债务清偿作出明确安排。
条件下的两项义务
-/
def check_a9879d8c88d0_16 : Branch := ⟨.dd, "地方金融组织解散的", "", "依法进行清算", "对相关业务承接以及债务清偿作出明确安排"⟩
theorem rule_a9879d8c88d0_16 (e) :
    evaluate check_a9879d8c88d0_16 e = .opposed ↔ Violated check_a9879d8c88d0_16 e :=
  conflict_iff _ _
example : tests check_a9879d8c88d0_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文节选
第二十条（节选）　以划拨方式取得土地使用权的房地产开发项目转让时，应当按照国务院规定，报有批准权的人民政府审批。
分句条件义务
-/
def check_d7887108c40f_20 : Branch := ⟨.d, "以划拨方式取得土地使用权的房地产开发项目转让时", "", "按照国务院规定，报有批准权的人民政府审批", ""⟩
theorem rule_d7887108c40f_20 (e) :
    evaluate check_d7887108c40f_20 e = .opposed ↔ Violated check_d7887108c40f_20 e :=
  conflict_iff _ _
example : tests check_d7887108c40f_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文节选
第三十一条（节选）　新建商品房经营者应当严格执行明码标价、一房一价制度，不得在房价款外收取费用。
义务与禁止
-/
def check_d7887108c40f_31 : Branch := ⟨.db, "", "新建商品房经营者", "严格执行明码标价、一房一价制度", "在房价款外收取费用"⟩
theorem rule_d7887108c40f_31 (e) :
    evaluate check_d7887108c40f_31 e = .opposed ↔ Violated check_d7887108c40f_31 e :=
  conflict_iff _ _
example : tests check_d7887108c40f_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文节选
第三十三条（节选）　给购买人造成损失的，房地产开发企业应当依法承担赔偿责任。
分句条件义务
-/
def check_d7887108c40f_33 : Branch := ⟨.d, "给购买人造成损失的", "房地产开发企业", "依法承担赔偿责任", ""⟩
theorem rule_d7887108c40f_33 (e) :
    evaluate check_d7887108c40f_33 e = .opposed ↔ Violated check_d7887108c40f_33 e :=
  conflict_iff _ _
example : tests check_d7887108c40f_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第二十七条（节选）　对供热单位的供热设施实施应急接管的，应当听取被接管单位的陈述申辩，并在供热范围内公告。
条件下的两项义务
-/
def check_bf8296c44935_27 : Branch := ⟨.dd, "对供热单位的供热设施实施应急接管的", "", "听取被接管单位的陈述申辩", "在供热范围内公告"⟩
theorem rule_bf8296c44935_27 (e) :
    evaluate check_bf8296c44935_27 e = .opposed ↔ Violated check_bf8296c44935_27 e :=
  conflict_iff _ _
example : tests check_bf8296c44935_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第二十六条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治煤尘污染。
条件下的两项义务
-/
def check_d4b55fb3a4a9_26 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", "采取有效覆盖措施防治煤尘污染"⟩
theorem rule_d4b55fb3a4a9_26 (e) :
    evaluate check_d4b55fb3a4a9_26 e = .opposed ↔ Violated check_d4b55fb3a4a9_26 e :=
  conflict_iff _ _
example : tests check_d4b55fb3a4a9_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第二十八条（节选）　已建成的，应当在盟行政公署、设区的市以上人民政府规定的期限内改用天然气、液化石油气、电或者其他清洁低碳能源。
分句条件义务
-/
def check_d4b55fb3a4a9_28 : Branch := ⟨.d, "已建成的", "", "在盟行政公署、设区的市以上人民政府规定的期限内改用天然气、液化石油气、电或者其他清洁低碳能源", ""⟩
theorem rule_d4b55fb3a4a9_28 (e) :
    evaluate check_d4b55fb3a4a9_28 e = .opposed ↔ Violated check_d4b55fb3a4a9_28 e :=
  conflict_iff _ _
example : tests check_d4b55fb3a4a9_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第三十四条（节选）　在用机动车排放大气污染物超过标准的，应当进行维修；
分句条件义务
-/
def check_d4b55fb3a4a9_34 : Branch := ⟨.d, "在用机动车排放大气污染物超过标准的", "", "进行维修", ""⟩
theorem rule_d4b55fb3a4a9_34 (e) :
    evaluate check_d4b55fb3a4a9_34 e = .opposed ↔ Violated check_d4b55fb3a4a9_34 e :=
  conflict_iff _ _
example : tests check_d4b55fb3a4a9_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第三十六条（节选）　从事房屋建筑、市政基础设施建设、建筑物拆除、河道整治等活动产生扬尘污染的，施工单位应当按照规定将作业时间、作业地点、排放扬尘污染物的种类及其防治措施等，向所在地负责监督管理扬尘污染防治的主管部门备案。
分句条件义务
-/
def check_d4b55fb3a4a9_36 : Branch := ⟨.d, "从事房屋建筑、市政基础设施建设、建筑物拆除、河道整治等活动产生扬尘污染的", "施工单位", "按照规定将作业时间、作业地点、排放扬尘污染物的种类及其防治措施等，向所在地负责监督管理扬尘污染防治的主管部门备案", ""⟩
theorem rule_d4b55fb3a4a9_36 (e) :
    evaluate check_d4b55fb3a4a9_36 e = .opposed ↔ Violated check_d4b55fb3a4a9_36 e :=
  conflict_iff _ _
example : tests check_d4b55fb3a4a9_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第四十条（节选）　不能完成清运的，应当进行遮盖；
分句条件义务
-/
def check_d4b55fb3a4a9_40 : Branch := ⟨.d, "不能完成清运的", "", "进行遮盖", ""⟩
theorem rule_d4b55fb3a4a9_40 (e) :
    evaluate check_d4b55fb3a4a9_40 e = .opposed ↔ Violated check_d4b55fb3a4a9_40 e :=
  conflict_iff _ _
example : tests check_d4b55fb3a4a9_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第十二条（节选）　确需变更的，应当按照原批准程序报批。
分句条件义务
-/
def check_f312c8f03281_12 : Branch := ⟨.d, "确需变更的", "", "按照原批准程序报批", ""⟩
theorem rule_f312c8f03281_12 (e) :
    evaluate check_f312c8f03281_12 e = .opposed ↔ Violated check_f312c8f03281_12 e :=
  conflict_iff _ _
example : tests check_f312c8f03281_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第三十一条（节选）　石油天然气输送管道监督管理部门接到报告后，应当依法查处危害管道安全的违法行为，及时协调排除事故隐患或者报请所在地旗县级以上人民政府组织排除事故隐患。
分句条件义务
-/
def check_fafc701849f9_31 : Branch := ⟨.d, "石油天然气输送管道监督管理部门接到报告后", "", "依法查处危害管道安全的违法行为，及时协调排除事故隐患或者报请所在地旗县级以上人民政府组织排除事故隐患", ""⟩
theorem rule_fafc701849f9_31 (e) :
    evaluate check_fafc701849f9_31 e = .opposed ↔ Violated check_fafc701849f9_31 e :=
  conflict_iff _ _
example : tests check_fafc701849f9_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第三十五条（节选）　承包、承租单位入驻前，生产经营单位应当对其安全条件、资质和有关人员从业资格以及作业方案进行审查，进行安全技术交底。
分句条件义务
-/
def check_fafc701849f9_35 : Branch := ⟨.d, "承包、承租单位入驻前", "生产经营单位", "对其安全条件、资质和有关人员从业资格以及作业方案进行审查，进行安全技术交底", ""⟩
theorem rule_fafc701849f9_35 (e) :
    evaluate check_fafc701849f9_35 e = .opposed ↔ Violated check_fafc701849f9_35 e :=
  conflict_iff _ _
example : tests check_fafc701849f9_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第五十八条（节选）　生产经营单位发生生产安全事故后，事故现场有关人员应当及时采取自救、互救措施，并立即报告本单位负责人。
条件下的两项义务
-/
def check_fafc701849f9_58 : Branch := ⟨.dd, "生产经营单位发生生产安全事故后", "事故现场有关人员", "及时采取自救、互救措施", "立即报告本单位负责人"⟩
theorem rule_fafc701849f9_58 (e) :
    evaluate check_fafc701849f9_58 e = .opposed ↔ Violated check_fafc701849f9_58 e :=
  conflict_iff _ _
example : tests check_fafc701849f9_58 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第三条（节选）　任何组织或者个人不得强制公民信仰宗教或者不信仰宗教，不得歧视信仰宗教的公民（以下称信教公民）或者不信仰宗教的公民（以下称不信教公民）。
两项禁止
-/
def check_2e018201071f_3 : Branch := ⟨.bb, "", "任何组织或者个人", "强制公民信仰宗教或者不信仰宗教", "歧视信仰宗教的公民（以下称信教公民）或者不信仰宗教的公民（以下称不信教公民）"⟩
theorem rule_2e018201071f_3 (e) :
    evaluate check_2e018201071f_3 e = .opposed ↔ Violated check_2e018201071f_3 e :=
  conflict_iff _ _
example : tests check_2e018201071f_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第四十六条（节选）　对于损坏或者超出使用年限的，应当及时更换。
分句条件义务
-/
def check_35eaa63dfc74_46 : Branch := ⟨.d, "对于损坏或者超出使用年限的", "", "及时更换", ""⟩
theorem rule_35eaa63dfc74_46 (e) :
    evaluate check_35eaa63dfc74_46 e = .opposed ↔ Violated check_35eaa63dfc74_46 e :=
  conflict_iff _ _
example : tests check_35eaa63dfc74_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第十五条（节选）　涉及黑土区的，应当将黑土耕地保护任务纳入耕地保护责任目标，实行严格考核。
分句条件义务
-/
def check_6e04ed47fe64_15 : Branch := ⟨.d, "涉及黑土区的", "", "将黑土耕地保护任务纳入耕地保护责任目标，实行严格考核", ""⟩
theorem rule_6e04ed47fe64_15 (e) :
    evaluate check_6e04ed47fe64_15 e = .opposed ↔ Violated check_6e04ed47fe64_15 e :=
  conflict_iff _ _
example : tests check_6e04ed47fe64_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第十六条（节选）　无法在本行政区域内落实耕地占补平衡的，盟行政公署、设区的市人民政府、旗县级人民政府应当通过易地调剂补充耕地指标的方式，落实耕地占补平衡。
分句条件义务
-/
def check_6e04ed47fe64_16 : Branch := ⟨.d, "无法在本行政区域内落实耕地占补平衡的", "盟行政公署、设区的市人民政府、旗县级人民政府", "通过易地调剂补充耕地指标的方式，落实耕地占补平衡", ""⟩
theorem rule_6e04ed47fe64_16 (e) :
    evaluate check_6e04ed47fe64_16 e = .opposed ↔ Violated check_6e04ed47fe64_16 e :=
  conflict_iff _ _
example : tests check_6e04ed47fe64_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第十六条（节选）　嘎查村民委员会、居民委员会制定或者修改村规民约、居民公约及开展协商议事等活动时，应当组织妇女参与；
分句条件义务
-/
def check_f4b089e6a679_16 : Branch := ⟨.d, "嘎查村民委员会、居民委员会制定或者修改村规民约、居民公约及开展协商议事等活动时", "", "组织妇女参与", ""⟩
theorem rule_f4b089e6a679_16 (e) :
    evaluate check_f4b089e6a679_16 e = .opposed ↔ Violated check_f4b089e6a679_16 e :=
  conflict_iff _ _
example : tests check_f4b089e6a679_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第五十九条（节选）　有关部门接到控告或者检举后，应当依法及时处理，并为控告人、检举人保密。
条件下的两项义务
-/
def check_f4b089e6a679_59 : Branch := ⟨.dd, "有关部门接到控告或者检举后", "", "依法及时处理", "为控告人、检举人保密"⟩
theorem rule_f4b089e6a679_59 (e) :
    evaluate check_f4b089e6a679_59 e = .opposed ↔ Violated check_f4b089e6a679_59 e :=
  conflict_iff _ _
example : tests check_f4b089e6a679_59 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第六十四条（节选）　受侵害妇女向农村土地承包仲裁机构申请仲裁或者向人民法院起诉的，农村土地承包仲裁机构或者人民法院应当依法受理。
分句条件义务
-/
def check_f4b089e6a679_64 : Branch := ⟨.d, "受侵害妇女向农村土地承包仲裁机构申请仲裁或者向人民法院起诉的", "农村土地承包仲裁机构或者人民法院", "依法受理", ""⟩
theorem rule_f4b089e6a679_64 (e) :
    evaluate check_f4b089e6a679_64 e = .opposed ↔ Violated check_f4b089e6a679_64 e :=
  conflict_iff _ _
example : tests check_f4b089e6a679_64 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第九条（节选）　有会员二十五人以上的，应当建立基层工会委员会；
分句条件义务
-/
def check_f543a1a9dfc6_9 : Branch := ⟨.d, "有会员二十五人以上的", "", "建立基层工会委员会", ""⟩
theorem rule_f543a1a9dfc6_9 (e) :
    evaluate check_f543a1a9dfc6_9 e = .opposed ↔ Violated check_f543a1a9dfc6_9 e :=
  conflict_iff _ _
example : tests check_f543a1a9dfc6_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第六十一条（节选）　经查证确有违法行为的，有关人员应当依法承担责任。
分句条件义务
-/
def check_701d4899eb57_61 : Branch := ⟨.d, "经查证确有违法行为的", "有关人员", "依法承担责任", ""⟩
theorem rule_701d4899eb57_61 (e) :
    evaluate check_701d4899eb57_61 e = .opposed ↔ Violated check_701d4899eb57_61 e :=
  conflict_iff _ _
example : tests check_701d4899eb57_61 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第二十五条（节选）　普通学校的教师承担残疾学生随班就读教学、管理工作的，应当将其承担的残疾学生教学、管理工作纳入其绩效考核内容，并作为核定工资待遇和职务评聘的重要依据。
条件下的两项义务
-/
def check_19b0aed66228_25 : Branch := ⟨.dd, "普通学校的教师承担残疾学生随班就读教学、管理工作的", "", "将其承担的残疾学生教学、管理工作纳入其绩效考核内容", "作为核定工资待遇和职务评聘的重要依据"⟩
theorem rule_19b0aed66228_25 (e) :
    evaluate check_19b0aed66228_25 e = .opposed ↔ Violated check_19b0aed66228_25 e :=
  conflict_iff _ _
example : tests check_19b0aed66228_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第四十二条（节选）　不符合规定的，不得核发。
分句条件禁止
-/
def check_19b0aed66228_42 : Branch := ⟨.b, "不符合规定的", "", "核发", ""⟩
theorem rule_19b0aed66228_42 (e) :
    evaluate check_19b0aed66228_42 e = .opposed ↔ Violated check_19b0aed66228_42 e :=
  conflict_iff _ _
example : tests check_19b0aed66228_42 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第二十四条（节选）　利用水域从事旅游开发的，应当符合水功能区划和水环境保护功能区划的要求，不得污染水体和影响行洪安全。
条件下的义务与禁止
-/
def check_f3810f119ebd_24 : Branch := ⟨.db, "利用水域从事旅游开发的", "", "符合水功能区划和水环境保护功能区划的要求", "污染水体和影响行洪安全"⟩
theorem rule_f3810f119ebd_24 (e) :
    evaluate check_f3810f119ebd_24 e = .opposed ↔ Violated check_f3810f119ebd_24 e :=
  conflict_iff _ _
example : tests check_f3810f119ebd_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第六条（节选）　没有强制性国家标准、行业标准和地方标准的，应当符合安全、卫生要求。
分句条件义务
-/
def check_ea70e8b522a3_6 : Branch := ⟨.d, "没有强制性国家标准、行业标准和地方标准的", "", "符合安全、卫生要求", ""⟩
theorem rule_ea70e8b522a3_6 (e) :
    evaluate check_ea70e8b522a3_6 e = .opposed ↔ Violated check_ea70e8b522a3_6 e :=
  conflict_iff _ _
example : tests check_ea70e8b522a3_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第十八条（节选）　给消费者造成损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_ea70e8b522a3_18 : Branch := ⟨.d, "给消费者造成损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_ea70e8b522a3_18 (e) :
    evaluate check_ea70e8b522a3_18 e = .opposed ↔ Violated check_ea70e8b522a3_18 e :=
  conflict_iff _ _
example : tests check_ea70e8b522a3_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第三十二条（节选）　由经营者提供装修材料的，应当书面约定材料的名称、规格、等级、质量、价格等。
分句条件义务
-/
def check_ea70e8b522a3_32 : Branch := ⟨.d, "由经营者提供装修材料的", "", "书面约定材料的名称、规格、等级、质量、价格等", ""⟩
theorem rule_ea70e8b522a3_32 (e) :
    evaluate check_ea70e8b522a3_32 e = .opposed ↔ Violated check_ea70e8b522a3_32 e :=
  conflict_iff _ _
example : tests check_ea70e8b522a3_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第三十四条（节选）　中介机构应当按照自愿、公平、诚实信用的原则在核准的业务范围内从事中介服务活动，不得弄虚作假、强制或者变相强制委托人接受服务。
义务与禁止
-/
def check_ea70e8b522a3_34 : Branch := ⟨.db, "", "中介机构", "按照自愿、公平、诚实信用的原则在核准的业务范围内从事中介服务活动", "弄虚作假、强制或者变相强制委托人接受服务"⟩
theorem rule_ea70e8b522a3_34 (e) :
    evaluate check_ea70e8b522a3_34 e = .opposed ↔ Violated check_ea70e8b522a3_34 e :=
  conflict_iff _ _
example : tests check_ea70e8b522a3_34 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第四十一条（节选）　经营者承担退货责任的，应当按照商品的发票价格一次性退清货款，不得收取折旧费。
条件下的义务与禁止
-/
def check_ea70e8b522a3_41 : Branch := ⟨.db, "经营者承担退货责任的", "", "按照商品的发票价格一次性退清货款", "收取折旧费"⟩
theorem rule_ea70e8b522a3_41 (e) :
    evaluate check_ea70e8b522a3_41 e = .opposed ↔ Violated check_ea70e8b522a3_41 e :=
  conflict_iff _ _
example : tests check_ea70e8b522a3_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第五十条（节选）　消费者权益保护委员会及其工作人员不得从事商品经营和营利性服务，不得以牟利为目的向社会推荐商品和服务。
两项禁止
-/
def check_ea70e8b522a3_50 : Branch := ⟨.bb, "", "消费者权益保护委员会及其工作人员", "从事商品经营和营利性服务", "以牟利为目的向社会推荐商品和服务"⟩
theorem rule_ea70e8b522a3_50 (e) :
    evaluate check_ea70e8b522a3_50 e = .opposed ↔ Violated check_ea70e8b522a3_50 e :=
  conflict_iff _ _
example : tests check_ea70e8b522a3_50 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第五十七条（节选）　不能提供无过错证据的，应当承担责任。
分句条件义务
-/
def check_ea70e8b522a3_57 : Branch := ⟨.d, "不能提供无过错证据的", "", "承担责任", ""⟩
theorem rule_ea70e8b522a3_57 (e) :
    evaluate check_ea70e8b522a3_57 e = .opposed ↔ Violated check_ea70e8b522a3_57 e :=
  conflict_iff _ _
example : tests check_ea70e8b522a3_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第十九条（节选）　医疗机构调配药品需要对原最小包装的药品拆零的，应当做好拆零记录，并保留原最小包装物和药品说明书至销售完为止。
条件下的两项义务
-/
def check_a3bd5ca8520a_19 : Branch := ⟨.dd, "医疗机构调配药品需要对原最小包装的药品拆零的", "", "做好拆零记录", "保留原最小包装物和药品说明书至销售完为止"⟩
theorem rule_a3bd5ca8520a_19 (e) :
    evaluate check_a3bd5ca8520a_19 e = .opposed ↔ Violated check_a3bd5ca8520a_19 e :=
  conflict_iff _ _
example : tests check_a3bd5ca8520a_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第二十一条（节选）　医疗机构应当凭处方使用药品，不得以邮寄、伪造处方、柜台开架自选和义诊、义卖、咨询、试用、展销会及其他方式经营或者变相经营药品。
义务与禁止
-/
def check_a3bd5ca8520a_21 : Branch := ⟨.db, "", "医疗机构", "凭处方使用药品", "以邮寄、伪造处方、柜台开架自选和义诊、义卖、咨询、试用、展销会及其他方式经营或者变相经营药品"⟩
theorem rule_a3bd5ca8520a_21 (e) :
    evaluate check_a3bd5ca8520a_21 e = .opposed ↔ Violated check_a3bd5ca8520a_21 e :=
  conflict_iff _ _
example : tests check_a3bd5ca8520a_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第五十条（节选）　有关单位应当及时、无偿提供，不得伪造、隐匿、转移、销毁。
义务与禁止
-/
def check_01492ff1935c_50 : Branch := ⟨.db, "", "有关单位", "及时、无偿提供", "伪造、隐匿、转移、销毁"⟩
theorem rule_01492ff1935c_50 (e) :
    evaluate check_01492ff1935c_50 e = .opposed ↔ Violated check_01492ff1935c_50 e :=
  conflict_iff _ _
example : tests check_01492ff1935c_50 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第五十五条（节选）　使用设立乘客站立区的城市客车从事公路旅客运输的，公安机关交通管理部门应当扣留机动车；
分句条件义务
-/
def check_01492ff1935c_55 : Branch := ⟨.d, "使用设立乘客站立区的城市客车从事公路旅客运输的", "公安机关交通管理部门", "扣留机动车", ""⟩
theorem rule_01492ff1935c_55 (e) :
    evaluate check_01492ff1935c_55 e = .opposed ↔ Violated check_01492ff1935c_55 e :=
  conflict_iff _ _
example : tests check_01492ff1935c_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第九条（节选）　已经建在受山洪威胁地区的，必须采取防御措施。
分句条件义务
-/
def check_0f110ce352aa_9 : Branch := ⟨.d, "已经建在受山洪威胁地区的", "", "采取防御措施", ""⟩
theorem rule_0f110ce352aa_9 (e) :
    evaluate check_0f110ce352aa_9 e = .opposed ↔ Violated check_0f110ce352aa_9 e :=
  conflict_iff _ _
example : tests check_0f110ce352aa_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee
原文节选
第十条（节选）　确因突然发生的事件临时要求举行集会、游行、示威的，其负责人必须立即报告主管机关；
分句条件义务
-/
def check_c1c170cfee18_10 : Branch := ⟨.d, "确因突然发生的事件临时要求举行集会、游行、示威的", "其负责人", "立即报告主管机关", ""⟩
theorem rule_c1c170cfee18_10 (e) :
    evaluate check_c1c170cfee18_10 e = .opposed ↔ Violated check_c1c170cfee18_10 e :=
  conflict_iff _ _
example : tests check_c1c170cfee18_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第二十五条（节选）　未成年人的父母或者其他监护人发现未成年人心理或者行为异常的，应当及时了解情况并进行教育、引导和劝诫，不得拒绝或者怠于履行监护职责。
条件下的义务与禁止
-/
def check_96cd3e3aa08c_25 : Branch := ⟨.db, "未成年人的父母或者其他监护人发现未成年人心理或者行为异常的", "", "及时了解情况并进行教育、引导和劝诫", "拒绝或者怠于履行监护职责"⟩
theorem rule_96cd3e3aa08c_25 (e) :
    evaluate check_96cd3e3aa08c_25 e = .opposed ↔ Violated check_96cd3e3aa08c_25 e :=
  conflict_iff _ _
example : tests check_96cd3e3aa08c_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文节选
第十五条（节选）　工会劳动法律监督员办理的监督事项与本人或者其近亲属有利害关系的，应当回避；
分句条件义务
-/
def check_2def0354ec73_15 : Branch := ⟨.d, "工会劳动法律监督员办理的监督事项与本人或者其近亲属有利害关系的", "", "回避", ""⟩
theorem rule_2def0354ec73_15 (e) :
    evaluate check_2def0354ec73_15 e = .opposed ↔ Violated check_2def0354ec73_15 e :=
  conflict_iff _ _
example : tests check_2def0354ec73_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区引绰济辽工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1957aee30cb
原文节选
第十六条（节选）　造成损失的，应当依法予以补偿。
分句条件义务
-/
def check_41255d3280e0_16 : Branch := ⟨.d, "造成损失的", "", "依法予以补偿", ""⟩
theorem rule_41255d3280e0_16 (e) :
    evaluate check_41255d3280e0_16 e = .opposed ↔ Violated check_41255d3280e0_16 e :=
  conflict_iff _ _
example : tests check_41255d3280e0_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第八条（节选）　征兵工作有关部门及其工作人员应当对收集的个人信息依法予以保密，不得泄露或者向他人非法提供。
义务与禁止
-/
def check_d6f02c8458f9_8 : Branch := ⟨.db, "", "征兵工作有关部门及其工作人员", "对收集的个人信息依法予以保密", "泄露或者向他人非法提供"⟩
theorem rule_d6f02c8458f9_8 (e) :
    evaluate check_d6f02c8458f9_8 e = .opposed ↔ Violated check_d6f02c8458f9_8 e :=
  conflict_iff _ _
example : tests check_d6f02c8458f9_8 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第十七条（节选）　抽查发现不合格人数比例较高的，应当全部进行复查。
分句条件义务
-/
def check_d6f02c8458f9_17 : Branch := ⟨.d, "抽查发现不合格人数比例较高的", "", "全部进行复查", ""⟩
theorem rule_d6f02c8458f9_17 (e) :
    evaluate check_d6f02c8458f9_17 e = .opposed ↔ Violated check_d6f02c8458f9_17 e :=
  conflict_iff _ _
example : tests check_d6f02c8458f9_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第三十三条（节选）　任何组织或者个人不得在征兵过程中弄虚作假，不得为公民参军入伍或者逃避兵役义务出具虚假证明材料。
两项禁止
-/
def check_d6f02c8458f9_33 : Branch := ⟨.bb, "", "任何组织或者个人", "在征兵过程中弄虚作假", "为公民参军入伍或者逃避兵役义务出具虚假证明材料"⟩
theorem rule_d6f02c8458f9_33 (e) :
    evaluate check_d6f02c8458f9_33 e = .opposed ↔ Violated check_d6f02c8458f9_33 e :=
  conflict_iff _ _
example : tests check_d6f02c8458f9_33 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第三十三条（节选）　确需安排志愿者参与可能发生人身危险的志愿服务活动的，应当对可能发生的人身危险和相应的防范措施向志愿者作出必要的告知和说明，并事先为志愿者购买人身意外伤害保险。
条件下的两项义务
-/
def check_14c79919037a_33 : Branch := ⟨.dd, "确需安排志愿者参与可能发生人身危险的志愿服务活动的", "", "对可能发生的人身危险和相应的防范措施向志愿者作出必要的告知和说明", "事先为志愿者购买人身意外伤害保险"⟩
theorem rule_14c79919037a_33 (e) :
    evaluate check_14c79919037a_33 e = .opposed ↔ Violated check_14c79919037a_33 e :=
  conflict_iff _ _
example : tests check_14c79919037a_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第三十四条（节选）　损害是由不可抗力造成的，志愿服务组织应当给予适当补偿。
分句条件义务
-/
def check_14c79919037a_34 : Branch := ⟨.d, "损害是由不可抗力造成的", "志愿服务组织", "给予适当补偿", ""⟩
theorem rule_14c79919037a_34 (e) :
    evaluate check_14c79919037a_34 e = .opposed ↔ Violated check_14c79919037a_34 e :=
  conflict_iff _ _
example : tests check_14c79919037a_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第三十六条（节选）　具备条件的，应当为志愿者、志愿服务组织提供必要的工作条件和安全防护等保障措施。
分句条件义务
-/
def check_14c79919037a_36 : Branch := ⟨.d, "具备条件的", "", "为志愿者、志愿服务组织提供必要的工作条件和安全防护等保障措施", ""⟩
theorem rule_14c79919037a_36 (e) :
    evaluate check_14c79919037a_36 e = .opposed ↔ Violated check_14c79919037a_36 e :=
  conflict_iff _ _
example : tests check_14c79919037a_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第三十八条（节选）　劝返无效的，应当报告有关主管部门。
分句条件义务
-/
def check_b3f9693070ff_38 : Branch := ⟨.d, "劝返无效的", "", "报告有关主管部门", ""⟩
theorem rule_b3f9693070ff_38 (e) :
    evaluate check_b3f9693070ff_38 e = .opposed ↔ Violated check_b3f9693070ff_38 e :=
  conflict_iff _ _
example : tests check_b3f9693070ff_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第八十一条（节选）　实施义务教育的民办学校不得组织或者变相组织学科知识类入学考试，不得提前招生。
两项禁止
-/
def check_b3f9693070ff_81 : Branch := ⟨.bb, "", "实施义务教育的民办学校", "组织或者变相组织学科知识类入学考试", "提前招生"⟩
theorem rule_b3f9693070ff_81 (e) :
    evaluate check_b3f9693070ff_81 e = .opposed ↔ Violated check_b3f9693070ff_81 e :=
  conflict_iff _ _
example : tests check_b3f9693070ff_81 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第四十一条（节选）　属于违法行为的，应当及时向有关行政主管部门报告，并协助取证。
条件下的两项义务
-/
def check_65c2a0754ffb_41 : Branch := ⟨.dd, "属于违法行为的", "", "及时向有关行政主管部门报告", "协助取证"⟩
theorem rule_65c2a0754ffb_41 (e) :
    evaluate check_65c2a0754ffb_41 e = .opposed ↔ Violated check_65c2a0754ffb_41 e :=
  conflict_iff _ _
example : tests check_65c2a0754ffb_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第三十一条（节选）　考古发掘结束后，应当向自治区人民政府文物行政部门申请验收，并在法定期限内向自治区人民政府文物行政部门和国务院文物行政部门提交结项报告和考古发掘报告。
条件下的两项义务
-/
def check_7a8372014cb8_31 : Branch := ⟨.dd, "考古发掘结束后", "", "向自治区人民政府文物行政部门申请验收", "在法定期限内向自治区人民政府文物行政部门和国务院文物行政部门提交结项报告和考古发掘报告"⟩
theorem rule_7a8372014cb8_31 (e) :
    evaluate check_7a8372014cb8_31 e = .opposed ↔ Violated check_7a8372014cb8_31 e :=
  conflict_iff _ _
example : tests check_7a8372014cb8_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第四十条（节选）　接受的捐赠文物有调拨、交换、退出等情形的，文物收藏单位应当按照国家有关规定执行并及时告知捐赠人；
分句条件义务
-/
def check_7a8372014cb8_40 : Branch := ⟨.d, "接受的捐赠文物有调拨、交换、退出等情形的", "文物收藏单位", "按照国家有关规定执行并及时告知捐赠人", ""⟩
theorem rule_7a8372014cb8_40 (e) :
    evaluate check_7a8372014cb8_40 e = .opposed ↔ Violated check_7a8372014cb8_40 e :=
  conflict_iff _ _
example : tests check_7a8372014cb8_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第三十四条（节选）　未经认定、评定的，不得使用相关的等级标志和称谓。
分句条件禁止
-/
def check_0a3696357db0_34 : Branch := ⟨.b, "未经认定、评定的", "", "使用相关的等级标志和称谓", ""⟩
theorem rule_0a3696357db0_34 (e) :
    evaluate check_0a3696357db0_34 e = .opposed ↔ Violated check_0a3696357db0_34 e :=
  conflict_iff _ _
example : tests check_0a3696357db0_34 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第三十六条（节选）　通过网络代理旅行社旅游产品的，应当在旅游产品页面的显著位置标明委托旅行社的业务许可证信息，并标明代理者身份。
条件下的两项义务
-/
def check_0a3696357db0_36 : Branch := ⟨.dd, "通过网络代理旅行社旅游产品的", "", "在旅游产品页面的显著位置标明委托旅行社的业务许可证信息", "标明代理者身份"⟩
theorem rule_0a3696357db0_36 (e) :
    evaluate check_0a3696357db0_36 e = .opposed ↔ Violated check_0a3696357db0_36 e :=
  conflict_iff _ _
example : tests check_0a3696357db0_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第三十三条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_af4a7468d5b3_33 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_af4a7468d5b3_33 (e) :
    evaluate check_af4a7468d5b3_33 e = .opposed ↔ Violated check_af4a7468d5b3_33 e :=
  conflict_iff _ _
example : tests check_af4a7468d5b3_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第二十八条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_875b7914b391_28 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_875b7914b391_28 (e) :
    evaluate check_875b7914b391_28 e = .opposed ↔ Violated check_875b7914b391_28 e :=
  conflict_iff _ _
example : tests check_875b7914b391_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第五十一条（节选）　临时要求发言的，必须经大会执行主席许可。
分句条件义务
-/
def check_b0bcb7d13d80_51 : Branch := ⟨.d, "临时要求发言的", "", "经大会执行主席许可", ""⟩
theorem rule_b0bcb7d13d80_51 (e) :
    evaluate check_b0bcb7d13d80_51 e = .opposed ↔ Violated check_b0bcb7d13d80_51 e :=
  conflict_iff _ _
example : tests check_b0bcb7d13d80_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第八条（节选）　其他发射、辐射无线电波的设备对其造成有害干扰时，应当立即停止使用；
分句条件义务
-/
def check_d214ececace4_8 : Branch := ⟨.d, "其他发射、辐射无线电波的设备对其造成有害干扰时", "", "立即停止使用", ""⟩
theorem rule_d214ececace4_8 (e) :
    evaluate check_d214ececace4_8 e = .opposed ↔ Violated check_d214ececace4_8 e :=
  conflict_iff _ _
example : tests check_d214ececace4_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第十二条（节选）　对不符合设置条件的，应当书面通知申请者并说明理由。
分句条件义务
-/
def check_d214ececace4_12 : Branch := ⟨.d, "对不符合设置条件的", "", "书面通知申请者并说明理由", ""⟩
theorem rule_d214ececace4_12 (e) :
    evaluate check_d214ececace4_12 e = .opposed ↔ Violated check_d214ececace4_12 e :=
  conflict_iff _ _
example : tests check_d214ececace4_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第二十七条（节选）　任何组织或者个人不得损坏或者擅自拆除无线电监测设施，不得妨碍其正常运行。
两项禁止
-/
def check_d214ececace4_27 : Branch := ⟨.bb, "", "任何组织或者个人", "损坏或者擅自拆除无线电监测设施", "妨碍其正常运行"⟩
theorem rule_d214ececace4_27 (e) :
    evaluate check_d214ececace4_27 e = .opposed ↔ Violated check_d214ececace4_27 e :=
  conflict_iff _ _
example : tests check_d214ececace4_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第三十条（节选）　任何组织或者个人不得擅自设置、使用无线电台（站），不得为擅自设置、使用无线电台（站）提供场所、设备、电源等便利条件。
两项禁止
-/
def check_d214ececace4_30 : Branch := ⟨.bb, "", "任何组织或者个人", "擅自设置、使用无线电台（站）", "为擅自设置、使用无线电台（站）提供场所、设备、电源等便利条件"⟩
theorem rule_d214ececace4_30 (e) :
    evaluate check_d214ececace4_30 e = .opposed ↔ Violated check_d214ececace4_30 e :=
  conflict_iff _ _
example : tests check_d214ececace4_30 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第三十一条（节选）　无线电管理机构及其监督检查人员实施无线电监督检查时，应当有两名以上监督检查人员参加，并出示自治区人民政府核发的行政执法证件。
条件下的两项义务
-/
def check_d214ececace4_31 : Branch := ⟨.dd, "无线电管理机构及其监督检查人员实施无线电监督检查时", "", "有两名以上监督检查人员参加", "出示自治区人民政府核发的行政执法证件"⟩
theorem rule_d214ececace4_31 (e) :
    evaluate check_d214ececace4_31 e = .opposed ↔ Violated check_d214ececace4_31 e :=
  conflict_iff _ _
example : tests check_d214ececace4_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第二十一条（节选）　不具备改造条件的，公共交通运输工具的运营单位应当采取必要的替代性措施。
分句条件义务
-/
def check_98fb0441b9e6_21 : Branch := ⟨.d, "不具备改造条件的", "公共交通运输工具的运营单位", "采取必要的替代性措施", ""⟩
theorem rule_98fb0441b9e6_21 (e) :
    evaluate check_98fb0441b9e6_21 e = .opposed ↔ Violated check_98fb0441b9e6_21 e :=
  conflict_iff _ _
example : tests check_98fb0441b9e6_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第十四条（节选）　发现涉嫌引诱、胁迫、教唆未成年人违法犯罪的，应当立即向公安机关报告。
分句条件义务
-/
def check_061993441a02_14 : Branch := ⟨.d, "发现涉嫌引诱、胁迫、教唆未成年人违法犯罪的", "", "立即向公安机关报告", ""⟩
theorem rule_061993441a02_14 (e) :
    evaluate check_061993441a02_14 e = .opposed ↔ Violated check_061993441a02_14 e :=
  conflict_iff _ _
example : tests check_061993441a02_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第三十三条（节选）　未成年人存在异常情况或者遭受、疑似遭受严重伤害、面临重大危险时，应当立即向公安、民政、教育等相关部门报告；
分句条件义务
-/
def check_061993441a02_33 : Branch := ⟨.d, "未成年人存在异常情况或者遭受、疑似遭受严重伤害、面临重大危险时", "", "立即向公安、民政、教育等相关部门报告", ""⟩
theorem rule_061993441a02_33 (e) :
    evaluate check_061993441a02_33 e = .opposed ↔ Violated check_061993441a02_33 e :=
  conflict_iff _ _
example : tests check_061993441a02_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第四十七条（节选）　任何组织或者个人不得向未成年人提供网络游戏账号租售交易服务，不得向未成年人提供与其民事行为能力不符的付费服务。
两项禁止
-/
def check_061993441a02_47 : Branch := ⟨.bb, "", "任何组织或者个人", "向未成年人提供网络游戏账号租售交易服务", "向未成年人提供与其民事行为能力不符的付费服务"⟩
theorem rule_061993441a02_47 (e) :
    evaluate check_061993441a02_47 e = .opposed ↔ Violated check_061993441a02_47 e :=
  conflict_iff _ _
example : tests check_061993441a02_47 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第六十三条（节选）　发现看守所没有将被拘留、逮捕和执行刑罚的未成年人与成年人分别关押、分别管理、分别教育的，人民检察院应当及时提出纠正意见，并督促整改纠正。
条件下的两项义务
-/
def check_061993441a02_63 : Branch := ⟨.dd, "发现看守所没有将被拘留、逮捕和执行刑罚的未成年人与成年人分别关押、分别管理、分别教育的", "人民检察院", "及时提出纠正意见", "督促整改纠正"⟩
theorem rule_061993441a02_63 (e) :
    evaluate check_061993441a02_63 e = .opposed ↔ Violated check_061993441a02_63 e :=
  conflict_iff _ _
example : tests check_061993441a02_63 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第七十一条（节选）　有关部门在履行职责过程中发现未成年人存在监护缺失情形的，应当及时向未成年人发现地的公安机关和民政部门通报；
分句条件义务
-/
def check_061993441a02_71 : Branch := ⟨.d, "有关部门在履行职责过程中发现未成年人存在监护缺失情形的", "", "及时向未成年人发现地的公安机关和民政部门通报", ""⟩
theorem rule_061993441a02_71 (e) :
    evaluate check_061993441a02_71 e = .opposed ↔ Violated check_061993441a02_71 e :=
  conflict_iff _ _
example : tests check_061993441a02_71 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第十三条（节选）　主要林木品种未经审定通过的，不得作为林木良种发布广告，不得作为林木良种经营、推广。
条件下的两项禁止
-/
def check_740fc5c5dd7d_13 : Branch := ⟨.bb, "主要林木品种未经审定通过的", "", "作为林木良种发布广告", "作为林木良种经营、推广"⟩
theorem rule_740fc5c5dd7d_13 (e) :
    evaluate check_740fc5c5dd7d_13 e = .opposed ↔ Violated check_740fc5c5dd7d_13 e :=
  conflict_iff _ _
example : tests check_740fc5c5dd7d_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区查处生产和销售假冒伪劣商品行为的规定》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b8188712034
原文节选
第十条（节选）　市场监督管理部门在检查生产、销售假冒伪劣商品行为时，当事人应当如实说明情况和提供有关资料，不得拖延、阻碍履行公务。
条件下的义务与禁止
-/
def check_2593753e4812_10 : Branch := ⟨.db, "市场监督管理部门在检查生产、销售假冒伪劣商品行为时", "当事人", "如实说明情况和提供有关资料", "拖延、阻碍履行公务"⟩
theorem rule_2593753e4812_10 (e) :
    evaluate check_2593753e4812_10 e = .opposed ↔ Violated check_2593753e4812_10 e :=
  conflict_iff _ _
example : tests check_2593753e4812_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第十三条（节选）　收到社会团体、企业事业组织以及公民提出的立项建议后，应当通报同级有关行政主管部门。
分句条件义务
-/
def check_b8d13eb8ca14_13 : Branch := ⟨.d, "收到社会团体、企业事业组织以及公民提出的立项建议后", "", "通报同级有关行政主管部门", ""⟩
theorem rule_b8d13eb8ca14_13 (e) :
    evaluate check_b8d13eb8ca14_13 e = .opposed ↔ Violated check_b8d13eb8ca14_13 e :=
  conflict_iff _ _
example : tests check_b8d13eb8ca14_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第十五条（节选）　尚未组织专业标准化技术委员会的，应当由有关行政主管部门、科研机构、检验检测认证机构等具有相关专业高级职称的技术专家或者行业管理人员组成专家组承担起草、技术审查工作。
分句条件义务
-/
def check_b8d13eb8ca14_15 : Branch := ⟨.d, "尚未组织专业标准化技术委员会的", "", "由有关行政主管部门、科研机构、检验检测认证机构等具有相关专业高级职称的技术专家或者行业管理人员组成专家组承担起草、技术审查工作", ""⟩
theorem rule_b8d13eb8ca14_15 (e) :
    evaluate check_b8d13eb8ca14_15 e = .opposed ↔ Violated check_b8d13eb8ca14_15 e :=
  conflict_iff _ _
example : tests check_b8d13eb8ca14_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第二十八条（节选）　企业在提供产品、服务前，应当公开其执行的标准的编号和名称；
分句条件义务
-/
def check_b8d13eb8ca14_28 : Branch := ⟨.d, "企业在提供产品、服务前", "", "公开其执行的标准的编号和名称", ""⟩
theorem rule_b8d13eb8ca14_28 (e) :
    evaluate check_b8d13eb8ca14_28 e = .opposed ↔ Violated check_b8d13eb8ca14_28 e :=
  conflict_iff _ _
example : tests check_b8d13eb8ca14_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第二十六条（节选）　任何单位和个人不得侵占、损坏档案馆的馆舍和设施、设备，不得擅自改变档案馆馆舍的建筑功能和用途。
两项禁止
-/
def check_83290b3f8b79_26 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损坏档案馆的馆舍和设施、设备", "擅自改变档案馆馆舍的建筑功能和用途"⟩
theorem rule_83290b3f8b79_26 (e) :
    evaluate check_83290b3f8b79_26 e = .opposed ↔ Violated check_83290b3f8b79_26 e :=
  conflict_iff _ _
example : tests check_83290b3f8b79_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第二十六条（节选）　在林区成片造林的，应当同时配套建设森林防火设施。
分句条件义务
-/
def check_462d6246078b_26 : Branch := ⟨.d, "在林区成片造林的", "", "同时配套建设森林防火设施", ""⟩
theorem rule_462d6246078b_26 (e) :
    evaluate check_462d6246078b_26 e = .opposed ↔ Violated check_462d6246078b_26 e :=
  conflict_iff _ _
example : tests check_462d6246078b_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第二十八条（节选）　被检查单位应当积极配合，不得阻挠、妨碍。
义务与禁止
-/
def check_462d6246078b_28 : Branch := ⟨.db, "", "被检查单位", "积极配合", "阻挠、妨碍"⟩
theorem rule_462d6246078b_28 (e) :
    evaluate check_462d6246078b_28 e = .opposed ↔ Violated check_462d6246078b_28 e :=
  conflict_iff _ _
example : tests check_462d6246078b_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第四十二条（节选）　接到扑火命令的单位和个人应当按照规定时间、地点和要求投入扑救，不得推诿、拒绝。
义务与禁止
-/
def check_462d6246078b_42 : Branch := ⟨.db, "", "接到扑火命令的单位和个人", "按照规定时间、地点和要求投入扑救", "推诿、拒绝"⟩
theorem rule_462d6246078b_42 (e) :
    evaluate check_462d6246078b_42 e = .opposed ↔ Violated check_462d6246078b_42 e :=
  conflict_iff _ _
example : tests check_462d6246078b_42 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第十四条（节选）　旗县级以上人民政府发展改革行政主管部门在项目立项时，应当落实绿色建筑要求，并将绿色建筑要求纳入固定资产投资项目节能评估和审查范围。
条件下的两项义务
-/
def check_10b765ff0dd5_14 : Branch := ⟨.dd, "旗县级以上人民政府发展改革行政主管部门在项目立项时", "", "落实绿色建筑要求", "将绿色建筑要求纳入固定资产投资项目节能评估和审查范围"⟩
theorem rule_10b765ff0dd5_14 (e) :
    evaluate check_10b765ff0dd5_14 e = .opposed ↔ Violated check_10b765ff0dd5_14 e :=
  conflict_iff _ _
example : tests check_10b765ff0dd5_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第二十七条（节选）　建设单位不得要求施工单位降低民用建筑节能标准，不得擅自变更经施工图审查机构审查合格的施工图节能设计内容。
两项禁止
-/
def check_10b765ff0dd5_27 : Branch := ⟨.bb, "", "建设单位", "要求施工单位降低民用建筑节能标准", "擅自变更经施工图审查机构审查合格的施工图节能设计内容"⟩
theorem rule_10b765ff0dd5_27 (e) :
    evaluate check_10b765ff0dd5_27 e = .opposed ↔ Violated check_10b765ff0dd5_27 e :=
  conflict_iff _ _
example : tests check_10b765ff0dd5_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第四十六条（节选）　施工单位拒不改正的，监理单位应当及时报告建设单位，并向有关主管部门报告。
条件下的两项义务
-/
def check_10b765ff0dd5_46 : Branch := ⟨.dd, "施工单位拒不改正的", "监理单位", "及时报告建设单位", "向有关主管部门报告"⟩
theorem rule_10b765ff0dd5_46 (e) :
    evaluate check_10b765ff0dd5_46 e = .opposed ↔ Violated check_10b765ff0dd5_46 e :=
  conflict_iff _ _
example : tests check_10b765ff0dd5_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第十一条（节选）　涉及社会公众利益的，应当通过政府门户网站、新媒体等渠道广泛听取社会公众意见。
分句条件义务
-/
def check_0905180b55ea_11 : Branch := ⟨.d, "涉及社会公众利益的", "", "通过政府门户网站、新媒体等渠道广泛听取社会公众意见", ""⟩
theorem rule_0905180b55ea_11 (e) :
    evaluate check_0905180b55ea_11 e = .opposed ↔ Violated check_0905180b55ea_11 e :=
  conflict_iff _ _
example : tests check_0905180b55ea_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第四十二条（节选）　各级人民政府及其有关部门应当履行依法向民营经济组织作出的政策承诺和与民营经济组织订立的合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关人员更替等为由违约、毁约。
义务与禁止
-/
def check_0905180b55ea_42 : Branch := ⟨.db, "", "各级人民政府及其有关部门", "履行依法向民营经济组织作出的政策承诺和与民营经济组织订立的合同", "以行政区划调整、政府换届、机构或者职能调整以及相关人员更替等为由违约、毁约"⟩
theorem rule_0905180b55ea_42 (e) :
    evaluate check_0905180b55ea_42 e = .opposed ↔ Violated check_0905180b55ea_42 e :=
  conflict_iff _ _
example : tests check_0905180b55ea_42 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文节选
第十一条（节选）　因工程建设、城市和村庄集镇规划确需迁移的，必须报自治区气象主管机构批准；
分句条件义务
-/
def check_eb56db333575_11 : Branch := ⟨.d, "因工程建设、城市和村庄集镇规划确需迁移的", "", "报自治区气象主管机构批准", ""⟩
theorem rule_eb56db333575_11 (e) :
    evaluate check_eb56db333575_11 e = .opposed ↔ Violated check_eb56db333575_11 e :=
  conflict_iff _ _
example : tests check_eb56db333575_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文节选
第十六条（节选）　因生产建设活动确需占用、拆除水土保持设施的，应当按照同等功能予以重建或者补偿。
分句条件义务
-/
def check_5119914f213f_16 : Branch := ⟨.d, "因生产建设活动确需占用、拆除水土保持设施的", "", "按照同等功能予以重建或者补偿", ""⟩
theorem rule_5119914f213f_16 (e) :
    evaluate check_5119914f213f_16 e = .opposed ↔ Violated check_5119914f213f_16 e :=
  conflict_iff _ _
example : tests check_5119914f213f_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第二十一条（节选）　工业园区经过处理的废水排入河流、湖泊等水体的，生态环境主管部门应当在入河排污口下游设置控制断面，加强水质监测。
分句条件义务
-/
def check_1e405dbf05f4_21 : Branch := ⟨.d, "工业园区经过处理的废水排入河流、湖泊等水体的", "生态环境主管部门", "在入河排污口下游设置控制断面，加强水质监测", ""⟩
theorem rule_1e405dbf05f4_21 (e) :
    evaluate check_1e405dbf05f4_21 e = .opposed ↔ Violated check_1e405dbf05f4_21 e :=
  conflict_iff _ _
example : tests check_1e405dbf05f4_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区河湖保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
原文节选
第十三条（节选）　确需变更的，建设单位或者个人应当向水行政主管部门重新办理审批手续。
分句条件义务
-/
def check_9e9a8bd937d9_13 : Branch := ⟨.d, "确需变更的", "建设单位或者个人", "向水行政主管部门重新办理审批手续", ""⟩
theorem rule_9e9a8bd937d9_13 (e) :
    evaluate check_9e9a8bd937d9_13 e = .opposed ↔ Violated check_9e9a8bd937d9_13 e :=
  conflict_iff _ _
example : tests check_9e9a8bd937d9_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区河湖保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
原文节选
第十七条（节选）　未经审查同意的，建设单位不得开工建设。
分句条件禁止
-/
def check_9e9a8bd937d9_17 : Branch := ⟨.b, "未经审查同意的", "建设单位", "开工建设", ""⟩
theorem rule_9e9a8bd937d9_17 (e) :
    evaluate check_9e9a8bd937d9_17 e = .opposed ↔ Violated check_9e9a8bd937d9_17 e :=
  conflict_iff _ _
example : tests check_9e9a8bd937d9_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第十八条（节选）　自治区、盟市重点工程项目在选址、选线、设计、定位所需的小于或者等于1∶500比例尺的各类地形图和相关控制测量数据时，自治区人民政府、盟行政公署和设区的市人民政府测绘行政主管部门应当提供测绘成果。
分句条件义务
-/
def check_4b2772e0d3f8_18 : Branch := ⟨.d, "自治区、盟市重点工程项目在选址、选线、设计、定位所需的小于或者等于1∶500比例尺的各类地形图和相关控制测量数据时", "自治区人民政府、盟行政公署和设区的市人民政府测绘行政主管部门", "提供测绘成果", ""⟩
theorem rule_4b2772e0d3f8_18 (e) :
    evaluate check_4b2772e0d3f8_18 e = .opposed ↔ Violated check_4b2772e0d3f8_18 e :=
  conflict_iff _ _
example : tests check_4b2772e0d3f8_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第二十八条（节选）　属于基础测绘项目的，应当汇交测绘成果副本；
分句条件义务
-/
def check_4b2772e0d3f8_28 : Branch := ⟨.d, "属于基础测绘项目的", "", "汇交测绘成果副本", ""⟩
theorem rule_4b2772e0d3f8_28 (e) :
    evaluate check_4b2772e0d3f8_28 e = .opposed ↔ Violated check_4b2772e0d3f8_28 e :=
  conflict_iff _ _
example : tests check_4b2772e0d3f8_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第三十一条（节选）　确需复制、转让或者转借的，应当经提供该测绘成果的部门批准；
分句条件义务
-/
def check_4b2772e0d3f8_31 : Branch := ⟨.d, "确需复制、转让或者转借的", "", "经提供该测绘成果的部门批准", ""⟩
theorem rule_4b2772e0d3f8_31 (e) :
    evaluate check_4b2772e0d3f8_31 e = .opposed ↔ Violated check_4b2772e0d3f8_31 e :=
  conflict_iff _ _
example : tests check_4b2772e0d3f8_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第二十六条（节选）　农村牧区设有生产生活供水管网的，应当设置室外公共消火栓；
分句条件义务
-/
def check_f1006d1b24f5_26 : Branch := ⟨.d, "农村牧区设有生产生活供水管网的", "", "设置室外公共消火栓", ""⟩
theorem rule_f1006d1b24f5_26 (e) :
    evaluate check_f1006d1b24f5_26 e = .opposed ↔ Violated check_f1006d1b24f5_26 e :=
  conflict_iff _ _
example : tests check_f1006d1b24f5_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第六十一条（节选）　火灾扑灭后，发生火灾的单位和相关人员应当按照消防救援机构的要求保护现场、接受事故调查，并如实提供与火灾有关的情况。
条件下的两项义务
-/
def check_f1006d1b24f5_61 : Branch := ⟨.dd, "火灾扑灭后", "发生火灾的单位和相关人员", "按照消防救援机构的要求保护现场、接受事故调查", "如实提供与火灾有关的情况"⟩
theorem rule_f1006d1b24f5_61 (e) :
    evaluate check_f1006d1b24f5_61 e = .opposed ↔ Violated check_f1006d1b24f5_61 e :=
  conflict_iff _ _
example : tests check_f1006d1b24f5_61 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第十九条（节选）　涉及一般湿地的，应当按照管理权限征求所在地盟行政公署、设区的市人民政府、旗县级人民政府林业草原主管部门的意见。
分句条件义务
-/
def check_a1bf5b9fc344_19 : Branch := ⟨.d, "涉及一般湿地的", "", "按照管理权限征求所在地盟行政公署、设区的市人民政府、旗县级人民政府林业草原主管部门的意见", ""⟩
theorem rule_a1bf5b9fc344_19 (e) :
    evaluate check_a1bf5b9fc344_19 e = .opposed ↔ Violated check_a1bf5b9fc344_19 e :=
  conflict_iff _ _
example : tests check_a1bf5b9fc344_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第二十一条（节选）　没有条件恢复、重建的，应当按照国家和自治区有关规定缴纳湿地恢复费。
分句条件义务
-/
def check_a1bf5b9fc344_21 : Branch := ⟨.d, "没有条件恢复、重建的", "", "按照国家和自治区有关规定缴纳湿地恢复费", ""⟩
theorem rule_a1bf5b9fc344_21 (e) :
    evaluate check_a1bf5b9fc344_21 e = .opposed ↔ Violated check_a1bf5b9fc344_21 e :=
  conflict_iff _ _
example : tests check_a1bf5b9fc344_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第四十一条（节选）　有关单位和个人应当予以配合，不得拒绝、阻碍。
义务与禁止
-/
def check_a1bf5b9fc344_41 : Branch := ⟨.db, "", "有关单位和个人", "予以配合", "拒绝、阻碍"⟩
theorem rule_a1bf5b9fc344_41 (e) :
    evaluate check_a1bf5b9fc344_41 e = .opposed ↔ Violated check_a1bf5b9fc344_41 e :=
  conflict_iff _ _
example : tests check_a1bf5b9fc344_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第二十四条（节选）　任何组织或者个人不得危害煤矿矿区的电力、通信、水源、交通及其他生产设施，不得扰乱煤矿企业的生产秩序和工作秩序。
两项禁止
-/
def check_907ec407a9dd_24 : Branch := ⟨.bb, "", "任何组织或者个人", "危害煤矿矿区的电力、通信、水源、交通及其他生产设施", "扰乱煤矿企业的生产秩序和工作秩序"⟩
theorem rule_907ec407a9dd_24 (e) :
    evaluate check_907ec407a9dd_24 e = .opposed ↔ Violated check_907ec407a9dd_24 e :=
  conflict_iff _ _
example : tests check_907ec407a9dd_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第三十二条（节选）　造成他人损失的，应当依法给予补偿。
分句条件义务
-/
def check_907ec407a9dd_32 : Branch := ⟨.d, "造成他人损失的", "", "依法给予补偿", ""⟩
theorem rule_907ec407a9dd_32 (e) :
    evaluate check_907ec407a9dd_32 e = .opposed ↔ Violated check_907ec407a9dd_32 e :=
  conflict_iff _ _
example : tests check_907ec407a9dd_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第三十六条（节选）　煤矿企业停办或者关闭矿山、报废矿井前，应当按期完成矿山地质环境恢复和地质灾害治理，并接受所在地旗县级人民政府自然资源管理部门的监督检查。
条件下的两项义务
-/
def check_907ec407a9dd_36 : Branch := ⟨.dd, "煤矿企业停办或者关闭矿山、报废矿井前", "", "按期完成矿山地质环境恢复和地质灾害治理", "接受所在地旗县级人民政府自然资源管理部门的监督检查"⟩
theorem rule_907ec407a9dd_36 (e) :
    evaluate check_907ec407a9dd_36 e = .opposed ↔ Violated check_907ec407a9dd_36 e :=
  conflict_iff _ _
example : tests check_907ec407a9dd_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第三十二条（节选）　需要更名、过户、销户的，应当向燃气经营者办理变更或者销户手续，结清燃气费。
分句条件义务
-/
def check_ef5ac17367ca_32 : Branch := ⟨.d, "需要更名、过户、销户的", "", "向燃气经营者办理变更或者销户手续，结清燃气费", ""⟩
theorem rule_ef5ac17367ca_32 (e) :
    evaluate check_ef5ac17367ca_32 e = .opposed ↔ Violated check_ef5ac17367ca_32 e :=
  conflict_iff _ _
example : tests check_ef5ac17367ca_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第三十七条（节选）　抢险、抢修燃气设施时，有关单位和个人应当积极配合，不得进行阻挠或者干扰。
条件下的义务与禁止
-/
def check_ef5ac17367ca_37 : Branch := ⟨.db, "抢险、抢修燃气设施时", "有关单位和个人", "积极配合", "进行阻挠或者干扰"⟩
theorem rule_ef5ac17367ca_37 (e) :
    evaluate check_ef5ac17367ca_37 e = .opposed ↔ Violated check_ef5ac17367ca_37 e :=
  conflict_iff _ _
example : tests check_ef5ac17367ca_37 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第四十五条（节选）　燃气经营者发现地下管道燃气设施安全保护范围内进行施工的单位和个人未制定安全保护方案、有安全隐患的，应当要求施工单位暂时停止施工，并向燃气管理部门报告。
条件下的两项义务
-/
def check_ef5ac17367ca_45 : Branch := ⟨.dd, "燃气经营者发现地下管道燃气设施安全保护范围内进行施工的单位和个人未制定安全保护方案、有安全隐患的", "", "要求施工单位暂时停止施工", "向燃气管理部门报告"⟩
theorem rule_ef5ac17367ca_45 (e) :
    evaluate check_ef5ac17367ca_45 e = .opposed ↔ Violated check_ef5ac17367ca_45 e :=
  conflict_iff _ _
example : tests check_ef5ac17367ca_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第四十六条（节选）　燃气用户和物业服务人应当配合燃气经营者对燃气设施进行维护、抢修、入户安全检查等工作，不得妨碍、阻挠。
义务与禁止
-/
def check_ef5ac17367ca_46 : Branch := ⟨.db, "", "燃气用户和物业服务人", "配合燃气经营者对燃气设施进行维护、抢修、入户安全检查等工作", "妨碍、阻挠"⟩
theorem rule_ef5ac17367ca_46 (e) :
    evaluate check_ef5ac17367ca_46 e = .opposed ↔ Violated check_ef5ac17367ca_46 e :=
  conflict_iff _ _
example : tests check_ef5ac17367ca_46 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第十四条（节选）　物业管理用房、供水、供电、供热、消防等配套设施和相关场地共用不能分割的，应当划为一个物业管理区域；
分句条件义务
-/
def check_3a4804a65aff_14 : Branch := ⟨.d, "物业管理用房、供水、供电、供热、消防等配套设施和相关场地共用不能分割的", "", "划为一个物业管理区域", ""⟩
theorem rule_3a4804a65aff_14 (e) :
    evaluate check_3a4804a65aff_14 e = .opposed ↔ Violated check_3a4804a65aff_14 e :=
  conflict_iff _ _
example : tests check_3a4804a65aff_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第四十七条（节选）　前期物业服务合同终止时，物业服务人应当将有关资料移交业主委员会。
分句条件义务
-/
def check_3a4804a65aff_47 : Branch := ⟨.d, "前期物业服务合同终止时", "物业服务人", "将有关资料移交业主委员会", ""⟩
theorem rule_3a4804a65aff_47 (e) :
    evaluate check_3a4804a65aff_47 e = .opposed ↔ Violated check_3a4804a65aff_47 e :=
  conflict_iff _ _
example : tests check_3a4804a65aff_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第六十五条（节选）　建设单位在组织竣工验收时，应当通知供水、供电、供热、供气等有关专业经营单位参加；
分句条件义务
-/
def check_3a4804a65aff_65 : Branch := ⟨.d, "建设单位在组织竣工验收时", "", "通知供水、供电、供热、供气等有关专业经营单位参加", ""⟩
theorem rule_3a4804a65aff_65 (e) :
    evaluate check_3a4804a65aff_65 e = .opposed ↔ Violated check_3a4804a65aff_65 e :=
  conflict_iff _ _
example : tests check_3a4804a65aff_65 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
