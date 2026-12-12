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

/- 《博尔塔拉蒙古自治州语言文字工作管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ea482865b6d39
原文节选
第十二条（节选）　民政、公安、住建、旅游、商业、工商、税务、邮政、通信、铁路、交通、民航、电力、银行、保险、医院等在提供公共服务时，应当规范使用自治州通用语言文字。
阶段义务
-/
def check_31e098dac39d_12 : Clause := .duty "民政、公安、住建、旅游、商业、工商、税务、邮政、通信、铁路、交通、民航、电力、银行、保险、医院等在提供公共服务时" "" "规范使用自治州通用语言文字"
theorem rule_31e098dac39d_12 (f : Key → Fact) :
    evaluate check_31e098dac39d_12 f = .opposed ↔ Opposed check_31e098dac39d_12 f :=
  opposed_iff _ _
example : probes check_31e098dac39d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《博尔塔拉蒙古自治州语言文字工作管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ea482865b6d39
原文节选
第十四条（节选）　自治州的自治机关执行职务时，应当使用自治州通用语言文字。
阶段义务
-/
def check_31e098dac39d_14 : Clause := .duty "自治州的自治机关执行职务时" "" "使用自治州通用语言文字"
theorem rule_31e098dac39d_14 (f : Key → Fact) :
    evaluate check_31e098dac39d_14 f = .opposed ↔ Opposed check_31e098dac39d_14 f :=
  opposed_iff _ _
example : probes check_31e098dac39d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《博尔塔拉蒙古自治州语言文字工作管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ea482865b6d39
原文节选
第十五条（节选）　自治州召开一类会议时，应当使用自治州通用语言文字。
阶段义务
-/
def check_31e098dac39d_15 : Clause := .duty "自治州召开一类会议时" "" "使用自治州通用语言文字"
theorem rule_31e098dac39d_15 (f : Key → Fact) :
    evaluate check_31e098dac39d_15 f = .opposed ↔ Opposed check_31e098dac39d_15 f :=
  opposed_iff _ _
example : probes check_31e098dac39d_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《博尔塔拉蒙古自治州语言文字工作管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ea482865b6d39
原文节选
第二十一条（节选）　制作印章时，应当持语言文字管理部门核对后的材料到公安部门备案。
阶段义务
-/
def check_31e098dac39d_21 : Clause := .duty "制作印章时" "" "持语言文字管理部门核对后的材料到公安部门备案"
theorem rule_31e098dac39d_21 (f : Key → Fact) :
    evaluate check_31e098dac39d_21 f = .opposed ↔ Opposed check_31e098dac39d_21 f :=
  opposed_iff _ _
example : probes check_31e098dac39d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
