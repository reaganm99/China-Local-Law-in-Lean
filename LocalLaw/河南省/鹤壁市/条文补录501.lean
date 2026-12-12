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

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第十五条（节选）　市人民代表大会及其常务委员会、市人民政府制定涉及卫河保护的地方性法规、政府规章时，应当加强与安阳市、新乡市、焦作市、濮阳市在立项、起草、调研等各个环节的沟通与协作。
阶段义务
-/
def check_856b8d6d6417_15 : Clause := .duty "市人民代表大会及其常务委员会、市人民政府制定涉及卫河保护的地方性法规、政府规章时" "" "加强与安阳市、新乡市、焦作市、濮阳市在立项、起草、调研等各个环节的沟通与协作"
theorem rule_856b8d6d6417_15 (f : Key → Fact) :
    evaluate check_856b8d6d6417_15 f = .opposed ↔ Opposed check_856b8d6d6417_15 f :=
  opposed_iff _ _
example : probes check_856b8d6d6417_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第三十七条（节选）　常务委员会对地方性法规草案第一次审议后，常务委员会法制工作委员会应当及时向省人民代表大会常务委员会法制工作委员会送交地方性法规草案征询意见。
阶段义务
-/
def check_5839faa4836e_37 : Clause := .duty "常务委员会对地方性法规草案第一次审议后" "常务委员会法制工作委员会" "及时向省人民代表大会常务委员会法制工作委员会送交地方性法规草案征询意见"
theorem rule_5839faa4836e_37 (f : Key → Fact) :
    evaluate check_5839faa4836e_37 f = .opposed ↔ Opposed check_5839faa4836e_37 f :=
  opposed_iff _ _
example : probes check_5839faa4836e_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第四十二条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_5839faa4836e_42 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_5839faa4836e_42 (f : Key → Fact) :
    evaluate check_5839faa4836e_42 f = .opposed ↔ Opposed check_5839faa4836e_42 f :=
  opposed_iff _ _
example : probes check_5839faa4836e_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第十五条（节选）　发现路面损坏时，应当及时组织修复。
阶段义务
-/
def check_c9df224107f8_15 : Clause := .duty "发现路面损坏时" "" "及时组织修复"
theorem rule_c9df224107f8_15 (f : Key → Fact) :
    evaluate check_c9df224107f8_15 f = .opposed ↔ Opposed check_c9df224107f8_15 f :=
  opposed_iff _ _
example : probes check_c9df224107f8_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第二十四条（节选）　新建、改建、扩建固定资产投资项目竣工验收时，住房与城乡建设等行政主管部门应当依法进行节能和环保验收。
阶段义务
-/
def check_815670e9a2aa_24 : Clause := .duty "新建、改建、扩建固定资产投资项目竣工验收时" "住房与城乡建设等行政主管部门" "依法进行节能和环保验收"
theorem rule_815670e9a2aa_24 (f : Key → Fact) :
    evaluate check_815670e9a2aa_24 f = .opposed ↔ Opposed check_815670e9a2aa_24 f :=
  opposed_iff _ _
example : probes check_815670e9a2aa_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第二十六条（节选）　市、县（区）精神文明建设指导机构在评选表彰各类文明创建先进时，应当将文明行为表现情况作为评选标准和推选条件。
阶段义务
-/
def check_7ba15b4c85b7_26 : Clause := .duty "市、县（区）精神文明建设指导机构在评选表彰各类文明创建先进时" "" "将文明行为表现情况作为评选标准和推选条件"
theorem rule_7ba15b4c85b7_26 (f : Key → Fact) :
    evaluate check_7ba15b4c85b7_26 f = .opposed ↔ Opposed check_7ba15b4c85b7_26 f :=
  opposed_iff _ _
example : probes check_7ba15b4c85b7_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹤壁市民营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc
原文节选
第九条（节选）　在政府采购和招标投标等公共资源交易活动中，不得设置或者变相设置排斥民营企业的条件。
阶段禁止
-/
def check_ca5b4197d59e_9 : Clause := .ban "在政府采购和招标投标等公共资源交易活动中" "" "设置或者变相设置排斥民营企业的条件"
theorem rule_ca5b4197d59e_9 (f : Key → Fact) :
    evaluate check_ca5b4197d59e_9 f = .opposed ↔ Opposed check_ca5b4197d59e_9 f :=
  opposed_iff _ _
example : probes check_ca5b4197d59e_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
原文节选
第十七条（节选）　对古城保护范围内的建设项目作出规划许可之前，浚县人民政府规划主管部门应当征求文物、住房城乡建设主管部门以及古城保护管理机构的意见。
阶段义务
-/
def check_a41118621cb2_17 : Clause := .duty "对古城保护范围内的建设项目作出规划许可之前" "浚县人民政府规划主管部门" "征求文物、住房城乡建设主管部门以及古城保护管理机构的意见"
theorem rule_a41118621cb2_17 (f : Key → Fact) :
    evaluate check_a41118621cb2_17 f = .opposed ↔ Opposed check_a41118621cb2_17 f :=
  opposed_iff _ _
example : probes check_a41118621cb2_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹤壁市辛村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185816823860b19
原文节选
第十三条（节选）　考古发掘单位完成考古发掘后，应当及时向市人民政府文物主管部门提供考古发掘报告、出土文物清单和保护意见。
阶段义务
-/
def check_1caf5587da9b_13 : Clause := .duty "考古发掘单位完成考古发掘后" "" "及时向市人民政府文物主管部门提供考古发掘报告、出土文物清单和保护意见"
theorem rule_1caf5587da9b_13 (f : Key → Fact) :
    evaluate check_1caf5587da9b_13 f = .opposed ↔ Opposed check_1caf5587da9b_13 f :=
  opposed_iff _ _
example : probes check_1caf5587da9b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
