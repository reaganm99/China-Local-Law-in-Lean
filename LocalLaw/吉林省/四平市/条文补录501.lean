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

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第九条（节选）　立法规划和年度立法计划通过后，应当向社会公布。
阶段义务
-/
def check_3315e9bdf69c_9 : Clause := .duty "立法规划和年度立法计划通过后" "" "向社会公布"
theorem rule_3315e9bdf69c_9 (f : Key → Fact) :
    evaluate check_3315e9bdf69c_9 f = .opposed ↔ Opposed check_3315e9bdf69c_9 f :=
  opposed_iff _ _
example : probes check_3315e9bdf69c_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四平市市区住宅小区物业管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b6d9df74932
原文节选
第五条（节选）　提供应急服务期间，居民委员会应当组织业主共同决定选聘新物业服务人。
阶段义务
-/
def check_b7b2a3de0bfb_5 : Clause := .duty "提供应急服务期间" "居民委员会" "组织业主共同决定选聘新物业服务人"
theorem rule_b7b2a3de0bfb_5 (f : Key → Fact) :
    evaluate check_b7b2a3de0bfb_5 f = .opposed ↔ Opposed check_b7b2a3de0bfb_5 f :=
  opposed_iff _ _
example : probes check_b7b2a3de0bfb_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
