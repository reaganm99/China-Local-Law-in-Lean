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

/- 《漳州市城市公共停车管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5910835306f
原文节选
第九条（节选）　公安机关交通管理部门会同城乡规划、城市管理行政执法、交通运输等部门设置或者撤除路内停车泊位时，应当充分听取相关单位和市民的意见。
阶段义务
-/
def check_9d8a6119fcd8_9 : Clause := .duty "公安机关交通管理部门会同城乡规划、城市管理行政执法、交通运输等部门设置或者撤除路内停车泊位时" "" "充分听取相关单位和市民的意见"
theorem rule_9d8a6119fcd8_9 (f : Key → Fact) :
    evaluate check_9d8a6119fcd8_9 f = .opposed ↔ Opposed check_9d8a6119fcd8_9 f :=
  opposed_iff _ _
example : probes check_9d8a6119fcd8_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漳州市城市公共停车管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5910835306f
原文节选
第十六条（节选）　停车设施收费人员在收取停车费时，应当开具合法票据。
阶段义务
-/
def check_9d8a6119fcd8_16 : Clause := .duty "停车设施收费人员在收取停车费时" "" "开具合法票据"
theorem rule_9d8a6119fcd8_16 (f : Key → Fact) :
    evaluate check_9d8a6119fcd8_16 f = .opposed ↔ Opposed check_9d8a6119fcd8_16 f :=
  opposed_iff _ _
example : probes check_9d8a6119fcd8_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第十四条（节选）　新建果蔬批发市场、集贸市场时，应当同步配置厨余垃圾处置设施设备。
阶段义务
-/
def check_cbaa54626751_14 : Clause := .duty "新建果蔬批发市场、集贸市场时" "" "同步配置厨余垃圾处置设施设备"
theorem rule_cbaa54626751_14 (f : Key → Fact) :
    evaluate check_cbaa54626751_14 f = .opposed ↔ Opposed check_cbaa54626751_14 f :=
  opposed_iff _ _
example : probes check_cbaa54626751_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
