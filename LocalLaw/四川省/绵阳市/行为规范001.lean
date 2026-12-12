import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
-/
/- 原文节选　第九条　市人民代表大会及其常务委员会应当发挥在地方立法工作中的主导作用，加强对地方立法工作的组织协调。 -/
def norm_72594047bd5b_9 : Norm := ⟨"市人民代表大会及其常务委员会", "发挥在地方立法工作中的主导作用，加强对地方立法工作的组织协调", .require⟩
theorem cases_72594047bd5b_9 : Cases norm_72594047bd5b_9 .aligned .opposed := obligation _ _

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
-/
/- 原文节选　第四条　市人民政府应当加强农村人居环境治理工作的领导，建立统筹协调机制，研究解决农村人居环境治理中的重大问题。 -/
def norm_6b618fdf92f3_4 : Norm := ⟨"市人民政府", "加强农村人居环境治理工作的领导，建立统筹协调机制，研究解决农村人居环境治理中的重大问题", .require⟩
theorem cases_6b618fdf92f3_4 : Cases norm_6b618fdf92f3_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当建立农村人居环境治理奖补机制。 -/
def norm_6b618fdf92f3_10 : Norm := ⟨"市人民政府", "建立农村人居环境治理奖补机制", .require⟩
theorem cases_6b618fdf92f3_10 : Cases norm_6b618fdf92f3_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府生态环境主管部门派出机构应当对当地分散式饮用水水源保护区的环境质量开展监测和评估等工作。 -/
def norm_6b618fdf92f3_20 : Norm := ⟨"市人民政府生态环境主管部门派出机构", "对当地分散式饮用水水源保护区的环境质量开展监测和评估等工作", .require⟩
theorem cases_6b618fdf92f3_20 : Cases norm_6b618fdf92f3_20 .aligned .opposed := obligation _ _

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
-/
/- 原文节选　第二十一条　市人民政府住房和城乡建设主管部门应当会同同级城乡规划主管部门和文物主管部门组织编制市辖区内每处历史建筑的保护手册。 -/
def norm_08d775fd3901_21 : Norm := ⟨"市人民政府住房和城乡建设主管部门", "会同同级城乡规划主管部门和文物主管部门组织编制市辖区内每处历史建筑的保护手册", .require⟩
theorem cases_08d775fd3901_21 : Cases norm_08d775fd3901_21 .aligned .opposed := obligation _ _

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
-/
/- 原文节选　第十条　市人民政府应当建立历史文化遗址资源的调查评估机制，组织历史文化遗址的调查、评估和认定工作。 -/
def norm_c2bddb678f07_10 : Norm := ⟨"市人民政府", "建立历史文化遗址资源的调查评估机制，组织历史文化遗址的调查、评估和认定工作", .require⟩
theorem cases_c2bddb678f07_10 : Cases norm_c2bddb678f07_10 .aligned .opposed := obligation _ _

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
-/
/- 原文节选　第七条　住房和城乡建设主管部门应当依据国土空间规划和城市综合交通体系规划，结合城市功能分区的区位特征，合理测算停放需求，统筹地上地下资源，编制停车设施专项规划，并做好与控制性详细规划的衔接。 -/
def norm_cf3157517ad5_7 : Norm := ⟨"住房和城乡建设主管部门", "依据国土空间规划和城市综合交通体系规划，结合城市功能分区的区位特征，合理测算停放需求，统筹地上地下资源，编制停车设施专项规划，并做好与控制性详细规划的衔接", .require⟩
theorem cases_cf3157517ad5_7 : Cases norm_cf3157517ad5_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　住房和城乡建设主管部门应当根据停车设施专项规划并参考交通影响评价结果，组织编制停车设施年度建设计划，经本级人民政府批准后实施。 -/
def norm_cf3157517ad5_8 : Norm := ⟨"住房和城乡建设主管部门", "根据停车设施专项规划并参考交通影响评价结果，组织编制停车设施年度建设计划，经本级人民政府批准后实施", .require⟩
theorem cases_cf3157517ad5_8 : Cases norm_cf3157517ad5_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　自然资源和规划主管部门应当按照法律、法规等规定，根据区位特征、建设项目性质、机动车和非机动车停车需求，制定建设项目配建停车场的配建标准。 -/
def norm_cf3157517ad5_11 : Norm := ⟨"自然资源和规划主管部门", "按照法律、法规等规定，根据区位特征、建设项目性质、机动车和非机动车停车需求，制定建设项目配建停车场的配建标准", .require⟩
theorem cases_cf3157517ad5_11 : Cases norm_cf3157517ad5_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　建设单位应当按照建设项目配建标准配建停车场，与主体工程同步规划设计、同步施工、同步验收、同步交付使用。 -/
def norm_cf3157517ad5_12 : Norm := ⟨"建设单位", "按照建设项目配建标准配建停车场，与主体工程同步规划设计、同步施工、同步验收、同步交付使用", .require⟩
theorem cases_cf3157517ad5_12 : Cases norm_cf3157517ad5_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公安机关交通管理部门应当根据道路交通情况和机动车停放需求，依法设置道路临时停车泊位。 -/
def norm_cf3157517ad5_17 : Norm := ⟨"公安机关交通管理部门", "根据道路交通情况和机动车停放需求，依法设置道路临时停车泊位", .require⟩
theorem cases_cf3157517ad5_17 : Cases norm_cf3157517ad5_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府住房和城乡建设主管部门应当统筹建立全市统一的智慧停车综合管理服务平台，对停车设施及车辆停放情况实行动态管理，实时更新数据，向社会提供停车信息服务。 -/
def norm_cf3157517ad5_23 : Norm := ⟨"市人民政府住房和城乡建设主管部门", "统筹建立全市统一的智慧停车综合管理服务平台，对停车设施及车辆停放情况实行动态管理，实时更新数据，向社会提供停车信息服务", .require⟩
theorem cases_cf3157517ad5_23 : Cases norm_cf3157517ad5_23 .aligned .opposed := obligation _ _

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
-/
/- 原文节选　第七条　市容环卫行政主管部门应当依法、规范、公正、文明执法，实行行政执法责任制。 -/
def norm_76429ab315e3_7 : Norm := ⟨"市容环卫行政主管部门", "依法、规范、公正、文明执法，实行行政执法责任制", .require⟩
theorem cases_76429ab315e3_7 : Cases norm_76429ab315e3_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市容环卫行政主管部门应当会同住房和城乡建设、自然资源和规划等部门，根据国家城市容貌标准，制定本行政区域的城市容貌标准，报同级人民政府批准后公布实施。 -/
def norm_76429ab315e3_9 : Norm := ⟨"市容环卫行政主管部门", "会同住房和城乡建设、自然资源和规划等部门，根据国家城市容貌标准，制定本行政区域的城市容貌标准，报同级人民政府批准后公布实施", .require⟩
theorem cases_76429ab315e3_9 : Cases norm_76429ab315e3_9 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　执法部门应当与公安机关、检察机关、审判机关建立信息共享、案情通报、案件移送等制度，加强行政执法与刑事司法衔接工作。 -/
def norm_76429ab315e3_66 : Norm := ⟨"执法部门", "与公安机关、检察机关、审判机关建立信息共享、案情通报、案件移送等制度，加强行政执法与刑事司法衔接工作", .require⟩
theorem cases_76429ab315e3_66 : Cases norm_76429ab315e3_66 .aligned .opposed := obligation _ _

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
-/
/- 原文节选　第九条　市人民政府应当建立健全水环境保护督查制度，对县（市、区）人民政府执行水环境保护法律法规、贯彻水环境保护决策部署、落实河湖长制、加强水污染防治和解决水环境突出问题等工作情况进行督查。 -/
def norm_958467b713fd_9 : Norm := ⟨"市人民政府", "建立健全水环境保护督查制度，对县（市、区）人民政府执行水环境保护法律法规、贯彻水环境保护决策部署、落实河湖长制、加强水污染防治和解决水环境突出问题等工作情况进行督查", .require⟩
theorem cases_958467b713fd_9 : Cases norm_958467b713fd_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当建立健全跨县（市、区）流域生态保护补偿制度，将跨界断面水质、生态流量管控指标、生态用水水量等要素目标完成情况作为生态保护补偿的依据。 -/
def norm_958467b713fd_10 : Norm := ⟨"市人民政府", "建立健全跨县（市、区）流域生态保护补偿制度，将跨界断面水质、生态流量管控指标、生态用水水量等要素目标完成情况作为生态保护补偿的依据", .require⟩
theorem cases_958467b713fd_10 : Cases norm_958467b713fd_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　企业事业单位和其他生产经营者应当承担水污染防治主体责任，防止、减少水环境污染和水生态破坏，对所造成的损害依法承担责任。 -/
def norm_958467b713fd_11 : Norm := ⟨"企业事业单位和其他生产经营者", "承担水污染防治主体责任，防止、减少水环境污染和水生态破坏，对所造成的损害依法承担责任", .require⟩
theorem cases_958467b713fd_11 : Cases norm_958467b713fd_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　污水集中处理设施的运营单位应当保证处理设施正常运行，记录、检测和报送处理设施进出水水量和水质，按照规定安装水污染物排放自动监测设备，对处理设施的出水水质负责。 -/
def norm_958467b713fd_30 : Norm := ⟨"污水集中处理设施的运营单位", "保证处理设施正常运行，记录、检测和报送处理设施进出水水量和水质，按照规定安装水污染物排放自动监测设备，对处理设施的出水水质负责", .require⟩
theorem cases_958467b713fd_30 : Cases norm_958467b713fd_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　污水集中处理设施的运营单位和污泥无害化处理处置单位应当无害化处理处置污泥，保证处理处置后的污泥符合国家标准，并对污泥的流向、用途、用量等进行跟踪、记录，并向所在地住房城乡建设主管部门和生态环境主管部门报告。 -/
def norm_958467b713fd_31 : Norm := ⟨"污水集中处理设施的运营单位和污泥无害化处理处置单位", "无害化处理处置污泥，保证处理处置后的污泥符合国家标准，并对污泥的流向、用途、用量等进行跟踪、记录，并向所在地住房城乡建设主管部门和生态环境主管部门报告", .require⟩
theorem cases_958467b713fd_31 : Cases norm_958467b713fd_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　任何单位和个人应当遵守法律法规关于饮用水水源保护管理的规定，防止饮用水水源污染。 -/
def norm_958467b713fd_40 : Norm := ⟨"任何单位和个人", "遵守法律法规关于饮用水水源保护管理的规定，防止饮用水水源污染", .require⟩
theorem cases_958467b713fd_40 : Cases norm_958467b713fd_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市人民政府生态环境主管部门应当建立健全水污染排放自动监测与异常报警管理机制。 -/
def norm_958467b713fd_43 : Norm := ⟨"市人民政府生态环境主管部门", "建立健全水污染排放自动监测与异常报警管理机制", .require⟩
theorem cases_958467b713fd_43 : Cases norm_958467b713fd_43 .aligned .opposed := obligation _ _

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
-/
/- 原文节选　第九条　市人民政府住房和城乡建设主管部门应当会同同级自然资源和规划、水行政等主管部门按照海绵城市建设要求，依法建立和完善本市海绵城市技术标准体系。 -/
def norm_660871b695af_9 : Norm := ⟨"市人民政府住房和城乡建设主管部门", "会同同级自然资源和规划、水行政等主管部门按照海绵城市建设要求，依法建立和完善本市海绵城市技术标准体系", .require⟩
theorem cases_660871b695af_9 : Cases norm_660871b695af_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　建设单位应当在项目建议书、可行性研究报告和设计招标文件中明确海绵城市建设要求和内容，并按照海绵城市规划、设计要求以及施工技术规范，科学合理统筹建设。 -/
def norm_660871b695af_15 : Norm := ⟨"建设单位", "在项目建议书、可行性研究报告和设计招标文件中明确海绵城市建设要求和内容，并按照海绵城市规划、设计要求以及施工技术规范，科学合理统筹建设", .require⟩
theorem cases_660871b695af_15 : Cases norm_660871b695af_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　施工图设计文件审查机构应当依法对涉及海绵城市建设的相关内容进行审查。 -/
def norm_660871b695af_17 : Norm := ⟨"施工图设计文件审查机构", "依法对涉及海绵城市建设的相关内容进行审查", .require⟩
theorem cases_660871b695af_17 : Cases norm_660871b695af_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　施工单位应当按照建设项目设计文件、海绵城市技术标准和规范进行施工，对施工质量负责。 -/
def norm_660871b695af_18 : Norm := ⟨"施工单位", "按照建设项目设计文件、海绵城市技术标准和规范进行施工，对施工质量负责", .require⟩
theorem cases_660871b695af_18 : Cases norm_660871b695af_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　任何单位和个人不得擅自挖掘、拆除、改动、占用海绵城市设施及其配套监测设施。 -/
def norm_660871b695af_24 : Norm := ⟨"任何单位和个人", "擅自挖掘、拆除、改动、占用海绵城市设施及其配套监测设施", .forbid⟩
theorem cases_660871b695af_24 : Cases norm_660871b695af_24 .opposed .aligned := prohibition _ _

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
-/
/- 原文节选　第九条　物业服务行业组织应当接受住房城乡建设主管部门的指导和监督，加强行业自律管理，组织业务培训，规范行业经营行为，维护物业服务人的合法权益。 -/
def norm_f64256987074_9 : Norm := ⟨"物业服务行业组织", "接受住房城乡建设主管部门的指导和监督，加强行业自律管理，组织业务培训，规范行业经营行为，维护物业服务人的合法权益", .require⟩
theorem cases_f64256987074_9 : Cases norm_f64256987074_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　业主委员会应当建立接待工作制度，接受业主、物业使用人的咨询、投诉和监督。 -/
def norm_f64256987074_15 : Norm := ⟨"业主委员会", "建立接待工作制度，接受业主、物业使用人的咨询、投诉和监督", .require⟩
theorem cases_f64256987074_15 : Cases norm_f64256987074_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　业主委员会成员应当依法履行职责，并接受业主监督。 -/
def norm_f64256987074_16 : Norm := ⟨"业主委员会成员", "依法履行职责，并接受业主监督", .require⟩
theorem cases_f64256987074_16 : Cases norm_f64256987074_16 .aligned .opposed := obligation _ _

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
-/
/- 原文节选　第七条　市人民政府应当强化市民热线等公共服务平台功能，高效合理处置居民反映的问题。 -/
def norm_e431ec3760cc_7 : Norm := ⟨"市人民政府", "强化市民热线等公共服务平台功能，高效合理处置居民反映的问题", .require⟩
theorem cases_e431ec3760cc_7 : Cases norm_e431ec3760cc_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　居民委员会应当组织居民依法规范和完善自治章程、居民公约，发挥自治章程、居民公约在社区治理中的作用。 -/
def norm_e431ec3760cc_11 : Norm := ⟨"居民委员会", "组织居民依法规范和完善自治章程、居民公约，发挥自治章程、居民公约在社区治理中的作用", .require⟩
theorem cases_e431ec3760cc_11 : Cases norm_e431ec3760cc_11 .aligned .opposed := obligation _ _

end LocalLaw.Duty
