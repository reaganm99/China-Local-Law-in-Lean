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

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第二十一条（节选）　制定城市公共汽车客运线网优化调整方案时，应当公开征求社会各方面的意见和建议。
阶段义务
-/
def check_5d78b5f33c4b_21 : Clause := .duty "制定城市公共汽车客运线网优化调整方案时" "" "公开征求社会各方面的意见和建议"
theorem rule_5d78b5f33c4b_21 (f : Key → Fact) :
    evaluate check_5d78b5f33c4b_21 f = .opposed ↔ Opposed check_5d78b5f33c4b_21 f :=
  opposed_iff _ _
example : probes check_5d78b5f33c4b_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第二十四条（节选）　在工业遗产保护区内规划建设项目时，城乡规划部门应当征求本级文物行政主管部门的意见。
阶段义务
-/
def check_0f896e9abd33_24 : Clause := .duty "在工业遗产保护区内规划建设项目时" "城乡规划部门" "征求本级文物行政主管部门的意见"
theorem rule_0f896e9abd33_24 (f : Key → Fact) :
    evaluate check_0f896e9abd33_24 f = .opposed ↔ Opposed check_0f896e9abd33_24 f :=
  opposed_iff _ _
example : probes check_0f896e9abd33_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第二十七条（节选）　快件收派人员上门服务时，应当按照快递服务标准要求穿着具有快递品牌标识的统一工装并佩戴工号牌或者胸卡。
阶段义务
-/
def check_21a3c99fbc5d_27 : Clause := .duty "快件收派人员上门服务时" "" "按照快递服务标准要求穿着具有快递品牌标识的统一工装并佩戴工号牌或者胸卡"
theorem rule_21a3c99fbc5d_27 (f : Key → Fact) :
    evaluate check_21a3c99fbc5d_27 f = .opposed ↔ Opposed check_21a3c99fbc5d_27 f :=
  opposed_iff _ _
example : probes check_21a3c99fbc5d_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第十二条（节选）　自然资源和规划主管部门在编制和审查沿河城乡规划时，应当事先征求水行政主管部门的意见。
阶段义务
-/
def check_75e68386fdae_12 : Clause := .duty "自然资源和规划主管部门在编制和审查沿河城乡规划时" "" "事先征求水行政主管部门的意见"
theorem rule_75e68386fdae_12 (f : Key → Fact) :
    evaluate check_75e68386fdae_12 f = .opposed ↔ Opposed check_75e68386fdae_12 f :=
  opposed_iff _ _
example : probes check_75e68386fdae_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
