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

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文节选
第十一条（节选）　乡（镇）人民政府申报传统村落时，应当经传统村落所在地的村民小组会议、村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_ef7065c37e97_11 : Clause := .duty "乡（镇）人民政府申报传统村落时" "" "经传统村落所在地的村民小组会议、村民会议或者村民代表会议讨论同意"
theorem rule_ef7065c37e97_11 (f : Key → Fact) :
    evaluate check_ef7065c37e97_11 f = .opposed ↔ Opposed check_ef7065c37e97_11 f :=
  opposed_iff _ _
example : probes check_ef7065c37e97_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
原文节选
第十一条（节选）　未经许可，不得擅自使用。
批准或同意等前提
-/
def check_c7aa218003b2_11 : Clause := .ban "未经许可" "" "擅自使用"
theorem rule_c7aa218003b2_11 (f : Key → Fact) :
    evaluate check_c7aa218003b2_11 f = .opposed ↔ Opposed check_c7aa218003b2_11 f :=
  opposed_iff _ _
example : probes check_c7aa218003b2_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第十八条（节选）　挖掘完工后，应当及时拆除临时设施、清理现场、恢复原状。
阶段义务
-/
def check_e96b4b3ef705_18 : Clause := .duty "挖掘完工后" "" "及时拆除临时设施、清理现场、恢复原状"
theorem rule_e96b4b3ef705_18 (f : Key → Fact) :
    evaluate check_e96b4b3ef705_18 f = .opposed ↔ Opposed check_e96b4b3ef705_18 f :=
  opposed_iff _ _
example : probes check_e96b4b3ef705_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《信阳市城市道路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
原文节选
第十条（节选）　新建、改建、扩建城市道路时，应当通知公安机关交通管理部门参与交通安全设施的设计方案评审和竣工验收。
阶段义务
-/
def check_946462194ae8_10 : Clause := .duty "新建、改建、扩建城市道路时" "" "通知公安机关交通管理部门参与交通安全设施的设计方案评审和竣工验收"
theorem rule_946462194ae8_10 (f : Key → Fact) :
    evaluate check_946462194ae8_10 f = .opposed ↔ Opposed check_946462194ae8_10 f :=
  opposed_iff _ _
example : probes check_946462194ae8_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第十五条（节选）　市、县人民政府有关部门在编制国土空间总体规划及相关专项规划时，应当将不可移动红色资源保护纳入相关规划实施管理。
阶段义务
-/
def check_9d14e8868137_15 : Clause := .duty "市、县人民政府有关部门在编制国土空间总体规划及相关专项规划时" "" "将不可移动红色资源保护纳入相关规划实施管理"
theorem rule_9d14e8868137_15 (f : Key → Fact) :
    evaluate check_9d14e8868137_15 f = .opposed ↔ Opposed check_9d14e8868137_15 f :=
  opposed_iff _ _
example : probes check_9d14e8868137_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
