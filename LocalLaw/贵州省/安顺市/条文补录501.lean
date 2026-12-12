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

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文节选
第二十九条（节选）　农村公路养护人员进行养护作业时，应当穿着统一的安全标志服。
阶段义务
-/
def check_561d2a8daa56_29 : Clause := .duty "农村公路养护人员进行养护作业时" "" "穿着统一的安全标志服"
theorem rule_561d2a8daa56_29 (f : Key → Fact) :
    evaluate check_561d2a8daa56_29 f = .opposed ↔ Opposed check_561d2a8daa56_29 f :=
  opposed_iff _ _
example : probes check_561d2a8daa56_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文节选
第二十条（节选）　联合审批工程建设项目的附属绿化工程设计方案时，应当有绿化部门参加。
阶段义务
-/
def check_f5f96acfdd47_20 : Clause := .duty "联合审批工程建设项目的附属绿化工程设计方案时" "" "有绿化部门参加"
theorem rule_f5f96acfdd47_20 (f : Key → Fact) :
    evaluate check_f5f96acfdd47_20 f = .opposed ↔ Opposed check_f5f96acfdd47_20 f :=
  opposed_iff _ _
example : probes check_f5f96acfdd47_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文节选
第二十一条（节选）　在历史文化街区和历史建筑保护范围内进行绿化建设活动时，不得减少原有的绿量。
阶段禁止
-/
def check_f5f96acfdd47_21 : Clause := .ban "在历史文化街区和历史建筑保护范围内进行绿化建设活动时" "" "减少原有的绿量"
theorem rule_f5f96acfdd47_21 (f : Key → Fact) :
    evaluate check_f5f96acfdd47_21 f = .opposed ↔ Opposed check_f5f96acfdd47_21 f :=
  opposed_iff _ _
example : probes check_f5f96acfdd47_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第十九条（节选）　旅行社与游客签订旅游合同后，不得缩减服务内容、降低服务标准或者擅自改变约定的旅游线路和旅游项目。
阶段禁止
-/
def check_edc6d03ca419_19 : Clause := .ban "旅行社与游客签订旅游合同后" "" "缩减服务内容、降低服务标准或者擅自改变约定的旅游线路和旅游项目"
theorem rule_edc6d03ca419_19 (f : Key → Fact) :
    evaluate check_edc6d03ca419_19 f = .opposed ↔ Opposed check_edc6d03ca419_19 f :=
  opposed_iff _ _
example : probes check_edc6d03ca419_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
