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

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第三十七条（节选）　委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_c1a3abfdb4f8_37 : Clause := .duty "委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_c1a3abfdb4f8_37 (f : Key → Fact) :
    evaluate check_c1a3abfdb4f8_37 f = .opposed ↔ Opposed check_c1a3abfdb4f8_37 f :=
  opposed_iff _ _
example : probes check_c1a3abfdb4f8_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第四十八条（节选）　法规公布后，应当及时在常务委员会公报和市人大信息网以及在本行政区域范围内发行的报纸上刊载。
阶段义务
-/
def check_c1a3abfdb4f8_48 : Clause := .duty "法规公布后" "" "及时在常务委员会公报和市人大信息网以及在本行政区域范围内发行的报纸上刊载"
theorem rule_c1a3abfdb4f8_48 (f : Key → Fact) :
    evaluate check_c1a3abfdb4f8_48 f = .opposed ↔ Opposed check_c1a3abfdb4f8_48 f :=
  opposed_iff _ _
example : probes check_c1a3abfdb4f8_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第二十七条（节选）　红色文化遗址出现重大险情或者存在重大安全隐患时，文化行政主管部门应当采取抢救性保护和修缮措施。
阶段义务
-/
def check_131dc940e8c6_27 : Clause := .duty "红色文化遗址出现重大险情或者存在重大安全隐患时" "文化行政主管部门" "采取抢救性保护和修缮措施"
theorem rule_131dc940e8c6_27 (f : Key → Fact) :
    evaluate check_131dc940e8c6_27 f = .opposed ↔ Opposed check_131dc940e8c6_27 f :=
  opposed_iff _ _
example : probes check_131dc940e8c6_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
