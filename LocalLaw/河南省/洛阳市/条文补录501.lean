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

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第十四条（节选）　建设单位在进行选址和工程设计时，不得有损或破坏洛阳历史文化名城风貌。
阶段禁止
-/
def check_12c9344db151_14 : Clause := .ban "建设单位在进行选址和工程设计时" "" "有损或破坏洛阳历史文化名城风貌"
theorem rule_12c9344db151_14 (f : Key → Fact) :
    evaluate check_12c9344db151_14 f = .opposed ↔ Opposed check_12c9344db151_14 f :=
  opposed_iff _ _
example : probes check_12c9344db151_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第三十八条（节选）　未经批准，任何单位和个人不得擅自带领外国人进入非开放的文物单位和考古发掘现场。
批准或同意等前提
-/
def check_12c9344db151_38 : Clause := .ban "未经批准" "任何单位和个人" "擅自带领外国人进入非开放的文物单位和考古发掘现场"
theorem rule_12c9344db151_38 (f : Key → Fact) :
    evaluate check_12c9344db151_38 f = .opposed ↔ Opposed check_12c9344db151_38 f :=
  opposed_iff _ _
example : probes check_12c9344db151_38 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文节选
第十一条（节选）　评审科学技术奖励、技术创新奖励和专利奖励等项目时，应当将获得专利的数量和质量作为评审的条件。
阶段义务
-/
def check_a1bbd7e17e95_11 : Clause := .duty "评审科学技术奖励、技术创新奖励和专利奖励等项目时" "" "将获得专利的数量和质量作为评审的条件"
theorem rule_a1bbd7e17e95_11 (f : Key → Fact) :
    evaluate check_a1bbd7e17e95_11 f = .opposed ↔ Opposed check_a1bbd7e17e95_11 f :=
  opposed_iff _ _
example : probes check_a1bbd7e17e95_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第三十三条（节选）　专门委员会、常务委员会工作机构、办事机构之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_16dfab14d359_33 : Clause := .duty "专门委员会、常务委员会工作机构、办事机构之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_16dfab14d359_33 (f : Key → Fact) :
    evaluate check_16dfab14d359_33 f = .opposed ↔ Opposed check_16dfab14d359_33 f :=
  opposed_iff _ _
example : probes check_16dfab14d359_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第十一条（节选）　施工结束后，建设单位应当及时清理施工场地、恢复原状。
阶段义务
-/
def check_935c4c01bb83_11 : Clause := .duty "施工结束后" "建设单位" "及时清理施工场地、恢复原状"
theorem rule_935c4c01bb83_11 (f : Key → Fact) :
    evaluate check_935c4c01bb83_11 f = .opposed ↔ Opposed check_935c4c01bb83_11 f :=
  opposed_iff _ _
example : probes check_935c4c01bb83_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第十七条（节选）　组织群众参与时，应当给予适当补助。
阶段义务
-/
def check_488d2070ba75_17 : Clause := .duty "组织群众参与时" "" "给予适当补助"
theorem rule_488d2070ba75_17 (f : Key → Fact) :
    evaluate check_488d2070ba75_17 f = .opposed ↔ Opposed check_488d2070ba75_17 f :=
  opposed_iff _ _
example : probes check_488d2070ba75_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第十四条（节选）　在新建、改建、扩建城市道路时，应当按照技术规范修建公交港湾式停靠站。
阶段义务
-/
def check_f26ccb379476_14 : Clause := .duty "在新建、改建、扩建城市道路时" "" "按照技术规范修建公交港湾式停靠站"
theorem rule_f26ccb379476_14 (f : Key → Fact) :
    evaluate check_f26ccb379476_14 f = .opposed ↔ Opposed check_f26ccb379476_14 f :=
  opposed_iff _ _
example : probes check_f26ccb379476_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第二十七条（节选）　市、县、区人民政府在进行新区开发、旧区改造时，应当按照环境卫生专项规划及设置标准配套建设环境卫生设施。
阶段义务
-/
def check_093afb1bf54f_27 : Clause := .duty "市、县、区人民政府在进行新区开发、旧区改造时" "" "按照环境卫生专项规划及设置标准配套建设环境卫生设施"
theorem rule_093afb1bf54f_27 (f : Key → Fact) :
    evaluate check_093afb1bf54f_27 f = .opposed ↔ Opposed check_093afb1bf54f_27 f :=
  opposed_iff _ _
