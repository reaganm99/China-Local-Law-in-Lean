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

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第十五条（节选）　立法建议项目在列入市人民代表大会常务委员会立法规划和立法计划前，应当进行论证。
阶段义务
-/
def check_8f14e4ea4198_15 : Clause := .duty "立法建议项目在列入市人民代表大会常务委员会立法规划和立法计划前" "" "进行论证"
theorem rule_8f14e4ea4198_15 (f : Key → Fact) :
    evaluate check_8f14e4ea4198_15 f = .opposed ↔ Opposed check_8f14e4ea4198_15 f :=
  opposed_iff _ _
example : probes check_8f14e4ea4198_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第五十六条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_8f14e4ea4198_56 : Clause := .duty "常务委员会会议审议法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_8f14e4ea4198_56 (f : Key → Fact) :
    evaluate check_8f14e4ea4198_56 f = .opposed ↔ Opposed check_8f14e4ea4198_56 f :=
  opposed_iff _ _
example : probes check_8f14e4ea4198_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第五十七条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_8f14e4ea4198_57 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_8f14e4ea4198_57 (f : Key → Fact) :
    evaluate check_8f14e4ea4198_57 f = .opposed ↔ Opposed check_8f14e4ea4198_57 f :=
  opposed_iff _ _
example : probes check_8f14e4ea4198_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第四十六条（节选）　化粪池堵塞、粪便外溢时，管理者应当及时疏通、清除。
阶段义务
-/
def check_da9342de2aa1_46 : Clause := .duty "化粪池堵塞、粪便外溢时" "管理者" "及时疏通、清除"
theorem rule_da9342de2aa1_46 (f : Key → Fact) :
    evaluate check_da9342de2aa1_46 f = .opposed ↔ Opposed check_da9342de2aa1_46 f :=
  opposed_iff _ _
example : probes check_da9342de2aa1_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第三十八条（节选）　建筑物及其附属设施发生危及房屋使用和人身财产安全的紧急情况时，物业服务人应当立即采取应急处置措施。
阶段义务
-/
def check_fe565ba2ea69_38 : Clause := .duty "建筑物及其附属设施发生危及房屋使用和人身财产安全的紧急情况时" "物业服务人" "立即采取应急处置措施"
theorem rule_fe565ba2ea69_38 (f : Key → Fact) :
    evaluate check_fe565ba2ea69_38 f = .opposed ↔ Opposed check_fe565ba2ea69_38 f :=
  opposed_iff _ _
example : probes check_fe565ba2ea69_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第三十九条（节选）　装饰装修期间，业主、物业使用人或者装饰装修企业应当配合物业服务人对装饰装修现场进行检查。
阶段义务
-/
def check_fe565ba2ea69_39 : Clause := .duty "装饰装修期间" "业主、物业使用人或者装饰装修企业" "配合物业服务人对装饰装修现场进行检查"
theorem rule_fe565ba2ea69_39 (f : Key → Fact) :
    evaluate check_fe565ba2ea69_39 f = .opposed ↔ Opposed check_fe565ba2ea69_39 f :=
  opposed_iff _ _
example : probes check_fe565ba2ea69_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
