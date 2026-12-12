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

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第十三条（节选）　市人民政府编制立法规划、立法计划时，应当加强与市人民代表大会常务委员会立法规划、立法计划的衔接。
阶段义务
-/
def check_8d26e9c8970b_13 : Clause := .duty "市人民政府编制立法规划、立法计划时" "" "加强与市人民代表大会常务委员会立法规划、立法计划的衔接"
theorem rule_8d26e9c8970b_13 (f : Key → Fact) :
    evaluate check_8d26e9c8970b_13 f = .opposed ↔ Opposed check_8d26e9c8970b_13 f :=
  opposed_iff _ _
example : probes check_8d26e9c8970b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第三十八条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_8d26e9c8970b_38 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_8d26e9c8970b_38 (f : Key → Fact) :
    evaluate check_8d26e9c8970b_38 f = .opposed ↔ Opposed check_8d26e9c8970b_38 f :=
  opposed_iff _ _
example : probes check_8d26e9c8970b_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第三十七条（节选）　物业专有部分出现危害或者可能危害公共安全、公共利益以及他人合法权益的情形时，相关业主应当及时修缮或者采取防范措施。
阶段义务
-/
def check_f1658a0f6288_37 : Clause := .duty "物业专有部分出现危害或者可能危害公共安全、公共利益以及他人合法权益的情形时" "相关业主" "及时修缮或者采取防范措施"
theorem rule_f1658a0f6288_37 (f : Key → Fact) :
    evaluate check_f1658a0f6288_37 f = .opposed ↔ Opposed check_f1658a0f6288_37 f :=
  opposed_iff _ _
example : probes check_f1658a0f6288_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第九条（节选）　在制定年度土地利用计划时，应当保障养老服务设施用地。
阶段义务
-/
def check_2fd93f15a258_9 : Clause := .duty "在制定年度土地利用计划时" "" "保障养老服务设施用地"
theorem rule_2fd93f15a258_9 (f : Key → Fact) :
    evaluate check_2fd93f15a258_9 f = .opposed ↔ Opposed check_2fd93f15a258_9 f :=
  opposed_iff _ _
example : probes check_2fd93f15a258_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
