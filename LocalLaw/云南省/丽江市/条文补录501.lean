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

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文节选
第十条（节选）　立法规划草案和年度立法计划草案在通过前，应当报送省人民代表大会及其常务委员会有关委员会征求意见。
阶段义务
-/
def check_ce7feb9a3e25_10 : Clause := .duty "立法规划草案和年度立法计划草案在通过前" "" "报送省人民代表大会及其常务委员会有关委员会征求意见"
theorem rule_ce7feb9a3e25_10 (f : Key → Fact) :
    evaluate check_ce7feb9a3e25_10 f = .opposed ↔ Opposed check_ce7feb9a3e25_10 f :=
  opposed_iff _ _
example : probes check_ce7feb9a3e25_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文节选
第三十九条（节选）　常务委员会会议第一次审议地方性法规案后，有关委员会应当研究并整理常务委员会组成人员的审议意见。
阶段义务
-/
def check_ce7feb9a3e25_39 : Clause := .duty "常务委员会会议第一次审议地方性法规案后" "有关委员会" "研究并整理常务委员会组成人员的审议意见"
theorem rule_ce7feb9a3e25_39 (f : Key → Fact) :
    evaluate check_ce7feb9a3e25_39 f = .opposed ↔ Opposed check_ce7feb9a3e25_39 f :=
  opposed_iff _ _
example : probes check_ce7feb9a3e25_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第三十四条（节选）　城乡规划主管部门在审批涉及城市道路交通的新建项目和新建、改建、扩建城市道路时，应当征求住房城乡建设、交通运输、公安、交警、水务、旅游、文化等部门的意见。
阶段义务
-/
def check_66e083786c55_34 : Clause := .duty "城乡规划主管部门在审批涉及城市道路交通的新建项目和新建、改建、扩建城市道路时" "" "征求住房城乡建设、交通运输、公安、交警、水务、旅游、文化等部门的意见"
theorem rule_66e083786c55_34 (f : Key → Fact) :
    evaluate check_66e083786c55_34 f = .opposed ↔ Opposed check_66e083786c55_34 f :=
  opposed_iff _ _
example : probes check_66e083786c55_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽江市漾弓江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc
原文节选
第二十三条（节选）　未经相关部门批准，任何组织和个人不得擅自改变河道原有走向。
批准或同意等前提
-/
def check_05e1837b6982_23 : Clause := .ban "未经相关部门批准" "任何组织和个人" "擅自改变河道原有走向"
theorem rule_05e1837b6982_23 (f : Key → Fact) :
    evaluate check_05e1837b6982_23 f = .opposed ↔ Opposed check_05e1837b6982_23 f :=
  opposed_iff _ _
example : probes check_05e1837b6982_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第二十七条（节选）　供水主管部门接到报告后，应当通报生态环境、卫生健康、水行政等部门。
阶段义务
-/
def check_c3ea6ddcb00c_27 : Clause := .duty "供水主管部门接到报告后" "" "通报生态环境、卫生健康、水行政等部门"
theorem rule_c3ea6ddcb00c_27 (f : Key → Fact) :
    evaluate check_c3ea6ddcb00c_27 f = .opposed ↔ Opposed check_c3ea6ddcb00c_27 f :=
  opposed_iff _ _
example : probes check_c3ea6ddcb00c_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