example : probes check_093afb1bf54f_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第十八条（节选）　市、县、区城乡规划行政主管部门在依法办理有关规划许可手续前，应当征求同级城市绿化行政主管部门的意见。
阶段义务
-/
def check_c00ed16539d1_18 : Clause := .duty "市、县、区城乡规划行政主管部门在依法办理有关规划许可手续前" "" "征求同级城市绿化行政主管部门的意见"
theorem rule_c00ed16539d1_18 (f : Key → Fact) :
    evaluate check_c00ed16539d1_18 f = .opposed ↔ Opposed check_c00ed16539d1_18 f :=
  opposed_iff _ _
example : probes check_c00ed16539d1_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市城市绿线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01636c26b51d44b0
原文节选
第八条（节选）　城市绿线划定后，不得擅自调整。
阶段禁止
-/
def check_5c446d6390f4_8 : Clause := .ban "城市绿线划定后" "" "擅自调整"
theorem rule_5c446d6390f4_8 (f : Key → Fact) :
    evaluate check_5c446d6390f4_8 f = .opposed ↔ Opposed check_5c446d6390f4_8 f :=
  opposed_iff _ _
example : probes check_5c446d6390f4_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第二十六条（节选）　市自然资源和规划、住房和城乡建设等部门依法办理有关行政许可手续时，应当书面征求城市轨道交通经营单位意见。
阶段义务
-/
def check_cbeff2c52096_26 : Clause := .duty "市自然资源和规划、住房和城乡建设等部门依法办理有关行政许可手续时" "" "书面征求城市轨道交通经营单位意见"
theorem rule_cbeff2c52096_26 (f : Key → Fact) :
    evaluate check_cbeff2c52096_26 f = .opposed ↔ Opposed check_cbeff2c52096_26 f :=
  opposed_iff _ _
example : probes check_cbeff2c52096_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第四十五条（节选）　城市轨道交通经营单位巡查、检查时，有关单位或者个人应当予以配合。
阶段义务
-/
def check_cbeff2c52096_45 : Clause := .duty "城市轨道交通经营单位巡查、检查时" "有关单位或者个人" "予以配合"
theorem rule_cbeff2c52096_45 (f : Key → Fact) :
    evaluate check_cbeff2c52096_45 f = .opposed ↔ Opposed check_cbeff2c52096_45 f :=
  opposed_iff _ _
example : probes check_cbeff2c52096_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第七条（节选）　市政设施工程竣工后，建设单位应当及时组织竣工验收。
阶段义务
-/
def check_9ed1898c7425_7 : Clause := .duty "市政设施工程竣工后" "建设单位" "及时组织竣工验收"
theorem rule_9ed1898c7425_7 (f : Key → Fact) :
    evaluate check_9ed1898c7425_7 f = .opposed ↔ Opposed check_9ed1898c7425_7 f :=
  opposed_iff _ _
example : probes check_9ed1898c7425_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第九条（节选）　可行性研究报告、初步设计和概算报批前，应当依法办理规划、土地、环评、节能手续。
阶段义务
-/
def check_7af87f512e5e_9 : Clause := .duty "可行性研究报告、初步设计和概算报批前" "" "依法办理规划、土地、环评、节能手续"
theorem rule_7af87f512e5e_9 (f : Key → Fact) :
    evaluate check_7af87f512e5e_9 f = .opposed ↔ Opposed check_7af87f512e5e_9 f :=
  opposed_iff _ _
example : probes check_7af87f512e5e_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第二十二条（节选）　在项目可行性研究报告批准后，应当按照规定组建项目法人。
阶段义务
-/
def check_7af87f512e5e_22 : Clause := .duty "在项目可行性研究报告批准后" "" "按照规定组建项目法人"
theorem rule_7af87f512e5e_22 (f : Key → Fact) :
    evaluate check_7af87f512e5e_22 f = .opposed ↔ Opposed check_7af87f512e5e_22 f :=
  opposed_iff _ _
