import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
-/
/- 原文节选　第十八条　教育行政部门应当落实义务教育和教育资助政策，确保农村留守儿童完成义务教育。 -/
def norm_7e40c4a6a930_18 : Norm := ⟨"教育行政部门", "落实义务教育和教育资助政策，确保农村留守儿童完成义务教育", .require⟩
theorem cases_7e40c4a6a930_18 : Cases norm_7e40c4a6a930_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　校外托管机构应当建立健全内部安全管理制度和应急处置机制，落实食品安全、疾病预防控制、消防安全等责任，确保托管农村留守儿童人身安全。 -/
def norm_7e40c4a6a930_26 : Norm := ⟨"校外托管机构", "建立健全内部安全管理制度和应急处置机制，落实食品安全、疾病预防控制、消防安全等责任，确保托管农村留守儿童人身安全", .require⟩
theorem cases_7e40c4a6a930_26 : Cases norm_7e40c4a6a930_26 .aligned .opposed := obligation _ _

/- 《崇左市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b6843bd4b2a73
-/
/- 原文节选　第三条　市人民政府应当加强对农贸市场管理工作的组织领导，建立协调机制，研究解决农贸市场建设、管理中的重大问题。 -/
def norm_c26643a69b90_3 : Norm := ⟨"市人民政府", "加强对农贸市场管理工作的组织领导，建立协调机制，研究解决农贸市场建设、管理中的重大问题", .require⟩
theorem cases_c26643a69b90_3 : Cases norm_c26643a69b90_3 .aligned .opposed := obligation _ _

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
-/
/- 原文节选　第五条　村（居）民委员会应当协助所在地市容环境卫生行政主管部门、乡（镇）人民政府、街道办事处做好本村（社区）建筑垃圾的管理和宣传工作，对违法行为及时制止，并向所在地市容环境卫生行政主管部门、乡（镇）人民政府或者街道办事处报告。 -/
def norm_7f7b2673f39b_5 : Norm := ⟨"村（居）民委员会", "协助所在地市容环境卫生行政主管部门、乡（镇）人民政府、街道办事处做好本村（社区）建筑垃圾的管理和宣传工作，对违法行为及时制止，并向所在地市容环境卫生行政主管部门、乡（镇）人民政府或者街道办事处报告", .require⟩
theorem cases_7f7b2673f39b_5 : Cases norm_7f7b2673f39b_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市容环境卫生行政主管部门应当指导乡（镇）人民政府、街道办事处、物业服务企业，按照方便村（居）民、业主和利于保洁的原则，合理划定和设置建筑垃圾堆放点。 -/
def norm_7f7b2673f39b_11 : Norm := ⟨"市容环境卫生行政主管部门", "指导乡（镇）人民政府、街道办事处、物业服务企业，按照方便村（居）民、业主和利于保洁的原则，合理划定和设置建筑垃圾堆放点", .require⟩
theorem cases_7f7b2673f39b_11 : Cases norm_7f7b2673f39b_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　任何单位和个人不得将建筑垃圾交由未取得建筑垃圾运输许可的企业或者个人运输。 -/
def norm_7f7b2673f39b_15 : Norm := ⟨"任何单位和个人", "将建筑垃圾交由未取得建筑垃圾运输许可的企业或者个人运输", .forbid⟩
theorem cases_7f7b2673f39b_15 : Cases norm_7f7b2673f39b_15 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　市容环境卫生行政主管部门应当建立建筑垃圾管理平台和信息库，运用大数据信息对建筑垃圾排放、运输、消纳、综合利用等进行登记管理和发布。 -/
def norm_7f7b2673f39b_22 : Norm := ⟨"市容环境卫生行政主管部门", "建立建筑垃圾管理平台和信息库，运用大数据信息对建筑垃圾排放、运输、消纳、综合利用等进行登记管理和发布", .require⟩
theorem cases_7f7b2673f39b_22 : Cases norm_7f7b2673f39b_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市容环境卫生行政主管部门应当会同公安、交通运输等部门，建立取得建筑垃圾运输许可的企业和个人年度信用考核评价体系。 -/
def norm_7f7b2673f39b_24 : Norm := ⟨"市容环境卫生行政主管部门", "会同公安、交通运输等部门，建立取得建筑垃圾运输许可的企业和个人年度信用考核评价体系", .require⟩
theorem cases_7f7b2673f39b_24 : Cases norm_7f7b2673f39b_24 .aligned .opposed := obligation _ _

