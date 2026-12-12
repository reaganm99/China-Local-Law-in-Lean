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

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文节选
第二十一条（节选）　设计方案确需改变时，应当经原批准机关审批。
阶段义务
-/
def check_b51ae05c5074_21 : Clause := .duty "设计方案确需改变时" "" "经原批准机关审批"
theorem rule_b51ae05c5074_21 (f : Key → Fact) :
    evaluate check_b51ae05c5074_21 f = .opposed ↔ Opposed check_b51ae05c5074_21 f :=
  opposed_iff _ _
example : probes check_b51ae05c5074_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第四十四条（节选）　常务委员会会议审议地方性法规案时，常务委员会组成人员应当围绕地方性法规案提出简洁、明确的审议意见。
阶段义务
-/
def check_51f6c3c38542_44 : Clause := .duty "常务委员会会议审议地方性法规案时" "常务委员会组成人员" "围绕地方性法规案提出简洁、明确的审议意见"
theorem rule_51f6c3c38542_44 (f : Key → Fact) :
    evaluate check_51f6c3c38542_44 f = .opposed ↔ Opposed check_51f6c3c38542_44 f :=
  opposed_iff _ _
example : probes check_51f6c3c38542_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文节选
第二十三条（节选）　物业服务人承接前期物业服务项目时，应当与建设单位对物业共用部位、共用设施设备进行承接查验。
阶段义务
-/
def check_a18a1f7e6601_23 : Clause := .duty "物业服务人承接前期物业服务项目时" "" "与建设单位对物业共用部位、共用设施设备进行承接查验"
theorem rule_a18a1f7e6601_23 (f : Key → Fact) :
    evaluate check_a18a1f7e6601_23 f = .opposed ↔ Opposed check_a18a1f7e6601_23 f :=
  opposed_iff _ _
example : probes check_a18a1f7e6601_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《双鸭山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185852b664116a5
原文节选
第十三条（节选）　市、县市容环境卫生行政主管部门在餐厨垃圾收集、运输、处置单位停业、歇业前，应当落实及时收集、运输、处置餐厨垃圾的保障措施。
阶段义务
-/
def check_0a4ac5aa7591_13 : Clause := .duty "市、县市容环境卫生行政主管部门在餐厨垃圾收集、运输、处置单位停业、歇业前" "" "落实及时收集、运输、处置餐厨垃圾的保障措施"
theorem rule_0a4ac5aa7591_13 (f : Key → Fact) :
    evaluate check_0a4ac5aa7591_13 f = .opposed ↔ Opposed check_0a4ac5aa7591_13 f :=
  opposed_iff _ _
example : probes check_0a4ac5aa7591_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