example : probes check_7af87f512e5e_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第二十九条（节选）　项目完工后，建设单位应当及时编制竣工财务决算报审计部门安排审计。
阶段义务
-/
def check_7af87f512e5e_29 : Clause := .duty "项目完工后" "建设单位" "及时编制竣工财务决算报审计部门安排审计"
theorem rule_7af87f512e5e_29 (f : Key → Fact) :
    evaluate check_7af87f512e5e_29 f = .opposed ↔ Opposed check_7af87f512e5e_29 f :=
  opposed_iff _ _
example : probes check_7af87f512e5e_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市汉魏故城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de17031cdc
原文节选
第十一条（节选）　考古调查、勘探和发掘结束后，应当及时向市文物行政部门提供勘探、发掘情况、出土文物清单和保护意见。
阶段义务
-/
def check_2788ff0531ad_11 : Clause := .duty "考古调查、勘探和发掘结束后" "" "及时向市文物行政部门提供勘探、发掘情况、出土文物清单和保护意见"
theorem rule_2788ff0531ad_11 (f : Key → Fact) :
    evaluate check_2788ff0531ad_11 f = .opposed ↔ Opposed check_2788ff0531ad_11 f :=
  opposed_iff _ _
example : probes check_2788ff0531ad_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3fc191322
原文节选
第十七条（节选）　国家机关录用国家工作人员时，应当将法律知识作为考试内容之一。
阶段义务
-/
def check_745bc3093c10_17 : Clause := .duty "国家机关录用国家工作人员时" "" "将法律知识作为考试内容之一"
theorem rule_745bc3093c10_17 (f : Key → Fact) :
    evaluate check_745bc3093c10_17 f = .opposed ↔ Opposed check_745bc3093c10_17 f :=
  opposed_iff _ _
example : probes check_745bc3093c10_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第四十条（节选）　开展牡丹资源引进、规划移栽、抢救、复壮等工作时，应当组织相关专家参与、论证。
阶段义务
-/
def check_7028c42ba2d4_40 : Clause := .duty "开展牡丹资源引进、规划移栽、抢救、复壮等工作时" "" "组织相关专家参与、论证"
theorem rule_7028c42ba2d4_40 (f : Key → Fact) :
    evaluate check_7028c42ba2d4_40 f = .opposed ↔ Opposed check_7028c42ba2d4_40 f :=
  opposed_iff _ _
example : probes check_7028c42ba2d4_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第九条（节选）　道路通车前，公安机关交通管理部门应当查验交通设施和交通技术监控设备等配套设施。
阶段义务
-/
def check_1a070ede4f66_9 : Clause := .duty "道路通车前" "公安机关交通管理部门" "查验交通设施和交通技术监控设备等配套设施"
theorem rule_1a070ede4f66_9 (f : Key → Fact) :
    evaluate check_1a070ede4f66_9 f = .opposed ↔ Opposed check_1a070ede4f66_9 f :=
  opposed_iff _ _
example : probes check_1a070ede4f66_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第十一条（节选）　交通、公用行政管理部门在批准前，应当征求公安机关交通管理部门的意见。
阶段义务
-/
def check_1a070ede4f66_11 : Clause := .duty "交通、公用行政管理部门在批准前" "" "征求公安机关交通管理部门的意见"
theorem rule_1a070ede4f66_11 (f : Key → Fact) :
    evaluate check_1a070ede4f66_11 f = .opposed ↔ Opposed check_1a070ede4f66_11 f :=
  opposed_iff _ _
example : probes check_1a070ede4f66_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第二十三条（节选）　驾驶人驾驶车辆在道路上行驶时，应当配合交通警察检查。
阶段义务
-/
def check_1a070ede4f66_23 : Clause := .duty "驾驶人驾驶车辆在道路上行驶时" "" "配合交通警察检查"
theorem rule_1a070ede4f66_23 (f : Key → Fact) :
    evaluate check_1a070ede4f66_23 f = .opposed ↔ Opposed check_1a070ede4f66_23 f :=
  opposed_iff _ _
