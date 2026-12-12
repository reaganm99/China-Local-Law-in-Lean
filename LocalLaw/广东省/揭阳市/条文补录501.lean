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

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第四十一条（节选）　建设单位按照法律、法规规定和物业买卖合同约定向物业买受人交付物业时，应当将物业承接查验协议一并交付给物业买受人。
阶段义务
-/
def check_a0526a89e243_41 : Clause := .duty "建设单位按照法律、法规规定和物业买卖合同约定向物业买受人交付物业时" "" "将物业承接查验协议一并交付给物业买受人"
theorem rule_a0526a89e243_41 (f : Key → Fact) :
    evaluate check_a0526a89e243_41 f = .opposed ↔ Opposed check_a0526a89e243_41 f :=
  opposed_iff _ _
example : probes check_a0526a89e243_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第五十一条（节选）　物业服务合同终止前，物业服务人不得擅自撤离物业管理区域、停止物业服务。
阶段禁止
-/
def check_a0526a89e243_51 : Clause := .ban "物业服务合同终止前" "物业服务人" "擅自撤离物业管理区域、停止物业服务"
theorem rule_a0526a89e243_51 (f : Key → Fact) :
    evaluate check_a0526a89e243_51 f = .opposed ↔ Opposed check_a0526a89e243_51 f :=
  opposed_iff _ _
example : probes check_a0526a89e243_51 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第五十三条（节选）　市人民代表大会专门委员会审议地方性法规案时，应当召开全体会议。
阶段义务
-/
def check_7c8889f3aa24_53 : Clause := .duty "市人民代表大会专门委员会审议地方性法规案时" "" "召开全体会议"
theorem rule_7c8889f3aa24_53 (f : Key → Fact) :
    evaluate check_7c8889f3aa24_53 f = .opposed ↔ Opposed check_7c8889f3aa24_53 f :=
  opposed_iff _ _
example : probes check_7c8889f3aa24_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第五十四条（节选）　市人民代表大会专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_7c8889f3aa24_54 : Clause := .duty "市人民代表大会专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_7c8889f3aa24_54 (f : Key → Fact) :
    evaluate check_7c8889f3aa24_54 f = .opposed ↔ Opposed check_7c8889f3aa24_54 f :=
  opposed_iff _ _
example : probes check_7c8889f3aa24_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文节选
第二十条（节选）　未经道路主管部门和公安机关交通管理部门批准，不得擅自占用或者挖掘城市道路。
批准或同意等前提
-/
def check_08d869833df1_20 : Clause := .ban "未经道路主管部门和公安机关交通管理部门批准" "" "擅自占用或者挖掘城市道路"
theorem rule_08d869833df1_20 (f : Key → Fact) :
    evaluate check_08d869833df1_20 f = .opposed ↔ Opposed check_08d869833df1_20 f :=
  opposed_iff _ _
example : probes check_08d869833df1_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
