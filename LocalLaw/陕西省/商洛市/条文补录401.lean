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

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第二十二条（节选）　业主代表因故不能参加业主大会会议的，其所代表的业主应当另外推选一名业主代表出席业主大会会议。
条件义务
-/
def check_fce4f4cb8ec2_22 : Clause := .duty "业主代表因故不能参加业主大会会议的" "其所代表的业主" "另外推选一名业主代表出席业主大会会议"
theorem rule_fce4f4cb8ec2_22 (f : Key → Fact) :
    evaluate check_fce4f4cb8ec2_22 f = .opposed ↔ Opposed check_fce4f4cb8ec2_22 f :=
  opposed_iff _ _
example : probes check_fce4f4cb8ec2_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第四十六条（节选）　因维护保养不当等原因导致消防、电梯等共有设施设备无法正常使用的，原物业服务企业应当依法承担相应的法律责任。
条件义务
-/
def check_fce4f4cb8ec2_46 : Clause := .duty "因维护保养不当等原因导致消防、电梯等共有设施设备无法正常使用的" "原物业服务企业" "依法承担相应的法律责任"
theorem rule_fce4f4cb8ec2_46 (f : Key → Fact) :
    evaluate check_fce4f4cb8ec2_46 f = .opposed ↔ Opposed check_fce4f4cb8ec2_46 f :=
  opposed_iff _ _
example : probes check_fce4f4cb8ec2_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第六十一条（节选）　业主对机动车辆停放有保管要求的，应当与物业服务企业另行签订保管服务合同。
条件义务
-/
def check_fce4f4cb8ec2_61 : Clause := .duty "业主对机动车辆停放有保管要求的" "" "与物业服务企业另行签订保管服务合同"
theorem rule_fce4f4cb8ec2_61 (f : Key → Fact) :
    evaluate check_fce4f4cb8ec2_61 f = .opposed ↔ Opposed check_fce4f4cb8ec2_61 f :=
  opposed_iff _ _
example : probes check_fce4f4cb8ec2_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第六十五条（节选）　业主违反房屋装饰装修规定、管理规约（临时管理规约）的，物业服务企业应当予以劝阻制止。
条件义务
-/
def check_fce4f4cb8ec2_65 : Clause := .duty "业主违反房屋装饰装修规定、管理规约（临时管理规约）的" "物业服务企业" "予以劝阻制止"
theorem rule_fce4f4cb8ec2_65 (f : Key → Fact) :
    evaluate check_fce4f4cb8ec2_65 f = .opposed ↔ Opposed check_fce4f4cb8ec2_65 f :=
  opposed_iff _ _
example : probes check_fce4f4cb8ec2_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第六十六条（节选）　因相关业主、物业使用人阻挠维修养护造成其他业主、物业使用人财产损失的，应当承担赔偿责任。
条件义务
-/
def check_fce4f4cb8ec2_66 : Clause := .duty "因相关业主、物业使用人阻挠维修养护造成其他业主、物业使用人财产损失的" "" "承担赔偿责任"
theorem rule_fce4f4cb8ec2_66 (f : Key → Fact) :
    evaluate check_fce4f4cb8ec2_66 f = .opposed ↔ Opposed check_fce4f4cb8ec2_66 f :=
  opposed_iff _ _
example : probes check_fce4f4cb8ec2_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第六十七条（节选）　利用物业共用部位、共用设施设备设置广告和进行其他经营性活动的，应当经业主共同决定。
条件义务
-/
def check_fce4f4cb8ec2_67 : Clause := .duty "利用物业共用部位、共用设施设备设置广告和进行其他经营性活动的" "" "经业主共同决定"
theorem rule_fce4f4cb8ec2_67 (f : Key → Fact) :
    evaluate check_fce4f4cb8ec2_67 f = .opposed ↔ Opposed check_fce4f4cb8ec2_67 f :=
  opposed_iff _ _
