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

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第三十七条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议。
阶段义务
-/
def check_73c48b1aaf1b_37 : Clause := .duty "专门委员会审议地方性法规案时" "" "召开全体会议审议"
theorem rule_73c48b1aaf1b_37 (f : Key → Fact) :
    evaluate check_73c48b1aaf1b_37 f = .opposed ↔ Opposed check_73c48b1aaf1b_37 f :=
  opposed_iff _ _
example : probes check_73c48b1aaf1b_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第五条（节选）　自治州各级国家机关和事业单位执行职务时，应当使用藏语言文字或者国家通用语言文字。
阶段义务
-/
def check_13bff76714e9_5 : Clause := .duty "自治州各级国家机关和事业单位执行职务时" "" "使用藏语言文字或者国家通用语言文字"
theorem rule_13bff76714e9_5 (f : Key → Fact) :
    evaluate check_13bff76714e9_5 f = .opposed ↔ Opposed check_13bff76714e9_5 f :=
  opposed_iff _ _
example : probes check_13bff76714e9_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第三十四条（节选）　自治州各级国家机关、人民团体、事业单位在招录与语言环境直接关联的公务员、工作人员时，应当把藏语言文字作为重要考试内容。
阶段义务
-/
def check_13bff76714e9_34 : Clause := .duty "自治州各级国家机关、人民团体、事业单位在招录与语言环境直接关联的公务员、工作人员时" "" "把藏语言文字作为重要考试内容"
theorem rule_13bff76714e9_34 (f : Key → Fact) :
    evaluate check_13bff76714e9_34 f = .opposed ↔ Opposed check_13bff76714e9_34 f :=
  opposed_iff _ _
example : probes check_13bff76714e9_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
