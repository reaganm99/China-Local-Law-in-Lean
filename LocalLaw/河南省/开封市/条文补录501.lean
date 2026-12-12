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

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第二十九条（节选）　行政执法、司法机关将经营主体列入失信名单之前，应当以书面方式通知经营主体。
阶段义务
-/
def check_d65569935e14_29 : Clause := .duty "行政执法、司法机关将经营主体列入失信名单之前" "" "以书面方式通知经营主体"
theorem rule_d65569935e14_29 (f : Key → Fact) :
    evaluate check_d65569935e14_29 f = .opposed ↔ Opposed check_d65569935e14_29 f :=
  opposed_iff _ _
example : probes check_d65569935e14_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文节选
第十七条（节选）　涉及城市公共供水设施的建设项目开工前，建设或者施工单位应当向城市公共供水单位查询地下供水管网情况。
阶段义务
-/
def check_d585e90fe0a9_17 : Clause := .duty "涉及城市公共供水设施的建设项目开工前" "建设或者施工单位" "向城市公共供水单位查询地下供水管网情况"
theorem rule_d585e90fe0a9_17 (f : Key → Fact) :
    evaluate check_d585e90fe0a9_17 f = .opposed ↔ Opposed check_d585e90fe0a9_17 f :=
  opposed_iff _ _
example : probes check_d585e90fe0a9_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第二十六条（节选）　市、县（区）人民政府在进行新区开发、旧区改造时，应当按照环境卫生专项规划及设置标准配套建设环境卫生设施。
阶段义务
-/
def check_9c5f62fb3172_26 : Clause := .duty "市、县（区）人民政府在进行新区开发、旧区改造时" "" "按照环境卫生专项规划及设置标准配套建设环境卫生设施"
theorem rule_9c5f62fb3172_26 (f : Key → Fact) :
    evaluate check_9c5f62fb3172_26 f = .opposed ↔ Opposed check_9c5f62fb3172_26 f :=
  opposed_iff _ _
example : probes check_9c5f62fb3172_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第十九条（节选）　审查工程建设项目的附属绿化工程设计方案时，应当审查设计单位的风景园林工程设计资质证书、城市园林绿化工程设计方案、建设工程规划许可证及其附件。
阶段义务
-/
def check_025ff1eca78b_19 : Clause := .duty "审查工程建设项目的附属绿化工程设计方案时" "" "审查设计单位的风景园林工程设计资质证书、城市园林绿化工程设计方案、建设工程规划许可证及其附件"
theorem rule_025ff1eca78b_19 (f : Key → Fact) :
    evaluate check_025ff1eca78b_19 f = .opposed ↔ Opposed check_025ff1eca78b_19 f :=
  opposed_iff _ _
example : probes check_025ff1eca78b_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第七条（节选）　市、县人民政府民政部门会同自然资源和规划、发展改革等部门编制养老服务设施专项规划时，应当明确居家社区养老服务设施布局、功能、种类、数量以及规模。
阶段义务
-/
def check_31f37b2dcf2a_7 : Clause := .duty "市、县人民政府民政部门会同自然资源和规划、发展改革等部门编制养老服务设施专项规划时" "" "明确居家社区养老服务设施布局、功能、种类、数量以及规模"
theorem rule_31f37b2dcf2a_7 (f : Key → Fact) :
    evaluate check_31f37b2dcf2a_7 f = .opposed ↔ Opposed check_31f37b2dcf2a_7 f :=
  opposed_iff _ _
example : probes check_31f37b2dcf2a_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第十六条（节选）　市人民代表大会及其常务委员会制定涉及贾鲁河保护的地方性法规时，应当加强与郑州市、许昌市、周口市在立项、起草等环节的沟通协调。
阶段义务
-/
def check_f66a9407ccef_16 : Clause := .duty "市人民代表大会及其常务委员会制定涉及贾鲁河保护的地方性法规时" "" "加强与郑州市、许昌市、周口市在立项、起草等环节的沟通协调"
theorem rule_f66a9407ccef_16 (f : Key → Fact) :
    evaluate check_f66a9407ccef_16 f = .opposed ↔ Opposed check_f66a9407ccef_16 f :=
  opposed_iff _ _
example : probes check_f66a9407ccef_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
