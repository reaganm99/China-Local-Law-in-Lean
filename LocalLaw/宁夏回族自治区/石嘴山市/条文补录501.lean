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

/- 《石嘴山市城市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de
原文节选
第六条（节选）　未经许可，任何单位和个人不得从事餐厨垃圾的收运和处置。
批准或同意等前提
-/
def check_abb49b143a3f_6 : Clause := .ban "未经许可" "任何单位和个人" "从事餐厨垃圾的收运和处置"
theorem rule_abb49b143a3f_6 (f : Key → Fact) :
    evaluate check_abb49b143a3f_6 f = .opposed ↔ Opposed check_abb49b143a3f_6 f :=
  opposed_iff _ _
example : probes check_abb49b143a3f_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文节选
第二十二条（节选）　县（区）人民政府工业和信息化主管部门接到报告后，应当及时依法处理。
阶段义务
-/
def check_5d52a1278cf9_22 : Clause := .duty "县（区）人民政府工业和信息化主管部门接到报告后" "" "及时依法处理"
theorem rule_5d52a1278cf9_22 (f : Key → Fact) :
    evaluate check_5d52a1278cf9_22 f = .opposed ↔ Opposed check_5d52a1278cf9_22 f :=
  opposed_iff _ _
example : probes check_5d52a1278cf9_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第十二条（节选）　建设单位划定物业管理区域后，应当向物业所在地的县（区）物业主管部门备案。
阶段义务
-/
def check_e18d872fbe8c_12 : Clause := .duty "建设单位划定物业管理区域后" "" "向物业所在地的县（区）物业主管部门备案"
theorem rule_e18d872fbe8c_12 (f : Key → Fact) :
    evaluate check_e18d872fbe8c_12 f = .opposed ↔ Opposed check_e18d872fbe8c_12 f :=
  opposed_iff _ _
example : probes check_e18d872fbe8c_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第二十四条（节选）　筹备组成员名单确定后，应当将其成员名单和工作职责在物业管理区域内显著位置公示。
阶段义务
-/
def check_e18d872fbe8c_24 : Clause := .duty "筹备组成员名单确定后" "" "将其成员名单和工作职责在物业管理区域内显著位置公示"
theorem rule_e18d872fbe8c_24 (f : Key → Fact) :
    evaluate check_e18d872fbe8c_24 f = .opposed ↔ Opposed check_e18d872fbe8c_24 f :=
  opposed_iff _ _
example : probes check_e18d872fbe8c_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第四十六条（节选）　新物业服务人按照约定承接物业时，应当对共用部位、共用设施设备进行查验。
阶段义务
-/
def check_e18d872fbe8c_46 : Clause := .duty "新物业服务人按照约定承接物业时" "" "对共用部位、共用设施设备进行查验"
theorem rule_e18d872fbe8c_46 (f : Key → Fact) :
    evaluate check_e18d872fbe8c_46 f = .opposed ↔ Opposed check_e18d872fbe8c_46 f :=
  opposed_iff _ _
example : probes check_e18d872fbe8c_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
