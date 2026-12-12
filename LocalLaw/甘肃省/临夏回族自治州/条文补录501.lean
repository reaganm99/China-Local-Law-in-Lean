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

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第十二条（节选）　提出立法建议项目时，应当送交立法项目建议书。
阶段义务
-/
def check_33bf3bc0a0e0_12 : Clause := .duty "提出立法建议项目时" "" "送交立法项目建议书"
theorem rule_33bf3bc0a0e0_12 (f : Key → Fact) :
    evaluate check_33bf3bc0a0e0_12 f = .opposed ↔ Opposed check_33bf3bc0a0e0_12 f :=
  opposed_iff _ _
example : probes check_33bf3bc0a0e0_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
