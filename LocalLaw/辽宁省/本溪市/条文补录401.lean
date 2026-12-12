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

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第七条（节选）　市、自治县（区）人民政府应当在本级财政预算中安排中小企业发展专项资金，并视本级财力的增长而逐步增加。
并列义务
-/
def check_3f46e00aabba_7 : Clause := .both "市、自治县（区）人民政府" "在本级财政预算中安排中小企业发展专项资金" "视本级财力的增长而逐步增加"
theorem rule_3f46e00aabba_7 (f : Key → Fact) :
    evaluate check_3f46e00aabba_7 f = .opposed ↔ Opposed check_3f46e00aabba_7 f :=
  opposed_iff _ _
example : probes check_3f46e00aabba_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第十六条（节选）　对中小企业吸纳就业符合有关规定条件的，应当给予促进就业资金支持。
条件义务
-/
def check_3f46e00aabba_16 : Clause := .duty "对中小企业吸纳就业符合有关规定条件的" "" "给予促进就业资金支持"
theorem rule_3f46e00aabba_16 (f : Key → Fact) :
    evaluate check_3f46e00aabba_16 f = .opposed ↔ Opposed check_3f46e00aabba_16 f :=
  opposed_iff _ _
example : probes check_3f46e00aabba_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8e59b4f08db
原文节选
第十二条（节选）　决定不提请市人大常委会审议的，应当向提案人作出说明。
条件义务
-/
def check_e38eebb4a9e8_12 : Clause := .duty "决定不提请市人大常委会审议的" "" "向提案人作出说明"
theorem rule_e38eebb4a9e8_12 (f : Key → Fact) :
    evaluate check_e38eebb4a9e8_12 f = .opposed ↔ Opposed check_e38eebb4a9e8_12 f :=
  opposed_iff _ _
example : probes check_e38eebb4a9e8_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第十八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_d80fd827f5dc_18 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_d80fd827f5dc_18 (f : Key → Fact) :
    evaluate check_d80fd827f5dc_18 f = .opposed ↔ Opposed check_d80fd827f5dc_18 f :=
  opposed_iff _ _
example : probes check_d80fd827f5dc_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第三十九条（节选）　地方性法规部分条文被修改或者废止的，必须公布新的法规文本。
条件义务
-/
def check_d80fd827f5dc_39 : Clause := .duty "地方性法规部分条文被修改或者废止的" "" "公布新的法规文本"
theorem rule_d80fd827f5dc_39 (f : Key → Fact) :
    evaluate check_d80fd827f5dc_39 f = .opposed ↔ Opposed check_d80fd827f5dc_39 f :=
  opposed_iff _ _
example : probes check_d80fd827f5dc_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第二十二条（节选）　因抢修对单位或个人的合法利益造成损害的，应当给予相应的赔偿。
条件义务
-/
def check_2e50890532d3_22 : Clause := .duty "因抢修对单位或个人的合法利益造成损害的" "" "给予相应的赔偿"
theorem rule_2e50890532d3_22 (f : Key → Fact) :
    evaluate check_2e50890532d3_22 f = .opposed ↔ Opposed check_2e50890532d3_22 f :=
  opposed_iff _ _
example : probes check_2e50890532d3_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第三十六条（节选）　用户搬迁、停止用水、改变用水性质或者其他原因不再使用计量水表和供水设施的，应当到供水企业办理登记手续。
条件义务
-/
def check_2e50890532d3_36 : Clause := .duty "用户搬迁、停止用水、改变用水性质或者其他原因不再使用计量水表和供水设施的" "" "到供水企业办理登记手续"
theorem rule_2e50890532d3_36 (f : Key → Fact) :
    evaluate check_2e50890532d3_36 f = .opposed ↔ Opposed check_2e50890532d3_36 f :=
  opposed_iff _ _
example : probes check_2e50890532d3_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文节选
第二十八条（节选）　热用户在规定时间内缴足当年采暖费的，供热单位应当按时供热。
条件义务
-/
def check_d01c37a854c2_28 : Clause := .duty "热用户在规定时间内缴足当年采暖费的" "供热单位" "按时供热"
theorem rule_d01c37a854c2_28 (f : Key → Fact) :
    evaluate check_d01c37a854c2_28 f = .opposed ↔ Opposed check_d01c37a854c2_28 f :=
  opposed_iff _ _
