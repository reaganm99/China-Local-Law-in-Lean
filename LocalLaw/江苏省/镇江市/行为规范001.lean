import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《镇江市工业固体废物管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f3220c0f51
-/
/- 原文节选　第七条　产生工业固体废物的单位应当建立健全全过程工业固体废物污染防治责任制度，明确责任岗位、责任人和管理措施。 -/
def norm_422cbb0e73f5_7 : Norm := ⟨"产生工业固体废物的单位", "建立健全全过程工业固体废物污染防治责任制度，明确责任岗位、责任人和管理措施", .require⟩
theorem cases_422cbb0e73f5_7 : Cases norm_422cbb0e73f5_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当根据本行政区域内工业危险废物产生量小的单位的分布情况以及工业危险废物收集能力，统筹推进工业危险废物专业化收集、贮存设施、场所建设，推动县级市（区）工业危险废物实现就近收集。 -/
def norm_422cbb0e73f5_14 : Norm := ⟨"市人民政府", "根据本行政区域内工业危险废物产生量小的单位的分布情况以及工业危险废物收集能力，统筹推进工业危险废物专业化收集、贮存设施、场所建设，推动县级市（区）工业危险废物实现就近收集", .require⟩
theorem cases_422cbb0e73f5_14 : Cases norm_422cbb0e73f5_14 .aligned .opposed := obligation _ _

/- 《镇江市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f24c26360c
-/
/- 原文节选　第八条　水行政主管部门应当定期监测河道淤积情况，并根据监测情况制定清淤疏浚计划，报本级人民政府批准后实施。 -/
def norm_1fdde00d4b74_8 : Norm := ⟨"水行政主管部门", "定期监测河道淤积情况，并根据监测情况制定清淤疏浚计划，报本级人民政府批准后实施", .require⟩
theorem cases_1fdde00d4b74_8 : Cases norm_1fdde00d4b74_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　水行政主管部门应当建立河道巡查、督查制度，定期开展监督检查，及时制止或者查处违法行为。 -/
def norm_1fdde00d4b74_11 : Norm := ⟨"水行政主管部门", "建立河道巡查、督查制度，定期开展监督检查，及时制止或者查处违法行为", .require⟩
theorem cases_1fdde00d4b74_11 : Cases norm_1fdde00d4b74_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　生态环境主管部门应当严格落实排污许可制度，会同水行政、住房和城乡建设等部门开展入河排污口排查，明确责任主体，加强对入河污染源的监管，建立排污口档案，进行分类整治，加强动态监测。 -/
def norm_1fdde00d4b74_13 : Norm := ⟨"生态环境主管部门", "严格落实排污许可制度，会同水行政、住房和城乡建设等部门开展入河排污口排查，明确责任主体，加强对入河污染源的监管，建立排污口档案，进行分类整治，加强动态监测", .require⟩
theorem cases_1fdde00d4b74_13 : Cases norm_1fdde00d4b74_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级人民政府应当建立政府主导、各方参与的共建共治共享机制，综合整治农村河道，推进生态清洁小流域建设，强化资金保障，持续改善农村人居环境。 -/
def norm_1fdde00d4b74_15 : Norm := ⟨"各级人民政府", "建立政府主导、各方参与的共建共治共享机制，综合整治农村河道，推进生态清洁小流域建设，强化资金保障，持续改善农村人居环境", .require⟩
theorem cases_1fdde00d4b74_15 : Cases norm_1fdde00d4b74_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　水行政主管部门应当会同文化广电和旅游等部门定期开展涉河历史文化遗存普查，对具有重要历史文化价值的古河道、桥梁、水闸、码头、围垦遗迹等建筑物、构筑物以及历史遗迹编制保护名录，明确保护范围和标准，报本级人民政府批准后向社会公布。 -/
def norm_1fdde00d4b74_16 : Norm := ⟨"水行政主管部门", "会同文化广电和旅游等部门定期开展涉河历史文化遗存普查，对具有重要历史文化价值的古河道、桥梁、水闸、码头、围垦遗迹等建筑物、构筑物以及历史遗迹编制保护名录，明确保护范围和标准，报本级人民政府批准后向社会公布", .require⟩
theorem cases_1fdde00d4b74_16 : Cases norm_1fdde00d4b74_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当组织自然资源和规划、生态环境、住房和城乡建设、城市管理、水行政、文化广电和旅游等部门，有序开展古运河生态环境修复，针对古运河做好城市设计，实施文化遗产保护展示、绿色生态廊道建设、文化旅游融合提升等工作。 -/
def norm_1fdde00d4b74_17 : Norm := ⟨"市人民政府", "组织自然资源和规划、生态环境、住房和城乡建设、城市管理、水行政、文化广电和旅游等部门，有序开展古运河生态环境修复，针对古运河做好城市设计，实施文化遗产保护展示、绿色生态廊道建设、文化旅游融合提升等工作", .require⟩
theorem cases_1fdde00d4b74_17 : Cases norm_1fdde00d4b74_17 .aligned .opposed := obligation _ _

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
-/
/- 原文节选　第六条　物业服务行业协会应当建立完善并落实自律管理制度，规范从业行为，协助物业管理主管部门编制行业标准，组织法律法规、物业服务标准、专业服务项目和技能等业务培训，调解行业纠纷，推行智慧物业服务，监测并定期公布物业服务成本信息和计价规则。 -/
def norm_d7f796a17a9e_6 : Norm := ⟨"物业服务行业协会", "建立完善并落实自律管理制度，规范从业行为，协助物业管理主管部门编制行业标准，组织法律法规、物业服务标准、专业服务项目和技能等业务培训，调解行业纠纷，推行智慧物业服务，监测并定期公布物业服务成本信息和计价规则", .require⟩
theorem cases_d7f796a17a9e_6 : Cases norm_d7f796a17a9e_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　建设单位与物业服务企业应当对物业服务区域内的共用部分、共用设施设备进行查验，确认现场查验结果，形成查验记录，签订物业承接查验协议。 -/
def norm_d7f796a17a9e_10 : Norm := ⟨"建设单位与物业服务企业", "对物业服务区域内的共用部分、共用设施设备进行查验，确认现场查验结果，形成查验记录，签订物业承接查验协议", .require⟩
theorem cases_d7f796a17a9e_10 : Cases norm_d7f796a17a9e_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　建设单位应当按照国家规定的保修期限和保修范围，承担物业的保修责任。 -/
def norm_d7f796a17a9e_15 : Norm := ⟨"建设单位", "按照国家规定的保修期限和保修范围，承担物业的保修责任", .require⟩
theorem cases_d7f796a17a9e_15 : Cases norm_d7f796a17a9e_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　业主委员会成员应当由履行业主义务，热心公益事业、责任心强、具有一定组织能力的业主担任。 -/
def norm_d7f796a17a9e_26 : Norm := ⟨"业主委员会成员", "由履行业主义务，热心公益事业、责任心强、具有一定组织能力的业主担任", .require⟩
theorem cases_d7f796a17a9e_26 : Cases norm_d7f796a17a9e_26 .aligned .opposed := obligation _ _

