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

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第三十五条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_76f97ed2bf2d_35 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_76f97ed2bf2d_35 (f : Key → Fact) :
    evaluate check_76f97ed2bf2d_35 f = .opposed ↔ Opposed check_76f97ed2bf2d_35 f :=
  opposed_iff _ _
example : probes check_76f97ed2bf2d_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第二十六条（节选）　物业服务人在收取物业服务费前，应当将物业费收取的方式、标准、金额及期限向业主公示。
阶段义务
-/
def check_cde8c0d8a177_26 : Clause := .duty "物业服务人在收取物业服务费前" "" "将物业费收取的方式、标准、金额及期限向业主公示"
theorem rule_cde8c0d8a177_26 (f : Key → Fact) :
    evaluate check_cde8c0d8a177_26 f = .opposed ↔ Opposed check_cde8c0d8a177_26 f :=
  opposed_iff _ _
example : probes check_cde8c0d8a177_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文节选
第二十三条（节选）　市、县级人民政府在进行新区建设、旧城改造、市政基础设施建设和改造时，应当配套建设渗水地面以及雨水集蓄利用设施。
阶段义务
-/
def check_3a026e843f07_23 : Clause := .duty "市、县级人民政府在进行新区建设、旧城改造、市政基础设施建设和改造时" "" "配套建设渗水地面以及雨水集蓄利用设施"
theorem rule_3a026e843f07_23 (f : Key → Fact) :
    evaluate check_3a026e843f07_23 f = .opposed ↔ Opposed check_3a026e843f07_23 f :=
  opposed_iff _ _
example : probes check_3a026e843f07_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