example : probes check_1a070ede4f66_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第二十四条（节选）　三轮摩托车、低速载货汽车、三轮汽车、大功率电动三轮车和拖拉机在城市区道路上通行时，应当按照公安机关交通管理部门指定的时间、路线行驶。
阶段义务
-/
def check_1a070ede4f66_24 : Clause := .duty "三轮摩托车、低速载货汽车、三轮汽车、大功率电动三轮车和拖拉机在城市区道路上通行时" "" "按照公安机关交通管理部门指定的时间、路线行驶"
theorem rule_1a070ede4f66_24 (f : Key → Fact) :
    evaluate check_1a070ede4f66_24 f = .opposed ↔ Opposed check_1a070ede4f66_24 f :=
  opposed_iff _ _
example : probes check_1a070ede4f66_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第二十九条（节选）　在公安机关交通管理部门允许通行非机动车的人行道上行驶时，应当避让行人。
阶段义务
-/
def check_1a070ede4f66_29 : Clause := .duty "在公安机关交通管理部门允许通行非机动车的人行道上行驶时" "" "避让行人"
theorem rule_1a070ede4f66_29 (f : Key → Fact) :
    evaluate check_1a070ede4f66_29 f = .opposed ↔ Opposed check_1a070ede4f66_29 f :=
  opposed_iff _ _
example : probes check_1a070ede4f66_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第三十六条（节选）　死亡人员身份确认后，道路交通事故社会救助基金管理机构应当将人身损害赔偿金交付损害赔偿权利人。
阶段义务
-/
def check_1a070ede4f66_36 : Clause := .duty "死亡人员身份确认后" "道路交通事故社会救助基金管理机构" "将人身损害赔偿金交付损害赔偿权利人"
theorem rule_1a070ede4f66_36 (f : Key → Fact) :
    evaluate check_1a070ede4f66_36 f = .opposed ↔ Opposed check_1a070ede4f66_36 f :=
  opposed_iff _ _
example : probes check_1a070ede4f66_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市邙山陵墓群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d42e741346
原文节选
第十六条（节选）　工程设计方案在依法报有关部门批准前，应当征求市文物行政部门的意见。
阶段义务
-/
def check_662c775b5d3c_16 : Clause := .duty "工程设计方案在依法报有关部门批准前" "" "征求市文物行政部门的意见"
theorem rule_662c775b5d3c_16 (f : Key → Fact) :
    evaluate check_662c775b5d3c_16 f = .opposed ↔ Opposed check_662c775b5d3c_16 f :=
  opposed_iff _ _
example : probes check_662c775b5d3c_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市邙山陵墓群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d42e741346
原文节选
第十八条（节选）　考古调查、勘探和发掘结束后，应当及时向市文物行政部门提供勘探和发掘情况、出土文物清单和保护意见。
阶段义务
-/
def check_662c775b5d3c_18 : Clause := .duty "考古调查、勘探和发掘结束后" "" "及时向市文物行政部门提供勘探和发掘情况、出土文物清单和保护意见"
theorem rule_662c775b5d3c_18 (f : Key → Fact) :
    evaluate check_662c775b5d3c_18 f = .opposed ↔ Opposed check_662c775b5d3c_18 f :=
  opposed_iff _ _
example : probes check_662c775b5d3c_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市隋唐洛阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ede5f02dac
原文节选
第十五条（节选）　考古调查、勘探和发掘结束后，应当及时向市文物行政部门提供勘探、发掘情况、出土文物清单和保护意见。
阶段义务
-/
def check_8c0e0afa0314_15 : Clause := .duty "考古调查、勘探和发掘结束后" "" "及时向市文物行政部门提供勘探、发掘情况、出土文物清单和保护意见"
theorem rule_8c0e0afa0314_15 (f : Key → Fact) :
    evaluate check_8c0e0afa0314_15 f = .opposed ↔ Opposed check_8c0e0afa0314_15 f :=
  opposed_iff _ _
example : probes check_8c0e0afa0314_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文节选
第十三条（节选）　建设单位在工程施工时，应当严格保护施工现场周围的文物、景观、植被、水体和地貌环境。
阶段义务
-/
def check_6b80aebe99ad_13 : Clause := .duty "建设单位在工程施工时" "" "严格保护施工现场周围的文物、景观、植被、水体和地貌环境"
theorem rule_6b80aebe99ad_13 (f : Key → Fact) :
    evaluate check_6b80aebe99ad_13 f = .opposed ↔ Opposed check_6b80aebe99ad_13 f :=
  opposed_iff _ _
example : probes check_6b80aebe99ad_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
