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

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第三十一条（节选）　有关的委员会之间对法规草案的重要问题意见不一致时，应当向常务委员会主任会议报告。
阶段义务
-/
def check_3ecba978946f_31 : Clause := .duty "有关的委员会之间对法规草案的重要问题意见不一致时" "" "向常务委员会主任会议报告"
theorem rule_3ecba978946f_31 (f : Key → Fact) :
    evaluate check_3ecba978946f_31 f = .opposed ↔ Opposed check_3ecba978946f_31 f :=
  opposed_iff _ _
example : probes check_3ecba978946f_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第五十三条（节选）　向市人民代表大会常务委员会提出法规案时，应当提供第三方评估报告。
阶段义务
-/
def check_3ecba978946f_53 : Clause := .duty "向市人民代表大会常务委员会提出法规案时" "" "提供第三方评估报告"
theorem rule_3ecba978946f_53 (f : Key → Fact) :
    evaluate check_3ecba978946f_53 f = .opposed ↔ Opposed check_3ecba978946f_53 f :=
  opposed_iff _ _
example : probes check_3ecba978946f_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第六十二条（节选）　市人民代表大会及其常务委员会制定或者修改的市地方性法规实施一年后，主要负责执行的部门应当将法规实施情况书面报告法制委员会、有关的委员会和常务委员会法制工作委员会。
阶段义务
-/
def check_3ecba978946f_62 : Clause := .duty "市人民代表大会及其常务委员会制定或者修改的市地方性法规实施一年后" "主要负责执行的部门" "将法规实施情况书面报告法制委员会、有关的委员会和常务委员会法制工作委员会"
theorem rule_3ecba978946f_62 (f : Key → Fact) :
    evaluate check_3ecba978946f_62 f = .opposed ↔ Opposed check_3ecba978946f_62 f :=
  opposed_iff _ _
example : probes check_3ecba978946f_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第三十条（节选）　住房和城乡建设主管部门和生态环境主管部门接到报告后，应当及时核查处理。
阶段义务
-/
def check_9aef9bf942a0_30 : Clause := .duty "住房和城乡建设主管部门和生态环境主管部门接到报告后" "" "及时核查处理"
theorem rule_9aef9bf942a0_30 (f : Key → Fact) :
    evaluate check_9aef9bf942a0_30 f = .opposed ↔ Opposed check_9aef9bf942a0_30 f :=
  opposed_iff _ _
example : probes check_9aef9bf942a0_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第十四条（节选）　市、县（市、区）自然资源部门在审查新建住宅小区规划方案时，应当征求本级民政部门意见。
阶段义务
-/
def check_7b9186209e1a_14 : Clause := .duty "市、县（市、区）自然资源部门在审查新建住宅小区规划方案时" "" "征求本级民政部门意见"
theorem rule_7b9186209e1a_14 (f : Key → Fact) :
    evaluate check_7b9186209e1a_14 f = .opposed ↔ Opposed check_7b9186209e1a_14 f :=
  opposed_iff _ _
example : probes check_7b9186209e1a_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第十八条（节选）　在补建或者置换完成前，应当安排过渡性设施用于居家养老服务。
阶段义务
-/
def check_7b9186209e1a_18 : Clause := .duty "在补建或者置换完成前" "" "安排过渡性设施用于居家养老服务"
theorem rule_7b9186209e1a_18 (f : Key → Fact) :
    evaluate check_7b9186209e1a_18 f = .opposed ↔ Opposed check_7b9186209e1a_18 f :=
  opposed_iff _ _
example : probes check_7b9186209e1a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文节选
第五条（节选）　相关部门接到举报、投诉后，应当依法及时处理。
阶段义务
-/
def check_551502af1f56_5 : Clause := .duty "相关部门接到举报、投诉后" "" "依法及时处理"
theorem rule_551502af1f56_5 (f : Key → Fact) :
    evaluate check_551502af1f56_5 f = .opposed ↔ Opposed check_551502af1f56_5 f :=
  opposed_iff _ _
