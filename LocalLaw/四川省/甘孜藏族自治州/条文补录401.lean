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

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第十一条（节选）　涉及需要省人民代表大会常务委员会审查批准的立法项目的，应当报省人民代表大会民族宗教委员会或者常务委员会法制工作机构。
条件义务
-/
def check_a74a7de74706_11 : Clause := .duty "涉及需要省人民代表大会常务委员会审查批准的立法项目的" "" "报省人民代表大会民族宗教委员会或者常务委员会法制工作机构"
theorem rule_a74a7de74706_11 (f : Key → Fact) :
    evaluate check_a74a7de74706_11 f = .opposed ↔ Opposed check_a74a7de74706_11 f :=
  opposed_iff _ _
example : probes check_a74a7de74706_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第十六条（节选）　属于变通规定的，应当载明变通的理由及依据。
条件义务
-/
def check_a74a7de74706_16 : Clause := .duty "属于变通规定的" "" "载明变通的理由及依据"
theorem rule_a74a7de74706_16 (f : Key → Fact) :
    evaluate check_a74a7de74706_16 f = .opposed ↔ Opposed check_a74a7de74706_16 f :=
  opposed_iff _ _
example : probes check_a74a7de74706_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第十七条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_a74a7de74706_17 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_a74a7de74706_17 (f : Key → Fact) :
    evaluate check_a74a7de74706_17 f = .opposed ↔ Opposed check_a74a7de74706_17 f :=
  opposed_iff _ _
example : probes check_a74a7de74706_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第二十六条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_a74a7de74706_26 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_a74a7de74706_26 (f : Key → Fact) :
    evaluate check_a74a7de74706_26 f = .opposed ↔ Opposed check_a74a7de74706_26 f :=
  opposed_iff _ _
example : probes check_a74a7de74706_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第四十六条（节选）　自治州人民政府及其有关部门未能按时制定规章和其他配套实施的规范性文件的，应当及时向自治州人民代表大会常务委员会报告。
条件义务
-/
def check_a74a7de74706_46 : Clause := .duty "自治州人民政府及其有关部门未能按时制定规章和其他配套实施的规范性文件的" "" "及时向自治州人民代表大会常务委员会报告"
theorem rule_a74a7de74706_46 (f : Key → Fact) :
    evaluate check_a74a7de74706_46 f = .opposed ↔ Opposed check_a74a7de74706_46 f :=
  opposed_iff _ _
example : probes check_a74a7de74706_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173503d56c04cd7
原文节选
第十四条（节选）　在河道管理范围外设置堆砂场存放砂石的，应当按照土地管理和环境保护有关法律法规执行。
条件义务
-/
def check_6a4b5f84a57c_14 : Clause := .duty "在河道管理范围外设置堆砂场存放砂石的" "" "按照土地管理和环境保护有关法律法规执行"
theorem rule_6a4b5f84a57c_14 (f : Key → Fact) :
    evaluate check_6a4b5f84a57c_14 f = .opposed ↔ Opposed check_6a4b5f84a57c_14 f :=
  opposed_iff _ _
example : probes check_6a4b5f84a57c_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
