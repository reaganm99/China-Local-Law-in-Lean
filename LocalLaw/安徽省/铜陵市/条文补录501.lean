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

/- 《铜陵市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19e4b4160f3
原文节选
第五条（节选）　自然资源和规划部门在审批上述涉及配套建设城市公共汽车客运服务设施的建设项目时，应当征求交通运输主管部门意见。
阶段义务
-/
def check_aac4e6e41bc1_5 : Clause := .duty "自然资源和规划部门在审批上述涉及配套建设城市公共汽车客运服务设施的建设项目时" "" "征求交通运输主管部门意见"
theorem rule_aac4e6e41bc1_5 (f : Key → Fact) :
    evaluate check_aac4e6e41bc1_5 f = .opposed ↔ Opposed check_aac4e6e41bc1_5 f :=
  opposed_iff _ _
example : probes check_aac4e6e41bc1_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文节选
第十三条（节选）　城乡规划行政主管部门在核定建设项目用地位置和界线时，应当兼顾管线安全和树木生长需要。
阶段义务
-/
def check_118ab32d3244_13 : Clause := .duty "城乡规划行政主管部门在核定建设项目用地位置和界线时" "" "兼顾管线安全和树木生长需要"
theorem rule_118ab32d3244_13 (f : Key → Fact) :
    evaluate check_118ab32d3244_13 f = .opposed ↔ Opposed check_118ab32d3244_13 f :=
  opposed_iff _ _
example : probes check_118ab32d3244_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文节选
第二十二条（节选）　居住区建设项目的附属绿化工程竣工验收合格后，建设单位应当在居住区的显著位置公示绿地平面图。
阶段义务
-/
def check_118ab32d3244_22 : Clause := .duty "居住区建设项目的附属绿化工程竣工验收合格后" "建设单位" "在居住区的显著位置公示绿地平面图"
theorem rule_118ab32d3244_22 (f : Key → Fact) :
    evaluate check_118ab32d3244_22 f = .opposed ↔ Opposed check_118ab32d3244_22 f :=
  opposed_iff _ _
example : probes check_118ab32d3244_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文节选
第二十三条（节选）　工程竣工验收合格后，申请人应当将加装电梯的建设工程竣工资料移交城建档案管理单位。
阶段义务
-/
def check_39a349172ede_23 : Clause := .duty "工程竣工验收合格后" "申请人" "将加装电梯的建设工程竣工资料移交城建档案管理单位"
theorem rule_39a349172ede_23 (f : Key → Fact) :
    evaluate check_39a349172ede_23 f = .opposed ↔ Opposed check_39a349172ede_23 f :=
  opposed_iff _ _
example : probes check_39a349172ede_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜陵市燃放经营烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a41dc27379d
原文节选
第十二条（节选）　公安、应急管理等部门接到举报后，应当及时查处。
阶段义务
-/
def check_349555d1f05d_12 : Clause := .duty "公安、应急管理等部门接到举报后" "" "及时查处"
theorem rule_349555d1f05d_12 (f : Key → Fact) :
    evaluate check_349555d1f05d_12 f = .opposed ↔ Opposed check_349555d1f05d_12 f :=
  opposed_iff _ _
example : probes check_349555d1f05d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
