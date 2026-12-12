import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
-/
/- 原文节选　第十一条　常务委员会工作机构应当督促立法规划和立法计划的落实。 -/
def norm_0230585ca992_11 : Norm := ⟨"常务委员会工作机构", "督促立法规划和立法计划的落实", .require⟩
theorem cases_0230585ca992_11 : Cases norm_0230585ca992_11 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市人民代表大会及其常务委员会应当适时修改或者废止有关法规。 -/
def norm_0230585ca992_47 : Norm := ⟨"市人民代表大会及其常务委员会", "适时修改或者废止有关法规", .require⟩
theorem cases_0230585ca992_47 : Cases norm_0230585ca992_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　常务委员会应当采取多种方式同市人民代表大会代表保持联系，完善工作机制，扩大代表对立法工作的参与。 -/
def norm_0230585ca992_53 : Norm := ⟨"常务委员会", "采取多种方式同市人民代表大会代表保持联系，完善工作机制，扩大代表对立法工作的参与", .require⟩
theorem cases_0230585ca992_53 : Cases norm_0230585ca992_53 .aligned .opposed := obligation _ _

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
-/
/- 原文节选　第八条　物业服务企业应当加强对本服务区域内停车设施和车辆停放的管理，协助有关部门做好停车管理工作。 -/
def norm_7678dc79ca7b_8 : Norm := ⟨"物业服务企业", "加强对本服务区域内停车设施和车辆停放的管理，协助有关部门做好停车管理工作", .require⟩
theorem cases_7678dc79ca7b_8 : Cases norm_7678dc79ca7b_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　城市管理主管部门应当会同发展改革、自然资源、公安机关交通管理等部门，编制停车设施专项规划和年度建设计划，报本级人民政府批准后实施。 -/
def norm_7678dc79ca7b_10 : Norm := ⟨"城市管理主管部门", "会同发展改革、自然资源、公安机关交通管理等部门，编制停车设施专项规划和年度建设计划，报本级人民政府批准后实施", .require⟩
theorem cases_7678dc79ca7b_10 : Cases norm_7678dc79ca7b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　自然资源主管部门应当会同城市管理、公安机关交通管理等部门，根据城市交通发展情况、停车需求变化以及相关规划要求，确定新建、改建、扩建项目停车设施配建标准。 -/
def norm_7678dc79ca7b_11 : Norm := ⟨"自然资源主管部门", "会同城市管理、公安机关交通管理等部门，根据城市交通发展情况、停车需求变化以及相关规划要求，确定新建、改建、扩建项目停车设施配建标准", .require⟩
theorem cases_7678dc79ca7b_11 : Cases norm_7678dc79ca7b_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府应当组织建设全市统一的智慧停车管理系统，整合停车场数据信息，实行实时动态管理，并向社会提供停车引导、无感支付等便民服务，推行无杆管理、先离后付、一码服务。 -/
def norm_7678dc79ca7b_20 : Norm := ⟨"市人民政府", "组织建设全市统一的智慧停车管理系统，整合停车场数据信息，实行实时动态管理，并向社会提供停车引导、无感支付等便民服务，推行无杆管理、先离后付、一码服务", .require⟩
theorem cases_7678dc79ca7b_20 : Cases norm_7678dc79ca7b_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　城市管理主管部门应当会同公安机关交通管理、市场监督管理等部门通过信息共享、执法联动协作等方式加强停车管理与服务工作。 -/
def norm_7678dc79ca7b_21 : Norm := ⟨"城市管理主管部门", "会同公安机关交通管理、市场监督管理等部门通过信息共享、执法联动协作等方式加强停车管理与服务工作", .require⟩
theorem cases_7678dc79ca7b_21 : Cases norm_7678dc79ca7b_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　任何单位和个人不得将废弃机动车停放在城市市区内道路、绿地、城市巷道、市政桥梁下等公共区域或者公共停车场内。 -/
def norm_7678dc79ca7b_27 : Norm := ⟨"任何单位和个人", "将废弃机动车停放在城市市区内道路、绿地、城市巷道、市政桥梁下等公共区域或者公共停车场内", .forbid⟩
theorem cases_7678dc79ca7b_27 : Cases norm_7678dc79ca7b_27 .opposed .aligned := prohibition _ _