/- 原文节选　第七十三条　县级市（区）物业管理主管部门应当定期组织街道办镇政府或者第三方专业机构对物业服务企业的人员配备、设施设备条件、管理水平、服务质量、业主满意度、社会信誉等事项进行评估。 -/
def norm_d7f796a17a9e_73 : Norm := ⟨"县级市（区）物业管理主管部门", "定期组织街道办镇政府或者第三方专业机构对物业服务企业的人员配备、设施设备条件、管理水平、服务质量、业主满意度、社会信誉等事项进行评估", .require⟩
theorem cases_d7f796a17a9e_73 : Cases norm_d7f796a17a9e_73 .aligned .opposed := obligation _ _

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
-/
/- 原文节选　第六条　任何单位和个人不得破坏、损坏或者非法侵占农村公路、公路用地以及公路附属设施。 -/
def norm_55469f52a95f_6 : Norm := ⟨"任何单位和个人", "破坏、损坏或者非法侵占农村公路、公路用地以及公路附属设施", .forbid⟩
theorem cases_55469f52a95f_6 : Cases norm_55469f52a95f_6 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　辖市（区）交通运输主管部门应当公开农村公路的建设计划、补助政策、招标投标、施工管理、质量监管、资金使用、工程验收等信息。 -/
def norm_55469f52a95f_19 : Norm := ⟨"辖市（区）交通运输主管部门", "公开农村公路的建设计划、补助政策、招标投标、施工管理、质量监管、资金使用、工程验收等信息", .require⟩
theorem cases_55469f52a95f_19 : Cases norm_55469f52a95f_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　辖市（区）人民政府应当加强对农村公路综合管理，实行县、乡、村三级路长责任制，统筹做好农村公路相关工作。 -/
def norm_55469f52a95f_20 : Norm := ⟨"辖市（区）人民政府", "加强对农村公路综合管理，实行县、乡、村三级路长责任制，统筹做好农村公路相关工作", .require⟩
theorem cases_55469f52a95f_20 : Cases norm_55469f52a95f_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　辖市（区）人民政府应当建立联合执法机制，组织交通运输、公安、安全生产监督、农业（农机）等相关部门开展农村公路重点路段、事故多发地段的巡查、执法等工作。 -/
def norm_55469f52a95f_24 : Norm := ⟨"辖市（区）人民政府", "建立联合执法机制，组织交通运输、公安、安全生产监督、农业（农机）等相关部门开展农村公路重点路段、事故多发地段的巡查、执法等工作", .require⟩
theorem cases_55469f52a95f_24 : Cases norm_55469f52a95f_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　辖市（区）交通运输主管部门应当会同有关部门按照国家和省有关规定，定期组织农村公路质量检测和评定，根据检测和评定结果确定养护方案和经费预算。 -/
def norm_55469f52a95f_30 : Norm := ⟨"辖市（区）交通运输主管部门", "会同有关部门按照国家和省有关规定，定期组织农村公路质量检测和评定，根据检测和评定结果确定养护方案和经费预算", .require⟩
theorem cases_55469f52a95f_30 : Cases norm_55469f52a95f_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　辖市（区）人民政府应当发展农村客货运输，推进城乡客运一体化和农村物流发展，对镇、村班车进行补助，保障镇、村班车的开通和运营。 -/
def norm_55469f52a95f_35 : Norm := ⟨"辖市（区）人民政府", "发展农村客货运输，推进城乡客运一体化和农村物流发展，对镇、村班车进行补助，保障镇、村班车的开通和运营", .require⟩
theorem cases_55469f52a95f_35 : Cases norm_55469f52a95f_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　辖市（区）人民政府应当在农村公路沿线规划、设置客货运场站、候车亭和停靠、装卸作业场地。 -/
def norm_55469f52a95f_36 : Norm := ⟨"辖市（区）人民政府", "在农村公路沿线规划、设置客货运场站、候车亭和停靠、装卸作业场地", .require⟩
theorem cases_55469f52a95f_36 : Cases norm_55469f52a95f_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　辖市（区）人民政府应当推进农村公路信息化建设，将农村公路建设、养护管理、出行服务、超限管理、交通运行、执法监督等系统纳入智慧农村公路建设。 -/
def norm_55469f52a95f_37 : Norm := ⟨"辖市（区）人民政府", "推进农村公路信息化建设，将农村公路建设、养护管理、出行服务、超限管理、交通运行、执法监督等系统纳入智慧农村公路建设", .require⟩
theorem cases_55469f52a95f_37 : Cases norm_55469f52a95f_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　辖市（区）人民政府应当建立农村公路运营安全监管机制。 -/
def norm_55469f52a95f_40 : Norm := ⟨"辖市（区）人民政府", "建立农村公路运营安全监管机制", .require⟩
theorem cases_55469f52a95f_40 : Cases norm_55469f52a95f_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人民政府应当安排财政性资金用于对农村公路建设和养护的补助。 -/
def norm_55469f52a95f_41 : Norm := ⟨"市人民政府", "安排财政性资金用于对农村公路建设和养护的补助", .require⟩
theorem cases_55469f52a95f_41 : Cases norm_55469f52a95f_41 .aligned .opposed := obligation _ _

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
-/
/- 原文节选　第九条　市商务部门应当会同市场监督管理、住房和城乡建设、城市管理、自然资源和规划等部门制定农贸市场建设规范，报市人民政府批准后实施，并向社会公布。 -/
def norm_2b7ce37ec522_9 : Norm := ⟨"市商务部门", "会同市场监督管理、住房和城乡建设、城市管理、自然资源和规划等部门制定农贸市场建设规范，报市人民政府批准后实施，并向社会公布", .require⟩
theorem cases_2b7ce37ec522_9 : Cases norm_2b7ce37ec522_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　任何单位和个人不得擅自改变农贸市场的用途。 -/
def norm_2b7ce37ec522_11 : Norm := ⟨"任何单位和个人", "擅自改变农贸市场的用途", .forbid⟩
theorem cases_2b7ce37ec522_11 : Cases norm_2b7ce37ec522_11 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　负有农贸市场监督管理职责的部门应当按照各自职责，对农贸市场进行定期检查，加强信息共享，形成常态化监督管理机制。 -/
def norm_2b7ce37ec522_30 : Norm := ⟨"负有农贸市场监督管理职责的部门", "按照各自职责，对农贸市场进行定期检查，加强信息共享，形成常态化监督管理机制", .require⟩
theorem cases_2b7ce37ec522_30 : Cases norm_2b7ce37ec522_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　任何单位和个人不得擅自在农贸市场周边道路等公共场地摆设食用农产品摊点。 -/
def norm_2b7ce37ec522_31 : Norm := ⟨"任何单位和个人", "擅自在农贸市场周边道路等公共场地摆设食用农产品摊点", .forbid⟩
theorem cases_2b7ce37ec522_31 : Cases norm_2b7ce37ec522_31 .opposed .aligned := prohibition _ _

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
-/
/- 原文节选　第五十九条　常务委员会应当健全公众意见采纳情况反馈机制，地方性法规通过后，常务委员会根据需要向有关方面或者向社会公开通报意见采纳情况。 -/
def norm_a006f5967c82_59 : Norm := ⟨"常务委员会", "健全公众意见采纳情况反馈机制，地方性法规通过后，常务委员会根据需要向有关方面或者向社会公开通报意见采纳情况", .require⟩
theorem cases_a006f5967c82_59 : Cases norm_a006f5967c82_59 .aligned .opposed := obligation _ _

