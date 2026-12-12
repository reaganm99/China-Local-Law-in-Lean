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

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文节选
第十条（节选）　立法规划草案和年度立法计划草案在通过前，应当报送省人民代表大会及其常务委员会有关委员会征求意见。
阶段义务
-/
def check_6ff3f224b483_10 : Clause := .duty "立法规划草案和年度立法计划草案在通过前" "" "报送省人民代表大会及其常务委员会有关委员会征求意见"
theorem rule_6ff3f224b483_10 (f : Key → Fact) :
    evaluate check_6ff3f224b483_10 f = .opposed ↔ Opposed check_6ff3f224b483_10 f :=
  opposed_iff _ _
example : probes check_6ff3f224b483_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文节选
第三十二条（节选）　常务委员会会议第一次审议地方性法规案后，有关委员会应当研究并整理常务委员会组成人员的审议意见。
阶段义务
-/
def check_6ff3f224b483_32 : Clause := .duty "常务委员会会议第一次审议地方性法规案后" "有关委员会" "研究并整理常务委员会组成人员的审议意见"
theorem rule_6ff3f224b483_32 (f : Key → Fact) :
    evaluate check_6ff3f224b483_32 f = .opposed ↔ Opposed check_6ff3f224b483_32 f :=
  opposed_iff _ _
example : probes check_6ff3f224b483_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第四十一条（节选）　老年人患病住院治疗期间，其子女或者其他依法负有赡养、扶养义务人员所在单位应当按照规定落实护理时间和工资待遇。
阶段义务
-/
def check_a71f237d9f2d_41 : Clause := .duty "老年人患病住院治疗期间" "其子女或者其他依法负有赡养、扶养义务人员所在单位" "按照规定落实护理时间和工资待遇"
theorem rule_a71f237d9f2d_41 (f : Key → Fact) :
    evaluate check_a71f237d9f2d_41 f = .opposed ↔ Opposed check_a71f237d9f2d_41 f :=
  opposed_iff _ _
example : probes check_a71f237d9f2d_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文节选
第十一条（节选）　责任区和责任人确定后，应当书面告知责任人。
阶段义务
-/
def check_d7c4982696b7_11 : Clause := .duty "责任区和责任人确定后" "" "书面告知责任人"
theorem rule_d7c4982696b7_11 (f : Key → Fact) :
    evaluate check_d7c4982696b7_11 f = .opposed ↔ Opposed check_d7c4982696b7_11 f :=
  opposed_iff _ _
example : probes check_d7c4982696b7_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
