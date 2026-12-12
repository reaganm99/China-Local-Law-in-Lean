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

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文节选
第十三条（节选）　未经许可，任何单位和个人不得设置。
批准或同意等前提
-/
def check_8469af3207e6_13 : Clause := .ban "未经许可" "任何单位和个人" "设置"
theorem rule_8469af3207e6_13 (f : Key → Fact) :
    evaluate check_8469af3207e6_13 f = .opposed ↔ Opposed check_8469af3207e6_13 f :=
  opposed_iff _ _
example : probes check_8469af3207e6_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文节选
第八条（节选）　相关监督管理部门接到检举、控告后，应当及时调查和处理。
阶段义务
-/
def check_d7fa16089cf9_8 : Clause := .duty "相关监督管理部门接到检举、控告后" "" "及时调查和处理"
theorem rule_d7fa16089cf9_8 (f : Key → Fact) :
    evaluate check_d7fa16089cf9_8 f = .opposed ↔ Opposed check_d7fa16089cf9_8 f :=
  opposed_iff _ _
example : probes check_d7fa16089cf9_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文节选
第十一条（节选）　经批准后，应当及时公开饮用水水源保护区名称及范围。
阶段义务
-/
def check_d7fa16089cf9_11 : Clause := .duty "经批准后" "" "及时公开饮用水水源保护区名称及范围"
theorem rule_d7fa16089cf9_11 (f : Key → Fact) :
    evaluate check_d7fa16089cf9_11 f = .opposed ↔ Opposed check_d7fa16089cf9_11 f :=
  opposed_iff _ _
example : probes check_d7fa16089cf9_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
