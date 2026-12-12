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

/- 《吐鲁番市大风灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd402a71007ed
原文节选
第十四条（节选）　大风灾害应急处置工作结束后，市、区（县）人民政府应当组织有关部门进行大风灾情调查、评估。
阶段义务
-/
def check_afc1b4cfc2f7_14 : Clause := .duty "大风灾害应急处置工作结束后" "市、区（县）人民政府" "组织有关部门进行大风灾情调查、评估"
theorem rule_afc1b4cfc2f7_14 (f : Key → Fact) :
    evaluate check_afc1b4cfc2f7_14 f = .opposed ↔ Opposed check_afc1b4cfc2f7_14 f :=
  opposed_iff _ _
example : probes check_afc1b4cfc2f7_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吐鲁番市林木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de1547a64fa
原文节选
第十九条（节选）　未经有关部门依法批准，不得擅自改变林地的性质和用途。
批准或同意等前提
-/
def check_25ff0a544b86_19 : Clause := .ban "未经有关部门依法批准" "" "擅自改变林地的性质和用途"
theorem rule_25ff0a544b86_19 (f : Key → Fact) :
    evaluate check_25ff0a544b86_19 f = .opposed ↔ Opposed check_25ff0a544b86_19 f :=
  opposed_iff _ _
example : probes check_25ff0a544b86_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