example : probes check_d01c37a854c2_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文节选
第三十二条（节选）　从事地区性综合开发建设的，应当按照环境卫生设施设置规定和设置标准配套建设环境卫生设施。
条件义务
-/
def check_706c2240a204_32 : Clause := .duty "从事地区性综合开发建设的" "" "按照环境卫生设施设置规定和设置标准配套建设环境卫生设施"
theorem rule_706c2240a204_32 (f : Key → Fact) :
    evaluate check_706c2240a204_32 f = .opposed ↔ Opposed check_706c2240a204_32 f :=
  opposed_iff _ _
example : probes check_706c2240a204_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第十七条（节选）　停车场管理单位未取得《本溪市经营性停车场许可证》的，不得收取机动车停放服务费。
条件禁止
-/
def check_e342a16ff523_17 : Clause := .ban "停车场管理单位未取得《本溪市经营性停车场许可证》的" "" "收取机动车停放服务费"
theorem rule_e342a16ff523_17 (f : Key → Fact) :
    evaluate check_e342a16ff523_17 f = .opposed ↔ Opposed check_e342a16ff523_17 f :=
  opposed_iff _ _
example : probes check_e342a16ff523_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第三十二条（节选）　举行大型活动或者其他特殊情况需要对临时停车位进行临时调整的，应当将调整情况以显著标志予以告知。
条件义务
-/
def check_e342a16ff523_32 : Clause := .duty "举行大型活动或者其他特殊情况需要对临时停车位进行临时调整的" "" "将调整情况以显著标志予以告知"
theorem rule_e342a16ff523_32 (f : Key → Fact) :
    evaluate check_e342a16ff523_32 f = .opposed ↔ Opposed check_e342a16ff523_32 f :=
  opposed_iff _ _
example : probes check_e342a16ff523_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第四十条（节选）　机动车驾驶人因过错造成停车场设施或者其他车辆损毁的，应当依法承担相应的赔偿责任。
条件义务
-/
def check_e342a16ff523_40 : Clause := .duty "机动车驾驶人因过错造成停车场设施或者其他车辆损毁的" "" "依法承担相应的赔偿责任"
theorem rule_e342a16ff523_40 (f : Key → Fact) :
    evaluate check_e342a16ff523_40 f = .opposed ↔ Opposed check_e342a16ff523_40 f :=
  opposed_iff _ _
example : probes check_e342a16ff523_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文节选
第二十条（节选）　因生产、交通等事故损坏城市道路内的花草树木及绿化设施的，责任单位或个人应当恢复原状或者依法赔偿损失。
条件义务
-/
def check_ccc165c7283c_20 : Clause := .duty "因生产、交通等事故损坏城市道路内的花草树木及绿化设施的" "责任单位或个人" "恢复原状或者依法赔偿损失"
theorem rule_ccc165c7283c_20 (f : Key → Fact) :
    evaluate check_ccc165c7283c_20 f = .opposed ↔ Opposed check_ccc165c7283c_20 f :=
  opposed_iff _ _
example : probes check_ccc165c7283c_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市太子河景区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172
原文节选
第十条（节选）　因公共利益需要调整规划开发建设的，应当按照法定程序办理审批手续。
条件义务
-/
def check_a96037fe70b4_10 : Clause := .duty "因公共利益需要调整规划开发建设的" "" "按照法定程序办理审批手续"
theorem rule_a96037fe70b4_10 (f : Key → Fact) :
    evaluate check_a96037fe70b4_10 f = .opposed ↔ Opposed check_a96037fe70b4_10 f :=
  opposed_iff _ _
example : probes check_a96037fe70b4_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市太子河景区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172
原文节选
第十七条（节选）　从事上述活动临时占用景区设施的，应当在景区管理机构规定的限期内恢复原状。
条件义务
-/
def check_a96037fe70b4_17 : Clause := .duty "从事上述活动临时占用景区设施的" "" "在景区管理机构规定的限期内恢复原状"
theorem rule_a96037fe70b4_17 (f : Key → Fact) :
    evaluate check_a96037fe70b4_17 f = .opposed ↔ Opposed check_a96037fe70b4_17 f :=
  opposed_iff _ _