/- 《石嘴山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a28a1b573be
-/
/- 原文节选　第十五条　公安机关应当建立养犬管理信息系统，与城市管理、农业农村、市场监管、司法行政、综合执法监督等管理部门实行信息共享，为公众提供相关管理和服务信息。 -/
def norm_cd3283d9c163_15 : Norm := ⟨"公安机关", "建立养犬管理信息系统，与城市管理、农业农村、市场监管、司法行政、综合执法监督等管理部门实行信息共享，为公众提供相关管理和服务信息", .require⟩
theorem cases_cd3283d9c163_15 : Cases norm_cd3283d9c163_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县（区）人民政府应当根据实际需要，设立犬只收容所，收容流浪、遗弃、丢失以及没收的犬只。 -/
def norm_cd3283d9c163_22 : Norm := ⟨"县（区）人民政府", "根据实际需要，设立犬只收容所，收容流浪、遗弃、丢失以及没收的犬只", .require⟩
theorem cases_cd3283d9c163_22 : Cases norm_cd3283d9c163_22 .aligned .opposed := obligation _ _

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
-/
/- 原文节选　第十五条　任何单位和个人不得擅自改变城市公园用地性质，或者占用城市公园用地、开挖地下空间。 -/
def norm_216f9cbd1eb5_15 : Norm := ⟨"任何单位和个人", "擅自改变城市公园用地性质，或者占用城市公园用地、开挖地下空间", .forbid⟩
theorem cases_216f9cbd1eb5_15 : Cases norm_216f9cbd1eb5_15 .opposed .aligned := prohibition _ _

/- 原文节选　第十六条　城市公园管理机构应当加强对园内设备、设施使用的监督检查。 -/
def norm_216f9cbd1eb5_16 : Norm := ⟨"城市公园管理机构", "加强对园内设备、设施使用的监督检查", .require⟩
theorem cases_216f9cbd1eb5_16 : Cases norm_216f9cbd1eb5_16 .aligned .opposed := obligation _ _

/- 《石嘴山市城市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de
-/
/- 原文节选　第二十条　餐饮业协会应当发挥行业自律作用，参与制定餐厨垃圾收运、处置设施建设标准，规范行业行为，推广减少餐厨垃圾产生的技术和方法，并将餐厨垃圾管理纳入餐饮企业等级评定和诚信管理范围。 -/
def norm_abb49b143a3f_20 : Norm := ⟨"餐饮业协会", "发挥行业自律作用，参与制定餐厨垃圾收运、处置设施建设标准，规范行业行为，推广减少餐厨垃圾产生的技术和方法，并将餐厨垃圾管理纳入餐饮企业等级评定和诚信管理范围", .require⟩
theorem cases_abb49b143a3f_20 : Cases norm_abb49b143a3f_20 .aligned .opposed := obligation _ _

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
-/
/- 原文节选　第十条　生态环境主管部门应当建立工业企业大气污染源监测网络，对工业污染源实施监控和监督性监测，统一发布大气环境质量状况信息。 -/
def norm_cf4631e12b72_10 : Norm := ⟨"生态环境主管部门", "建立工业企业大气污染源监测网络，对工业污染源实施监控和监督性监测，统一发布大气环境质量状况信息", .require⟩
theorem cases_cf4631e12b72_10 : Cases norm_cf4631e12b72_10 .aligned .opposed := obligation _ _

