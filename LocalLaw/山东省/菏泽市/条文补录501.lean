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

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第三十八条（节选）　行政机关为实现行政管理目的有多种行政措施可供选择时，应当依法采用对市场主体权益影响最小的行政措施。
阶段义务
-/
def check_0a599f01b7f1_38 : Clause := .duty "行政机关为实现行政管理目的有多种行政措施可供选择时" "" "依法采用对市场主体权益影响最小的行政措施"
theorem rule_0a599f01b7f1_38 (f : Key → Fact) :
    evaluate check_0a599f01b7f1_38 f = .opposed ↔ Opposed check_0a599f01b7f1_38 f :=
  opposed_iff _ _
example : probes check_0a599f01b7f1_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第十三条（节选）　编制地方立法规划和年度立法工作计划时，应当征求省人民代表大会常务委员会法制工作机构的意见。
阶段义务
-/
def check_fa0e2ee84748_13 : Clause := .duty "编制地方立法规划和年度立法工作计划时" "" "征求省人民代表大会常务委员会法制工作机构的意见"
theorem rule_fa0e2ee84748_13 (f : Key → Fact) :
    evaluate check_fa0e2ee84748_13 f = .opposed ↔ Opposed check_fa0e2ee84748_13 f :=
  opposed_iff _ _
example : probes check_fa0e2ee84748_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第四十三条（节选）　专门委员会之间对地方性法规案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_fa0e2ee84748_43 : Clause := .duty "专门委员会之间对地方性法规案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_fa0e2ee84748_43 (f : Key → Fact) :
    evaluate check_fa0e2ee84748_43 f = .opposed ↔ Opposed check_fa0e2ee84748_43 f :=
  opposed_iff _ _
example : probes check_fa0e2ee84748_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第十九条（节选）　城乡规划主管部门进行建设工程设计方案审查和规划核实时，应当审核城市设计要求落实情况。
阶段义务
-/
def check_9565b474d907_19 : Clause := .duty "城乡规划主管部门进行建设工程设计方案审查和规划核实时" "" "审核城市设计要求落实情况"
theorem rule_9565b474d907_19 (f : Key → Fact) :
    evaluate check_9565b474d907_19 f = .opposed ↔ Opposed check_9565b474d907_19 f :=
  opposed_iff _ _
example : probes check_9565b474d907_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第二十八条（节选）　国有建设用地使用权出让或者划拨前，城乡规划主管部门应当依据控制性详细规划提出规划条件。
阶段义务
-/
def check_9565b474d907_28 : Clause := .duty "国有建设用地使用权出让或者划拨前" "城乡规划主管部门" "依据控制性详细规划提出规划条件"
theorem rule_9565b474d907_28 (f : Key → Fact) :
    evaluate check_9565b474d907_28 f = .opposed ↔ Opposed check_9565b474d907_28 f :=
  opposed_iff _ _
example : probes check_9565b474d907_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第四十三条（节选）　建设单位和个人在申请建设工程竣工规划核实前，应当自行拆除建设项目规划许可中不予保留的建筑物、构筑物和其他设施。
阶段义务
-/
def check_9565b474d907_43 : Clause := .duty "建设单位和个人在申请建设工程竣工规划核实前" "" "自行拆除建设项目规划许可中不予保留的建筑物、构筑物和其他设施"
theorem rule_9565b474d907_43 (f : Key → Fact) :
    evaluate check_9565b474d907_43 f = .opposed ↔ Opposed check_9565b474d907_43 f :=
  opposed_iff _ _
example : probes check_9565b474d907_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第四十四条（节选）　建设工程竣工后，建设单位和个人应当持建设工程规划许可证、验线确认书和建设工程竣工勘验测绘报告等资料向城乡规划主管部门申请竣工规划核实。
阶段义务
-/
def check_9565b474d907_44 : Clause := .duty "建设工程竣工后" "建设单位和个人" "持建设工程规划许可证、验线确认书和建设工程竣工勘验测绘报告等资料向城乡规划主管部门申请竣工规划核实"
theorem rule_9565b474d907_44 (f : Key → Fact) :
    evaluate check_9565b474d907_44 f = .opposed ↔ Opposed check_9565b474d907_44 f :=
  opposed_iff _ _
example : probes check_9565b474d907_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第二十四条（节选）　发现路面损坏时，应当及时修复。
阶段义务
-/
def check_8a8b041c14cb_24 : Clause := .duty "发现路面损坏时" "" "及时修复"
theorem rule_8a8b041c14cb_24 (f : Key → Fact) :
    evaluate check_8a8b041c14cb_24 f = .opposed ↔ Opposed check_8a8b041c14cb_24 f :=
  opposed_iff _ _
example : probes check_8a8b041c14cb_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第十三条（节选）　生态环境主管部门审批建设项目生态环境影响评价文件时，应当核定重点大气污染物排放总量指标。
阶段义务
-/
def check_27cc98f88101_13 : Clause := .duty "生态环境主管部门审批建设项目生态环境影响评价文件时" "" "核定重点大气污染物排放总量指标"
theorem rule_27cc98f88101_13 (f : Key → Fact) :
    evaluate check_27cc98f88101_13 f = .opposed ↔ Opposed check_27cc98f88101_13 f :=
  opposed_iff _ _
example : probes check_27cc98f88101_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文节选
第三十条（节选）　物业服务人对住宅装饰装修活动进行必要的现场检查时，业主、物业使用人应当配合。
阶段义务
-/
def check_1eda1e2d04f7_30 : Clause := .duty "物业服务人对住宅装饰装修活动进行必要的现场检查时" "业主、物业使用人" "配合"
theorem rule_1eda1e2d04f7_30 (f : Key → Fact) :
    evaluate check_1eda1e2d04f7_30 f = .opposed ↔ Opposed check_1eda1e2d04f7_30 f :=
  opposed_iff _ _
example : probes check_1eda1e2d04f7_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