example : probes check_a96037fe70b4_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第十七条（节选）　有关人民政府应急管理部门和有关部门应当通过相关信息系统实现信息共享，并进行监管检查。
并列义务
-/
def check_65ffe5cd980a_17 : Clause := .both "有关人民政府应急管理部门和有关部门" "通过相关信息系统实现信息共享" "进行监管检查"
theorem rule_65ffe5cd980a_17 (f : Key → Fact) :
    evaluate check_65ffe5cd980a_17 f = .opposed ↔ Opposed check_65ffe5cd980a_17 f :=
  opposed_iff _ _
example : probes check_65ffe5cd980a_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第二十四条（节选）　安全生产监督管理部门或者有关部门接到报告或举报的，应当及时调查处理。
条件义务
-/
def check_65ffe5cd980a_24 : Clause := .duty "安全生产监督管理部门或者有关部门接到报告或举报的" "" "及时调查处理"
theorem rule_65ffe5cd980a_24 (f : Key → Fact) :
    evaluate check_65ffe5cd980a_24 f = .opposed ↔ Opposed check_65ffe5cd980a_24 f :=
  opposed_iff _ _
example : probes check_65ffe5cd980a_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第三十一条（节选）　因特殊情况不能及时垫付的，医疗机构不得拒绝救治。
条件禁止
-/
def check_65ffe5cd980a_31 : Clause := .ban "因特殊情况不能及时垫付的" "医疗机构" "拒绝救治"
theorem rule_65ffe5cd980a_31 (f : Key → Fact) :
    evaluate check_65ffe5cd980a_31 f = .opposed ↔ Opposed check_65ffe5cd980a_31 f :=
  opposed_iff _ _
example : probes check_65ffe5cd980a_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第八条（节选）　具备管线综合建设条件的，应当实施地下管线综合管廊或地下管线综合管沟建设。
条件义务
-/
def check_e302e78354fc_8 : Clause := .duty "具备管线综合建设条件的" "" "实施地下管线综合管廊或地下管线综合管沟建设"
theorem rule_e302e78354fc_8 (f : Key → Fact) :
    evaluate check_e302e78354fc_8 f = .opposed ↔ Opposed check_e302e78354fc_8 f :=
  opposed_iff _ _
example : probes check_e302e78354fc_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第二十条（节选）　管线的产权单位应当对依附桥梁、隧道架设的管线进行定期检查，并承担相关安全责任。
并列义务
-/
def check_e302e78354fc_20 : Clause := .both "管线的产权单位" "对依附桥梁、隧道架设的管线进行定期检查" "承担相关安全责任"
theorem rule_e302e78354fc_20 (f : Key → Fact) :
    evaluate check_e302e78354fc_20 f = .opposed ↔ Opposed check_e302e78354fc_20 f :=
  opposed_iff _ _
example : probes check_e302e78354fc_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第二十二条（节选）　因工程建设需要挖掘城市道路的，应当在每年的3月1日前向市政设施行政主管部门申报当年施工计划。
条件义务
-/
def check_e302e78354fc_22 : Clause := .duty "因工程建设需要挖掘城市道路的" "" "在每年的3月1日前向市政设施行政主管部门申报当年施工计划"
theorem rule_e302e78354fc_22 (f : Key → Fact) :
    evaluate check_e302e78354fc_22 f = .opposed ↔ Opposed check_e302e78354fc_22 f :=
  opposed_iff _ _
example : probes check_e302e78354fc_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第二十四条（节选）　挖掘沥青混凝土路面或者水泥混凝土路面的，应当使用路面切割机整齐切割沟槽边线。
条件义务
-/
def check_e302e78354fc_24 : Clause := .duty "挖掘沥青混凝土路面或者水泥混凝土路面的" "" "使用路面切割机整齐切割沟槽边线"
theorem rule_e302e78354fc_24 (f : Key → Fact) :
    evaluate check_e302e78354fc_24 f = .opposed ↔ Opposed check_e302e78354fc_24 f :=
  opposed_iff _ _
example : probes check_e302e78354fc_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第二十七条（节选）　关闭公共停车场或者改变公共停车场用途的，必须经市政设施行政主管部门批准。
条件义务
-/
def check_e302e78354fc_27 : Clause := .duty "关闭公共停车场或者改变公共停车场用途的" "" "经市政设施行政主管部门批准"
theorem rule_e302e78354fc_27 (f : Key → Fact) :
    evaluate check_e302e78354fc_27 f = .opposed ↔ Opposed check_e302e78354fc_27 f :=
  opposed_iff _ _