/- 《崇左市壮族天琴艺术传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
-/
/- 原文节选　第七条　市人民政府文化和旅游主管部门应当根据国民经济和社会发展规划，编制壮族天琴艺术传承发展规划，报市人民政府批准，向社会公布，并组织实施。 -/
def norm_5f4d92354701_7 : Norm := ⟨"市人民政府文化和旅游主管部门", "根据国民经济和社会发展规划，编制壮族天琴艺术传承发展规划，报市人民政府批准，向社会公布，并组织实施", .require⟩
theorem cases_5f4d92354701_7 : Cases norm_5f4d92354701_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当普及推广壮族天琴艺术通识，推动壮族天琴艺术进校园。 -/
def norm_5f4d92354701_14 : Norm := ⟨"市人民政府", "普及推广壮族天琴艺术通识，推动壮族天琴艺术进校园", .require⟩
theorem cases_5f4d92354701_14 : Cases norm_5f4d92354701_14 .aligned .opposed := obligation _ _

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
-/
/- 原文节选　第四条　市人民政府应当加强对左江花山岩画文化景观保护和管理工作的领导，建立左江花山岩画文化景观保护协调机制，统筹左江花山岩画文化景观保护、管理和利用工作中的重大事项。 -/
def norm_99fabc6ed951_4 : Norm := ⟨"市人民政府", "加强对左江花山岩画文化景观保护和管理工作的领导，建立左江花山岩画文化景观保护协调机制，统筹左江花山岩画文化景观保护、管理和利用工作中的重大事项", .require⟩
theorem cases_99fabc6ed951_4 : Cases norm_99fabc6ed951_4 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当组织在左江花山岩画文化景观遗产区、缓冲区设立保护标识和永久性界桩等设施。 -/
def norm_99fabc6ed951_12 : Norm := ⟨"市人民政府", "组织在左江花山岩画文化景观遗产区、缓冲区设立保护标识和永久性界桩等设施", .require⟩
theorem cases_99fabc6ed951_12 : Cases norm_99fabc6ed951_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府应当根据需要，制定遗产区船舶和机动车辆管理办法，严格控制进入遗产区内的船舶、机动车辆的种类和总量。 -/
def norm_99fabc6ed951_21 : Norm := ⟨"市人民政府", "根据需要，制定遗产区船舶和机动车辆管理办法，严格控制进入遗产区内的船舶、机动车辆的种类和总量", .require⟩
theorem cases_99fabc6ed951_21 : Cases norm_99fabc6ed951_21 .aligned .opposed := obligation _ _

/- 《崇左市旅游民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209
-/
/- 原文节选　第六条　市级人民政府文化旅游主管部门应当会同发展改革、自然资源、住房城乡建设、生态环境、农业农村等有关部门，组织编制旅游民宿发展专项规划，报本级人民政府批准后实施。 -/
def norm_9d97705d184e_6 : Norm := ⟨"市级人民政府文化旅游主管部门", "会同发展改革、自然资源、住房城乡建设、生态环境、农业农村等有关部门，组织编制旅游民宿发展专项规划，报本级人民政府批准后实施", .require⟩
theorem cases_9d97705d184e_6 : Cases norm_9d97705d184e_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　旅游民宿经营者应当承担安全生产主体责任，建立健全安全管理制度，制定安全应急预案并定期演练，根据经营规模配备专职或者兼职安全管理人员，履行安全保障义务。 -/
def norm_9d97705d184e_20 : Norm := ⟨"旅游民宿经营者", "承担安全生产主体责任，建立健全安全管理制度，制定安全应急预案并定期演练，根据经营规模配备专职或者兼职安全管理人员，履行安全保障义务", .require⟩
theorem cases_9d97705d184e_20 : Cases norm_9d97705d184e_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　旅游民宿经营者应当按照公共场所卫生管理有关规定，保持旅游民宿及周边环境的卫生整洁，做好经营场所和相关设施的消毒、防疫和应急处置工作。 -/
def norm_9d97705d184e_21 : Norm := ⟨"旅游民宿经营者", "按照公共场所卫生管理有关规定，保持旅游民宿及周边环境的卫生整洁，做好经营场所和相关设施的消毒、防疫和应急处置工作", .require⟩
theorem cases_9d97705d184e_21 : Cases norm_9d97705d184e_21 .aligned .opposed := obligation _ _

