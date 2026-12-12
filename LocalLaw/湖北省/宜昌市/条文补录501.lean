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

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第三十一条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_661ebb005e7d_31 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_661ebb005e7d_31 (f : Key → Fact) :
    evaluate check_661ebb005e7d_31 f = .opposed ↔ Opposed check_661ebb005e7d_31 f :=
  opposed_iff _ _
example : probes check_661ebb005e7d_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第二十七条（节选）　建设单位在业主、业主大会首次选聘物业服务人前，应当采取招标投标方式公开选聘前期物业服务人。
阶段义务
-/
def check_e2d60c21cc54_27 : Clause := .duty "建设单位在业主、业主大会首次选聘物业服务人前" "" "采取招标投标方式公开选聘前期物业服务人"
theorem rule_e2d60c21cc54_27 (f : Key → Fact) :
    evaluate check_e2d60c21cc54_27 f = .opposed ↔ Opposed check_e2d60c21cc54_27 f :=
  opposed_iff _ _
example : probes check_e2d60c21cc54_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第四十六条（节选）　业主、物业使用人装饰装修房屋时，应当事先告知物业服务人。
阶段义务
-/
def check_e2d60c21cc54_46 : Clause := .duty "业主、物业使用人装饰装修房屋时" "" "事先告知物业服务人"
theorem rule_e2d60c21cc54_46 (f : Key → Fact) :
    evaluate check_e2d60c21cc54_46 f = .opposed ↔ Opposed check_e2d60c21cc54_46 f :=
  opposed_iff _ _
example : probes check_e2d60c21cc54_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
