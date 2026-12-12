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

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第八条（节选）　年度立法计划正式确定前，应当与省人民代表大会常务委员会法制工作机构和有关工作机构沟通并征求意见。
阶段义务
-/
def check_a7ab5fc4ae73_8 : Clause := .duty "年度立法计划正式确定前" "" "与省人民代表大会常务委员会法制工作机构和有关工作机构沟通并征求意见"
theorem rule_a7ab5fc4ae73_8 (f : Key → Fact) :
    evaluate check_a7ab5fc4ae73_8 f = .opposed ↔ Opposed check_a7ab5fc4ae73_8 f :=
  opposed_iff _ _
example : probes check_a7ab5fc4ae73_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第十条（节选）　提出立法建议项目时，应当送交立法项目建议书。
阶段义务
-/
def check_a7ab5fc4ae73_10 : Clause := .duty "提出立法建议项目时" "" "送交立法项目建议书"
theorem rule_a7ab5fc4ae73_10 (f : Key → Fact) :
    evaluate check_a7ab5fc4ae73_10 f = .opposed ↔ Opposed check_a7ab5fc4ae73_10 f :=
  opposed_iff _ _
example : probes check_a7ab5fc4ae73_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第十九条（节选）　法规草案起草任务完成后，起草单位应当将法规草案送审稿、说明和参考资料分别送市人民代表大会常务委员会有关工作机构和法制工作机构征求意见。
阶段义务
-/
def check_a7ab5fc4ae73_19 : Clause := .duty "法规草案起草任务完成后" "起草单位" "将法规草案送审稿、说明和参考资料分别送市人民代表大会常务委员会有关工作机构和法制工作机构征求意见"
theorem rule_a7ab5fc4ae73_19 (f : Key → Fact) :
    evaluate check_a7ab5fc4ae73_19 f = .opposed ↔ Opposed check_a7ab5fc4ae73_19 f :=
  opposed_iff _ _
example : probes check_a7ab5fc4ae73_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第十五条（节选）　在洪涝、大风、沙尘、雨雪等自然灾害和其他特殊情况发生后，责任人应当协助相关部门及时清理责任区的垃圾、积尘、积水和积雪。
阶段义务
-/
def check_70b5883bd33c_15 : Clause := .duty "在洪涝、大风、沙尘、雨雪等自然灾害和其他特殊情况发生后" "责任人" "协助相关部门及时清理责任区的垃圾、积尘、积水和积雪"
theorem rule_70b5883bd33c_15 (f : Key → Fact) :
    evaluate check_70b5883bd33c_15 f = .opposed ↔ Opposed check_70b5883bd33c_15 f :=
  opposed_iff _ _
example : probes check_70b5883bd33c_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第十七条（节选）　未经城乡规划行政主管部门批准，不得擅自改变临街建（构）筑物的形态、色彩、风貌。
批准或同意等前提
-/
def check_70b5883bd33c_17 : Clause := .ban "未经城乡规划行政主管部门批准" "" "擅自改变临街建（构）筑物的形态、色彩、风貌"
theorem rule_70b5883bd33c_17 (f : Key → Fact) :
    evaluate check_70b5883bd33c_17 f = .opposed ↔ Opposed check_70b5883bd33c_17 f :=
  opposed_iff _ _
example : probes check_70b5883bd33c_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文节选
第十七条（节选）　在举行招生考试等特殊活动期间，应当遵守市、县（区）人民政府或者其指定部门作出的关于时间和区域的限制性规定。
阶段义务
-/
def check_50a9c0b106b1_17 : Clause := .duty "在举行招生考试等特殊活动期间" "" "遵守市、县（区）人民政府或者其指定部门作出的关于时间和区域的限制性规定"
theorem rule_50a9c0b106b1_17 (f : Key → Fact) :
    evaluate check_50a9c0b106b1_17 f = .opposed ↔ Opposed check_50a9c0b106b1_17 f :=
  opposed_iff _ _
example : probes check_50a9c0b106b1_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第九条（节选）　物业管理区域划分后，县（区）住房和城乡建设主管部门应当在物业管理区域内公告。
阶段义务
-/
def check_376494846322_9 : Clause := .duty "物业管理区域划分后" "县（区）住房和城乡建设主管部门" "在物业管理区域内公告"
theorem rule_376494846322_9 (f : Key → Fact) :
    evaluate check_376494846322_9 f = .opposed ↔ Opposed check_376494846322_9 f :=
  opposed_iff _ _
example : probes check_376494846322_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
