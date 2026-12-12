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

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第五十条（节选）　地方性法规经批准后，法制工作委员会应当按照规定做好地方性法规备案的有关工作。
阶段义务
-/
def check_b1817d99a17d_50 : Clause := .duty "地方性法规经批准后" "法制工作委员会" "按照规定做好地方性法规备案的有关工作"
theorem rule_b1817d99a17d_50 (f : Key → Fact) :
    evaluate check_b1817d99a17d_50 f = .opposed ↔ Opposed check_b1817d99a17d_50 f :=
  opposed_iff _ _
example : probes check_b1817d99a17d_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文节选
第十一条（节选）　设计方案确需改变时，应当经原批准机关审批。
阶段义务
-/
def check_31bf17b1427c_11 : Clause := .duty "设计方案确需改变时" "" "经原批准机关审批"
theorem rule_31bf17b1427c_11 (f : Key → Fact) :
    evaluate check_31bf17b1427c_11 f = .opposed ↔ Opposed check_31bf17b1427c_11 f :=
  opposed_iff _ _
example : probes check_31bf17b1427c_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文节选
第十三条（节选）　绿化工程竣工后，应当经城市绿化主管部门验收合格后交付使用。
阶段义务
-/
def check_31bf17b1427c_13 : Clause := .duty "绿化工程竣工后" "" "经城市绿化主管部门验收合格后交付使用"
theorem rule_31bf17b1427c_13 (f : Key → Fact) :
    evaluate check_31bf17b1427c_13 f = .opposed ↔ Opposed check_31bf17b1427c_13 f :=
  opposed_iff _ _
example : probes check_31bf17b1427c_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第三十条（节选）　建设工程竣工后，施工单位应当及时清除弃物弃料和围挡、公示牌、车辆冲洗台、临时厕所、垃圾收集设施及其他临时建筑设施。
阶段义务
-/
def check_aca150766727_30 : Clause := .duty "建设工程竣工后" "施工单位" "及时清除弃物弃料和围挡、公示牌、车辆冲洗台、临时厕所、垃圾收集设施及其他临时建筑设施"
theorem rule_aca150766727_30 (f : Key → Fact) :
    evaluate check_aca150766727_30 f = .opposed ↔ Opposed check_aca150766727_30 f :=
  opposed_iff _ _
example : probes check_aca150766727_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第二十一条（节选）　外来人员在使用相关设施时，不得影响开放单位正常工作秩序。
阶段禁止
-/
def check_e4ea37d0610d_21 : Clause := .ban "外来人员在使用相关设施时" "" "影响开放单位正常工作秩序"
theorem rule_e4ea37d0610d_21 (f : Key → Fact) :
    evaluate check_e4ea37d0610d_21 f = .opposed ↔ Opposed check_e4ea37d0610d_21 f :=
  opposed_iff _ _
example : probes check_e4ea37d0610d_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文节选
第二十条（节选）　吹填固基、整治疏浚河道和涉水工程的采砂可行性论证报告未经有管辖权的水行政主管部门批准前，不得进行采砂。
阶段禁止
-/
def check_0bb8b763f17f_20 : Clause := .ban "吹填固基、整治疏浚河道和涉水工程的采砂可行性论证报告未经有管辖权的水行政主管部门批准前" "" "进行采砂"
theorem rule_0bb8b763f17f_20 (f : Key → Fact) :
    evaluate check_0bb8b763f17f_20 f = .opposed ↔ Opposed check_0bb8b763f17f_20 f :=
  opposed_iff _ _
example : probes check_0bb8b763f17f_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
