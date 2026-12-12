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

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
原文节选
第二十一条（节选）　采矿权人在申请办理闭坑手续时，应当经自然资源主管部门验收合格。
阶段义务
-/
def check_aa4f062b9e25_21 : Clause := .duty "采矿权人在申请办理闭坑手续时" "" "经自然资源主管部门验收合格"
theorem rule_aa4f062b9e25_21 (f : Key → Fact) :
    evaluate check_aa4f062b9e25_21 f = .opposed ↔ Opposed check_aa4f062b9e25_21 f :=
  opposed_iff _ _
example : probes check_aa4f062b9e25_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文节选
第十二条（节选）　业主代表在参加业主代表会议前，应当就会议拟讨论事项征求所代表业主意见。
阶段义务
-/
def check_adebd5adb14a_12 : Clause := .duty "业主代表在参加业主代表会议前" "" "就会议拟讨论事项征求所代表业主意见"
theorem rule_adebd5adb14a_12 (f : Key → Fact) :
    evaluate check_adebd5adb14a_12 f = .opposed ↔ Opposed check_adebd5adb14a_12 f :=
  opposed_iff _ _
example : probes check_adebd5adb14a_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文节选
第三十条（节选）　物业服务人在退出物业服务区域时，不得以业主欠交物业费、部分物业权属存在争议或者对业主大会、业主委员会以及相关主管部门的决定有异议等为由拒绝办理交接手续。
阶段禁止
-/
def check_adebd5adb14a_30 : Clause := .ban "物业服务人在退出物业服务区域时" "" "以业主欠交物业费、部分物业权属存在争议或者对业主大会、业主委员会以及相关主管部门的决定有异议等为由拒绝办理交接手续"
theorem rule_adebd5adb14a_30 (f : Key → Fact) :
    evaluate check_adebd5adb14a_30 f = .opposed ↔ Opposed check_adebd5adb14a_30 f :=
  opposed_iff _ _
example : probes check_adebd5adb14a_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第三十四条（节选）　专门委员会审议法规案时，应当召开全体会议。
阶段义务
-/
def check_dfa8fd5d6c45_34 : Clause := .duty "专门委员会审议法规案时" "" "召开全体会议"
theorem rule_dfa8fd5d6c45_34 (f : Key → Fact) :
    evaluate check_dfa8fd5d6c45_34 f = .opposed ↔ Opposed check_dfa8fd5d6c45_34 f :=
  opposed_iff _ _
example : probes check_dfa8fd5d6c45_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文节选
第十四条（节选）　建设项目施工前，建设单位应当将有关手续报梵净山管理机构备查。
阶段义务
-/
def check_8ecb6571db9f_14 : Clause := .duty "建设项目施工前" "建设单位" "将有关手续报梵净山管理机构备查"
theorem rule_8ecb6571db9f_14 (f : Key → Fact) :
    evaluate check_8ecb6571db9f_14 f = .opposed ↔ Opposed check_8ecb6571db9f_14 f :=
  opposed_iff _ _
example : probes check_8ecb6571db9f_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
