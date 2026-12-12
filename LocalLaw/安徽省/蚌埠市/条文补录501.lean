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

/- 《蚌埠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413
原文节选
第二十四条（节选）　常务委员会在每次会议审议法规案前，应当由法制工作委员会将法规草案或者草案修改稿送省人民代表大会常务委员会法制工作委员会征求意见。
阶段义务
-/
def check_8ec3d3110e81_24 : Clause := .duty "常务委员会在每次会议审议法规案前" "" "由法制工作委员会将法规草案或者草案修改稿送省人民代表大会常务委员会法制工作委员会征求意见"
theorem rule_8ec3d3110e81_24 (f : Key → Fact) :
    evaluate check_8ec3d3110e81_24 f = .opposed ↔ Opposed check_8ec3d3110e81_24 f :=
  opposed_iff _ _
example : probes check_8ec3d3110e81_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第二十六条（节选）　前期物业服务合同终止时，物业服务企业应当将物业服务用房和物业共用部位、共用设施设备及相关资料移交业主委员会。
阶段义务
-/
def check_95f0f617c283_26 : Clause := .duty "前期物业服务合同终止时" "物业服务企业" "将物业服务用房和物业共用部位、共用设施设备及相关资料移交业主委员会"
theorem rule_95f0f617c283_26 (f : Key → Fact) :
    evaluate check_95f0f617c283_26 f = .opposed ↔ Opposed check_95f0f617c283_26 f :=
  opposed_iff _ _
example : probes check_95f0f617c283_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第三十八条（节选）　建设单位销售房屋时，应当将车位（库）规划配建数量、位置、租售价格等信息在房屋销售现场公示并书面告知买受人。
阶段义务
-/
def check_95f0f617c283_38 : Clause := .duty "建设单位销售房屋时" "" "将车位（库）规划配建数量、位置、租售价格等信息在房屋销售现场公示并书面告知买受人"
theorem rule_95f0f617c283_38 (f : Key → Fact) :
    evaluate check_95f0f617c283_38 f = .opposed ↔ Opposed check_95f0f617c283_38 f :=
  opposed_iff _ _
example : probes check_95f0f617c283_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文节选
第十条（节选）　自然资源和规划管理部门在核发建设工程规划许可证和办理规划核实时，应当同步审核配建的停车泊位是否符合配建标准。
阶段义务
-/
def check_ee42c72bc1f9_10 : Clause := .duty "自然资源和规划管理部门在核发建设工程规划许可证和办理规划核实时" "" "同步审核配建的停车泊位是否符合配建标准"
theorem rule_ee42c72bc1f9_10 (f : Key → Fact) :
    evaluate check_ee42c72bc1f9_10 f = .opposed ↔ Opposed check_ee42c72bc1f9_10 f :=
  opposed_iff _ _
example : probes check_ee42c72bc1f9_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文节选
第十二条（节选）　规划建设城市绿地、广场时，应当根据项目规模和实际需要同步规划建设地下公共停车设施。
阶段义务
-/
def check_ee42c72bc1f9_12 : Clause := .duty "规划建设城市绿地、广场时" "" "根据项目规模和实际需要同步规划建设地下公共停车设施"
theorem rule_ee42c72bc1f9_12 (f : Key → Fact) :
    evaluate check_ee42c72bc1f9_12 f = .opposed ↔ Opposed check_ee42c72bc1f9_12 f :=
  opposed_iff _ _
example : probes check_ee42c72bc1f9_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853d88363a3d
原文节选
第十二条（节选）　转运车辆使用后，应当在医疗废物集中处置场所内按照规范进行消毒和清洁。
阶段义务
-/
def check_9a7985cd02ea_12 : Clause := .duty "转运车辆使用后" "" "在医疗废物集中处置场所内按照规范进行消毒和清洁"
theorem rule_9a7985cd02ea_12 (f : Key → Fact) :
    evaluate check_9a7985cd02ea_12 f = .opposed ↔ Opposed check_9a7985cd02ea_12 f :=
  opposed_iff _ _
example : probes check_9a7985cd02ea_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文节选
第二十一条（节选）　急救站接到调度指令后，应当在三分钟内派出急救车辆。
阶段义务
-/
def check_58d3bbc0e1b1_21 : Clause := .duty "急救站接到调度指令后" "" "在三分钟内派出急救车辆"
theorem rule_58d3bbc0e1b1_21 (f : Key → Fact) :
    evaluate check_58d3bbc0e1b1_21 f = .opposed ↔ Opposed check_58d3bbc0e1b1_21 f :=
  opposed_iff _ _
example : probes check_58d3bbc0e1b1_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文节选
第九条（节选）　建设工程设计单位在设计电梯机房、井道、底坑等土建工程时，应当执行国家相关规定和标准。
阶段义务
-/
def check_ec22b26bd359_9 : Clause := .duty "建设工程设计单位在设计电梯机房、井道、底坑等土建工程时" "" "执行国家相关规定和标准"
theorem rule_ec22b26bd359_9 (f : Key → Fact) :
    evaluate check_ec22b26bd359_9 f = .opposed ↔ Opposed check_ec22b26bd359_9 f :=
  opposed_iff _ _
example : probes check_ec22b26bd359_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文节选
第二十二条（节选）　在评估结论确认电梯符合安全使用条件前，电梯使用单位应当停止使用该电梯。
阶段义务
-/
def check_ec22b26bd359_22 : Clause := .duty "在评估结论确认电梯符合安全使用条件前" "电梯使用单位" "停止使用该电梯"
theorem rule_ec22b26bd359_22 (f : Key → Fact) :
    evaluate check_ec22b26bd359_22 f = .opposed ↔ Opposed check_ec22b26bd359_22 f :=
  opposed_iff _ _
example : probes check_ec22b26bd359_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