/- 《崇左市白头叶猴栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
-/
/- 原文节选　第六条　自然保护区管理机构应当依照法律、法规和本条例规定，负责自然保护区白头叶猴栖息地保护工作。 -/
def norm_719c4c6a3d9c_6 : Norm := ⟨"自然保护区管理机构", "依照法律、法规和本条例规定，负责自然保护区白头叶猴栖息地保护工作", .require⟩
theorem cases_719c4c6a3d9c_6 : Cases norm_719c4c6a3d9c_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级人民政府应当根据白头叶猴生活习性，保护和恢复栖息地植被，改善白头叶猴生存环境。 -/
def norm_719c4c6a3d9c_7 : Norm := ⟨"县级人民政府", "根据白头叶猴生活习性，保护和恢复栖息地植被，改善白头叶猴生存环境", .require⟩
theorem cases_719c4c6a3d9c_7 : Cases norm_719c4c6a3d9c_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当建立健全白头叶猴栖息地生态补偿机制。 -/
def norm_719c4c6a3d9c_8 : Norm := ⟨"市人民政府", "建立健全白头叶猴栖息地生态补偿机制", .require⟩
theorem cases_719c4c6a3d9c_8 : Cases norm_719c4c6a3d9c_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级人民政府应当结合白头叶猴栖息地保护范围内的实际情况，制定可持续发展产业政策，扶持、引导、帮助农民发展经济，增加收入，减少和避免农业生产、农民生活对白头叶猴栖息环境的干扰和影响。 -/
def norm_719c4c6a3d9c_11 : Norm := ⟨"县级人民政府", "结合白头叶猴栖息地保护范围内的实际情况，制定可持续发展产业政策，扶持、引导、帮助农民发展经济，增加收入，减少和避免农业生产、农民生活对白头叶猴栖息环境的干扰和影响", .require⟩
theorem cases_719c4c6a3d9c_11 : Cases norm_719c4c6a3d9c_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级林业主管部门应当在市人民政府划定的白头叶猴栖息地边界统一设置界碑、界桩等保护标识。 -/
def norm_719c4c6a3d9c_16 : Norm := ⟨"县级林业主管部门", "在市人民政府划定的白头叶猴栖息地边界统一设置界碑、界桩等保护标识", .require⟩
theorem cases_719c4c6a3d9c_16 : Cases norm_719c4c6a3d9c_16 .aligned .opposed := obligation _ _

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
-/
/- 原文节选　第四条　市人民代表大会及其常务委员会应当加强对本市立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_95b01c94bf01_4 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对本市立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_95b01c94bf01_4 : Cases norm_95b01c94bf01_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　常务委员会法制工作机构应当在每年十月以前向市人民政府各有关部门、市人民代表大会各专门委员会、县（市、区）人民代表大会常务委员会、市人民代表大会代表和社会各界公开征集下一年度的立法计划项目。 -/
def norm_95b01c94bf01_11 : Norm := ⟨"常务委员会法制工作机构", "在每年十月以前向市人民政府各有关部门、市人民代表大会各专门委员会、县（市、区）人民代表大会常务委员会、市人民代表大会代表和社会各界公开征集下一年度的立法计划项目", .require⟩
theorem cases_95b01c94bf01_11 : Cases norm_95b01c94bf01_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当就市人民代表大会及其常务委员会立法规划和立法计划做好衔接工作，统筹协调立法建议项目的征集和立法规划、立法计划的执行。 -/
def norm_95b01c94bf01_12 : Norm := ⟨"市人民政府", "就市人民代表大会及其常务委员会立法规划和立法计划做好衔接工作，统筹协调立法建议项目的征集和立法规划、立法计划的执行", .require⟩
theorem cases_95b01c94bf01_12 : Cases norm_95b01c94bf01_12 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　市人民代表大会及其常务委员会应当在立法的立项、起草、审议等过程中开展立法工作中的协商，广泛听取各方面意见，根据需要征求政协委员、民主党派、工商联、无党派人士、人民团体、社会组织的意见建议。 -/
def norm_95b01c94bf01_66 : Norm := ⟨"市人民代表大会及其常务委员会", "在立法的立项、起草、审议等过程中开展立法工作中的协商，广泛听取各方面意见，根据需要征求政协委员、民主党派、工商联、无党派人士、人民团体、社会组织的意见建议", .require⟩
theorem cases_95b01c94bf01_66 : Cases norm_95b01c94bf01_66 .aligned .opposed := obligation _ _

