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

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第十一条（节选）　城镇老旧小区改造时，应当优先将养老服务设施建设纳入改造内容。
阶段义务
-/
def check_9fdd23174186_11 : Clause := .duty "城镇老旧小区改造时" "" "优先将养老服务设施建设纳入改造内容"
theorem rule_9fdd23174186_11 (f : Key → Fact) :
    evaluate check_9fdd23174186_11 f = .opposed ↔ Opposed check_9fdd23174186_11 f :=
  opposed_iff _ _
example : probes check_9fdd23174186_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第十二条（节选）　在审查城镇居住区建设项目设计方案时，应当征求同级民政部门意见。
阶段义务
-/
def check_9fdd23174186_12 : Clause := .duty "在审查城镇居住区建设项目设计方案时" "" "征求同级民政部门意见"
theorem rule_9fdd23174186_12 (f : Key → Fact) :
    evaluate check_9fdd23174186_12 f = .opposed ↔ Opposed check_9fdd23174186_12 f :=
  opposed_iff _ _
example : probes check_9fdd23174186_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第十七条（节选）　驾驶机动车行经积水路段时，应当减速慢行。
阶段义务
-/
def check_7a374cbff06e_17 : Clause := .duty "驾驶机动车行经积水路段时" "" "减速慢行"
theorem rule_7a374cbff06e_17 (f : Key → Fact) :
    evaluate check_7a374cbff06e_17 f = .opposed ↔ Opposed check_7a374cbff06e_17 f :=
  opposed_iff _ _
example : probes check_7a374cbff06e_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第十二条（节选）　在实施旧城改造和其他大型基本建设工程前，应当由文物主管部门依法进行文物调查。
阶段义务
-/
def check_ca0e308ea003_12 : Clause := .duty "在实施旧城改造和其他大型基本建设工程前" "" "由文物主管部门依法进行文物调查"
theorem rule_ca0e308ea003_12 (f : Key → Fact) :
    evaluate check_ca0e308ea003_12 f = .opposed ↔ Opposed check_ca0e308ea003_12 f :=
  opposed_iff _ _
example : probes check_ca0e308ea003_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《马鞍山市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bcfa7e90277
原文节选
第十二条（节选）　公安、安全生产监督管理等部门接到举报后，应当及时查处。
阶段义务
-/
def check_84c167969dd8_12 : Clause := .duty "公安、安全生产监督管理等部门接到举报后" "" "及时查处"
theorem rule_84c167969dd8_12 (f : Key → Fact) :
    evaluate check_84c167969dd8_12 f = .opposed ↔ Opposed check_84c167969dd8_12 f :=
  opposed_iff _ _
example : probes check_84c167969dd8_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《马鞍山市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f5200616370c9
原文节选
第十条（节选）　卫生健康管理部门接到报告后，应当采取必要措施确保该区域的院前医疗急救服务不受影响。
阶段义务
-/
def check_c13008f716c7_10 : Clause := .duty "卫生健康管理部门接到报告后" "" "采取必要措施确保该区域的院前医疗急救服务不受影响"
theorem rule_c13008f716c7_10 (f : Key → Fact) :
    evaluate check_c13008f716c7_10 f = .opposed ↔ Opposed check_c13008f716c7_10 f :=
  opposed_iff _ _
example : probes check_c13008f716c7_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
