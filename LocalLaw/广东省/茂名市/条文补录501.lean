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

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第十四条（节选）　立法建议项目列入立法规划和立法计划前，应当进行立项论证。
阶段义务
-/
def check_ef6133525b40_14 : Clause := .duty "立法建议项目列入立法规划和立法计划前" "" "进行立项论证"
theorem rule_ef6133525b40_14 (f : Key → Fact) :
    evaluate check_ef6133525b40_14 f = .opposed ↔ Opposed check_ef6133525b40_14 f :=
  opposed_iff _ _
example : probes check_ef6133525b40_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
原文节选
第二十六条（节选）　运输过程中，驾驶人员应当依法停放专用车辆。
阶段义务
-/
def check_b4388f7cdf3e_26 : Clause := .duty "运输过程中" "驾驶人员" "依法停放专用车辆"
theorem rule_b4388f7cdf3e_26 (f : Key → Fact) :
    evaluate check_b4388f7cdf3e_26 f = .opposed ↔ Opposed check_b4388f7cdf3e_26 f :=
  opposed_iff _ _
example : probes check_b4388f7cdf3e_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文节选
第二十七条（节选）　有关部门在办理建设项目选址、施工手续时，应当征求古荔枝树主管部门的意见。
阶段义务
-/
def check_d84363101a41_27 : Clause := .duty "有关部门在办理建设项目选址、施工手续时" "" "征求古荔枝树主管部门的意见"
theorem rule_d84363101a41_27 (f : Key → Fact) :
    evaluate check_d84363101a41_27 f = .opposed ↔ Opposed check_d84363101a41_27 f :=
  opposed_iff _ _
example : probes check_d84363101a41_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第十七条（节选）　在台风等自然灾害或者其他紧急情况发生后，责任人应当协助及时清理责任区范围内的垃圾和扶正倒伏的树木。
阶段义务
-/
def check_7b314c82ae9d_17 : Clause := .duty "在台风等自然灾害或者其他紧急情况发生后" "责任人" "协助及时清理责任区范围内的垃圾和扶正倒伏的树木"
theorem rule_7b314c82ae9d_17 (f : Key → Fact) :
    evaluate check_7b314c82ae9d_17 f = .opposed ↔ Opposed check_7b314c82ae9d_17 f :=
  opposed_iff _ _
example : probes check_7b314c82ae9d_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第三十五条（节选）　在紧急情况和突发险情消除前，被转移人员不得擅自返回原处。
阶段禁止
-/
def check_ed55f0012df8_35 : Clause := .ban "在紧急情况和突发险情消除前" "被转移人员" "擅自返回原处"
theorem rule_ed55f0012df8_35 (f : Key → Fact) :
    evaluate check_ed55f0012df8_35 f = .opposed ↔ Opposed check_ed55f0012df8_35 f :=
  opposed_iff _ _
example : probes check_ed55f0012df8_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
原文节选
第十五条（节选）　《烟花爆竹经营（零售）许可证》有效期届满后，烟花爆竹零售经营者应当停止经营。
阶段义务
-/
def check_e8afcb552413_15 : Clause := .duty "《烟花爆竹经营（零售）许可证》有效期届满后" "烟花爆竹零售经营者" "停止经营"
theorem rule_e8afcb552413_15 (f : Key → Fact) :
    evaluate check_e8afcb552413_15 f = .opposed ↔ Opposed check_e8afcb552413_15 f :=
  opposed_iff _ _
example : probes check_e8afcb552413_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文节选
第十二条（节选）　建设单位在申请建设用地时，应当提供地质灾害危险性评估报告。
阶段义务
-/
def check_1bec510dfbeb_12 : Clause := .duty "建设单位在申请建设用地时" "" "提供地质灾害危险性评估报告"
theorem rule_1bec510dfbeb_12 (f : Key → Fact) :
    evaluate check_1bec510dfbeb_12 f = .opposed ↔ Opposed check_1bec510dfbeb_12 f :=
  opposed_iff _ _
example : probes check_1bec510dfbeb_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
