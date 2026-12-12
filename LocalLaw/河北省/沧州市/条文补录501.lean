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

/- 《沧州市公共停车场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5
原文节选
第十二条（节选）　公共停车场投入使用后，不得擅自停止使用、改作他用或者减少规划确定的停车泊位数量。
阶段禁止
-/
def check_86ce3c6480e9_12 : Clause := .ban "公共停车场投入使用后" "" "擅自停止使用、改作他用或者减少规划确定的停车泊位数量"
theorem rule_86ce3c6480e9_12 (f : Key → Fact) :
    evaluate check_86ce3c6480e9_12 f = .opposed ↔ Opposed check_86ce3c6480e9_12 f :=
  opposed_iff _ _
example : probes check_86ce3c6480e9_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第三十九条（节选）　专门委员会之间对法规草案的重要意见不一致时，应当向常务委员会主任会议报告。
阶段义务
-/
def check_97292c2c5e99_39 : Clause := .duty "专门委员会之间对法规草案的重要意见不一致时" "" "向常务委员会主任会议报告"
theorem rule_97292c2c5e99_39 (f : Key → Fact) :
    evaluate check_97292c2c5e99_39 f = .opposed ↔ Opposed check_97292c2c5e99_39 f :=
  opposed_iff _ _
example : probes check_97292c2c5e99_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第十二条（节选）　设计方案确需改变时，应当经原批准机关审批。
阶段义务
-/
def check_aa8f62a46f6d_12 : Clause := .duty "设计方案确需改变时" "" "经原批准机关审批"
theorem rule_aa8f62a46f6d_12 (f : Key → Fact) :
    evaluate check_aa8f62a46f6d_12 f = .opposed ↔ Opposed check_aa8f62a46f6d_12 f :=
  opposed_iff _ _
example : probes check_aa8f62a46f6d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沧州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573
原文节选
第二十八条（节选）　爱国卫生义务监督员在进行监督时，应当佩戴标志或者出示证件。
阶段义务
-/
def check_bb1eab8ac1fa_28 : Clause := .duty "爱国卫生义务监督员在进行监督时" "" "佩戴标志或者出示证件"
theorem rule_bb1eab8ac1fa_28 (f : Key → Fact) :
    evaluate check_bb1eab8ac1fa_28 f = .opposed ↔ Opposed check_bb1eab8ac1fa_28 f :=
  opposed_iff _ _
example : probes check_bb1eab8ac1fa_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文节选
第二十九条（节选）　住宅小区电梯经过安全评估后，电梯使用单位应当将评估结论张贴在电梯轿厢内或者出入口处的显著位置。
阶段义务
-/
def check_729e86370a9c_29 : Clause := .duty "住宅小区电梯经过安全评估后" "电梯使用单位" "将评估结论张贴在电梯轿厢内或者出入口处的显著位置"
theorem rule_729e86370a9c_29 (f : Key → Fact) :
    evaluate check_729e86370a9c_29 f = .opposed ↔ Opposed check_729e86370a9c_29 f :=
  opposed_iff _ _
example : probes check_729e86370a9c_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文节选
第三十七条（节选）　特种设备安全监督管理部门接到有关电梯事故报告后，应当立即组织查证核实。
阶段义务
-/
def check_729e86370a9c_37 : Clause := .duty "特种设备安全监督管理部门接到有关电梯事故报告后" "" "立即组织查证核实"
theorem rule_729e86370a9c_37 (f : Key → Fact) :
    evaluate check_729e86370a9c_37 f = .opposed ↔ Opposed check_729e86370a9c_37 f :=
  opposed_iff _ _
example : probes check_729e86370a9c_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
