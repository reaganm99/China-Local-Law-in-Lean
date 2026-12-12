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

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第十条（节选）　各有关机关或者部门提出立法建议项目时，应当同时提出立法建议项目草案及其说明。
阶段义务
-/
def check_84393de6381b_10 : Clause := .duty "各有关机关或者部门提出立法建议项目时" "" "同时提出立法建议项目草案及其说明"
theorem rule_84393de6381b_10 (f : Key → Fact) :
    evaluate check_84393de6381b_10 f = .opposed ↔ Opposed check_84393de6381b_10 f :=
  opposed_iff _ _
example : probes check_84393de6381b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第二十九条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_84393de6381b_29 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_84393de6381b_29 (f : Key → Fact) :
    evaluate check_84393de6381b_29 f = .opposed ↔ Opposed check_84393de6381b_29 f :=
  opposed_iff _ _
example : probes check_84393de6381b_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文节选
第二十条（节选）　在历史文化街区和历史建筑保护范围内进行建设活动时，不得减少原有的绿地面积。
阶段禁止
-/
def check_716b915a4f5e_20 : Clause := .ban "在历史文化街区和历史建筑保护范围内进行建设活动时" "" "减少原有的绿地面积"
theorem rule_716b915a4f5e_20 (f : Key → Fact) :
    evaluate check_716b915a4f5e_20 f = .opposed ↔ Opposed check_716b915a4f5e_20 f :=
  opposed_iff _ _
example : probes check_716b915a4f5e_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第十一条（节选）　新安装的载人电梯交付使用前，建设单位应当完成电梯轿厢和井道移动通信信号覆盖。
阶段义务
-/
def check_cfd7fc1dd184_11 : Clause := .duty "新安装的载人电梯交付使用前" "建设单位" "完成电梯轿厢和井道移动通信信号覆盖"
theorem rule_cfd7fc1dd184_11 (f : Key → Fact) :
    evaluate check_cfd7fc1dd184_11 f = .opposed ↔ Opposed check_cfd7fc1dd184_11 f :=
  opposed_iff _ _
example : probes check_cfd7fc1dd184_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
