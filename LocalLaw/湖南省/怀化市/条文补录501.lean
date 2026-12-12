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

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第二十二条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_11f709295a9f_22 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_11f709295a9f_22 (f : Key → Fact) :
    evaluate check_11f709295a9f_22 f = .opposed ↔ Opposed check_11f709295a9f_22 f :=
  opposed_iff _ _
example : probes check_11f709295a9f_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文节选
第九条（节选）　市、县（市）人民政府在向本级人民代表大会常务委员会报告城乡规划的实施情况时，应当同时报告城市公园专项规划的编制、修改和实施情况。
阶段义务
-/
def check_946653ca0774_9 : Clause := .duty "市、县（市）人民政府在向本级人民代表大会常务委员会报告城乡规划的实施情况时" "" "同时报告城市公园专项规划的编制、修改和实施情况"
theorem rule_946653ca0774_9 (f : Key → Fact) :
    evaluate check_946653ca0774_9 f = .opposed ↔ Opposed check_946653ca0774_9 f :=
  opposed_iff _ _
example : probes check_946653ca0774_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文节选
第十条（节选）　责任区和责任人确定后，应当书面告知责任人。
阶段义务
-/
def check_4aadcdb051c4_10 : Clause := .duty "责任区和责任人确定后" "" "书面告知责任人"
theorem rule_4aadcdb051c4_10 (f : Key → Fact) :
    evaluate check_4aadcdb051c4_10 f = .opposed ↔ Opposed check_4aadcdb051c4_10 f :=
  opposed_iff _ _
example : probes check_4aadcdb051c4_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