/- 《镇江市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738b6eaa0e2f
-/
/- 原文节选　第四条　市人民政府应当加强对南朝陵墓石刻保护工作的领导和协调，将保护工作纳入国民经济和社会发展规划，健全南朝陵墓石刻保护管理和监督检查机制，并将南朝陵墓石刻系统保护、展示利用等工作所需经费纳入本级财政预算。 -/
def norm_c90b427a2c0c_4 : Norm := ⟨"市人民政府", "加强对南朝陵墓石刻保护工作的领导和协调，将保护工作纳入国民经济和社会发展规划，健全南朝陵墓石刻保护管理和监督检查机制，并将南朝陵墓石刻系统保护、展示利用等工作所需经费纳入本级财政预算", .require⟩
theorem cases_c90b427a2c0c_4 : Cases norm_c90b427a2c0c_4 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市文物行政部门应当指导丹阳市、句容市等相关县级市（区）文物行政部门建立健全南朝陵墓石刻保护智能监测体系，提升南朝陵墓石刻保护的信息化、数字化、智能化水平。 -/
def norm_c90b427a2c0c_14 : Norm := ⟨"市文物行政部门", "指导丹阳市、句容市等相关县级市（区）文物行政部门建立健全南朝陵墓石刻保护智能监测体系，提升南朝陵墓石刻保护的信息化、数字化、智能化水平", .require⟩
theorem cases_c90b427a2c0c_14 : Cases norm_c90b427a2c0c_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　检察机关应当依法履行公益诉讼检察职责，加强南朝陵墓石刻保护。 -/
def norm_c90b427a2c0c_21 : Norm := ⟨"检察机关", "依法履行公益诉讼检察职责，加强南朝陵墓石刻保护", .require⟩
theorem cases_c90b427a2c0c_21 : Cases norm_c90b427a2c0c_21 .aligned .opposed := obligation _ _

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
-/
/- 原文节选　第十五条　城乡规划主管部门应当定期会同住房和城乡建设、文物等部门对历史文化资源开展普查。 -/
def norm_cb9e1d1b3a21_15 : Norm := ⟨"城乡规划主管部门", "定期会同住房和城乡建设、文物等部门对历史文化资源开展普查", .require⟩
theorem cases_cb9e1d1b3a21_15 : Cases norm_cb9e1d1b3a21_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市城乡规划主管部门应当会同文物、住房和城乡建设等部门组织编制历史建筑、传统风貌建筑的修缮技术规范。 -/
def norm_cb9e1d1b3a21_27 : Norm := ⟨"市城乡规划主管部门", "会同文物、住房和城乡建设等部门组织编制历史建筑、传统风貌建筑的修缮技术规范", .require⟩
theorem cases_cb9e1d1b3a21_27 : Cases norm_cb9e1d1b3a21_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　任何单位和个人不得擅自设置、移动、涂改或者损毁界标、保护标志、标识。 -/
def norm_cb9e1d1b3a21_30 : Norm := ⟨"任何单位和个人", "擅自设置、移动、涂改或者损毁界标、保护标志、标识", .forbid⟩
theorem cases_cb9e1d1b3a21_30 : Cases norm_cb9e1d1b3a21_30 .opposed .aligned := prohibition _ _

