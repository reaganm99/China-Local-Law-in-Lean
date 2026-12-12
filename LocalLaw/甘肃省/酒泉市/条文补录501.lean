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

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第七条（节选）　提出立法建议项目时，应当送交立法项目建议书。
阶段义务
-/
def check_c3732a083d8c_7 : Clause := .duty "提出立法建议项目时" "" "送交立法项目建议书"
theorem rule_c3732a083d8c_7 (f : Key → Fact) :
    evaluate check_c3732a083d8c_7 f = .opposed ↔ Opposed check_c3732a083d8c_7 f :=
  opposed_iff _ _
example : probes check_c3732a083d8c_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第二十二条（节选）　新建物业交付使用前，建设单位和前期物业服务人应当进行物业承接现场查验。
阶段义务
-/
def check_a0ee6a018fa7_22 : Clause := .duty "新建物业交付使用前" "建设单位和前期物业服务人" "进行物业承接现场查验"
theorem rule_a0ee6a018fa7_22 (f : Key → Fact) :
    evaluate check_a0ee6a018fa7_22 f = .opposed ↔ Opposed check_a0ee6a018fa7_22 f :=
  opposed_iff _ _
example : probes check_a0ee6a018fa7_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第三十条（节选）　专业单位对专业经营设施设备进行维修、养护、更新时，业主、物业使用人、物业服务人应当配合。
阶段义务
-/
def check_a0ee6a018fa7_30 : Clause := .duty "专业单位对专业经营设施设备进行维修、养护、更新时" "业主、物业使用人、物业服务人" "配合"
theorem rule_a0ee6a018fa7_30 (f : Key → Fact) :
    evaluate check_a0ee6a018fa7_30 f = .opposed ↔ Opposed check_a0ee6a018fa7_30 f :=
  opposed_iff _ _
example : probes check_a0ee6a018fa7_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《酒泉市农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a
原文节选
第十二条（节选）　市、县（市、区）自然资源、农业农村、水务、交通运输等部门在实施涉农项目时，应当与农田防护林建设同规划、同设计、同报批、同验收。
阶段义务
-/
def check_e13c6e9a5fe4_12 : Clause := .duty "市、县（市、区）自然资源、农业农村、水务、交通运输等部门在实施涉农项目时" "" "与农田防护林建设同规划、同设计、同报批、同验收"
theorem rule_e13c6e9a5fe4_12 (f : Key → Fact) :
    evaluate check_e13c6e9a5fe4_12 f = .opposed ↔ Opposed check_e13c6e9a5fe4_12 f :=
  opposed_iff _ _
example : probes check_e13c6e9a5fe4_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第十三条（节选）　住房和城乡建设主管部门发放《建筑垃圾处置（排放）许可证》时，应当根据实际承运建筑垃圾的运输车辆数量配发相应的《建筑垃圾处置（排放）许可证》副本。
阶段义务
-/
def check_331d1c6e4aec_13 : Clause := .duty "住房和城乡建设主管部门发放《建筑垃圾处置（排放）许可证》时" "" "根据实际承运建筑垃圾的运输车辆数量配发相应的《建筑垃圾处置（排放）许可证》副本"
theorem rule_331d1c6e4aec_13 (f : Key → Fact) :
    evaluate check_331d1c6e4aec_13 f = .opposed ↔ Opposed check_331d1c6e4aec_13 f :=
  opposed_iff _ _
example : probes check_331d1c6e4aec_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第十五条（节选）　新建、扩建、改建道路时，应当按照规范种植适宜的行道树。
阶段义务
-/
def check_bd3a2edd12a5_15 : Clause := .duty "新建、扩建、改建道路时" "" "按照规范种植适宜的行道树"
theorem rule_bd3a2edd12a5_15 (f : Key → Fact) :
    evaluate check_bd3a2edd12a5_15 f = .opposed ↔ Opposed check_bd3a2edd12a5_15 f :=
  opposed_iff _ _
example : probes check_bd3a2edd12a5_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第十九条（节选）　城市绿地建设工程竣工验收合格后，建设单位应当按照绿地养护技术标准与施工单位约定施工养护期。
阶段义务
-/
def check_bd3a2edd12a5_19 : Clause := .duty "城市绿地建设工程竣工验收合格后" "建设单位" "按照绿地养护技术标准与施工单位约定施工养护期"
theorem rule_bd3a2edd12a5_19 (f : Key → Fact) :
    evaluate check_bd3a2edd12a5_19 f = .opposed ↔ Opposed check_bd3a2edd12a5_19 f :=
  opposed_iff _ _
example : probes check_bd3a2edd12a5_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《酒泉市锁阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4
原文节选
第十条（节选）　在制定涉及锁阳城遗址保护的建设规划、工程审批以及与遗址保护有关的其他重大事项时，应当组织有关专家进行论证。
阶段义务
-/
def check_a9636c9b0856_10 : Clause := .duty "在制定涉及锁阳城遗址保护的建设规划、工程审批以及与遗址保护有关的其他重大事项时" "" "组织有关专家进行论证"
theorem rule_a9636c9b0856_10 (f : Key → Fact) :
    evaluate check_a9636c9b0856_10 f = .opposed ↔ Opposed check_a9636c9b0856_10 f :=
  opposed_iff _ _
example : probes check_a9636c9b0856_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
