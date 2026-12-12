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

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第十三条（节选）　行政审批部门在审批或者核准旅游建设项目时，应当征求同级文化和旅游主管部门的意见。
阶段义务
-/
def check_97b272618250_13 : Clause := .duty "行政审批部门在审批或者核准旅游建设项目时" "" "征求同级文化和旅游主管部门的意见"
theorem rule_97b272618250_13 (f : Key → Fact) :
    evaluate check_97b272618250_13 f = .opposed ↔ Opposed check_97b272618250_13 f :=
  opposed_iff _ _
example : probes check_97b272618250_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第十五条（节选）　新建、改建、扩建城市道路时，应当根据公共交通规划设置公共交通设施。
阶段义务
-/
def check_efc1c5e5ae5d_15 : Clause := .duty "新建、改建、扩建城市道路时" "" "根据公共交通规划设置公共交通设施"
theorem rule_efc1c5e5ae5d_15 (f : Key → Fact) :
    evaluate check_efc1c5e5ae5d_15 f = .opposed ↔ Opposed check_efc1c5e5ae5d_15 f :=
  opposed_iff _ _
example : probes check_efc1c5e5ae5d_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第二十三条（节选）　法规案在提请市人民代表大会或者其常务委员会第一次审议前，应当做好重大问题不同意见的协调工作。
阶段义务
-/
def check_a4984693d1e8_23 : Clause := .duty "法规案在提请市人民代表大会或者其常务委员会第一次审议前" "" "做好重大问题不同意见的协调工作"
theorem rule_a4984693d1e8_23 (f : Key → Fact) :
    evaluate check_a4984693d1e8_23 f = .opposed ↔ Opposed check_a4984693d1e8_23 f :=
  opposed_iff _ _
example : probes check_a4984693d1e8_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第十六条（节选）　建设项目开工前，建设单位应当向公共供水单位查明施工区域地下供水管网情况。
阶段义务
-/
def check_5800c291cb21_16 : Clause := .duty "建设项目开工前" "建设单位" "向公共供水单位查明施工区域地下供水管网情况"
theorem rule_5800c291cb21_16 (f : Key → Fact) :
    evaluate check_5800c291cb21_16 f = .opposed ↔ Opposed check_5800c291cb21_16 f :=
  opposed_iff _ _
example : probes check_5800c291cb21_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第三十五条（节选）　采取供水应急措施时，应当优先保障居民生活用水。
阶段义务
-/
def check_5800c291cb21_35 : Clause := .duty "采取供水应急措施时" "" "优先保障居民生活用水"
theorem rule_5800c291cb21_35 (f : Key → Fact) :
    evaluate check_5800c291cb21_35 f = .opposed ↔ Opposed check_5800c291cb21_35 f :=
  opposed_iff _ _
example : probes check_5800c291cb21_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第九条（节选）　未经设立部门批准，不得变更、调整和撤销。
批准或同意等前提
-/
def check_4a6dbf91c731_9 : Clause := .ban "未经设立部门批准" "" "变更、调整和撤销"
theorem rule_4a6dbf91c731_9 (f : Key → Fact) :
    evaluate check_4a6dbf91c731_9 f = .opposed ↔ Opposed check_4a6dbf91c731_9 f :=
  opposed_iff _ _
example : probes check_4a6dbf91c731_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第二十四条（节选）　市、县（市、区）人民政府及其有关部门在政府采购过程中，应当优先采购综合利用和可重复使用的产品。
阶段义务
-/
def check_f9da8cd4ec11_24 : Clause := .duty "市、县（市、区）人民政府及其有关部门在政府采购过程中" "" "优先采购综合利用和可重复使用的产品"
theorem rule_f9da8cd4ec11_24 (f : Key → Fact) :
    evaluate check_f9da8cd4ec11_24 f = .opposed ↔ Opposed check_f9da8cd4ec11_24 f :=
  opposed_iff _ _
example : probes check_f9da8cd4ec11_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第三十五条（节选）　生活垃圾分类管理部门接到报告后，应当对违法行为予以制止并依法处理。
阶段义务
-/
def check_f9da8cd4ec11_35 : Clause := .duty "生活垃圾分类管理部门接到报告后" "" "对违法行为予以制止并依法处理"
theorem rule_f9da8cd4ec11_35 (f : Key → Fact) :
    evaluate check_f9da8cd4ec11_35 f = .opposed ↔ Opposed check_f9da8cd4ec11_35 f :=
  opposed_iff _ _
example : probes check_f9da8cd4ec11_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市电动汽车充电基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb
原文节选
第十条（节选）　行政审批部门备案时，应当将备案信息同步推送至同级能源主管部门。
阶段义务
-/
def check_9fda3f706ca9_10 : Clause := .duty "行政审批部门备案时" "" "将备案信息同步推送至同级能源主管部门"
theorem rule_9fda3f706ca9_10 (f : Key → Fact) :
    evaluate check_9fda3f706ca9_10 f = .opposed ↔ Opposed check_9fda3f706ca9_10 f :=
  opposed_iff _ _
example : probes check_9fda3f706ca9_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文节选
第十四条（节选）　新安装的乘客电梯在交付使用前，建设单位应当完成电梯轿厢和井道通信信号覆盖。
阶段义务
-/
def check_902c95b2f951_14 : Clause := .duty "新安装的乘客电梯在交付使用前" "建设单位" "完成电梯轿厢和井道通信信号覆盖"
theorem rule_902c95b2f951_14 (f : Key → Fact) :
    evaluate check_902c95b2f951_14 f = .opposed ↔ Opposed check_902c95b2f951_14 f :=
  opposed_iff _ _
example : probes check_902c95b2f951_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文节选
第二十三条（节选）　未经电梯使用单位书面同意，不得转包或者分包维护保养业务。
批准或同意等前提
-/
def check_902c95b2f951_23 : Clause := .ban "未经电梯使用单位书面同意" "" "转包或者分包维护保养业务"
theorem rule_902c95b2f951_23 (f : Key → Fact) :
    evaluate check_902c95b2f951_23 f = .opposed ↔ Opposed check_902c95b2f951_23 f :=
  opposed_iff _ _
example : probes check_902c95b2f951_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
