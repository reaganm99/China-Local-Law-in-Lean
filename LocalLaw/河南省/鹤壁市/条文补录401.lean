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

/- 《鹤壁市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c
原文节选
第十一条（节选）　确需占用或者改变公园用地性质的，应当依法审批。
条件义务
-/
def check_5c0c15245c16_11 : Clause := .duty "确需占用或者改变公园用地性质的" "" "依法审批"
theorem rule_5c0c15245c16_11 (f : Key → Fact) :
    evaluate check_5c0c15245c16_11 f = .opposed ↔ Opposed check_5c0c15245c16_11 f :=
  opposed_iff _ _
example : probes check_5c0c15245c16_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文节选
第六条（节选）　市、县（区）人民政府水行政主管部门应当会同有关部门编制本行政区域地下水利用与保护规划，并报本级人民政府批准实施。
并列义务
-/
def check_dbaa281283b3_6 : Clause := .both "市、县（区）人民政府水行政主管部门" "会同有关部门编制本行政区域地下水利用与保护规划" "报本级人民政府批准实施"
theorem rule_dbaa281283b3_6 (f : Key → Fact) :
    evaluate check_dbaa281283b3_6 f = .opposed ↔ Opposed check_dbaa281283b3_6 f :=
  opposed_iff _ _
example : probes check_dbaa281283b3_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第二十七条（节选）　机动车经维修或者采用污染控制技术后仍不符合国家在用机动车排放标准的，应当强制报废。
条件义务
-/
def check_1b642e31db52_27 : Clause := .duty "机动车经维修或者采用污染控制技术后仍不符合国家在用机动车排放标准的" "" "强制报废"
theorem rule_1b642e31db52_27 (f : Key → Fact) :
    evaluate check_1b642e31db52_27 f = .opposed ↔ Opposed check_1b642e31db52_27 f :=
  opposed_iff _ _
example : probes check_1b642e31db52_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第三十七条（节选）　已建成的，应当逐步搬迁或者升级改造。
条件义务
-/
def check_1b642e31db52_37 : Clause := .duty "已建成的" "" "逐步搬迁或者升级改造"
theorem rule_1b642e31db52_37 (f : Key → Fact) :
    evaluate check_1b642e31db52_37 f = .opposed ↔ Opposed check_1b642e31db52_37 f :=
  opposed_iff _ _
example : probes check_1b642e31db52_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹤壁市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995
原文节选
第二十二条（节选）　市、县、区人民政府应当根据老年人数量设置从事居家社区养老服务工作的公益性岗位，并按照规定给予公益性岗位补贴和社会保险补贴。
并列义务
-/
def check_cf4b205d10d3_22 : Clause := .both "市、县、区人民政府" "根据老年人数量设置从事居家社区养老服务工作的公益性岗位" "按照规定给予公益性岗位补贴和社会保险补贴"
theorem rule_cf4b205d10d3_22 (f : Key → Fact) :
    evaluate check_cf4b205d10d3_22 f = .opposed ↔ Opposed check_cf4b205d10d3_22 f :=
  opposed_iff _ _
example : probes check_cf4b205d10d3_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
原文节选
第五条（节选）　建设控制区内建（构）筑物需要新建、改建、修缮、维护的，应当符合保护规划确定的建设控制要求。
条件义务
-/
def check_a41118621cb2_5 : Clause := .duty "建设控制区内建（构）筑物需要新建、改建、修缮、维护的" "" "符合保护规划确定的建设控制要求"
theorem rule_a41118621cb2_5 (f : Key → Fact) :
    evaluate check_a41118621cb2_5 f = .opposed ↔ Opposed check_a41118621cb2_5 f :=
  opposed_iff _ _
example : probes check_a41118621cb2_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹤壁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183830e3ee9024a
原文节选
第十六条（节选）　已经设置电动自行车停放区域、充电设施的，应当集中停放、集中充电。
条件义务
-/
def check_9360361b7127_16 : Clause := .duty "已经设置电动自行车停放区域、充电设施的" "" "集中停放、集中充电"
theorem rule_9360361b7127_16 (f : Key → Fact) :
    evaluate check_9360361b7127_16 f = .opposed ↔ Opposed check_9360361b7127_16 f :=
  opposed_iff _ _
example : probes check_9360361b7127_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
