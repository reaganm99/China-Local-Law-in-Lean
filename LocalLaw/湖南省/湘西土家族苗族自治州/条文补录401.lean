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

/- 《湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77b323c25f3
原文节选
第十八条（节选）　对不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_01bc652ff294_18 : Clause := .duty "对不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_01bc652ff294_18 (f : Key → Fact) :
    evaluate check_01bc652ff294_18 f = .opposed ↔ Opposed check_01bc652ff294_18 f :=
  opposed_iff _ _
example : probes check_01bc652ff294_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77b323c25f3
原文节选
第二十五条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_01bc652ff294_25 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_01bc652ff294_25 (f : Key → Fact) :
    evaluate check_01bc652ff294_25 f = .opposed ↔ Opposed check_01bc652ff294_25 f :=
  opposed_iff _ _
example : probes check_01bc652ff294_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77b323c25f3
原文节选
第四十八条（节选）　地方性法规明确要求有关国家机关对专门事项作出配套规定的，有关国家机关应当自法规施行之日起一年内作出规定。
条件义务
-/
def check_01bc652ff294_48 : Clause := .duty "地方性法规明确要求有关国家机关对专门事项作出配套规定的" "有关国家机关" "自法规施行之日起一年内作出规定"
theorem rule_01bc652ff294_48 (f : Key → Fact) :
    evaluate check_01bc652ff294_48 f = .opposed ↔ Opposed check_01bc652ff294_48 f :=
  opposed_iff _ _
example : probes check_01bc652ff294_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
