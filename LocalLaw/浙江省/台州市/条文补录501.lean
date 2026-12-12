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

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第十二条（节选）　城市更新专项规划报送本级人民政府批准前，应当经自然资源和规划主管部门开展规划一致性审查。
阶段义务
-/
def check_4464008d9449_12 : Clause := .duty "城市更新专项规划报送本级人民政府批准前" "" "经自然资源和规划主管部门开展规划一致性审查"
theorem rule_4464008d9449_12 (f : Key → Fact) :
    evaluate check_4464008d9449_12 f = .opposed ↔ Opposed check_4464008d9449_12 f :=
  opposed_iff _ _
example : probes check_4464008d9449_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第十四条（节选）　市区重点更新片区策划方案报区人民政府批准前，应当报市住房和城乡建设、自然资源和规划主管部门审查同意。
阶段义务
-/
def check_4464008d9449_14 : Clause := .duty "市区重点更新片区策划方案报区人民政府批准前" "" "报市住房和城乡建设、自然资源和规划主管部门审查同意"
theorem rule_4464008d9449_14 (f : Key → Fact) :
    evaluate check_4464008d9449_14 f = .opposed ↔ Opposed check_4464008d9449_14 f :=
  opposed_iff _ _
example : probes check_4464008d9449_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第十二条（节选）　自然资源和规划部门在编制国土空间详细规划、审查新建住宅小区工程规划设计方案以及规划核实时，应当征求民政部门意见。
阶段义务
-/
def check_173307afd12c_12 : Clause := .duty "自然资源和规划部门在编制国土空间详细规划、审查新建住宅小区工程规划设计方案以及规划核实时" "" "征求民政部门意见"
theorem rule_173307afd12c_12 (f : Key → Fact) :
    evaluate check_173307afd12c_12 f = .opposed ↔ Opposed check_173307afd12c_12 f :=
  opposed_iff _ _
example : probes check_173307afd12c_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文节选
第十六条（节选）　物业服务终止前，物业服务企业或者业主委员会应当通知维护保养单位对在用电梯进行全面检查。
阶段义务
-/
def check_8fe19cdc3d45_16 : Clause := .duty "物业服务终止前" "物业服务企业或者业主委员会" "通知维护保养单位对在用电梯进行全面检查"
theorem rule_8fe19cdc3d45_16 (f : Key → Fact) :
    evaluate check_8fe19cdc3d45_16 f = .opposed ↔ Opposed check_8fe19cdc3d45_16 f :=
  opposed_iff _ _
example : probes check_8fe19cdc3d45_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
