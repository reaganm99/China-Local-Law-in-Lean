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

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文节选
第十七条（节选）　未经城市市容和环境卫生主管部门、公安交通管理部门批准，任何单位和个人不得挖掘城市道路。
批准或同意等前提
-/
def check_55eb2ab81a46_17 : Clause := .ban "未经城市市容和环境卫生主管部门、公安交通管理部门批准" "任何单位和个人" "挖掘城市道路"
theorem rule_55eb2ab81a46_17 (f : Key → Fact) :
    evaluate check_55eb2ab81a46_17 f = .opposed ↔ Opposed check_55eb2ab81a46_17 f :=
  opposed_iff _ _
example : probes check_55eb2ab81a46_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第八条（节选）　有关机关、单位提出立法建议项目时，应当说明立法依据、立法的必要性和可行性、法规拟规范的主要内容等。
阶段义务
-/
def check_c51bdda93d44_8 : Clause := .duty "有关机关、单位提出立法建议项目时" "" "说明立法依据、立法的必要性和可行性、法规拟规范的主要内容等"
theorem rule_c51bdda93d44_8 (f : Key → Fact) :
    evaluate check_c51bdda93d44_8 f = .opposed ↔ Opposed check_c51bdda93d44_8 f :=
  opposed_iff _ _
example : probes check_c51bdda93d44_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第三十三条（节选）　专门委员会之间或者专门委员会与常务委员会工作机构之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_c51bdda93d44_33 : Clause := .duty "专门委员会之间或者专门委员会与常务委员会工作机构之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_c51bdda93d44_33 (f : Key → Fact) :
    evaluate check_c51bdda93d44_33 f = .opposed ↔ Opposed check_c51bdda93d44_33 f :=
  opposed_iff _ _
example : probes check_c51bdda93d44_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
