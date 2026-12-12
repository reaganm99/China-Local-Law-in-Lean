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

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第四十三条（节选）　发生自然灾害、恶劣气象条件或者发生运营安全事故以及其他突发事件时，相关行政管理部门和轨道交通企业应当及时启动应急预案进行处置。
阶段义务
-/
def check_a0188ff8101d_43 : Clause := .duty "发生自然灾害、恶劣气象条件或者发生运营安全事故以及其他突发事件时" "相关行政管理部门和轨道交通企业" "及时启动应急预案进行处置"
theorem rule_a0188ff8101d_43 (f : Key → Fact) :
    evaluate check_a0188ff8101d_43 f = .opposed ↔ Opposed check_a0188ff8101d_43 f :=
  opposed_iff _ _
example : probes check_a0188ff8101d_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第三十七条（节选）　机动车乘坐人在配有安全带的座位就座时，应当使用安全带。
阶段义务
-/
def check_6554fedcb342_37 : Clause := .duty "机动车乘坐人在配有安全带的座位就座时" "" "使用安全带"
theorem rule_6554fedcb342_37 (f : Key → Fact) :
    evaluate check_6554fedcb342_37 f = .opposed ↔ Opposed check_6554fedcb342_37 f :=
  opposed_iff _ _
example : probes check_6554fedcb342_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第五十五条（节选）　公安机关在完成车辆登记和驾驶证核发等相关行政程序时，应当对车辆所有人、机动车驾驶人进行道路交通安全法律、法规的教育。
阶段义务
-/
def check_6554fedcb342_55 : Clause := .duty "公安机关在完成车辆登记和驾驶证核发等相关行政程序时" "" "对车辆所有人、机动车驾驶人进行道路交通安全法律、法规的教育"
theorem rule_6554fedcb342_55 (f : Key → Fact) :
    evaluate check_6554fedcb342_55 f = .opposed ↔ Opposed check_6554fedcb342_55 f :=
  opposed_iff _ _
example : probes check_6554fedcb342_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第六十二条（节选）　机动车驾驶培训机构在开展培训过程中，应当加强对教练员、学员的交通安全教育。
阶段义务
-/
def check_6554fedcb342_62 : Clause := .duty "机动车驾驶培训机构在开展培训过程中" "" "加强对教练员、学员的交通安全教育"
theorem rule_6554fedcb342_62 (f : Key → Fact) :
    evaluate check_6554fedcb342_62 f = .opposed ↔ Opposed check_6554fedcb342_62 f :=
  opposed_iff _ _
example : probes check_6554fedcb342_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第三十条（节选）　市和区规划行政管理部门及建设行政管理部门在审查客运站、货运站、公共停车场（库）建设工程的规划方案和初步设计方案时，应当分别征求市交通行政管理部门和区交通行政管理部门意见。
阶段义务
-/
def check_2306ce51d710_30 : Clause := .duty "市和区规划行政管理部门及建设行政管理部门在审查客运站、货运站、公共停车场（库）建设工程的规划方案和初步设计方案时" "" "分别征求市交通行政管理部门和区交通行政管理部门意见"
theorem rule_2306ce51d710_30 (f : Key → Fact) :
    evaluate check_2306ce51d710_30 f = .opposed ↔ Opposed check_2306ce51d710_30 f :=
  opposed_iff _ _
example : probes check_2306ce51d710_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
原文节选
第十七条（节选）　接受单位收到接受遗体的通知后，应当依据捐献人的捐献卡以及殡葬许可证明及时接受遗体。
阶段义务
-/
def check_ab8a3b0368e8_17 : Clause := .duty "接受单位收到接受遗体的通知后" "" "依据捐献人的捐献卡以及殡葬许可证明及时接受遗体"
theorem rule_ab8a3b0368e8_17 (f : Key → Fact) :
    evaluate check_ab8a3b0368e8_17 f = .opposed ↔ Opposed check_ab8a3b0368e8_17 f :=
  opposed_iff _ _
example : probes check_ab8a3b0368e8_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
原文节选
第十八条（节选）　在接受、运送捐献遗体时，物业管理、交通等有关部门应当提供方便。
阶段义务
-/
def check_ab8a3b0368e8_18 : Clause := .duty "在接受、运送捐献遗体时" "物业管理、交通等有关部门" "提供方便"
theorem rule_ab8a3b0368e8_18 (f : Key → Fact) :
    evaluate check_ab8a3b0368e8_18 f = .opposed ↔ Opposed check_ab8a3b0368e8_18 f :=
  opposed_iff _ _