example : probes check_fce4f4cb8ec2_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文节选
第二十三条（节选）　养犬人认领其犬只的，应当承担犬只在收容救助场所产生的费用。
条件义务
-/
def check_2c9f7054c36e_23 : Clause := .duty "养犬人认领其犬只的" "" "承担犬只在收容救助场所产生的费用"
theorem rule_2c9f7054c36e_23 (f : Key → Fact) :
    evaluate check_2c9f7054c36e_23 f = .opposed ↔ Opposed check_2c9f7054c36e_23 f :=
  opposed_iff _ _
example : probes check_2c9f7054c36e_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第二十二条（节选）　不列入会议议程的，应当向常务委员会报告或者向提案人说明。
条件义务
-/
def check_00137d7bc0d4_22 : Clause := .duty "不列入会议议程的" "" "向常务委员会报告或者向提案人说明"
theorem rule_00137d7bc0d4_22 (f : Key → Fact) :
    evaluate check_00137d7bc0d4_22 f = .opposed ↔ Opposed check_00137d7bc0d4_22 f :=
  opposed_iff _ _
example : probes check_00137d7bc0d4_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第三十条（节选）　对意见没有采纳的，应当向常务委员会组成人员和有关方面作出说明。
条件义务
-/
def check_00137d7bc0d4_30 : Clause := .duty "对意见没有采纳的" "" "向常务委员会组成人员和有关方面作出说明"
theorem rule_00137d7bc0d4_30 (f : Key → Fact) :
    evaluate check_00137d7bc0d4_30 f = .opposed ↔ Opposed check_00137d7bc0d4_30 f :=
  opposed_iff _ _
example : probes check_00137d7bc0d4_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第六十七条（节选）　市人民政府或者有关部门未能在期限内做出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_00137d7bc0d4_67 : Clause := .duty "市人民政府或者有关部门未能在期限内做出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_00137d7bc0d4_67 (f : Key → Fact) :
    evaluate check_00137d7bc0d4_67 f = .opposed ↔ Opposed check_00137d7bc0d4_67 f :=
  opposed_iff _ _
example : probes check_00137d7bc0d4_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文节选
第二十六条（节选）　因城市建设需要临时封堵排水管道或者改变排水流向的，建设单位应当在施工前与排水设施运营维护单位确定排水施工方案。
条件义务
-/
def check_25738959af5e_26 : Clause := .duty "因城市建设需要临时封堵排水管道或者改变排水流向的" "建设单位" "在施工前与排水设施运营维护单位确定排水施工方案"
theorem rule_25738959af5e_26 (f : Key → Fact) :
    evaluate check_25738959af5e_26 f = .opposed ↔ Opposed check_25738959af5e_26 f :=
  opposed_iff _ _
example : probes check_25738959af5e_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第二十六条（节选）　可燃性气体回收利用装置不能正常作业的，应当及时修复或者更新。
条件义务
-/
def check_b5e6b62656eb_26 : Clause := .duty "可燃性气体回收利用装置不能正常作业的" "" "及时修复或者更新"
theorem rule_b5e6b62656eb_26 (f : Key → Fact) :
    evaluate check_b5e6b62656eb_26 f = .opposed ↔ Opposed check_b5e6b62656eb_26 f :=
  opposed_iff _ _
example : probes check_b5e6b62656eb_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第三十条（节选）　未经检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_b5e6b62656eb_30 : Clause := .ban "未经检验合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_b5e6b62656eb_30 (f : Key → Fact) :
    evaluate check_b5e6b62656eb_30 f = .opposed ↔ Opposed check_b5e6b62656eb_30 f :=
  opposed_iff _ _
