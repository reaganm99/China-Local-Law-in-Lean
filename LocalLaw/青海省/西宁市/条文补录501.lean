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

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第三十条（节选）　有关专门委员会审议地方性法规案时，应当召开全体会议。
阶段义务
-/
def check_7e740532c39c_30 : Clause := .duty "有关专门委员会审议地方性法规案时" "" "召开全体会议"
theorem rule_7e740532c39c_30 (f : Key → Fact) :
    evaluate check_7e740532c39c_30 f = .opposed ↔ Opposed check_7e740532c39c_30 f :=
  opposed_iff _ _
example : probes check_7e740532c39c_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第三十二条（节选）　专门委员会之间对地方性法规案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_7e740532c39c_32 : Clause := .duty "专门委员会之间对地方性法规案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_7e740532c39c_32 (f : Key → Fact) :
    evaluate check_7e740532c39c_32 f = .opposed ↔ Opposed check_7e740532c39c_32 f :=
  opposed_iff _ _
example : probes check_7e740532c39c_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第八条（节选）　村庄规划在报送审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_162beafa22b5_8 : Clause := .duty "村庄规划在报送审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_162beafa22b5_8 (f : Key → Fact) :
    evaluate check_162beafa22b5_8 f = .opposed ↔ Opposed check_162beafa22b5_8 f :=
  opposed_iff _ _
example : probes check_162beafa22b5_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第十五条（节选）　规划行政主管部门在核发建设工程规划许可证时，应当按照规划审批的绿地率指标核实园林绿化用地面积。
阶段义务
-/
def check_1afd785b7837_15 : Clause := .duty "规划行政主管部门在核发建设工程规划许可证时" "" "按照规划审批的绿地率指标核实园林绿化用地面积"
theorem rule_1afd785b7837_15 (f : Key → Fact) :
    evaluate check_1afd785b7837_15 f = .opposed ↔ Opposed check_1afd785b7837_15 f :=
  opposed_iff _ _
example : probes check_1afd785b7837_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第十六条（节选）　设计方案确需改变时，应当报原批准机关审批。
阶段义务
-/
def check_1afd785b7837_16 : Clause := .duty "设计方案确需改变时" "" "报原批准机关审批"
theorem rule_1afd785b7837_16 (f : Key → Fact) :
    evaluate check_1afd785b7837_16 f = .opposed ↔ Opposed check_1afd785b7837_16 f :=
  opposed_iff _ _
example : probes check_1afd785b7837_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第十九条（节选）　建设项目按照基本建设程序审批时，应当有园林绿化行政主管部门参加审查附属绿化工程设计方案。
阶段义务
-/
def check_1afd785b7837_19 : Clause := .duty "建设项目按照基本建设程序审批时" "" "有园林绿化行政主管部门参加审查附属绿化工程设计方案"
theorem rule_1afd785b7837_19 (f : Key → Fact) :
    evaluate check_1afd785b7837_19 f = .opposed ↔ Opposed check_1afd785b7837_19 f :=
  opposed_iff _ _
example : probes check_1afd785b7837_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第二十二条（节选）　规划行政主管部门在核定建设项目用地位置和界线时，应当兼顾管线安全和树木生长需要。
阶段义务
-/
def check_1afd785b7837_22 : Clause := .duty "规划行政主管部门在核定建设项目用地位置和界线时" "" "兼顾管线安全和树木生长需要"
theorem rule_1afd785b7837_22 (f : Key → Fact) :
    evaluate check_1afd785b7837_22 f = .opposed ↔ Opposed check_1afd785b7837_22 f :=
  opposed_iff _ _
example : probes check_1afd785b7837_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第三十条（节选）　为保证管线的安全使用需要修剪树木时，应当按照兼顾管线安全使用、树木正常生长和景观效果的原则进行修剪。
阶段义务
-/
def check_1afd785b7837_30 : Clause := .duty "为保证管线的安全使用需要修剪树木时" "" "按照兼顾管线安全使用、树木正常生长和景观效果的原则进行修剪"
theorem rule_1afd785b7837_30 (f : Key → Fact) :
    evaluate check_1afd785b7837_30 f = .opposed ↔ Opposed check_1afd785b7837_30 f :=
  opposed_iff _ _
example : probes check_1afd785b7837_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第八条（节选）　出现重污染天气时，市、县（区）人民政府应当及时启动应急预案。
阶段义务
-/
def check_28e72d5853b2_8 : Clause := .duty "出现重污染天气时" "市、县（区）人民政府" "及时启动应急预案"
theorem rule_28e72d5853b2_8 (f : Key → Fact) :
    evaluate check_28e72d5853b2_8 f = .opposed ↔ Opposed check_28e72d5853b2_8 f :=
  opposed_iff _ _