example : probes check_ab8a3b0368e8_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第二十六条（节选）　建设单位在地下公共工程的施工图设计和施工过程中，应当落实防汛影响专项论证报告及其审查意见中提出的预防和减轻防汛安全影响的对策和措施。
阶段义务
-/
def check_80cb2a349fed_26 : Clause := .duty "建设单位在地下公共工程的施工图设计和施工过程中" "" "落实防汛影响专项论证报告及其审查意见中提出的预防和减轻防汛安全影响的对策和措施"
theorem rule_80cb2a349fed_26 (f : Key → Fact) :
    evaluate check_80cb2a349fed_26 f = .opposed ↔ Opposed check_80cb2a349fed_26 f :=
  opposed_iff _ _
example : probes check_80cb2a349fed_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第三十三条（节选）　市出版主管部门或者区主管音像制品的部门的检查人员对音像制品经营活动进行检查时，应当出示行政执法证件。
阶段义务
-/
def check_1b77d9107148_33 : Clause := .duty "市出版主管部门或者区主管音像制品的部门的检查人员对音像制品经营活动进行检查时" "" "出示行政执法证件"
theorem rule_1b77d9107148_33 (f : Key → Fact) :
    evaluate check_1b77d9107148_33 f = .opposed ↔ Opposed check_1b77d9107148_33 f :=
  opposed_iff _ _
example : probes check_1b77d9107148_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第五十条（节选）　市、区人大财经委等有关专门委员会在对本级政府预算草案初步方案、预算调整初步方案、决算草案进行初步审查或者对政府债务开展专题审议时，政府相关部门负责人应当按有关规定到会听取意见、回答询问。
阶段义务
-/
def check_9b22b1f1488f_50 : Clause := .duty "市、区人大财经委等有关专门委员会在对本级政府预算草案初步方案、预算调整初步方案、决算草案进行初步审查或者对政府债务开展专题审议时" "政府相关部门负责人" "按有关规定到会听取意见、回答询问"
theorem rule_9b22b1f1488f_50 (f : Key → Fact) :
    evaluate check_9b22b1f1488f_50 f = .opposed ↔ Opposed check_9b22b1f1488f_50 f :=
  opposed_iff _ _
example : probes check_9b22b1f1488f_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第二十二条（节选）　市编制、教育、人力资源社会保障等部门在科学核定并动态调整地方公办高校的人员编制时，应当听取高等学校的意见。
阶段义务
-/
def check_5afeaa5b644d_22 : Clause := .duty "市编制、教育、人力资源社会保障等部门在科学核定并动态调整地方公办高校的人员编制时" "" "听取高等学校的意见"
theorem rule_5afeaa5b644d_22 (f : Key → Fact) :
    evaluate check_5afeaa5b644d_22 f = .opposed ↔ Opposed check_5afeaa5b644d_22 f :=
  opposed_iff _ _
example : probes check_5afeaa5b644d_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第四十九条（节选）　镇人民政府、街道办事处以及相关部门接到报告后，应当依法予以处理。
阶段义务
-/
def check_4eb9d9312d05_49 : Clause := .duty "镇人民政府、街道办事处以及相关部门接到报告后" "" "依法予以处理"
theorem rule_4eb9d9312d05_49 (f : Key → Fact) :
    evaluate check_4eb9d9312d05_49 f = .opposed ↔ Opposed check_4eb9d9312d05_49 f :=
  opposed_iff _ _
example : probes check_4eb9d9312d05_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第二十二条（节选）　收货人或者其代理人在接到货物抵港通知后，应当及时办理货物接收手续。
阶段义务
-/
def check_f3a39d0f87f2_22 : Clause := .duty "收货人或者其代理人在接到货物抵港通知后" "" "及时办理货物接收手续"
theorem rule_f3a39d0f87f2_22 (f : Key → Fact) :
    evaluate check_f3a39d0f87f2_22 f = .opposed ↔ Opposed check_f3a39d0f87f2_22 f :=
  opposed_iff _ _
example : probes check_f3a39d0f87f2_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