example : probes check_b5e6b62656eb_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第五十一条（节选）　生态环境主管部门应当及时对突发环境污染事件产生的大气污染物进行监测，并向社会公布监测信息。
并列义务
-/
def check_b5e6b62656eb_51 : Clause := .both "生态环境主管部门" "及时对突发环境污染事件产生的大气污染物进行监测" "向社会公布监测信息"
theorem rule_b5e6b62656eb_51 (f : Key → Fact) :
    evaluate check_b5e6b62656eb_51 f = .opposed ↔ Opposed check_b5e6b62656eb_51 f :=
  opposed_iff _ _
example : probes check_b5e6b62656eb_51 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文节选
第十条（节选）　勘察、设计单位应当按照海绵城市技术标准和规范开展勘察、设计，并对勘察、设计质量负责。
并列义务
-/
def check_1b6df95c55ff_10 : Clause := .both "勘察、设计单位" "按照海绵城市技术标准和规范开展勘察、设计" "对勘察、设计质量负责"
theorem rule_1b6df95c55ff_10 (f : Key → Fact) :
    evaluate check_1b6df95c55ff_10 f = .opposed ↔ Opposed check_1b6df95c55ff_10 f :=
  opposed_iff _ _
example : probes check_1b6df95c55ff_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《商洛市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada5a687fd1
原文节选
第五条（节选）　住房与城乡建设部门应当督促建设、施工等单位遵守烟花爆竹燃放管理规定，并督促物业服务企业做好服务区域烟花爆竹燃放管理以及违反规定燃放烟花爆竹的劝阻和报告工作。
并列义务
-/
def check_9c05a0e62d30_5 : Clause := .both "住房与城乡建设部门" "督促建设、施工等单位遵守烟花爆竹燃放管理规定" "督促物业服务企业做好服务区域烟花爆竹燃放管理以及违反规定燃放烟花爆竹的劝阻和报告工作"
theorem rule_9c05a0e62d30_5 (f : Key → Fact) :
    evaluate check_9c05a0e62d30_5 f = .opposed ↔ Opposed check_9c05a0e62d30_5 f :=
  opposed_iff _ _
example : probes check_9c05a0e62d30_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《商洛市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada5a687fd1
原文节选
第十五条（节选）　查证属实的，应当给予奖励。
条件义务
-/
def check_9c05a0e62d30_15 : Clause := .duty "查证属实的" "" "给予奖励"
theorem rule_9c05a0e62d30_15 (f : Key → Fact) :
    evaluate check_9c05a0e62d30_15 f = .opposed ↔ Opposed check_9c05a0e62d30_15 f :=
  opposed_iff _ _
example : probes check_9c05a0e62d30_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文节选
第十条（节选）　公民、法人和其他组织建议或者申请列入非物质文化遗产代表性项目名录的，应当向项目所在地的县（区）文化主管部门提出。
条件义务
-/
def check_3a9cfdb4771e_10 : Clause := .duty "公民、法人和其他组织建议或者申请列入非物质文化遗产代表性项目名录的" "" "向项目所在地的县（区）文化主管部门提出"
theorem rule_3a9cfdb4771e_10 (f : Key → Fact) :
    evaluate check_3a9cfdb4771e_10 f = .opposed ↔ Opposed check_3a9cfdb4771e_10 f :=
  opposed_iff _ _
example : probes check_3a9cfdb4771e_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文节选
第十六条（节选）　市、县（区）人民政府及其有关部门应当鼓励、支持非物质文化遗产代表性项目保护单位和代表性传承人通过注册商标等形式保护其合法权益，并为其提供便利条件。
并列义务
-/
def check_3a9cfdb4771e_16 : Clause := .both "市、县（区）人民政府及其有关部门" "鼓励、支持非物质文化遗产代表性项目保护单位和代表性传承人通过注册商标等形式保护其合法权益" "为其提供便利条件"
theorem rule_3a9cfdb4771e_16 (f : Key → Fact) :
    evaluate check_3a9cfdb4771e_16 f = .opposed ↔ Opposed check_3a9cfdb4771e_16 f :=
  opposed_iff _ _
example : probes check_3a9cfdb4771e_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
