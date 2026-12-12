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

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第十条（节选）　各有关机关或者部门提出立法建议项目时，应当同时提出建议项目草案及其说明。
阶段义务
-/
def check_d40e41838301_10 : Clause := .duty "各有关机关或者部门提出立法建议项目时" "" "同时提出建议项目草案及其说明"
theorem rule_d40e41838301_10 (f : Key → Fact) :
    evaluate check_d40e41838301_10 f = .opposed ↔ Opposed check_d40e41838301_10 f :=
  opposed_iff _ _
example : probes check_d40e41838301_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第二十九条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_d40e41838301_29 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_d40e41838301_29 (f : Key → Fact) :
    evaluate check_d40e41838301_29 f = .opposed ↔ Opposed check_d40e41838301_29 f :=
  opposed_iff _ _
example : probes check_d40e41838301_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第二十二条（节选）　市、旗县区人民政府每年向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况时，应当报告饮用水水源保护情况。
阶段义务
-/
def check_53f7e8d3f7b3_22 : Clause := .duty "市、旗县区人民政府每年向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况时" "" "报告饮用水水源保护情况"
theorem rule_53f7e8d3f7b3_22 (f : Key → Fact) :
    evaluate check_53f7e8d3f7b3_22 f = .opposed ↔ Opposed check_53f7e8d3f7b3_22 f :=
  opposed_iff _ _
example : probes check_53f7e8d3f7b3_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
