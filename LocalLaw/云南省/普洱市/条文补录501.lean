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

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第十一条（节选）　立法规划草案、年度立法计划草案在通过前，应当报送省人民代表大会及其常务委员会有关委员会征求意见。
阶段义务
-/
def check_d7c735d0cee7_11 : Clause := .duty "立法规划草案、年度立法计划草案在通过前" "" "报送省人民代表大会及其常务委员会有关委员会征求意见"
theorem rule_d7c735d0cee7_11 (f : Key → Fact) :
    evaluate check_d7c735d0cee7_11 f = .opposed ↔ Opposed check_d7c735d0cee7_11 f :=
  opposed_iff _ _
example : probes check_d7c735d0cee7_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第九条（节选）　在开展新建住宅小区项目用地规划、设计条件审查、土地出让合同签订时，应当明确配置养老服务设施要求。
阶段义务
-/
def check_0e62bd00764a_9 : Clause := .duty "在开展新建住宅小区项目用地规划、设计条件审查、土地出让合同签订时" "" "明确配置养老服务设施要求"
theorem rule_0e62bd00764a_9 (f : Key → Fact) :
    evaluate check_0e62bd00764a_9 f = .opposed ↔ Opposed check_0e62bd00764a_9 f :=
  opposed_iff _ _
example : probes check_0e62bd00764a_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
原文节选
第十九条（节选）　河道采砂许可证期限届满或者累计采砂量达到许可总量时，县（区）人民政府水行政主管部门应当依法注销河道采砂许可证。
阶段义务
-/
def check_4f12ed2a15e7_19 : Clause := .duty "河道采砂许可证期限届满或者累计采砂量达到许可总量时" "县（区）人民政府水行政主管部门" "依法注销河道采砂许可证"
theorem rule_4f12ed2a15e7_19 (f : Key → Fact) :
    evaluate check_4f12ed2a15e7_19 f = .opposed ↔ Opposed check_4f12ed2a15e7_19 f :=
  opposed_iff _ _
example : probes check_4f12ed2a15e7_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