example : probes check_551502af1f56_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第十一条（节选）　机动车行经人行横道时，应当减速行驶。
阶段义务
-/
def check_a08ed858e78d_11 : Clause := .duty "机动车行经人行横道时" "" "减速行驶"
theorem rule_a08ed858e78d_11 (f : Key → Fact) :
    evaluate check_a08ed858e78d_11 f = .opposed ↔ Opposed check_a08ed858e78d_11 f :=
  opposed_iff _ _
example : probes check_a08ed858e78d_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市暴雨灾害预警与响应规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e544ed4c17426
原文节选
第十四条（节选）　暴雨橙色预警信号发布后，预警范围内的市、县、镇级防汛指挥机构负责人应当在本地应急指挥中心组织开展防御工作。
阶段义务
-/
def check_4936727d4114_14 : Clause := .duty "暴雨橙色预警信号发布后" "预警范围内的市、县、镇级防汛指挥机构负责人" "在本地应急指挥中心组织开展防御工作"
theorem rule_4936727d4114_14 (f : Key → Fact) :
    evaluate check_4936727d4114_14 f = .opposed ↔ Opposed check_4936727d4114_14 f :=
  opposed_iff _ _
example : probes check_4936727d4114_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第十五条（节选）　城市管理部门在设置和调整道路临时停车泊位前，应当充分听取公众意见。
阶段义务
-/
def check_70263bde4585_15 : Clause := .duty "城市管理部门在设置和调整道路临时停车泊位前" "" "充分听取公众意见"
theorem rule_70263bde4585_15 (f : Key → Fact) :
    evaluate check_70263bde4585_15 f = .opposed ↔ Opposed check_70263bde4585_15 f :=
  opposed_iff _ _
example : probes check_70263bde4585_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第十七条（节选）　编制和审查涉及沿河城乡建设的国土空间规划时，应当事先征求水行政主管部门的意见。
阶段义务
-/
def check_37668a2b39dc_17 : Clause := .duty "编制和审查涉及沿河城乡建设的国土空间规划时" "" "事先征求水行政主管部门的意见"
theorem rule_37668a2b39dc_17 (f : Key → Fact) :
    evaluate check_37668a2b39dc_17 f = .opposed ↔ Opposed check_37668a2b39dc_17 f :=
  opposed_iff _ _
example : probes check_37668a2b39dc_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第二十三条（节选）　河道管理范围内的水工程和建设项目及其设施在施工过程中，建设单位、施工单位应当负责施工期间和施工范围内的防汛安全、生产安全、质量安全等。
阶段义务
-/
def check_37668a2b39dc_23 : Clause := .duty "河道管理范围内的水工程和建设项目及其设施在施工过程中" "建设单位、施工单位" "负责施工期间和施工范围内的防汛安全、生产安全、质量安全等"
theorem rule_37668a2b39dc_23 (f : Key → Fact) :
    evaluate check_37668a2b39dc_23 f = .opposed ↔ Opposed check_37668a2b39dc_23 f :=
  opposed_iff _ _
example : probes check_37668a2b39dc_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5a39a1af1
原文节选
第十九条（节选）　公安机关和应急管理等部门接到举报后，应当及时查处。
阶段义务
-/
def check_47d8b8d954ee_19 : Clause := .duty "公安机关和应急管理等部门接到举报后" "" "及时查处"
theorem rule_47d8b8d954ee_19 (f : Key → Fact) :
    evaluate check_47d8b8d954ee_19 f = .opposed ↔ Opposed check_47d8b8d954ee_19 f :=
  opposed_iff _ _
example : probes check_47d8b8d954ee_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第六十一条（节选）　专业经营单位对专业设施设备进行维修、养护、更新时，业主、物业服务人应当配合。
阶段义务
-/
def check_653562bb8a03_61 : Clause := .duty "专业经营单位对专业设施设备进行维修、养护、更新时" "业主、物业服务人" "配合"
theorem rule_653562bb8a03_61 (f : Key → Fact) :
    evaluate check_653562bb8a03_61 f = .opposed ↔ Opposed check_653562bb8a03_61 f :=
  opposed_iff _ _
example : probes check_653562bb8a03_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
