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

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第二十七条（节选）　市人民代表大会专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_239aa8b2b51d_27 : Clause := .duty "市人民代表大会专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_239aa8b2b51d_27 (f : Key → Fact) :
    evaluate check_239aa8b2b51d_27 f = .opposed ↔ Opposed check_239aa8b2b51d_27 f :=
  opposed_iff _ _
example : probes check_239aa8b2b51d_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《益阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f
原文节选
第十六条（节选）　在一级山体水体保护范围周边修建建筑物、构筑物和设施时，应当保持山体水体的景观通透。
阶段义务
-/
def check_0aa0c0866e5c_16 : Clause := .duty "在一级山体水体保护范围周边修建建筑物、构筑物和设施时" "" "保持山体水体的景观通透"
theorem rule_0aa0c0866e5c_16 (f : Key → Fact) :
    evaluate check_0aa0c0866e5c_16 f = .opposed ↔ Opposed check_0aa0c0866e5c_16 f :=
  opposed_iff _ _
example : probes check_0aa0c0866e5c_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
