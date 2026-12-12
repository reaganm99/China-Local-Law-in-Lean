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

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第三十三条（节选）　州人民代表大会法制委员会对有关专门委员会的审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_8a2adb595eb6_33 : Clause := .duty "州人民代表大会法制委员会对有关专门委员会的审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_8a2adb595eb6_33 (f : Key → Fact) :
    evaluate check_8a2adb595eb6_33 f = .opposed ↔ Opposed check_8a2adb595eb6_33 f :=
  opposed_iff _ _
example : probes check_8a2adb595eb6_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第四十六条（节选）　修改自治条例、单行条例、地方性法规的，应当提交修改前后的对照文本。
条件义务
-/
def check_8a2adb595eb6_46 : Clause := .duty "修改自治条例、单行条例、地方性法规的" "" "提交修改前后的对照文本"
theorem rule_8a2adb595eb6_46 (f : Key → Fact) :
    evaluate check_8a2adb595eb6_46 f = .opposed ↔ Opposed check_8a2adb595eb6_46 f :=
  opposed_iff _ _
example : probes check_8a2adb595eb6_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第四十七条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_8a2adb595eb6_47 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_8a2adb595eb6_47 (f : Key → Fact) :
    evaluate check_8a2adb595eb6_47 f = .opposed ↔ Opposed check_8a2adb595eb6_47 f :=
  opposed_iff _ _
example : probes check_8a2adb595eb6_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第五十四条（节选）　自治条例、单行条例对法律、行政法规和本省地方性法规的规定作出变通规定的，应当说明变通的依据及理由。
条件义务
-/
def check_8a2adb595eb6_54 : Clause := .duty "自治条例、单行条例对法律、行政法规和本省地方性法规的规定作出变通规定的" "" "说明变通的依据及理由"
theorem rule_8a2adb595eb6_54 (f : Key → Fact) :
    evaluate check_8a2adb595eb6_54 f = .opposed ↔ Opposed check_8a2adb595eb6_54 f :=
  opposed_iff _ _
example : probes check_8a2adb595eb6_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第三十条（节选）　调解不成的，人民法院应当依法受理。
条件义务
-/
def check_70dc30a3bc9b_30 : Clause := .duty "调解不成的" "人民法院" "依法受理"
theorem rule_70dc30a3bc9b_30 (f : Key → Fact) :
    evaluate check_70dc30a3bc9b_30 f = .opposed ↔ Opposed check_70dc30a3bc9b_30 f :=
  opposed_iff _ _
example : probes check_70dc30a3bc9b_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
