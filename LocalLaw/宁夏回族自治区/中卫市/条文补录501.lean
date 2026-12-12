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

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文节选
第十三条（节选）　在实施旧城改造和城市更新项目时，应当结合实际情况配建停车场。
阶段义务
-/
def check_be880f346a46_13 : Clause := .duty "在实施旧城改造和城市更新项目时" "" "结合实际情况配建停车场"
theorem rule_be880f346a46_13 (f : Key → Fact) :
    evaluate check_be880f346a46_13 f = .opposed ↔ Opposed check_be880f346a46_13 f :=
  opposed_iff _ _
example : probes check_be880f346a46_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第二十一条（节选）　涉及城乡公共供水设施的建设工程开工前，建设单位或者施工单位应当向供水单位查明地下供水管网情况。
阶段义务
-/
def check_c4b1c1c3b9c8_21 : Clause := .duty "涉及城乡公共供水设施的建设工程开工前" "建设单位或者施工单位" "向供水单位查明地下供水管网情况"
theorem rule_c4b1c1c3b9c8_21 (f : Key → Fact) :
    evaluate check_c4b1c1c3b9c8_21 f = .opposed ↔ Opposed check_c4b1c1c3b9c8_21 f :=
  opposed_iff _ _
example : probes check_c4b1c1c3b9c8_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文节选
第十五条（节选）　未经批准，任何单位和个人不得擅自改变或者移动湿地的界标、界桩。
批准或同意等前提
-/
def check_cbccb66906a4_15 : Clause := .ban "未经批准" "任何单位和个人" "擅自改变或者移动湿地的界标、界桩"
theorem rule_cbccb66906a4_15 (f : Key → Fact) :
    evaluate check_cbccb66906a4_15 f = .opposed ↔ Opposed check_cbccb66906a4_15 f :=
  opposed_iff _ _
example : probes check_cbccb66906a4_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