example : probes check_e302e78354fc_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第四十八条（节选）　因市政设施管理、养护、维修失职造成人身伤害、财产损失、环境污染的，有关责任单位应当承担赔偿责任。
条件义务
-/
def check_e302e78354fc_48 : Clause := .duty "因市政设施管理、养护、维修失职造成人身伤害、财产损失、环境污染的" "有关责任单位" "承担赔偿责任"
theorem rule_e302e78354fc_48 (f : Key → Fact) :
    evaluate check_e302e78354fc_48 f = .opposed ↔ Opposed check_e302e78354fc_48 f :=
  opposed_iff _ _
example : probes check_e302e78354fc_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
原文节选
第二十条（节选）　国家机关、企业事业单位、社会团体应当将文明行为规范纳入本单位职业规范要求，并将文明行为培训纳入本单位入职培训、岗位培训内容。
并列义务
-/
def check_757fea11c5aa_20 : Clause := .both "国家机关、企业事业单位、社会团体" "将文明行为规范纳入本单位职业规范要求" "将文明行为培训纳入本单位入职培训、岗位培训内容"
theorem rule_757fea11c5aa_20 (f : Key → Fact) :
    evaluate check_757fea11c5aa_20 f = .opposed ↔ Opposed check_757fea11c5aa_20 f :=
  opposed_iff _ _
example : probes check_757fea11c5aa_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第二十三条（节选）　需要长期存放的，应当书面说明理由。
条件义务
-/
def check_8e4aec44149c_23 : Clause := .duty "需要长期存放的" "" "书面说明理由"
theorem rule_8e4aec44149c_23 (f : Key → Fact) :
    evaluate check_8e4aec44149c_23 f = .opposed ↔ Opposed check_8e4aec44149c_23 f :=
  opposed_iff _ _
example : probes check_8e4aec44149c_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第二十九条（节选）　信仰宗教的公民在殡仪活动中举行宗教仪式的，必须在县以上人民政府指定的宗教活动场所内进行。
条件义务
-/
def check_8e4aec44149c_29 : Clause := .duty "信仰宗教的公民在殡仪活动中举行宗教仪式的" "" "在县以上人民政府指定的宗教活动场所内进行"
theorem rule_8e4aec44149c_29 (f : Key → Fact) :
    evaluate check_8e4aec44149c_29 f = .opposed ↔ Opposed check_8e4aec44149c_29 f :=
  opposed_iff _ _
example : probes check_8e4aec44149c_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第三十一条（节选）　未经批准和登记注册的，任何单位和个人不得从事殡葬服务业务。
条件禁止
-/
def check_8e4aec44149c_31 : Clause := .ban "未经批准和登记注册的" "任何单位和个人" "从事殡葬服务业务"
theorem rule_8e4aec44149c_31 (f : Key → Fact) :
    evaluate check_8e4aec44149c_31 f = .opposed ↔ Opposed check_8e4aec44149c_31 f :=
  opposed_iff _ _
example : probes check_8e4aec44149c_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e4d7f1b7011cd
原文节选
第十一条（节选）　勘察、设计、施工、监理、质量检测单位应当在其资质许可范围内承揽业务，并对水利工程建设的质量负责。
并列义务
-/
def check_7c9f19a6f197_11 : Clause := .both "勘察、设计、施工、监理、质量检测单位" "在其资质许可范围内承揽业务" "对水利工程建设的质量负责"
theorem rule_7c9f19a6f197_11 (f : Key → Fact) :
    evaluate check_7c9f19a6f197_11 f = .opposed ↔ Opposed check_7c9f19a6f197_11 f :=
  opposed_iff _ _
example : probes check_7c9f19a6f197_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第二十条（节选）　排放水污染物的种类、数量和浓度出现异常变化的，应当及时向环境保护行政主管部门报告。
条件义务
-/
def check_cc71a3922a2c_20 : Clause := .duty "排放水污染物的种类、数量和浓度出现异常变化的" "" "及时向环境保护行政主管部门报告"
theorem rule_cc71a3922a2c_20 (f : Key → Fact) :
    evaluate check_cc71a3922a2c_20 f = .opposed ↔ Opposed check_cc71a3922a2c_20 f :=
  opposed_iff _ _