/- 《镇江市城乡网格化社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a57021fd83182
-/
/- 原文节选　第六条　县级市（区）网格化治理机构应当会同相关部门以及镇人民政府、街道办事处，按照省、市有关规定划分、调整网格。 -/
def norm_93acef6c4369_6 : Norm := ⟨"县级市（区）网格化治理机构", "会同相关部门以及镇人民政府、街道办事处，按照省、市有关规定划分、调整网格", .require⟩
theorem cases_93acef6c4369_6 : Cases norm_93acef6c4369_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　网格化治理机构应当统筹安排网格事项的实施工作，会同相关部门确定网格事项的办理方式。 -/
def norm_93acef6c4369_9 : Norm := ⟨"网格化治理机构", "统筹安排网格事项的实施工作，会同相关部门确定网格事项的办理方式", .require⟩
theorem cases_93acef6c4369_9 : Cases norm_93acef6c4369_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市网格化治理机构应当按照全省统一标准建设网格化社会治理智能应用平台。 -/
def norm_93acef6c4369_11 : Norm := ⟨"市网格化治理机构", "按照全省统一标准建设网格化社会治理智能应用平台", .require⟩
theorem cases_93acef6c4369_11 : Cases norm_93acef6c4369_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市网格化治理机构应当加强网格化社会治理智能应用平台信息安全管理，建立安全管理和应急处置机制，确保数据安全。 -/
def norm_93acef6c4369_12 : Norm := ⟨"市网格化治理机构", "加强网格化社会治理智能应用平台信息安全管理，建立安全管理和应急处置机制，确保数据安全", .require⟩
theorem cases_93acef6c4369_12 : Cases norm_93acef6c4369_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　网格化治理机构应当完善网格事项的信息收集、问题发现、分流交办、协同处置、结果反馈等工作流程。 -/
def norm_93acef6c4369_13 : Norm := ⟨"网格化治理机构", "完善网格事项的信息收集、问题发现、分流交办、协同处置、结果反馈等工作流程", .require⟩
theorem cases_93acef6c4369_13 : Cases norm_93acef6c4369_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　网格化治理机构应当建立健全网格应急响应机制。 -/
def norm_93acef6c4369_14 : Norm := ⟨"网格化治理机构", "建立健全网格应急响应机制", .require⟩
theorem cases_93acef6c4369_14 : Cases norm_93acef6c4369_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　网格化治理机构应当建立健全网格内矛盾风险隐患常态巡查和定期排查机制。 -/
def norm_93acef6c4369_16 : Norm := ⟨"网格化治理机构", "建立健全网格内矛盾风险隐患常态巡查和定期排查机制", .require⟩
theorem cases_93acef6c4369_16 : Cases norm_93acef6c4369_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　网格化治理机构应当协同相关部门推动网格内人防、物防、技防建设，组织发动群防群治力量，做好网格内安全风险隐患排查、治安巡逻防范等工作。 -/
def norm_93acef6c4369_17 : Norm := ⟨"网格化治理机构", "协同相关部门推动网格内人防、物防、技防建设，组织发动群防群治力量，做好网格内安全风险隐患排查、治安巡逻防范等工作", .require⟩
theorem cases_93acef6c4369_17 : Cases norm_93acef6c4369_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　网格化治理机构应当推荐优秀网格员担任机关作风效能社会监督员，推动将网格员评价作为作风效能社会评议体系的组成部分。 -/
def norm_93acef6c4369_24 : Norm := ⟨"网格化治理机构", "推荐优秀网格员担任机关作风效能社会监督员，推动将网格员评价作为作风效能社会评议体系的组成部分", .require⟩
theorem cases_93acef6c4369_24 : Cases norm_93acef6c4369_24 .aligned .opposed := obligation _ _

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
-/
/- 原文节选　第二十二条　自然资源主管部门应当采取抚育间伐、补植补造、林分改造和病虫害防治等措施，保护山体生物多样性，促进林木更新，提高森林覆盖率和水源涵养能力，增强山体的生态功能。 -/
def norm_f497d4000a5c_22 : Norm := ⟨"自然资源主管部门", "采取抚育间伐、补植补造、林分改造和病虫害防治等措施，保护山体生物多样性，促进林木更新，提高森林覆盖率和水源涵养能力，增强山体的生态功能", .require⟩
theorem cases_f497d4000a5c_22 : Cases norm_f497d4000a5c_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　自然资源主管部门应当指导有关单位开展山体利用综合评估，在符合山体保护规划前提下，因地制宜开发山体公园、生态旅游等项目，建设旅游服务、体育运动等配套设施，发挥山体生态、旅游、休闲功能。 -/
def norm_f497d4000a5c_23 : Norm := ⟨"自然资源主管部门", "指导有关单位开展山体利用综合评估，在符合山体保护规划前提下，因地制宜开发山体公园、生态旅游等项目，建设旅游服务、体育运动等配套设施，发挥山体生态、旅游、休闲功能", .require⟩
theorem cases_f497d4000a5c_23 : Cases norm_f497d4000a5c_23 .aligned .opposed := obligation _ _

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
-/
/- 原文节选　第六条　住房和城乡建设部门应当会同城市管理、自然资源和规划、公安、应急管理等部门以及镇人民政府、街道办事处，建立房屋安全联合执法机制，依法查处危害或者可能危害房屋安全的违法行为。 -/
def norm_c5fafa6f8ab2_6 : Norm := ⟨"住房和城乡建设部门", "会同城市管理、自然资源和规划、公安、应急管理等部门以及镇人民政府、街道办事处，建立房屋安全联合执法机制，依法查处危害或者可能危害房屋安全的违法行为", .require⟩
theorem cases_c5fafa6f8ab2_6 : Cases norm_c5fafa6f8ab2_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　房屋安全鉴定单位应当按照房屋建设工程相关标准和技术规范进行鉴定，在合同约定的期限内出具房屋安全鉴定报告。 -/
def norm_c5fafa6f8ab2_28 : Norm := ⟨"房屋安全鉴定单位", "按照房屋建设工程相关标准和技术规范进行鉴定，在合同约定的期限内出具房屋安全鉴定报告", .require⟩
theorem cases_c5fafa6f8ab2_28 : Cases norm_c5fafa6f8ab2_28 .aligned .opposed := obligation _ _

