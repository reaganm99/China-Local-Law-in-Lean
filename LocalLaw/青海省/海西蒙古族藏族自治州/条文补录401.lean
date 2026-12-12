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

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第二十七条（节选）　主任会议决定不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_8d757626c2e2_27 : Clause := .duty "主任会议决定不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_8d757626c2e2_27 (f : Key → Fact) :
    evaluate check_8d757626c2e2_27 f = .opposed ↔ Opposed check_8d757626c2e2_27 f :=
  opposed_iff _ _
example : probes check_8d757626c2e2_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第三十五条（节选）　法制委员会对有关专门委员会的审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_8d757626c2e2_35 : Clause := .duty "法制委员会对有关专门委员会的审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_8d757626c2e2_35 (f : Key → Fact) :
    evaluate check_8d757626c2e2_35 f = .opposed ↔ Opposed check_8d757626c2e2_35 f :=
  opposed_iff _ _
example : probes check_8d757626c2e2_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第四十七条（节选）　修改自治条例、单行条例、地方性法规的，应当提交修改前后的对照文本。
条件义务
-/
def check_8d757626c2e2_47 : Clause := .duty "修改自治条例、单行条例、地方性法规的" "" "提交修改前后的对照文本"
theorem rule_8d757626c2e2_47 (f : Key → Fact) :
    evaluate check_8d757626c2e2_47 f = .opposed ↔ Opposed check_8d757626c2e2_47 f :=
  opposed_iff _ _
example : probes check_8d757626c2e2_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第四十九条（节选）　有关地方国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_8d757626c2e2_49 : Clause := .duty "有关地方国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_8d757626c2e2_49 (f : Key → Fact) :
    evaluate check_8d757626c2e2_49 f = .opposed ↔ Opposed check_8d757626c2e2_49 f :=
  opposed_iff _ _
example : probes check_8d757626c2e2_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文节选
第二十七条（节选）　重点用水单位应当配合安装取水监控设施，并提供必要的条件。
并列义务
-/
def check_0c97cf09bbbb_27 : Clause := .both "重点用水单位" "配合安装取水监控设施" "提供必要的条件"
theorem rule_0c97cf09bbbb_27 (f : Key → Fact) :
    evaluate check_0c97cf09bbbb_27 f = .opposed ↔ Opposed check_0c97cf09bbbb_27 f :=
  opposed_iff _ _
example : probes check_0c97cf09bbbb_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海西蒙古族藏族自治州消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbed01c951555
原文节选
第六条（节选）　新兴行业、领域的消防安全管理职责不明确的，州人民政府应当综合考量行业的业务特性、流程等确定管理主体。
条件义务
-/
def check_edf68f6de4a6_6 : Clause := .duty "新兴行业、领域的消防安全管理职责不明确的" "州人民政府" "综合考量行业的业务特性、流程等确定管理主体"
theorem rule_edf68f6de4a6_6 (f : Key → Fact) :
    evaluate check_edf68f6de4a6_6 f = .opposed ↔ Opposed check_edf68f6de4a6_6 f :=
  opposed_iff _ _
example : probes check_edf68f6de4a6_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海西蒙古族藏族自治州消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbed01c951555
原文节选
第十一条（节选）　未委托物业服务人对住宅小区物业进行管理的，应当确定消防责任主体。
条件义务
-/
def check_edf68f6de4a6_11 : Clause := .duty "未委托物业服务人对住宅小区物业进行管理的" "" "确定消防责任主体"
theorem rule_edf68f6de4a6_11 (f : Key → Fact) :
    evaluate check_edf68f6de4a6_11 f = .opposed ↔ Opposed check_edf68f6de4a6_11 f :=
  opposed_iff _ _
example : probes check_edf68f6de4a6_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海西蒙古族藏族自治州消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbed01c951555
原文节选
第十六条（节选）　新建、改建公共供水设施的，建设单位应当按照国家标准同步建设消火栓等消防供水设施。
条件义务
-/
def check_edf68f6de4a6_16 : Clause := .duty "新建、改建公共供水设施的" "建设单位" "按照国家标准同步建设消火栓等消防供水设施"
theorem rule_edf68f6de4a6_16 (f : Key → Fact) :
    evaluate check_edf68f6de4a6_16 f = .opposed ↔ Opposed check_edf68f6de4a6_16 f :=
  opposed_iff _ _
example : probes check_edf68f6de4a6_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第三十四条（节选）　州、县（市）人民政府、大柴旦行委文化和旅游主管部门应当核定、公告旅游景区接待旅游者最大承载量，并监督旅游景区管理机构执行最大承载量控制规定。
并列义务
-/
def check_4c63a627c2ee_34 : Clause := .both "州、县（市）人民政府、大柴旦行委文化和旅游主管部门" "核定、公告旅游景区接待旅游者最大承载量" "监督旅游景区管理机构执行最大承载量控制规定"
theorem rule_4c63a627c2ee_34 (f : Key → Fact) :
    evaluate check_4c63a627c2ee_34 f = .opposed ↔ Opposed check_4c63a627c2ee_34 f :=
  opposed_iff _ _
example : probes check_4c63a627c2ee_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
