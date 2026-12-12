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

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文节选
第三十九条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_e974b325f56d_39 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_e974b325f56d_39 (f : Key → Fact) :
    evaluate check_e974b325f56d_39 f = .opposed ↔ Opposed check_e974b325f56d_39 f :=
  opposed_iff _ _
example : probes check_e974b325f56d_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文节选
第六十二条（节选）　有关国家机关未能在期限内作出配套规定的，应当向常务委员会报告。
条件义务
-/
def check_e974b325f56d_62 : Clause := .duty "有关国家机关未能在期限内作出配套规定的" "" "向常务委员会报告"
theorem rule_e974b325f56d_62 (f : Key → Fact) :
    evaluate check_e974b325f56d_62 f = .opposed ↔ Opposed check_e974b325f56d_62 f :=
  opposed_iff _ _
example : probes check_e974b325f56d_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文节选
第六十四条（节选）　制定和修改后的法规实施满一定期限的，法规实施机关应当向常务委员会报告法规实施情况。
条件义务
-/
def check_e974b325f56d_64 : Clause := .duty "制定和修改后的法规实施满一定期限的" "法规实施机关" "向常务委员会报告法规实施情况"
theorem rule_e974b325f56d_64 (f : Key → Fact) :
    evaluate check_e974b325f56d_64 f = .opposed ↔ Opposed check_e974b325f56d_64 f :=
  opposed_iff _ _
example : probes check_e974b325f56d_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