/- 《镇江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f1d7c92963
-/
/- 原文节选　第七条　建设单位应当在施工合同中明确施工单位的扬尘污染防治责任，督促施工单位按照约定履行扬尘污染防治责任，并将扬尘污染防治费用列入工程造价，及时足额支付给施工单位。 -/
def norm_1e7b3b9168d1_7 : Norm := ⟨"建设单位", "在施工合同中明确施工单位的扬尘污染防治责任，督促施工单位按照约定履行扬尘污染防治责任，并将扬尘污染防治费用列入工程造价，及时足额支付给施工单位", .require⟩
theorem cases_1e7b3b9168d1_7 : Cases norm_1e7b3b9168d1_7 .aligned .opposed := obligation _ _

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
-/
/- 原文节选　第十条　公民应当牢固树立国家观念，参与爱国主义教育实践活动，维护国家安全、荣誉和利益，维护国家统一和民族团结。 -/
def norm_a13ccf2e9f5c_10 : Norm := ⟨"公民", "牢固树立国家观念，参与爱国主义教育实践活动，维护国家安全、荣誉和利益，维护国家统一和民族团结", .require⟩
theorem cases_a13ccf2e9f5c_10 : Cases norm_a13ccf2e9f5c_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　精神文明建设机构应当进行社会主义核心价值观教育和公民道德教育，组织开展文明城市、新时代文明实践中心等建设工作，开展社会文明程度评估、文明实践志愿服务、文明礼仪养成教育等活动，引导公民养成文明行为习惯。 -/
def norm_a13ccf2e9f5c_27 : Norm := ⟨"精神文明建设机构", "进行社会主义核心价值观教育和公民道德教育，组织开展文明城市、新时代文明实践中心等建设工作，开展社会文明程度评估、文明实践志愿服务、文明礼仪养成教育等活动，引导公民养成文明行为习惯", .require⟩
theorem cases_a13ccf2e9f5c_27 : Cases norm_a13ccf2e9f5c_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　城市管理部门应当完善市容环境管理网络，对城市管理中的不文明行为加强监管，及时制止，依法查处。 -/
def norm_a13ccf2e9f5c_29 : Norm := ⟨"城市管理部门", "完善市容环境管理网络，对城市管理中的不文明行为加强监管，及时制止，依法查处", .require⟩
theorem cases_a13ccf2e9f5c_29 : Cases norm_a13ccf2e9f5c_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　公安机关应当会同有关部门完善道路监控系统，保持道路交通安全设施完好，加强交通管理和文明出行宣传，及时制止交通不文明行为，依法查处交通违法行为。 -/
def norm_a13ccf2e9f5c_30 : Norm := ⟨"公安机关", "会同有关部门完善道路监控系统，保持道路交通安全设施完好，加强交通管理和文明出行宣传，及时制止交通不文明行为，依法查处交通违法行为", .require⟩
theorem cases_a13ccf2e9f5c_30 : Cases norm_a13ccf2e9f5c_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　文化和旅游主管部门应当倡导文明旅游，建立文明旅游引导机制和不文明旅游约束机制，收集并发布不文明旅游信息。 -/
def norm_a13ccf2e9f5c_31 : Norm := ⟨"文化和旅游主管部门", "倡导文明旅游，建立文明旅游引导机制和不文明旅游约束机制，收集并发布不文明旅游信息", .require⟩
theorem cases_a13ccf2e9f5c_31 : Cases norm_a13ccf2e9f5c_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　互联网信息管理部门应当加强互联网信息内容管理和监督，引导文明上网。 -/
def norm_a13ccf2e9f5c_33 : Norm := ⟨"互联网信息管理部门", "加强互联网信息内容管理和监督，引导文明上网", .require⟩
theorem cases_a13ccf2e9f5c_33 : Cases norm_a13ccf2e9f5c_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　卫生健康主管部门和医疗机构应当依法规范行医、引导文明就医，加强医患沟通，保护医疗卫生人员的人身安全、人格尊严。 -/
def norm_a13ccf2e9f5c_34 : Norm := ⟨"卫生健康主管部门和医疗机构", "依法规范行医、引导文明就医，加强医患沟通，保护医疗卫生人员的人身安全、人格尊严", .require⟩
theorem cases_a13ccf2e9f5c_34 : Cases norm_a13ccf2e9f5c_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　环境保护行政主管部门应当完善环保设施，逐步在城市市区主要交通要道、商业区和人口集中区域合理设置噪声自动监测和显示设施，加强环境噪声监控。 -/
def norm_a13ccf2e9f5c_35 : Norm := ⟨"环境保护行政主管部门", "完善环保设施，逐步在城市市区主要交通要道、商业区和人口集中区域合理设置噪声自动监测和显示设施，加强环境噪声监控", .require⟩
theorem cases_a13ccf2e9f5c_35 : Cases norm_a13ccf2e9f5c_35 .aligned .opposed := obligation _ _