/- 《崇左市经营性露天烧烤管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec018210797e991cf3
-/
/- 原文节选　第四条　县级人民政府应当设置露天烧烤经营区域，合理划定露天烧烤经营区域、经营时段。 -/
def norm_f55dc3b3a093_4 : Norm := ⟨"县级人民政府", "设置露天烧烤经营区域，合理划定露天烧烤经营区域、经营时段", .require⟩
theorem cases_f55dc3b3a093_4 : Cases norm_f55dc3b3a093_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级人民政府应当在划定的露天烧烤经营区域配置必要的用电、给排水、消防、卫生、排污和垃圾分类收集等设施。 -/
def norm_f55dc3b3a093_5 : Norm := ⟨"县级人民政府", "在划定的露天烧烤经营区域配置必要的用电、给排水、消防、卫生、排污和垃圾分类收集等设施", .require⟩
theorem cases_f55dc3b3a093_5 : Cases norm_f55dc3b3a093_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　城市管理综合执法部门应当建立日常巡查制度，对露天烧烤经营场地、时间和油烟净化设施安装、使用、清洗、维护等经营活动实施监督检查。 -/
def norm_f55dc3b3a093_8 : Norm := ⟨"城市管理综合执法部门", "建立日常巡查制度，对露天烧烤经营场地、时间和油烟净化设施安装、使用、清洗、维护等经营活动实施监督检查", .require⟩
theorem cases_f55dc3b3a093_8 : Cases norm_f55dc3b3a093_8 .aligned .opposed := obligation _ _

/- 《崇左市龙峡山保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9e688340681
-/
/- 原文节选　第七条　市人民政府应当建立龙峡山生态保护补偿机制，具体办法由市人民政府制定。 -/
def norm_775a4520fdea_7 : Norm := ⟨"市人民政府", "建立龙峡山生态保护补偿机制，具体办法由市人民政府制定", .require⟩
theorem cases_775a4520fdea_7 : Cases norm_775a4520fdea_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市林业主管部门应当会同江州区人民政府、市自然资源、生态环境等有关部门及龙峡山保护管理机构，组织编制龙峡山保护规划。 -/
def norm_775a4520fdea_8 : Norm := ⟨"市林业主管部门", "会同江州区人民政府、市自然资源、生态环境等有关部门及龙峡山保护管理机构，组织编制龙峡山保护规划", .require⟩
theorem cases_775a4520fdea_8 : Cases norm_775a4520fdea_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　龙峡山保护管理机构应当根据龙峡山保护规划，设立界碑、界桩和保护标识。 -/
def norm_775a4520fdea_9 : Norm := ⟨"龙峡山保护管理机构", "根据龙峡山保护规划，设立界碑、界桩和保护标识", .require⟩
theorem cases_775a4520fdea_9 : Cases norm_775a4520fdea_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　龙峡山保护管理机构应当对龙峡山保护范围内的自然资源情况进行调查登记、鉴定分级、建立档案，并建立龙峡山保护信息平台，与江州区人民政府和负有保护职责的相关部门共享信息。 -/
def norm_775a4520fdea_10 : Norm := ⟨"龙峡山保护管理机构", "对龙峡山保护范围内的自然资源情况进行调查登记、鉴定分级、建立档案，并建立龙峡山保护信息平台，与江州区人民政府和负有保护职责的相关部门共享信息", .require⟩
theorem cases_775a4520fdea_10 : Cases norm_775a4520fdea_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　龙峡山保护管理机构应当建立防火制度，制定森林防火应急预案，落实防火责任制，设置防火警示标识，加强防火宣传和用火管理，配备必要的防火设施与设备。 -/
def norm_775a4520fdea_11 : Norm := ⟨"龙峡山保护管理机构", "建立防火制度，制定森林防火应急预案，落实防火责任制，设置防火警示标识，加强防火宣传和用火管理，配备必要的防火设施与设备", .require⟩
theorem cases_775a4520fdea_11 : Cases norm_775a4520fdea_11 .aligned .opposed := obligation _ _

end LocalLaw.Duty
