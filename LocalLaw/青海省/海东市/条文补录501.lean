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

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第二十七条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_64a97f9c26ef_27 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_64a97f9c26ef_27 (f : Key → Fact) :
    evaluate check_64a97f9c26ef_27 f = .opposed ↔ Opposed check_64a97f9c26ef_27 f :=
  opposed_iff _ _
example : probes check_64a97f9c26ef_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第二十八条（节选）　常务委员会会议审议地方性法规案时，应当保证常务委员会组成人员和列席会议的人大代表有充足的时间发表意见。
阶段义务
-/
def check_64a97f9c26ef_28 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "保证常务委员会组成人员和列席会议的人大代表有充足的时间发表意见"
theorem rule_64a97f9c26ef_28 (f : Key → Fact) :
    evaluate check_64a97f9c26ef_28 f = .opposed ↔ Opposed check_64a97f9c26ef_28 f :=
  opposed_iff _ _
example : probes check_64a97f9c26ef_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文节选
第十五条（节选）　地质灾害险情未消除前，被转移人员不得擅自返回。
阶段禁止
-/
def check_90613f378254_15 : Clause := .ban "地质灾害险情未消除前" "被转移人员" "擅自返回"
theorem rule_90613f378254_15 (f : Key → Fact) :
    evaluate check_90613f378254_15 f = .opposed ↔ Opposed check_90613f378254_15 f :=
  opposed_iff _ _
example : probes check_90613f378254_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文节选
第十六条（节选）　地质灾害险情消除后，县（区）人民政府应当及时解除叫醒叫应机制和避险疏散措施并予以公告。
阶段义务
-/
def check_90613f378254_16 : Clause := .duty "地质灾害险情消除后" "县（区）人民政府" "及时解除叫醒叫应机制和避险疏散措施并予以公告"
theorem rule_90613f378254_16 (f : Key → Fact) :
    evaluate check_90613f378254_16 f = .opposed ↔ Opposed check_90613f378254_16 f :=
  opposed_iff _ _
example : probes check_90613f378254_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第三十三条（节选）　发生突发事件时，县（区）人民政府应当及时指派相关部门进驻社区开展工作。
阶段义务
-/
def check_f0e6ee2ddbb1_33 : Clause := .duty "发生突发事件时" "县（区）人民政府" "及时指派相关部门进驻社区开展工作"
theorem rule_f0e6ee2ddbb1_33 (f : Key → Fact) :
    evaluate check_f0e6ee2ddbb1_33 f = .opposed ↔ Opposed check_f0e6ee2ddbb1_33 f :=
  opposed_iff _ _
example : probes check_f0e6ee2ddbb1_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
