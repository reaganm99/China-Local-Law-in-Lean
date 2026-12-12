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

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第十一条（节选）　建设单位出售该物业管理区域内的房屋时，应当向买受人明示业主大会决定的事项。
阶段义务
-/
def check_a25b383dc692_11 : Clause := .duty "建设单位出售该物业管理区域内的房屋时" "" "向买受人明示业主大会决定的事项"
theorem rule_a25b383dc692_11 (f : Key → Fact) :
    evaluate check_a25b383dc692_11 f = .opposed ↔ Opposed check_a25b383dc692_11 f :=
  opposed_iff _ _
example : probes check_a25b383dc692_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第十三条（节选）　业主代表在参加业主大会前，应当就会议拟讨论的事项征求所代表的业主意见。
阶段义务
-/
def check_a25b383dc692_13 : Clause := .duty "业主代表在参加业主大会前" "" "就会议拟讨论的事项征求所代表的业主意见"
theorem rule_a25b383dc692_13 (f : Key → Fact) :
    evaluate check_a25b383dc692_13 f = .opposed ↔ Opposed check_a25b383dc692_13 f :=
  opposed_iff _ _
example : probes check_a25b383dc692_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第十三条（节选）　城乡规划行政主管部门在核定建设项目用地位置和界线时，应当兼顾管线安全和树木生长需要。
阶段义务
-/
def check_49cd2bc0ffd3_13 : Clause := .duty "城乡规划行政主管部门在核定建设项目用地位置和界线时" "" "兼顾管线安全和树木生长需要"
theorem rule_49cd2bc0ffd3_13 (f : Key → Fact) :
    evaluate check_49cd2bc0ffd3_13 f = .opposed ↔ Opposed check_49cd2bc0ffd3_13 f :=
  opposed_iff _ _
example : probes check_49cd2bc0ffd3_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