example : probes check_cc71a3922a2c_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第三十条（节选）　饮用水水源受到污染的，环境保护行政主管部门应当依法及时向社会和流域下游地区发布有关饮用水水源污染状况、应急措施和恢复供水的信息。
条件义务
-/
def check_cc71a3922a2c_30 : Clause := .duty "饮用水水源受到污染的" "环境保护行政主管部门" "依法及时向社会和流域下游地区发布有关饮用水水源污染状况、应急措施和恢复供水的信息"
theorem rule_cc71a3922a2c_30 (f : Key → Fact) :
    evaluate check_cc71a3922a2c_30 f = .opposed ↔ Opposed check_cc71a3922a2c_30 f :=
  opposed_iff _ _
example : probes check_cc71a3922a2c_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第四十四条（节选）　水产养殖排水直接排入地表水体的，应当达到收纳水体水环境功能区的要求。
条件义务
-/
def check_cc71a3922a2c_44 : Clause := .duty "水产养殖排水直接排入地表水体的" "" "达到收纳水体水环境功能区的要求"
theorem rule_cc71a3922a2c_44 (f : Key → Fact) :
    evaluate check_cc71a3922a2c_44 f = .opposed ↔ Opposed check_cc71a3922a2c_44 f :=
  opposed_iff _ _
example : probes check_cc71a3922a2c_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第十五条（节选）　住宅工程未经竣工验收或验收不合格的，不得交付使用。
条件禁止
-/
def check_aebbb4524b01_15 : Clause := .ban "住宅工程未经竣工验收或验收不合格的" "" "交付使用"
theorem rule_aebbb4524b01_15 (f : Key → Fact) :
    evaluate check_aebbb4524b01_15 f = .opposed ↔ Opposed check_aebbb4524b01_15 f :=
  opposed_iff _ _
example : probes check_aebbb4524b01_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第三十七条（节选）　无正当理由逾期交费的，应当按物业服务合同约定交纳滞纳金。
条件义务
-/
def check_aebbb4524b01_37 : Clause := .duty "无正当理由逾期交费的" "" "按物业服务合同约定交纳滞纳金"
theorem rule_aebbb4524b01_37 (f : Key → Fact) :
    evaluate check_aebbb4524b01_37 f = .opposed ↔ Opposed check_aebbb4524b01_37 f :=
  opposed_iff _ _
example : probes check_aebbb4524b01_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第九条（节选）　已有的生活垃圾收集设施不符合生活垃圾分类标准的，应当予以改造。
条件义务
-/
def check_b347e2929cd9_9 : Clause := .duty "已有的生活垃圾收集设施不符合生活垃圾分类标准的" "" "予以改造"
theorem rule_b347e2929cd9_9 (f : Key → Fact) :
    evaluate check_b347e2929cd9_9 f = .opposed ↔ Opposed check_b347e2929cd9_9 f :=
  opposed_iff _ _
example : probes check_b347e2929cd9_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第二十六条（节选）　快递企业在本市开展经营活动的，应当使用电子运单和环保箱（袋）、环保胶带等环保包装。
条件义务
-/
def check_b347e2929cd9_26 : Clause := .duty "快递企业在本市开展经营活动的" "" "使用电子运单和环保箱（袋）、环保胶带等环保包装"
theorem rule_b347e2929cd9_26 (f : Key → Fact) :
    evaluate check_b347e2929cd9_26 f = .opposed ↔ Opposed check_b347e2929cd9_26 f :=
  opposed_iff _ _
example : probes check_b347e2929cd9_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文节选
第十条（节选）　单位和个人提供红色资源线索的，红色资源保护传承有关部门应当按照职责分工及时组织调查。
条件义务
-/
def check_1358dffe842e_10 : Clause := .duty "单位和个人提供红色资源线索的" "红色资源保护传承有关部门" "按照职责分工及时组织调查"
theorem rule_1358dffe842e_10 (f : Key → Fact) :
    evaluate check_1358dffe842e_10 f = .opposed ↔ Opposed check_1358dffe842e_10 f :=
  opposed_iff _ _
example : probes check_1358dffe842e_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
