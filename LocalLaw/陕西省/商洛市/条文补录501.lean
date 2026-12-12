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

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第四十八条（节选）　专业经营单位对专业设施设备进行维修、养护、更新时，业主、物业服务企业应当配合。
阶段义务
-/
def check_fce4f4cb8ec2_48 : Clause := .duty "专业经营单位对专业设施设备进行维修、养护、更新时" "业主、物业服务企业" "配合"
theorem rule_fce4f4cb8ec2_48 (f : Key → Fact) :
    evaluate check_fce4f4cb8ec2_48 f = .opposed ↔ Opposed check_fce4f4cb8ec2_48 f :=
  opposed_iff _ _
example : probes check_fce4f4cb8ec2_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第二十五条（节选）　有关的委员会之间对法规草案的重要问题意见不一致时，应当向常务委员会主任会议报告。
阶段义务
-/
def check_00137d7bc0d4_25 : Clause := .duty "有关的委员会之间对法规草案的重要问题意见不一致时" "" "向常务委员会主任会议报告"
theorem rule_00137d7bc0d4_25 (f : Key → Fact) :
    evaluate check_00137d7bc0d4_25 f = .opposed ↔ Opposed check_00137d7bc0d4_25 f :=
  opposed_iff _ _
example : probes check_00137d7bc0d4_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第六十八条（节选）　市人民代表大会及其常务委员会新制定或者修改的市地方性法规实施一年后，执法部门应当将市地方性法规实施情况书面报告市人民代表大会法制委员会和有关的专门委员会、常务委员会有关的工作委员会。
阶段义务
-/
def check_00137d7bc0d4_68 : Clause := .duty "市人民代表大会及其常务委员会新制定或者修改的市地方性法规实施一年后" "执法部门" "将市地方性法规实施情况书面报告市人民代表大会法制委员会和有关的专门委员会、常务委员会有关的工作委员会"
theorem rule_00137d7bc0d4_68 (f : Key → Fact) :
    evaluate check_00137d7bc0d4_68 f = .opposed ↔ Opposed check_00137d7bc0d4_68 f :=
  opposed_iff _ _
example : probes check_00137d7bc0d4_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第十条（节选）　编制有关开发利用规划或者建设对大气环境有影响的项目时，应当依法进行生态环境影响评价。
阶段义务
-/
def check_b5e6b62656eb_10 : Clause := .duty "编制有关开发利用规划或者建设对大气环境有影响的项目时" "" "依法进行生态环境影响评价"
theorem rule_b5e6b62656eb_10 (f : Key → Fact) :
    evaluate check_b5e6b62656eb_10 f = .opposed ↔ Opposed check_b5e6b62656eb_10 f :=
  opposed_iff _ _
example : probes check_b5e6b62656eb_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商洛市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada5a687fd1
原文节选
第十二条（节选）　任何单位和个人在燃放烟花爆竹后，应当及时清理现场残留物。
阶段义务
-/
def check_9c05a0e62d30_12 : Clause := .duty "任何单位和个人在燃放烟花爆竹后" "" "及时清理现场残留物"
theorem rule_9c05a0e62d30_12 (f : Key → Fact) :
    evaluate check_9c05a0e62d30_12 f = .opposed ↔ Opposed check_9c05a0e62d30_12 f :=
  opposed_iff _ _
example : probes check_9c05a0e62d30_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
