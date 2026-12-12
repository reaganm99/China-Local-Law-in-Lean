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

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第十七条（节选）　立法规划和年度立法计划草案由主任会议通过后，应当向社会公布。
阶段义务
-/
def check_5da7cfe53458_17 : Clause := .duty "立法规划和年度立法计划草案由主任会议通过后" "" "向社会公布"
theorem rule_5da7cfe53458_17 (f : Key → Fact) :
    evaluate check_5da7cfe53458_17 f = .opposed ↔ Opposed check_5da7cfe53458_17 f :=
  opposed_iff _ _
example : probes check_5da7cfe53458_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第二十一条（节选）　法规案在提请市人民代表大会或者其常务委员会第一次审议前，应当做好重大问题不同意见的协调工作。
阶段义务
-/
def check_5da7cfe53458_21 : Clause := .duty "法规案在提请市人民代表大会或者其常务委员会第一次审议前" "" "做好重大问题不同意见的协调工作"
theorem rule_5da7cfe53458_21 (f : Key → Fact) :
    evaluate check_5da7cfe53458_21 f = .opposed ↔ Opposed check_5da7cfe53458_21 f :=
  opposed_iff _ _
example : probes check_5da7cfe53458_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第三十二条（节选）　有关单位接到举报后，应当及时调查处理。
阶段义务
-/
def check_d49ce57f65e5_32 : Clause := .duty "有关单位接到举报后" "" "及时调查处理"
theorem rule_d49ce57f65e5_32 (f : Key → Fact) :
    evaluate check_d49ce57f65e5_32 f = .opposed ↔ Opposed check_d49ce57f65e5_32 f :=
  opposed_iff _ _
example : probes check_d49ce57f65e5_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第十四条（节选）　新安装的乘客电梯交付使用前，建设单位应当完成电梯轿厢和井道的移动通信信号覆盖。
阶段义务
-/
def check_06d3b005f081_14 : Clause := .duty "新安装的乘客电梯交付使用前" "建设单位" "完成电梯轿厢和井道的移动通信信号覆盖"
theorem rule_06d3b005f081_14 (f : Key → Fact) :
    evaluate check_06d3b005f081_14 f = .opposed ↔ Opposed check_06d3b005f081_14 f :=
  opposed_iff _ _
example : probes check_06d3b005f081_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
