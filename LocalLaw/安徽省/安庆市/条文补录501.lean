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

/- 《安庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce1e0d147df
原文节选
第十三条（节选）　公安、城市管理、应急管理等部门接到举报后，应当及时查处。
阶段义务
-/
def check_07686a825c98_13 : Clause := .duty "公安、城市管理、应急管理等部门接到举报后" "" "及时查处"
theorem rule_07686a825c98_13 (f : Key → Fact) :
    evaluate check_07686a825c98_13 f = .opposed ↔ Opposed check_07686a825c98_13 f :=
  opposed_iff _ _
example : probes check_07686a825c98_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安庆市菱湖风景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95
原文节选
第十三条（节选）　未经依法批准，任何单位和个人不得擅自在风景区内占用绿地或者砍伐、移植树木。
批准或同意等前提
-/
def check_fd76dc0af5b4_13 : Clause := .ban "未经依法批准" "任何单位和个人" "擅自在风景区内占用绿地或者砍伐、移植树木"
theorem rule_fd76dc0af5b4_13 (f : Key → Fact) :
    evaluate check_fd76dc0af5b4_13 f = .opposed ↔ Opposed check_fd76dc0af5b4_13 f :=
  opposed_iff _ _
example : probes check_fd76dc0af5b4_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安庆市长江江豚保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc65f77e5394
原文节选
第十六条（节选）　任何组织和个人发现死亡、受伤、搁浅和因误入港湾被困的长江江豚时，应当及时报告当地渔业行政主管部门处理。
阶段义务
-/
def check_e3b24f71ce2e_16 : Clause := .duty "任何组织和个人发现死亡、受伤、搁浅和因误入港湾被困的长江江豚时" "" "及时报告当地渔业行政主管部门处理"
theorem rule_e3b24f71ce2e_16 (f : Key → Fact) :
    evaluate check_e3b24f71ce2e_16 f = .opposed ↔ Opposed check_e3b24f71ce2e_16 f :=
  opposed_iff _ _
example : probes check_e3b24f71ce2e_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
