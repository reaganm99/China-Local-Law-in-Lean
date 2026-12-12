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

/- 《曲靖市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b88f736b744e
原文节选
第七条（节选）　市、县人民政府每年向本级人民代表大会常务委员会报告年度环境状况和环境保护目标完成情况时，应当报告万峰湖保护工作情况。
阶段义务
-/
def check_4495c8815c41_7 : Clause := .duty "市、县人民政府每年向本级人民代表大会常务委员会报告年度环境状况和环境保护目标完成情况时" "" "报告万峰湖保护工作情况"
theorem rule_4495c8815c41_7 (f : Key → Fact) :
    evaluate check_4495c8815c41_7 f = .opposed ↔ Opposed check_4495c8815c41_7 f :=
  opposed_iff _ _
example : probes check_4495c8815c41_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第十二条（节选）　立法规划草案和年度立法计划草案通过前，应当报送省人民代表大会及其常务委员会有关委员会征求意见。
阶段义务
-/
def check_79d7e9ae22cb_12 : Clause := .duty "立法规划草案和年度立法计划草案通过前" "" "报送省人民代表大会及其常务委员会有关委员会征求意见"
theorem rule_79d7e9ae22cb_12 (f : Key → Fact) :
    evaluate check_79d7e9ae22cb_12 f = .opposed ↔ Opposed check_79d7e9ae22cb_12 f :=
  opposed_iff _ _
example : probes check_79d7e9ae22cb_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第四十四条（节选）　市人大常委会会议第一次审议地方性法规案后，有关委员会应当研究并整理市人大常委会组成人员的审议意见。
阶段义务
-/
def check_79d7e9ae22cb_44 : Clause := .duty "市人大常委会会议第一次审议地方性法规案后" "有关委员会" "研究并整理市人大常委会组成人员的审议意见"
theorem rule_79d7e9ae22cb_44 (f : Key → Fact) :
    evaluate check_79d7e9ae22cb_44 f = .opposed ↔ Opposed check_79d7e9ae22cb_44 f :=
  opposed_iff _ _
example : probes check_79d7e9ae22cb_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第七条（节选）　建设单位在编制工程概（预）算时，应当按照规定确定安全防护、文明施工措施费用。
阶段义务
-/
def check_cb872867fa85_7 : Clause := .duty "建设单位在编制工程概（预）算时" "" "按照规定确定安全防护、文明施工措施费用"
theorem rule_cb872867fa85_7 (f : Key → Fact) :
    evaluate check_cb872867fa85_7 f = .opposed ↔ Opposed check_cb872867fa85_7 f :=
  opposed_iff _ _
example : probes check_cb872867fa85_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第六条（节选）　市、县（市、区）人民政府及其相关部门在组织编制国民经济和社会发展、国土空间等规划时，应当体现红色资源保护利用的要求。
阶段义务
-/
def check_aa0101900a5b_6 : Clause := .duty "市、县（市、区）人民政府及其相关部门在组织编制国民经济和社会发展、国土空间等规划时" "" "体现红色资源保护利用的要求"
theorem rule_aa0101900a5b_6 (f : Key → Fact) :
    evaluate check_aa0101900a5b_6 f = .opposed ↔ Opposed check_aa0101900a5b_6 f :=
  opposed_iff _ _
example : probes check_aa0101900a5b_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