/- 《镇江市未成年残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4ca28204eb2
-/
/- 原文节选　第八条　教育部门应当完善未成年残疾人入学、升学机制，会同卫生健康部门、民政部门、残疾人联合会，建立由医疗、教育、心理、社会工作等方面专家组成的残疾人教育专家委员会。 -/
def norm_f7c25936246c_8 : Norm := ⟨"教育部门", "完善未成年残疾人入学、升学机制，会同卫生健康部门、民政部门、残疾人联合会，建立由医疗、教育、心理、社会工作等方面专家组成的残疾人教育专家委员会", .require⟩
theorem cases_f7c25936246c_8 : Cases norm_f7c25936246c_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　公共服务机构和其他社会组织应当根据有关规定，减免未成年残疾人困难家庭的水、电、气、通讯、有线电视费用等服务性收费。 -/
def norm_f7c25936246c_13 : Norm := ⟨"公共服务机构和其他社会组织", "根据有关规定，减免未成年残疾人困难家庭的水、电、气、通讯、有线电视费用等服务性收费", .require⟩
theorem cases_f7c25936246c_13 : Cases norm_f7c25936246c_13 .aligned .opposed := obligation _ _

/- 《镇江市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084eab63428c7
-/
/- 原文节选　第十条　城市规划区域内工程项目的建设单位应当向所在地城市建设档案机构办理档案登记手续。 -/
def norm_4b1b80d56c97_10 : Norm := ⟨"城市规划区域内工程项目的建设单位", "向所在地城市建设档案机构办理档案登记手续", .require⟩
theorem cases_4b1b80d56c97_10 : Cases norm_4b1b80d56c97_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　档案主管部门应当定期组织文化和旅游、退役军人事务、综合档案馆等单位开展红色档案调查、征集工作，会同有关部门开展红色档案认定，指导综合档案馆以及其他档案保管单位建立红色档案专题目录和数据库，实现红色档案数据资源共享利用。 -/
def norm_4b1b80d56c97_14 : Norm := ⟨"档案主管部门", "定期组织文化和旅游、退役军人事务、综合档案馆等单位开展红色档案调查、征集工作，会同有关部门开展红色档案认定，指导综合档案馆以及其他档案保管单位建立红色档案专题目录和数据库，实现红色档案数据资源共享利用", .require⟩
theorem cases_4b1b80d56c97_14 : Cases norm_4b1b80d56c97_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　开发区管理机构应当加强对档案工作的领导，将档案工作纳入发展规划和工作计划，落实档案工作经费，明确档案管理机构和工作人员。 -/
def norm_4b1b80d56c97_15 : Norm := ⟨"开发区管理机构", "加强对档案工作的领导，将档案工作纳入发展规划和工作计划，落实档案工作经费，明确档案管理机构和工作人员", .require⟩
theorem cases_4b1b80d56c97_15 : Cases norm_4b1b80d56c97_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　档案主管部门应当加强对民营企业档案工作的指导和服务，建立沟通联系机制，推进企业档案规范管理。 -/
def norm_4b1b80d56c97_18 : Norm := ⟨"档案主管部门", "加强对民营企业档案工作的指导和服务，建立沟通联系机制，推进企业档案规范管理", .require⟩
theorem cases_4b1b80d56c97_18 : Cases norm_4b1b80d56c97_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　档案主管部门应当加强本行政区域档案信息化工作，推进数字档案馆、档案室建设，鼓励和支持运用大数据、人工智能等信息技术收集、整理、保护、利用档案。 -/
def norm_4b1b80d56c97_21 : Norm := ⟨"档案主管部门", "加强本行政区域档案信息化工作，推进数字档案馆、档案室建设，鼓励和支持运用大数据、人工智能等信息技术收集、整理、保护、利用档案", .require⟩
theorem cases_4b1b80d56c97_21 : Cases norm_4b1b80d56c97_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　档案主管部门应当加强对档案馆和机关、团体、企业事业单位和其他组织委托档案服务的业务指导，规范档案服务活动。 -/
def norm_4b1b80d56c97_22 : Norm := ⟨"档案主管部门", "加强对档案馆和机关、团体、企业事业单位和其他组织委托档案服务的业务指导，规范档案服务活动", .require⟩
theorem cases_4b1b80d56c97_22 : Cases norm_4b1b80d56c97_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　档案主管部门应当与消防、保密、网信、数据等主管部门建立档案安全监管联动机制，开展信息共享、业务协同、联合检查，共同防范化解档案安全风险。 -/
def norm_4b1b80d56c97_25 : Norm := ⟨"档案主管部门", "与消防、保密、网信、数据等主管部门建立档案安全监管联动机制，开展信息共享、业务协同、联合检查，共同防范化解档案安全风险", .require⟩
theorem cases_4b1b80d56c97_25 : Cases norm_4b1b80d56c97_25 .aligned .opposed := obligation _ _

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
-/
/- 原文节选　第七条　各级人民政府应当加强消防组织建设，按照国家和省的规定建立多种形式的消防组织。 -/
def norm_5f98bc38da1f_7 : Norm := ⟨"各级人民政府", "加强消防组织建设，按照国家和省的规定建立多种形式的消防组织", .require⟩
theorem cases_5f98bc38da1f_7 : Cases norm_5f98bc38da1f_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　火灾高危单位应当聘任符合岗位要求的专职消防安全管理人员。 -/
def norm_5f98bc38da1f_20 : Norm := ⟨"火灾高危单位", "聘任符合岗位要求的专职消防安全管理人员", .require⟩
theorem cases_5f98bc38da1f_20 : Cases norm_5f98bc38da1f_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　物业服务企业应当建立消防安全制度，对管理区域内的共用消防设施、疏散通道、安全出口、消防车通道和登高操作场地进行维护管理，提供消防安全防范服务，并履行物业服务合同约定的其他消防安全职责。 -/
def norm_5f98bc38da1f_31 : Norm := ⟨"物业服务企业", "建立消防安全制度，对管理区域内的共用消防设施、疏散通道、安全出口、消防车通道和登高操作场地进行维护管理，提供消防安全防范服务，并履行物业服务合同约定的其他消防安全职责", .require⟩
theorem cases_5f98bc38da1f_31 : Cases norm_5f98bc38da1f_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　消防救援部门应当会同有关部门建立消防安全信息通报和执法协作机制。 -/
def norm_5f98bc38da1f_44 : Norm := ⟨"消防救援部门", "会同有关部门建立消防安全信息通报和执法协作机制", .require⟩
theorem cases_5f98bc38da1f_44 : Cases norm_5f98bc38da1f_44 .aligned .opposed := obligation _ _

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
-/
/- 原文节选　第五条　特种设备安全监督管理部门应当加强电梯安全宣传教育，普及电梯安全知识，增强社会公众的安全意识。 -/
def norm_e68a25aa4d11_5 : Norm := ⟨"特种设备安全监督管理部门", "加强电梯安全宣传教育，普及电梯安全知识，增强社会公众的安全意识", .require⟩
theorem cases_e68a25aa4d11_5 : Cases norm_e68a25aa4d11_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　电梯行业协会应当建立行业自律机制，开展行业信息分析研究，提供电梯安全培训、宣传教育、咨询等服务。 -/
def norm_e68a25aa4d11_7 : Norm := ⟨"电梯行业协会", "建立行业自律机制，开展行业信息分析研究，提供电梯安全培训、宣传教育、咨询等服务", .require⟩
theorem cases_e68a25aa4d11_7 : Cases norm_e68a25aa4d11_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　建设工程设计单位应当根据建筑物的使用功能，按照有关规定和标准合理设计电梯安装、运行的井道、底坑、机房和层站等建筑结构，并提出电梯选型配置的意见。 -/
def norm_e68a25aa4d11_10 : Norm := ⟨"建设工程设计单位", "根据建筑物的使用功能，按照有关规定和标准合理设计电梯安装、运行的井道、底坑、机房和层站等建筑结构，并提出电梯选型配置的意见", .require⟩
theorem cases_e68a25aa4d11_10 : Cases norm_e68a25aa4d11_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　电梯维护保养单位应当采用信息化管理手段，加强对维护保养人员和工作过程的管理，将维护保养信息及时上传特种设备安全监督管理部门网络平台。 -/
def norm_e68a25aa4d11_24 : Norm := ⟨"电梯维护保养单位", "采用信息化管理手段，加强对维护保养人员和工作过程的管理，将维护保养信息及时上传特种设备安全监督管理部门网络平台", .require⟩
theorem cases_e68a25aa4d11_24 : Cases norm_e68a25aa4d11_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府应当安排电梯安全应急救援专项资金，建立全市统一的电梯应急处置服务平台。 -/
def norm_e68a25aa4d11_28 : Norm := ⟨"市人民政府", "安排电梯安全应急救援专项资金，建立全市统一的电梯应急处置服务平台", .require⟩
theorem cases_e68a25aa4d11_28 : Cases norm_e68a25aa4d11_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市特种设备安全监督管理部门应当委托电梯检验、检测机构对电梯生产、维护保养、检验、检测的质量实施监督抽查，并及时向社会公布。 -/
def norm_e68a25aa4d11_31 : Norm := ⟨"市特种设备安全监督管理部门", "委托电梯检验、检测机构对电梯生产、维护保养、检验、检测的质量实施监督抽查，并及时向社会公布", .require⟩
theorem cases_e68a25aa4d11_31 : Cases norm_e68a25aa4d11_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市特种设备安全监督管理部门应当会同有关部门每年向社会公布电梯安全状况。 -/
def norm_e68a25aa4d11_32 : Norm := ⟨"市特种设备安全监督管理部门", "会同有关部门每年向社会公布电梯安全状况", .require⟩
theorem cases_e68a25aa4d11_32 : Cases norm_e68a25aa4d11_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市特种设备安全监督管理部门应当建立电梯安全信息化管理系统，运用物联网、大数据等技术，对电梯运行数据和故障记录进行采集、统计、分析，建立以故障率、使用寿命为主要指标的电梯质量安全评价和电梯全生命周期质量安全追溯体系，开展风险监测。 -/
def norm_e68a25aa4d11_33 : Norm := ⟨"市特种设备安全监督管理部门", "建立电梯安全信息化管理系统，运用物联网、大数据等技术，对电梯运行数据和故障记录进行采集、统计、分析，建立以故障率、使用寿命为主要指标的电梯质量安全评价和电梯全生命周期质量安全追溯体系，开展风险监测", .require⟩
theorem cases_e68a25aa4d11_33 : Cases norm_e68a25aa4d11_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　住房和城乡建设部门应当加强建设工程中电梯设计审查和电梯井道、底坑、机房等土建工程质量的监督管理，指导督促物业服务企业履行电梯安全管理职责。 -/
def norm_e68a25aa4d11_36 : Norm := ⟨"住房和城乡建设部门", "加强建设工程中电梯设计审查和电梯井道、底坑、机房等土建工程质量的监督管理，指导督促物业服务企业履行电梯安全管理职责", .require⟩
theorem cases_e68a25aa4d11_36 : Cases norm_e68a25aa4d11_36 .aligned .opposed := obligation _ _

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
-/
/- 原文节选　第六条　市人民政府应当建立健全生态保护补偿机制，对为保护风景名胜资源受到限制开发的地区给予补偿。 -/
def norm_16454eef4f5d_6 : Norm := ⟨"市人民政府", "建立健全生态保护补偿机制，对为保护风景名胜资源受到限制开发的地区给予补偿", .require⟩
theorem cases_16454eef4f5d_6 : Cases norm_16454eef4f5d_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　三山南山风景区管理机构应当参与涉及三山南山风景区范围和外围保护地带的详细规划、专项规划编制的会审，以及外围保护地带内新建、改建和扩建项目的会审。 -/
def norm_16454eef4f5d_8 : Norm := ⟨"三山南山风景区管理机构", "参与涉及三山南山风景区范围和外围保护地带的详细规划、专项规划编制的会审，以及外围保护地带内新建、改建和扩建项目的会审", .require⟩
theorem cases_16454eef4f5d_8 : Cases norm_16454eef4f5d_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当组织三山南山风景区管理机构和有关部门，根据三山南山风景区总体规划、详细规划，制定三山南山风景区工矿企业、村庄等搬迁、改造实施计划。 -/
def norm_16454eef4f5d_9 : Norm := ⟨"市人民政府", "组织三山南山风景区管理机构和有关部门，根据三山南山风景区总体规划、详细规划，制定三山南山风景区工矿企业、村庄等搬迁、改造实施计划", .require⟩
theorem cases_16454eef4f5d_9 : Cases norm_16454eef4f5d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　三山南山风景区管理机构应当依法建立健全风景名胜资源保护的各项管理制度。 -/
def norm_16454eef4f5d_11 : Norm := ⟨"三山南山风景区管理机构", "依法建立健全风景名胜资源保护的各项管理制度", .require⟩
theorem cases_16454eef4f5d_11 : Cases norm_16454eef4f5d_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　三山南山风景区管理机构应当按照三山南山风景区总体规划和详细规划的要求，合理利用风景名胜资源，培育文化旅游产业，建设智慧景区，发挥综合效益。 -/
def norm_16454eef4f5d_19 : Norm := ⟨"三山南山风景区管理机构", "按照三山南山风景区总体规划和详细规划的要求，合理利用风景名胜资源，培育文化旅游产业，建设智慧景区，发挥综合效益", .require⟩
theorem cases_16454eef4f5d_19 : Cases norm_16454eef4f5d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　三山南山风景区管理机构应当根据三山南山风景区的规划、承载能力和游客需要，合理布局经营服务网点。 -/
def norm_16454eef4f5d_22 : Norm := ⟨"三山南山风景区管理机构", "根据三山南山风景区的规划、承载能力和游客需要，合理布局经营服务网点", .require⟩
theorem cases_16454eef4f5d_22 : Cases norm_16454eef4f5d_22 .aligned .opposed := obligation _ _

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
-/
/- 原文节选　第六条　市人民政府应当制定长江岸线资源的生态环境管理制度，建立生态保护补偿机制，设立专项资金，用于生态补偿和生态修复。 -/
def norm_6e25e1714a0c_6 : Norm := ⟨"市人民政府", "制定长江岸线资源的生态环境管理制度，建立生态保护补偿机制，设立专项资金，用于生态补偿和生态修复", .require⟩
theorem cases_6e25e1714a0c_6 : Cases norm_6e25e1714a0c_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当统筹推进长江沿线化工行业转型发展，健全环境保护监控机制，支持化工企业开展绿色技术创新和清洁低碳生产。 -/
def norm_6e25e1714a0c_24 : Norm := ⟨"市人民政府", "统筹推进长江沿线化工行业转型发展，健全环境保护监控机制，支持化工企业开展绿色技术创新和清洁低碳生产", .require⟩
theorem cases_6e25e1714a0c_24 : Cases norm_6e25e1714a0c_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当建立长江岸线资源信息系统，对岸线资源保护和利用状况定期开展评估，并将评估结果纳入岸线资源使用者信用评价体系。 -/
def norm_6e25e1714a0c_29 : Norm := ⟨"市人民政府", "建立长江岸线资源信息系统，对岸线资源保护和利用状况定期开展评估，并将评估结果纳入岸线资源使用者信用评价体系", .require⟩
theorem cases_6e25e1714a0c_29 : Cases norm_6e25e1714a0c_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府应当组织有关部门实施联合执法。 -/
def norm_6e25e1714a0c_30 : Norm := ⟨"市人民政府", "组织有关部门实施联合执法", .require⟩
theorem cases_6e25e1714a0c_30 : Cases norm_6e25e1714a0c_30 .aligned .opposed := obligation _ _

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
-/
/- 原文节选　第六条　镇江香醋生产经营者应当依照法律、法规和食品安全标准从事生产经营活动，对社会和消费者负责，并接受监督。 -/
def norm_f257aa95d353_6 : Norm := ⟨"镇江香醋生产经营者", "依照法律、法规和食品安全标准从事生产经营活动，对社会和消费者负责，并接受监督", .require⟩
theorem cases_f257aa95d353_6 : Cases norm_f257aa95d353_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当加强对镇江香醋集体商标、地理标志等知识产权保护，统筹推进建立集体商标和地理标志产品双重保护机制、统一审核的标准和程序。 -/
def norm_f257aa95d353_12 : Norm := ⟨"市人民政府", "加强对镇江香醋集体商标、地理标志等知识产权保护，统筹推进建立集体商标和地理标志产品双重保护机制、统一审核的标准和程序", .require⟩
theorem cases_f257aa95d353_12 : Cases norm_f257aa95d353_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　企业征信主管部门应当将镇江香醋生产经营者的产品质量、环保信用评价、集体商标和地理标志产品专用标志的使用等，纳入信用信息管理系统。 -/
def norm_f257aa95d353_25 : Norm := ⟨"企业征信主管部门", "将镇江香醋生产经营者的产品质量、环保信用评价、集体商标和地理标志产品专用标志的使用等，纳入信用信息管理系统", .require⟩
theorem cases_f257aa95d353_25 : Cases norm_f257aa95d353_25 .aligned .opposed := obligation _ _

end LocalLaw.Duty
