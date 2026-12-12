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

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第三十条（节选）　物业交付时，建设单位和物业服务企业应当将物业承接查验备案情况在物业管理区域内显著位置进行公示。
阶段义务
-/
def check_d5f2004d02a6_30 : Clause := .duty "物业交付时" "建设单位和物业服务企业" "将物业承接查验备案情况在物业管理区域内显著位置进行公示"
theorem rule_d5f2004d02a6_30 (f : Key → Fact) :
    evaluate check_d5f2004d02a6_30 f = .opposed ↔ Opposed check_d5f2004d02a6_30 f :=
  opposed_iff _ _
example : probes check_d5f2004d02a6_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第三十八条（节选）　突发公共事件应对期间，业主大会、业主委员会、物业服务企业应当服从、配合执行各项应急管理措施。
阶段义务
-/
def check_d5f2004d02a6_38 : Clause := .duty "突发公共事件应对期间" "业主大会、业主委员会、物业服务企业" "服从、配合执行各项应急管理措施"
theorem rule_d5f2004d02a6_38 (f : Key → Fact) :
    evaluate check_d5f2004d02a6_38 f = .opposed ↔ Opposed check_d5f2004d02a6_38 f :=
  opposed_iff _ _
example : probes check_d5f2004d02a6_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第三十一条（节选）　农村村民住房建设竣工后，乡镇人民政府应当依照农村宅基地批准书要求和乡村建设规划许可证规定进行现场验收。
阶段义务
-/
def check_ae117bee136b_31 : Clause := .duty "农村村民住房建设竣工后" "乡镇人民政府" "依照农村宅基地批准书要求和乡村建设规划许可证规定进行现场验收"
theorem rule_ae117bee136b_31 (f : Key → Fact) :
    evaluate check_ae117bee136b_31 f = .opposed ↔ Opposed check_ae117bee136b_31 f :=
  opposed_iff _ _
example : probes check_ae117bee136b_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第三十九条（节选）　突发事件应急处置工作结束后，相关人民政府及其城市管理行政主管部门和相关行政管理部门应当组织受影响地区尽快恢复生产、生活和社会秩序。
阶段义务
-/
def check_9ddf1a8e5ec8_39 : Clause := .duty "突发事件应急处置工作结束后" "相关人民政府及其城市管理行政主管部门和相关行政管理部门" "组织受影响地区尽快恢复生产、生活和社会秩序"
theorem rule_9ddf1a8e5ec8_39 (f : Key → Fact) :
    evaluate check_9ddf1a8e5ec8_39 f = .opposed ↔ Opposed check_9ddf1a8e5ec8_39 f :=
  opposed_iff _ _
example : probes check_9ddf1a8e5ec8_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第十五条（节选）　竣工验收合格后，建设单位应当按照约定移交配套建设的居家养老服务设施。
阶段义务
-/
def check_a25ae08e6792_15 : Clause := .duty "竣工验收合格后" "建设单位" "按照约定移交配套建设的居家养老服务设施"
theorem rule_a25ae08e6792_15 (f : Key → Fact) :
    evaluate check_a25ae08e6792_15 f = .opposed ↔ Opposed check_a25ae08e6792_15 f :=
  opposed_iff _ _
example : probes check_a25ae08e6792_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第九条（节选）　编制城市总体规划、控制性详细规划以及道路、绿地、水系等相关专项规划时，应当将雨水年径流总量控制率作为约束性控制指标落实到排水分区当中。
阶段义务
-/
def check_6f9b970f7a58_9 : Clause := .duty "编制城市总体规划、控制性详细规划以及道路、绿地、水系等相关专项规划时" "" "将雨水年径流总量控制率作为约束性控制指标落实到排水分区当中"
theorem rule_6f9b970f7a58_9 (f : Key → Fact) :
    evaluate check_6f9b970f7a58_9 f = .opposed ↔ Opposed check_6f9b970f7a58_9 f :=
  opposed_iff _ _
example : probes check_6f9b970f7a58_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《池州市燃放经营烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f626f41b1369
原文节选
第十五条（节选）　公安机关、安全生产监督管理等部门接到举报后，应当依照职责及时查处。
阶段义务
-/
def check_1295ef560f3e_15 : Clause := .duty "公安机关、安全生产监督管理等部门接到举报后" "" "依照职责及时查处"
theorem rule_1295ef560f3e_15 (f : Key → Fact) :
    evaluate check_1295ef560f3e_15 f = .opposed ↔ Opposed check_1295ef560f3e_15 f :=
  opposed_iff _ _
example : probes check_1295ef560f3e_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
