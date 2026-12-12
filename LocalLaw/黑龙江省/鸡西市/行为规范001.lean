import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
-/
/- 原文节选　第八条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_e95efa563557_8 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_e95efa563557_8 : Cases norm_e95efa563557_8 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民政府应当在常务委员会会议举行的三十日前将地方性法规案提交常务委员会，未按期限提交的地方性法规案不列入该次常务委员会会议议程。 -/
def norm_e95efa563557_37 : Norm := ⟨"市人民政府", "在常务委员会会议举行的三十日前将地方性法规案提交常务委员会，未按期限提交的地方性法规案不列入该次常务委员会会议议程", .require⟩
theorem cases_e95efa563557_37 : Cases norm_e95efa563557_37 .aligned .opposed := obligation _ _

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
-/
/- 原文节选　第十八条　公安机关应当建立养犬管理档案，详细记载养犬人及其犬只有效信息，并为社会公众提供相关管理和服务信息。 -/
def norm_703164445cdc_18 : Norm := ⟨"公安机关", "建立养犬管理档案，详细记载养犬人及其犬只有效信息，并为社会公众提供相关管理和服务信息", .require⟩
theorem cases_703164445cdc_18 : Cases norm_703164445cdc_18 .aligned .opposed := obligation _ _

/- 《鸡西市城市二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
-/
/- 原文节选　第十九条　城市二次供水运行管理单位应当按照规定的供水水压标准，保持不间断供水。 -/
def norm_8bd34c755d81_19 : Norm := ⟨"城市二次供水运行管理单位", "按照规定的供水水压标准，保持不间断供水", .require⟩
theorem cases_8bd34c755d81_19 : Cases norm_8bd34c755d81_19 .aligned .opposed := obligation _ _

/- 《鸡西市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5
-/
/- 原文节选　第七条　城市园林绿化行政主管部门应当会同有关部门编制公园发展规划，报市人民政府批准后实施。 -/
def norm_88088082a1b0_7 : Norm := ⟨"城市园林绿化行政主管部门", "会同有关部门编制公园发展规划，报市人民政府批准后实施", .require⟩
theorem cases_88088082a1b0_7 : Cases norm_88088082a1b0_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公园管理单位应当及时对公园设备设施进行维护和保养，保证设备设施的完好和运行安全。 -/
def norm_88088082a1b0_15 : Norm := ⟨"公园管理单位", "及时对公园设备设施进行维护和保养，保证设备设施的完好和运行安全", .require⟩
theorem cases_88088082a1b0_15 : Cases norm_88088082a1b0_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　公园管理单位应当依法保护公园内的文物和有纪念意义的建（构）筑物、设施等，建立完善有效措施，保护其完好。 -/
def norm_88088082a1b0_16 : Norm := ⟨"公园管理单位", "依法保护公园内的文物和有纪念意义的建（构）筑物、设施等，建立完善有效措施，保护其完好", .require⟩
theorem cases_88088082a1b0_16 : Cases norm_88088082a1b0_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公园管理单位应当加强对公园内饲养动物的保护、繁育和研究，扩大珍稀动物物种，做好动物的引进、交换等工作。 -/
def norm_88088082a1b0_17 : Norm := ⟨"公园管理单位", "加强对公园内饲养动物的保护、繁育和研究，扩大珍稀动物物种，做好动物的引进、交换等工作", .require⟩
theorem cases_88088082a1b0_17 : Cases norm_88088082a1b0_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　公园管理单位应当做好园林植物病虫害防治工作，防止园林植物病虫害发生和蔓延。 -/
def norm_88088082a1b0_18 : Norm := ⟨"公园管理单位", "做好园林植物病虫害防治工作，防止园林植物病虫害发生和蔓延", .require⟩
theorem cases_88088082a1b0_18 : Cases norm_88088082a1b0_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　公园管理单位应当加强公园内的环境保护。 -/
def norm_88088082a1b0_19 : Norm := ⟨"公园管理单位", "加强公园内的环境保护", .require⟩
theorem cases_88088082a1b0_19 : Cases norm_88088082a1b0_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　公园管理单位应当在公园内明显位置设置游人须知、引导标识、危险警示标志等设施。 -/
def norm_88088082a1b0_22 : Norm := ⟨"公园管理单位", "在公园内明显位置设置游人须知、引导标识、危险警示标志等设施", .require⟩
theorem cases_88088082a1b0_22 : Cases norm_88088082a1b0_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　公园管理单位应当公开服务监督电话及联系人员信息，并在公园区域内主要路桥、广场、出入口等处设置视频监控设备。 -/
def norm_88088082a1b0_26 : Norm := ⟨"公园管理单位", "公开服务监督电话及联系人员信息，并在公园区域内主要路桥、广场、出入口等处设置视频监控设备", .require⟩
theorem cases_88088082a1b0_26 : Cases norm_88088082a1b0_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　公园管理单位应当按照有关规定做好防风、防雪、防汛、防雷、防火和安全用电等工作。 -/
def norm_88088082a1b0_28 : Norm := ⟨"公园管理单位", "按照有关规定做好防风、防雪、防汛、防雷、防火和安全用电等工作", .require⟩
theorem cases_88088082a1b0_28 : Cases norm_88088082a1b0_28 .aligned .opposed := obligation _ _

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
-/
/- 原文节选　第二十一条　任何单位和个人不得擅自在人行道、桥梁、人行天桥、地下通道、广场以及其他城市户外公共空间散发广告传单。 -/
def norm_d944cdefc289_21 : Norm := ⟨"任何单位和个人", "擅自在人行道、桥梁、人行天桥、地下通道、广场以及其他城市户外公共空间散发广告传单", .forbid⟩
theorem cases_d944cdefc289_21 : Cases norm_d944cdefc289_21 .opposed .aligned := prohibition _ _

