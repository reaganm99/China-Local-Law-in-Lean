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

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文节选
第十三条（节选）　制止无效的，应当向市场监督管理、工业商务和信息化等部门报告。
条件义务
-/
def check_91f41f89ee51_13 : Clause := .duty "制止无效的" "" "向市场监督管理、工业商务和信息化等部门报告"
theorem rule_91f41f89ee51_13 (f : Key → Fact) :
    evaluate check_91f41f89ee51_13 f = .opposed ↔ Opposed check_91f41f89ee51_13 f :=
  opposed_iff _ _
example : probes check_91f41f89ee51_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第三十三条（节选）　主任会议决定不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_ce90999cf0a1_33 : Clause := .duty "主任会议决定不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_ce90999cf0a1_33 (f : Key → Fact) :
    evaluate check_ce90999cf0a1_33 f = .opposed ↔ Opposed check_ce90999cf0a1_33 f :=
  opposed_iff _ _
example : probes check_ce90999cf0a1_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第三十八条（节选）　对有关专门委员会的审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_ce90999cf0a1_38 : Clause := .duty "对有关专门委员会的审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_ce90999cf0a1_38 (f : Key → Fact) :
    evaluate check_ce90999cf0a1_38 f = .opposed ↔ Opposed check_ce90999cf0a1_38 f :=
  opposed_iff _ _
example : probes check_ce90999cf0a1_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第五十四条（节选）　修改自治条例、单行条例、地方性法规的，应当提交修改前后的对照文本。
条件义务
-/
def check_ce90999cf0a1_54 : Clause := .duty "修改自治条例、单行条例、地方性法规的" "" "提交修改前后的对照文本"
theorem rule_ce90999cf0a1_54 (f : Key → Fact) :
    evaluate check_ce90999cf0a1_54 f = .opposed ↔ Opposed check_ce90999cf0a1_54 f :=
  opposed_iff _ _
example : probes check_ce90999cf0a1_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文节选
第二十七条（节选）　供热单位中止供热的，应当向所在地的县人民政府住房城乡建设主管部门备案。
条件义务
-/
def check_9c863a61df97_27 : Clause := .duty "供热单位中止供热的" "" "向所在地的县人民政府住房城乡建设主管部门备案"
theorem rule_9c863a61df97_27 (f : Key → Fact) :
    evaluate check_9c863a61df97_27 f = .opposed ↔ Opposed check_9c863a61df97_27 f :=
  opposed_iff _ _
example : probes check_9c863a61df97_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南藏族自治州水库库区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f
原文节选
第六条（节选）　自治州、县人民政府应当划定库区的管理范围和保护范围，并向社会公布。
并列义务
-/
def check_cc3f7da3c0f6_6 : Clause := .both "自治州、县人民政府" "划定库区的管理范围和保护范围" "向社会公布"
theorem rule_cc3f7da3c0f6_6 (f : Key → Fact) :
    evaluate check_cc3f7da3c0f6_6 f = .opposed ↔ Opposed check_cc3f7da3c0f6_6 f :=
  opposed_iff _ _
example : probes check_cc3f7da3c0f6_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南藏族自治州水库库区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f
原文节选
第十四条（节选）　未经水行政主管部门审查同意的，建设单位不得开工建设。
条件禁止
-/
def check_cc3f7da3c0f6_14 : Clause := .ban "未经水行政主管部门审查同意的" "建设单位" "开工建设"
theorem rule_cc3f7da3c0f6_14 (f : Key → Fact) :
    evaluate check_cc3f7da3c0f6_14 f = .opposed ↔ Opposed check_cc3f7da3c0f6_14 f :=
  opposed_iff _ _
example : probes check_cc3f7da3c0f6_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
