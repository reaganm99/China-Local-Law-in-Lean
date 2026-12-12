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

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第十一条（节选）　责任区和责任人确定后，应当书面告知责任人。
阶段义务
-/
def check_82ed56df4de1_11 : Clause := .duty "责任区和责任人确定后" "" "书面告知责任人"
theorem rule_82ed56df4de1_11 (f : Key → Fact) :
    evaluate check_82ed56df4de1_11 f = .opposed ↔ Opposed check_82ed56df4de1_11 f :=
  opposed_iff _ _
example : probes check_82ed56df4de1_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba
原文节选
第十七条（节选）　市、县（市、区）农业农村、自然资源和规划等部门开展规模化引种或者调整种植制度前，应当组织开展气候适宜性评估。
阶段义务
-/
def check_a4f1dc7cdb2e_17 : Clause := .duty "市、县（市、区）农业农村、自然资源和规划等部门开展规模化引种或者调整种植制度前" "" "组织开展气候适宜性评估"
theorem rule_a4f1dc7cdb2e_17 (f : Key → Fact) :
    evaluate check_a4f1dc7cdb2e_17 f = .opposed ↔ Opposed check_a4f1dc7cdb2e_17 f :=
  opposed_iff _ _
example : probes check_a4f1dc7cdb2e_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第五十三条（节选）　物业交付时，建设单位应当将有关专业设施设备移交专业经营单位管理的情况予以公布。
阶段义务
-/
def check_a02c5e47175c_53 : Clause := .duty "物业交付时" "建设单位" "将有关专业设施设备移交专业经营单位管理的情况予以公布"
theorem rule_a02c5e47175c_53 (f : Key → Fact) :
    evaluate check_a02c5e47175c_53 f = .opposed ↔ Opposed check_a02c5e47175c_53 f :=
  opposed_iff _ _
example : probes check_a02c5e47175c_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第五十五条（节选）　市、县（市、区）住房和城乡建设管理部门在办理竣工验收备案时，应当核验建设单位交存物业专项维修资金情况。
阶段义务
-/
def check_a02c5e47175c_55 : Clause := .duty "市、县（市、区）住房和城乡建设管理部门在办理竣工验收备案时" "" "核验建设单位交存物业专项维修资金情况"
theorem rule_a02c5e47175c_55 (f : Key → Fact) :
    evaluate check_a02c5e47175c_55 f = .opposed ↔ Opposed check_a02c5e47175c_55 f :=
  opposed_iff _ _
example : probes check_a02c5e47175c_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
原文节选
第十七条（节选）　未经使用管理单位同意，电梯维护保养单位不得将业务转包或者变相转包。
批准或同意等前提
-/
def check_66a98cf0ce13_17 : Clause := .ban "未经使用管理单位同意" "电梯维护保养单位" "将业务转包或者变相转包"
theorem rule_66a98cf0ce13_17 (f : Key → Fact) :
    evaluate check_66a98cf0ce13_17 f = .opposed ↔ Opposed check_66a98cf0ce13_17 f :=
  opposed_iff _ _
example : probes check_66a98cf0ce13_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第十六条（节选）　轨道交通工程完工后，轨道交通建设单位应当按照规定组织验收。
阶段义务
-/
def check_c206b574bfef_16 : Clause := .duty "轨道交通工程完工后" "轨道交通建设单位" "按照规定组织验收"
theorem rule_c206b574bfef_16 (f : Key → Fact) :
    evaluate check_c206b574bfef_16 f = .opposed ↔ Opposed check_c206b574bfef_16 f :=
  opposed_iff _ _
example : probes check_c206b574bfef_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