/- 《鸡西市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501894cb8728877cc
-/
/- 原文节选　第七条　市精神文明建设指导委员会办事机构应当根据本市文明行为促进工作的现状和目标，确定不文明行为阶段性重点整治事项，报市精神文明建设指导委员会批准后，由市、县（市、区）人民政府组织有关部门开展重点整治工作，并定期向社会公布整治情况。 -/
def norm_f006f1565eb7_7 : Norm := ⟨"市精神文明建设指导委员会办事机构", "根据本市文明行为促进工作的现状和目标，确定不文明行为阶段性重点整治事项，报市精神文明建设指导委员会批准后，由市、县（市、区）人民政府组织有关部门开展重点整治工作，并定期向社会公布整治情况", .require⟩
theorem cases_f006f1565eb7_7 : Cases norm_f006f1565eb7_7 .aligned .opposed := obligation _ _

/- 《鸡西市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8
-/
/- 原文节选　第十条　产生煤矸石的单位应当建立健全煤矸石产生、收集、贮存、运输、利用、处置全过程污染环境防治责任制度，建立煤矸石管理台账，如实记录产生煤矸石的数量、流向、贮存、利用、处置等信息，实现煤矸石信息可追溯、可查询，并采取防治煤矸石污染环境的措施。 -/
def norm_4ebd1e790f6a_10 : Norm := ⟨"产生煤矸石的单位", "建立健全煤矸石产生、收集、贮存、运输、利用、处置全过程污染环境防治责任制度，建立煤矸石管理台账，如实记录产生煤矸石的数量、流向、贮存、利用、处置等信息，实现煤矸石信息可追溯、可查询，并采取防治煤矸石污染环境的措施", .require⟩
theorem cases_4ebd1e790f6a_10 : Cases norm_4ebd1e790f6a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　产生煤矸石的单位应当履行生态环境保护主体责任，采取综合利用或者循环使用等减量措施，控制增量、逐步消纳存量。 -/
def norm_4ebd1e790f6a_11 : Norm := ⟨"产生煤矸石的单位", "履行生态环境保护主体责任，采取综合利用或者循环使用等减量措施，控制增量、逐步消纳存量", .require⟩
theorem cases_4ebd1e790f6a_11 : Cases norm_4ebd1e790f6a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　采矿权人应当履行矿区生态修复法定责任，依法提取矿区生态修复费用。 -/
def norm_4ebd1e790f6a_17 : Norm := ⟨"采矿权人", "履行矿区生态修复法定责任，依法提取矿区生态修复费用", .require⟩
theorem cases_4ebd1e790f6a_17 : Cases norm_4ebd1e790f6a_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　煤炭采选企业应当采用有利于保护生态环境和防止煤矸石污染的勘查、开采方法和工艺技术，减少煤矸石的产生量和贮存量。 -/
def norm_4ebd1e790f6a_20 : Norm := ⟨"煤炭采选企业", "采用有利于保护生态环境和防止煤矸石污染的勘查、开采方法和工艺技术，减少煤矸石的产生量和贮存量", .require⟩
theorem cases_4ebd1e790f6a_20 : Cases norm_4ebd1e790f6a_20 .aligned .opposed := obligation _ _

/- 《鸡西市防御雷电灾害管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d225125c01bef
-/
/- 原文节选　第十一条　雷电防护装置检测机构应当依法取得相应的资质证书，并按照资质等级承担相应的雷电防护装置检测工作。 -/
def norm_b8e60fc5a8aa_11 : Norm := ⟨"雷电防护装置检测机构", "依法取得相应的资质证书，并按照资质等级承担相应的雷电防护装置检测工作", .require⟩
theorem cases_b8e60fc5a8aa_11 : Cases norm_b8e60fc5a8aa_11 .aligned .opposed := obligation _ _

end LocalLaw.Duty
