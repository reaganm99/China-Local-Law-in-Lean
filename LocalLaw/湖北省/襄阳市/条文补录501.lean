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

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文节选
第十一条（节选）　襄阳古城保护与利用规划在报送批准前，应当报请市人民代表大会常务委员会审议。
阶段义务
-/
def check_afa446c5bbe6_11 : Clause := .duty "襄阳古城保护与利用规划在报送批准前" "" "报请市人民代表大会常务委员会审议"
theorem rule_afa446c5bbe6_11 (f : Key → Fact) :
    evaluate check_afa446c5bbe6_11 f = .opposed ↔ Opposed check_afa446c5bbe6_11 f :=
  opposed_iff _ _
example : probes check_afa446c5bbe6_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第三十一条（节选）　专门委员会、常务委员会工作机构之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_4fa823215d34_31 : Clause := .duty "专门委员会、常务委员会工作机构之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_4fa823215d34_31 (f : Key → Fact) :
    evaluate check_4fa823215d34_31 f = .opposed ↔ Opposed check_4fa823215d34_31 f :=
  opposed_iff _ _
example : probes check_4fa823215d34_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
