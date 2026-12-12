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

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文节选
第十四条（节选）　建设单位对该建设工程组织竣工验收时，应当通知交通运输主管部门参加并听取意见。
阶段义务
-/
def check_3ef4a50c3a1c_14 : Clause := .duty "建设单位对该建设工程组织竣工验收时" "" "通知交通运输主管部门参加并听取意见"
theorem rule_3ef4a50c3a1c_14 (f : Key → Fact) :
    evaluate check_3ef4a50c3a1c_14 f = .opposed ↔ Opposed check_3ef4a50c3a1c_14 f :=
  opposed_iff _ _
example : probes check_3ef4a50c3a1c_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文节选
第二十八条（节选）　遇到特殊情况时，应当合理调度。
阶段义务
-/
def check_3ef4a50c3a1c_28 : Clause := .duty "遇到特殊情况时" "" "合理调度"
theorem rule_3ef4a50c3a1c_28 (f : Key → Fact) :
    evaluate check_3ef4a50c3a1c_28 f = .opposed ↔ Opposed check_3ef4a50c3a1c_28 f :=
  opposed_iff _ _
example : probes check_3ef4a50c3a1c_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第三十五条（节选）　粪池堵塞、粪便外溢时，应当及时疏通、清除。
阶段义务
-/
def check_4ea739918036_35 : Clause := .duty "粪池堵塞、粪便外溢时" "" "及时疏通、清除"
theorem rule_4ea739918036_35 (f : Key → Fact) :
    evaluate check_4ea739918036_35 f = .opposed ↔ Opposed check_4ea739918036_35 f :=
  opposed_iff _ _
example : probes check_4ea739918036_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第四十五条（节选）　市人民代表大会法制和监察司法委员会与有关的专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_738e59bdae18_45 : Clause := .duty "市人民代表大会法制和监察司法委员会与有关的专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_738e59bdae18_45 (f : Key → Fact) :
    evaluate check_738e59bdae18_45 f = .opposed ↔ Opposed check_738e59bdae18_45 f :=
  opposed_iff _ _
example : probes check_738e59bdae18_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
