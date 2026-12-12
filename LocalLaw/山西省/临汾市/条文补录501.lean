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

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第九条（节选）　各级人民政府及其有关部门接到举报后，应当及时调查处理。
阶段义务
-/
def check_d2161f2e7789_9 : Clause := .duty "各级人民政府及其有关部门接到举报后" "" "及时调查处理"
theorem rule_d2161f2e7789_9 (f : Key → Fact) :
    evaluate check_d2161f2e7789_9 f = .opposed ↔ Opposed check_d2161f2e7789_9 f :=
  opposed_iff _ _
example : probes check_d2161f2e7789_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第二十二条（节选）　法规案在提请市人民代表大会或者常务委员会审议前，应当做好重大问题不同意见的协调工作。
阶段义务
-/
def check_832ca0ef4d41_22 : Clause := .duty "法规案在提请市人民代表大会或者常务委员会审议前" "" "做好重大问题不同意见的协调工作"
theorem rule_832ca0ef4d41_22 (f : Key → Fact) :
    evaluate check_832ca0ef4d41_22 f = .opposed ↔ Opposed check_832ca0ef4d41_22 f :=
  opposed_iff _ _
example : probes check_832ca0ef4d41_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第二十九条（节选）　供水主管部门接到报告后，应当通报生态环境、卫生健康健康、水行政等有关部门。
阶段义务
-/
def check_95c4083e6d74_29 : Clause := .duty "供水主管部门接到报告后" "" "通报生态环境、卫生健康健康、水行政等有关部门"
theorem rule_95c4083e6d74_29 (f : Key → Fact) :
    evaluate check_95c4083e6d74_29 f = .opposed ↔ Opposed check_95c4083e6d74_29 f :=
  opposed_iff _ _
example : probes check_95c4083e6d74_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第三十三条（节选）　饮用水水源保护区确定后，县级以上人民政府生态环境行政主管部门应当及时通知同级公安机关。
阶段义务
-/
def check_95c4083e6d74_33 : Clause := .duty "饮用水水源保护区确定后" "县级以上人民政府生态环境行政主管部门" "及时通知同级公安机关"
theorem rule_95c4083e6d74_33 (f : Key → Fact) :
    evaluate check_95c4083e6d74_33 f = .opposed ↔ Opposed check_95c4083e6d74_33 f :=
  opposed_iff _ _
example : probes check_95c4083e6d74_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