example : probes check_28e72d5853b2_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第十七条（节选）　未经生态环境主管部门批准，不得擅自拆除或者闲置大气污染处理设施。
批准或同意等前提
-/
def check_28e72d5853b2_17 : Clause := .ban "未经生态环境主管部门批准" "" "擅自拆除或者闲置大气污染处理设施"
theorem rule_28e72d5853b2_17 (f : Key → Fact) :
    evaluate check_28e72d5853b2_17 f = .opposed ↔ Opposed check_28e72d5853b2_17 f :=
  opposed_iff _ _
example : probes check_28e72d5853b2_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第十五条（节选）　城市道路、桥涵等市政设施新建、改建、扩建时，应当坚持先地下后地上的原则。
阶段义务
-/
def check_972e51a6eb71_15 : Clause := .duty "城市道路、桥涵等市政设施新建、改建、扩建时" "" "坚持先地下后地上的原则"
theorem rule_972e51a6eb71_15 (f : Key → Fact) :
    evaluate check_972e51a6eb71_15 f = .opposed ↔ Opposed check_972e51a6eb71_15 f :=
  opposed_iff _ _
example : probes check_972e51a6eb71_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第二十三条（节选）　施工结束后，市政设施管理维护机构和养护维修单位应当及时清理现场。
阶段义务
-/
def check_972e51a6eb71_23 : Clause := .duty "施工结束后" "市政设施管理维护机构和养护维修单位" "及时清理现场"
theorem rule_972e51a6eb71_23 (f : Key → Fact) :
    evaluate check_972e51a6eb71_23 f = .opposed ↔ Opposed check_972e51a6eb71_23 f :=
  opposed_iff _ _
example : probes check_972e51a6eb71_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
原文节选
第十八条（节选）　水行政主管部门在调整或者限量使用水资源时，应当予以公告。
阶段义务
-/
def check_87d5b40165a1_18 : Clause := .duty "水行政主管部门在调整或者限量使用水资源时" "" "予以公告"
theorem rule_87d5b40165a1_18 (f : Key → Fact) :
    evaluate check_87d5b40165a1_18 f = .opposed ↔ Opposed check_87d5b40165a1_18 f :=
  opposed_iff _ _
example : probes check_87d5b40165a1_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第三十五条（节选）　重大传染病疫情发生时，市人民政府应当统筹协调医疗废物的收集、贮存、运输、处置等工作。
阶段义务
-/
def check_666ea80f18bf_35 : Clause := .duty "重大传染病疫情发生时" "市人民政府" "统筹协调医疗废物的收集、贮存、运输、处置等工作"
theorem rule_666ea80f18bf_35 (f : Key → Fact) :
    evaluate check_666ea80f18bf_35 f = .opposed ↔ Opposed check_666ea80f18bf_35 f :=
  opposed_iff _ _
example : probes check_666ea80f18bf_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第十二条（节选）　建设单位在电梯井道施工前，应当组织设计、施工、监理、电梯安装等单位进行会审。
阶段义务
-/
def check_fa6a11f072a8_12 : Clause := .duty "建设单位在电梯井道施工前" "" "组织设计、施工、监理、电梯安装等单位进行会审"
theorem rule_fa6a11f072a8_12 (f : Key → Fact) :
    evaluate check_fa6a11f072a8_12 f = .opposed ↔ Opposed check_fa6a11f072a8_12 f :=
  opposed_iff _ _
example : probes check_fa6a11f072a8_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第三十条（节选）　维护保养合同终止时，原维护保养单位应当与使用单位进行书面交接。
阶段义务
-/
def check_fa6a11f072a8_30 : Clause := .duty "维护保养合同终止时" "原维护保养单位" "与使用单位进行书面交接"
theorem rule_fa6a11f072a8_30 (f : Key → Fact) :
    evaluate check_fa6a11f072a8_30 f = .opposed ↔ Opposed check_fa6a11f072a8_30 f :=
  opposed_iff _ _
example : probes check_fa6a11f072a8_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西宁市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cfc4c1951fb7
原文节选
第六条（节选）　气象主管机构发现不合格的防雷产品后，应当书面通报市场监管部门依法处理。
阶段义务
-/
def check_c9ecac3a64b9_6 : Clause := .duty "气象主管机构发现不合格的防雷产品后" "" "书面通报市场监管部门依法处理"
theorem rule_c9ecac3a64b9_6 (f : Key → Fact) :
    evaluate check_c9ecac3a64b9_6 f = .opposed ↔ Opposed check_c9ecac3a64b9_6 f :=
  opposed_iff _ _
example : probes check_c9ecac3a64b9_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