/- 《石嘴山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1
-/
/- 原文节选　第十三条　产生工业固体废物的单位应当依法取得排污许可证，并按照排污许可证要求管理所产生的工业固体废物。 -/
def norm_5a84f254ab96_13 : Norm := ⟨"产生工业固体废物的单位", "依法取得排污许可证，并按照排污许可证要求管理所产生的工业固体废物", .require⟩
theorem cases_5a84f254ab96_13 : Cases norm_5a84f254ab96_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　生态环境主管部门应当加强工业固体废物污染环境防治数字化建设，推进工业固体废物全过程监控信息化追溯。 -/
def norm_5a84f254ab96_14 : Norm := ⟨"生态环境主管部门", "加强工业固体废物污染环境防治数字化建设，推进工业固体废物全过程监控信息化追溯", .require⟩
theorem cases_5a84f254ab96_14 : Cases norm_5a84f254ab96_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　生态环境主管部门应当会同有关部门定期公开发布工业固体废物的种类、产生量、处置能力、利用处置状况等信息，完善工业固体废物交易、公众查询等服务，引导社会资本投资工业固体废物相关利用处置项目。 -/
def norm_5a84f254ab96_15 : Norm := ⟨"生态环境主管部门", "会同有关部门定期公开发布工业固体废物的种类、产生量、处置能力、利用处置状况等信息，完善工业固体废物交易、公众查询等服务，引导社会资本投资工业固体废物相关利用处置项目", .require⟩
theorem cases_5a84f254ab96_15 : Cases norm_5a84f254ab96_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　产生工业固体废物的单位应当采用新技术、新工艺，提高工业固体废物的利用率，降低或者消除其对环境的危害，对暂时不利用或者不能利用的工业固体废物，按照规定建设贮存设施、场所，安全分类存放或者采取无害化处置措施。 -/
def norm_5a84f254ab96_17 : Norm := ⟨"产生工业固体废物的单位", "采用新技术、新工艺，提高工业固体废物的利用率，降低或者消除其对环境的危害，对暂时不利用或者不能利用的工业固体废物，按照规定建设贮存设施、场所，安全分类存放或者采取无害化处置措施", .require⟩
theorem cases_5a84f254ab96_17 : Cases norm_5a84f254ab96_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　产生工业固体废物的单位应当依法实施清洁生产审核，通过采取原料替代，提升生产工艺，优化过程管理等措施，减少工业固体废物的产生量，降低工业固体废物的危害性。 -/
def norm_5a84f254ab96_21 : Norm := ⟨"产生工业固体废物的单位", "依法实施清洁生产审核，通过采取原料替代，提升生产工艺，优化过程管理等措施，减少工业固体废物的产生量，降低工业固体废物的危害性", .require⟩
theorem cases_5a84f254ab96_21 : Cases norm_5a84f254ab96_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　工业固体废物处置单位应当核实工业固体废物来源、种类、污染特性，规范接收、处置工业固体废物。 -/
def norm_5a84f254ab96_24 : Norm := ⟨"工业固体废物处置单位", "核实工业固体废物来源、种类、污染特性，规范接收、处置工业固体废物", .require⟩
theorem cases_5a84f254ab96_24 : Cases norm_5a84f254ab96_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　矿产资源开发企业应当采取科学方法综合开发利用尾矿、煤矸石、废石，进行矿区生态修复，减少矿业固体废物的产生量和贮存量。 -/
def norm_5a84f254ab96_28 : Norm := ⟨"矿产资源开发企业", "采取科学方法综合开发利用尾矿、煤矸石、废石，进行矿区生态修复，减少矿业固体废物的产生量和贮存量", .require⟩
theorem cases_5a84f254ab96_28 : Cases norm_5a84f254ab96_28 .aligned .opposed := obligation _ _

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
-/
/- 原文节选　第十条　市人民政府工业和信息化主管部门应当会同文化旅游、国有资产、住房和城乡建设、自然资源、档案等部门开展工业遗产调查。 -/
def norm_5d52a1278cf9_10 : Norm := ⟨"市人民政府工业和信息化主管部门", "会同文化旅游、国有资产、住房和城乡建设、自然资源、档案等部门开展工业遗产调查", .require⟩
theorem cases_5d52a1278cf9_10 : Cases norm_5d52a1278cf9_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府工业和信息化主管部门应当设立工业遗产评审委员会，对工业遗产的认定、调整以及保护、利用等提供评审意见。 -/
def norm_5d52a1278cf9_12 : Norm := ⟨"市人民政府工业和信息化主管部门", "设立工业遗产评审委员会，对工业遗产的认定、调整以及保护、利用等提供评审意见", .require⟩
theorem cases_5d52a1278cf9_12 : Cases norm_5d52a1278cf9_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府工业和信息化主管部门应当会同自然资源、文化旅游等有关部门组织编制工业遗产保护与利用专项规划，报市人民政府批准。 -/
def norm_5d52a1278cf9_16 : Norm := ⟨"市人民政府工业和信息化主管部门", "会同自然资源、文化旅游等有关部门组织编制工业遗产保护与利用专项规划，报市人民政府批准", .require⟩
theorem cases_5d52a1278cf9_16 : Cases norm_5d52a1278cf9_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府应当建立工业文化智库，加强专业人才队伍建设，开展专业培训及内外交流合作，培育支持专业服务机构发展，提升工业遗产保护利用水平和能力，扩大社会影响。 -/
def norm_5d52a1278cf9_28 : Norm := ⟨"市人民政府", "建立工业文化智库，加强专业人才队伍建设，开展专业培训及内外交流合作，培育支持专业服务机构发展，提升工业遗产保护利用水平和能力，扩大社会影响", .require⟩
theorem cases_5d52a1278cf9_28 : Cases norm_5d52a1278cf9_28 .aligned .opposed := obligation _ _

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
-/
/- 原文节选　第十六条　市容和环境卫生管理部门应当向责任人制发《市容环境卫生责任告知书》，告知责任区的范围、标准、要求以及相应的法律责任等。 -/
def norm_049b5ff1637b_16 : Norm := ⟨"市容和环境卫生管理部门", "向责任人制发《市容环境卫生责任告知书》，告知责任区的范围、标准、要求以及相应的法律责任等", .require⟩
theorem cases_049b5ff1637b_16 : Cases norm_049b5ff1637b_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市容和环境卫生管理部门应当对市容和环境卫生责任区制度落实情况进行指导、监督、检查和考评。 -/
def norm_049b5ff1637b_17 : Norm := ⟨"市容和环境卫生管理部门", "对市容和环境卫生责任区制度落实情况进行指导、监督、检查和考评", .require⟩
theorem cases_049b5ff1637b_17 : Cases norm_049b5ff1637b_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　环境卫生设施的管理和使用单位应当保持设施的整洁、完好。 -/
def norm_049b5ff1637b_36 : Norm := ⟨"环境卫生设施的管理和使用单位", "保持设施的整洁、完好", .require⟩
theorem cases_049b5ff1637b_36 : Cases norm_049b5ff1637b_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民政府应当按照城乡发展规划和市容环境卫生设施标准设置公共厕所，并由专人负责保洁。 -/
def norm_049b5ff1637b_37 : Norm := ⟨"市人民政府", "按照城乡发展规划和市容环境卫生设施标准设置公共厕所，并由专人负责保洁", .require⟩
theorem cases_049b5ff1637b_37 : Cases norm_049b5ff1637b_37 .aligned .opposed := obligation _ _

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
-/
/- 原文节选　第七条　物业服务行业协会应当加强行业自律管理，规范行业行为，促进物业服务人及从业人员依法经营、诚信服务,提升物业服务水平，接受物业主管部门的指导、监督。 -/
def norm_e18d872fbe8c_7 : Norm := ⟨"物业服务行业协会", "加强行业自律管理，规范行业行为，促进物业服务人及从业人员依法经营、诚信服务,提升物业服务水平，接受物业主管部门的指导、监督", .require⟩
theorem cases_e18d872fbe8c_7 : Cases norm_e18d872fbe8c_7 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　业主应当按照物业服务合同约定支付物业费。 -/
def norm_e18d872fbe8c_42 : Norm := ⟨"业主", "按照物业服务合同约定支付物业费", .require⟩
theorem cases_e18d872fbe8c_42 : Cases norm_e18d872fbe8c_42 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　建设单位应当将规划车位、车库的处置方式向物业买受人明示，并在房屋买卖合同中予以约定。 -/
def norm_e18d872fbe8c_54 : Norm := ⟨"建设单位", "将规划车位、车库的处置方式向物业买受人明示，并在房屋买卖合同中予以约定", .require⟩
theorem cases_e18d872fbe8c_54 : Cases norm_e18d872fbe8c_54 .aligned .opposed := obligation _ _

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
-/
/- 原文节选　第九条　县（区）人民政府应当在饮用水水源保护区边界设立明确的地理界标和明显的警示标志。 -/
def norm_ee218804171f_9 : Norm := ⟨"县（区）人民政府", "在饮用水水源保护区边界设立明确的地理界标和明显的警示标志", .require⟩
theorem cases_ee218804171f_9 : Cases norm_ee218804171f_9 .aligned .opposed := obligation _ _

end LocalLaw.Duty
