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
第三十五条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_a74a7de74706_35 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_a74a7de74706_35 (f : Key → Fact) :
    evaluate check_a74a7de74706_35 f = .opposed ↔ Opposed check_a74a7de74706_35 f :=
  opposed_iff _ _
example : probes check_a74a7de74706_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第四十五条（节选）　自治州人民代表大会及其常务委员会制定的法规公布后，自治州人民代表大会专门委员会、常务委员会有关工作机构应当加强法规的宣传。
阶段义务
-/
def check_a74a7de74706_45 : Clause := .duty "自治州人民代表大会及其常务委员会制定的法规公布后" "自治州人民代表大会专门委员会、常务委员会有关工作机构" "加强法规的宣传"
theorem rule_a74a7de74706_45 (f : Key → Fact) :
    evaluate check_a74a7de74706_45 f = .opposed ↔ Opposed check_a74a7de74706_45 f :=
  opposed_iff _ _
example : probes check_a74a7de74706_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173503d56c04cd7
原文节选
第十五条（节选）　河道采砂作业结束后，应当按照方案对作业现场进行清理、平整和生态修复。
阶段义务
-/
def check_6a4b5f84a57c_15 : Clause := .duty "河道采砂作业结束后" "" "按照方案对作业现场进行清理、平整和生态修复"
theorem rule_6a4b5f84a57c_15 (f : Key → Fact) :
    evaluate check_6a4b5f84a57c_15 f = .opposed ↔ Opposed check_6a4b5f84a57c_15 f :=
  opposed_iff _ _
example : probes check_6a4b5f84a57c_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
