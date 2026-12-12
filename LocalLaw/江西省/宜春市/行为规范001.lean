import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
-/
/- 原文节选　第十七条　开发建设单位应当在物业管理区域内的出入口、主要通道和主要公用设施区域、公共电梯等场所，按照规划设计要求安装视频监控图像信息系统。 -/
def norm_a7d2d527fada_17 : Norm := ⟨"开发建设单位", "在物业管理区域内的出入口、主要通道和主要公用设施区域、公共电梯等场所，按照规划设计要求安装视频监控图像信息系统", .require⟩
theorem cases_a7d2d527fada_17 : Cases norm_a7d2d527fada_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　开发建设单位应当将验收合格的供水、供电、供气、通信、有线电视等公用事业经营设施设备及其施工图纸，移交给相关经营单位维护管理。 -/
def norm_a7d2d527fada_18 : Norm := ⟨"开发建设单位", "将验收合格的供水、供电、供气、通信、有线电视等公用事业经营设施设备及其施工图纸，移交给相关经营单位维护管理", .require⟩
theorem cases_a7d2d527fada_18 : Cases norm_a7d2d527fada_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　物业服务企业与开发建设单位应当在市、县（市、区）人民政府住房和城乡建设主管部门、街道办事处、乡镇人民政府监督下，对物业共用部位、共用设施设备进行承接查验并作记录。 -/
def norm_a7d2d527fada_21 : Norm := ⟨"物业服务企业与开发建设单位", "在市、县（市、区）人民政府住房和城乡建设主管部门、街道办事处、乡镇人民政府监督下，对物业共用部位、共用设施设备进行承接查验并作记录", .require⟩
theorem cases_a7d2d527fada_21 : Cases norm_a7d2d527fada_21 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　开发建设单位应当按照国家规定的保修期限、范围，承担物业的保修责任。 -/
def norm_a7d2d527fada_54 : Norm := ⟨"开发建设单位", "按照国家规定的保修期限、范围，承担物业的保修责任", .require⟩
theorem cases_a7d2d527fada_54 : Cases norm_a7d2d527fada_54 .aligned .opposed := obligation _ _

/- 《宜春市四方井水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019556d0c3c7394f
-/
/- 原文节选　第五条　市人民政府应当加强对四方井水库饮用水水源保护工作的领导，建立健全议事协调机制、目标责任制度和考核评价制度，统筹解决四方井水库饮用水水源保护工作中的重大问题。 -/
def norm_8c1344660cc4_5 : Norm := ⟨"市人民政府", "加强对四方井水库饮用水水源保护工作的领导，建立健全议事协调机制、目标责任制度和考核评价制度，统筹解决四方井水库饮用水水源保护工作中的重大问题", .require⟩
theorem cases_8c1344660cc4_5 : Cases norm_8c1344660cc4_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当建立四方井水库饮用水水源保护联合执法机制，通过设立联合执法点、联合巡查等方式，开展执法工作。 -/
def norm_8c1344660cc4_9 : Norm := ⟨"市人民政府", "建立四方井水库饮用水水源保护联合执法机制，通过设立联合执法点、联合巡查等方式，开展执法工作", .require⟩
theorem cases_8c1344660cc4_9 : Cases norm_8c1344660cc4_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当设立四方井水库饮用水水源保护地理界标、警示标志和水源保护宣传牌，在四方井水库重点部位设置隔离防护和视频监控设施。 -/
def norm_8c1344660cc4_11 : Norm := ⟨"市人民政府", "设立四方井水库饮用水水源保护地理界标、警示标志和水源保护宣传牌，在四方井水库重点部位设置隔离防护和视频监控设施", .require⟩
theorem cases_8c1344660cc4_11 : Cases norm_8c1344660cc4_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当在四方井水库饮用水水源保护范围内推进农业绿色发展，编制有机农业发展规划，鼓励使用生物肥料、有机肥料，减少农业面源污染。 -/
def norm_8c1344660cc4_16 : Norm := ⟨"市人民政府", "在四方井水库饮用水水源保护范围内推进农业绿色发展，编制有机农业发展规划，鼓励使用生物肥料、有机肥料，减少农业面源污染", .require⟩
theorem cases_8c1344660cc4_16 : Cases norm_8c1344660cc4_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当建立生态保护补偿机制，设立四方井水库饮用水水源保护生态补偿专项资金，用于水源保护、产业发展和民生保障。 -/
def norm_8c1344660cc4_18 : Norm := ⟨"市人民政府", "建立生态保护补偿机制，设立四方井水库饮用水水源保护生态补偿专项资金，用于水源保护、产业发展和民生保障", .require⟩
theorem cases_8c1344660cc4_18 : Cases norm_8c1344660cc4_18 .aligned .opposed := obligation _ _

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
-/
/- 原文节选　第十六条　城市道路管理单位应当建立健全巡查制度，加强对道路以及附属设施的管理。 -/
def norm_55eb2ab81a46_16 : Norm := ⟨"城市道路管理单位", "建立健全巡查制度，加强对道路以及附属设施的管理", .require⟩
theorem cases_55eb2ab81a46_16 : Cases norm_55eb2ab81a46_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　城市市容和环境卫生主管部门应当会同公安交通管理部门合理施划公共停车泊位。 -/
def norm_55eb2ab81a46_19 : Norm := ⟨"城市市容和环境卫生主管部门", "会同公安交通管理部门合理施划公共停车泊位", .require⟩
theorem cases_55eb2ab81a46_19 : Cases norm_55eb2ab81a46_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　任何单位和个人不得擅自在城市道路、广场、人行天桥等公共区域以及建筑物、构筑物、地面、树木或者其他公共设施上张贴、悬挂、刻画、涂写。 -/
def norm_55eb2ab81a46_25 : Norm := ⟨"任何单位和个人", "擅自在城市道路、广场、人行天桥等公共区域以及建筑物、构筑物、地面、树木或者其他公共设施上张贴、悬挂、刻画、涂写", .forbid⟩
theorem cases_55eb2ab81a46_25 : Cases norm_55eb2ab81a46_25 .opposed .aligned := prohibition _ _

/- 《宜春市居民住宅区消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3a36fe054f11
-/
/- 原文节选　第九条　建设单位应当按照规定以及合同约定的保修期限和保修范围承担居民住宅区共用消防设施的保修责任。 -/
def norm_480bd6c2e2fc_9 : Norm := ⟨"建设单位", "按照规定以及合同约定的保修期限和保修范围承担居民住宅区共用消防设施的保修责任", .require⟩
theorem cases_480bd6c2e2fc_9 : Cases norm_480bd6c2e2fc_9 .aligned .opposed := obligation _ _

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
-/
/- 原文节选　第七条　公民应当践行社会主义核心价值观，牢固树立国家观念，爱党爱国爱社会主义，维护国家安全、荣誉和利益，维护国家统一和民族团结。 -/
def norm_380079c54302_7 : Norm := ⟨"公民", "践行社会主义核心价值观，牢固树立国家观念，爱党爱国爱社会主义，维护国家安全、荣誉和利益，维护国家统一和民族团结", .require⟩
theorem cases_380079c54302_7 : Cases norm_380079c54302_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　公民应当遵守法律法规、文明行为规范和公序良俗，参与社会公德、职业道德、家庭美德、个人品德建设。 -/
def norm_380079c54302_8 : Norm := ⟨"公民", "遵守法律法规、文明行为规范和公序良俗，参与社会公德、职业道德、家庭美德、个人品德建设", .require⟩
theorem cases_380079c54302_8 : Cases norm_380079c54302_8 .aligned .opposed := obligation _ _

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
-/
/- 原文节选　第八条　市人民政府应当组织编制温汤地热水资源开发利用与保护规划并向社会公布。 -/
def norm_5d64c4002b64_8 : Norm := ⟨"市人民政府", "组织编制温汤地热水资源开发利用与保护规划并向社会公布", .require⟩
theorem cases_5d64c4002b64_8 : Cases norm_5d64c4002b64_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当根据温汤地热水资源开发利用与保护规划划定温汤地热水资源保护区。 -/
def norm_5d64c4002b64_10 : Norm := ⟨"市人民政府", "根据温汤地热水资源开发利用与保护规划划定温汤地热水资源保护区", .require⟩
theorem cases_5d64c4002b64_10 : Cases norm_5d64c4002b64_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当根据温汤地热水资源开发利用与保护规划，确定温汤地热水资源年度取水总量和日取水限量。 -/
def norm_5d64c4002b64_16 : Norm := ⟨"市人民政府", "根据温汤地热水资源开发利用与保护规划，确定温汤地热水资源年度取水总量和日取水限量", .require⟩
theorem cases_5d64c4002b64_16 : Cases norm_5d64c4002b64_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　明月山管委会水行政主管部门应当根据温汤地热水资源年度取水总量和日取水限量，制定地热水供应计划和水量分配方案，实行统一调配、动态管理。 -/
def norm_5d64c4002b64_19 : Norm := ⟨"明月山管委会水行政主管部门", "根据温汤地热水资源年度取水总量和日取水限量，制定地热水供应计划和水量分配方案，实行统一调配、动态管理", .require⟩
theorem cases_5d64c4002b64_19 : Cases norm_5d64c4002b64_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　明月山管委会水行政主管部门应当根据温汤地热水供应和需求的变化制定错峰供应办法。 -/
def norm_5d64c4002b64_20 : Norm := ⟨"明月山管委会水行政主管部门", "根据温汤地热水供应和需求的变化制定错峰供应办法", .require⟩
theorem cases_5d64c4002b64_20 : Cases norm_5d64c4002b64_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　明月山管委会水行政主管部门应当对温汤地热水的取水水位、水温、水质、出水量等进行实时监测。 -/
def norm_5d64c4002b64_21 : Norm := ⟨"明月山管委会水行政主管部门", "对温汤地热水的取水水位、水温、水质、出水量等进行实时监测", .require⟩
theorem cases_5d64c4002b64_21 : Cases norm_5d64c4002b64_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　温汤地热水供水企业应当与地热水用户签订供用水合同，实行一户一表计量。 -/
def norm_5d64c4002b64_24 : Norm := ⟨"温汤地热水供水企业", "与地热水用户签订供用水合同，实行一户一表计量", .require⟩
theorem cases_5d64c4002b64_24 : Cases norm_5d64c4002b64_24 .aligned .opposed := obligation _ _

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
-/
/- 原文节选　第七条　居（村）民委员会应当做好生活垃圾源头减量和分类投放的宣传、指导，将生活垃圾源头减量和分类投放纳入居民公约、村规民约，配合乡（镇）人民政府、街道办事处（林场、垦殖场）组织、动员、督促居（村）民开展生活垃圾源头减量和分类投放工作。 -/
def norm_7f6cc3eec192_7 : Norm := ⟨"居（村）民委员会", "做好生活垃圾源头减量和分类投放的宣传、指导，将生活垃圾源头减量和分类投放纳入居民公约、村规民约，配合乡（镇）人民政府、街道办事处（林场、垦殖场）组织、动员、督促居（村）民开展生活垃圾源头减量和分类投放工作", .require⟩
theorem cases_7f6cc3eec192_7 : Cases norm_7f6cc3eec192_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　单位和个人应当树立环境保护意识，遵守生活垃圾分类管理的规定，减少生活垃圾产生，分类投放生活垃圾，履行生活垃圾产生者的义务。 -/
def norm_7f6cc3eec192_9 : Norm := ⟨"单位和个人", "树立环境保护意识，遵守生活垃圾分类管理的规定，减少生活垃圾产生，分类投放生活垃圾，履行生活垃圾产生者的义务", .require⟩
theorem cases_7f6cc3eec192_9 : Cases norm_7f6cc3eec192_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市城市管理主管部门应当会同生态环境、商务等有关部门，按照便于识别、投放的原则，结合本市生活垃圾的特性和处理方式等实际，制定和公布本市生活垃圾的分类目录、分类指南，定期修订并公布。 -/
def norm_7f6cc3eec192_20 : Norm := ⟨"市城市管理主管部门", "会同生态环境、商务等有关部门，按照便于识别、投放的原则，结合本市生活垃圾的特性和处理方式等实际，制定和公布本市生活垃圾的分类目录、分类指南，定期修订并公布", .require⟩
theorem cases_7f6cc3eec192_20 : Cases norm_7f6cc3eec192_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当编制可回收物目录，制定低值可回收物资源化利用优惠政策和回收处置的便利措施。 -/
def norm_7f6cc3eec192_22 : Norm := ⟨"市人民政府", "编制可回收物目录，制定低值可回收物资源化利用优惠政策和回收处置的便利措施", .require⟩
theorem cases_7f6cc3eec192_22 : Cases norm_7f6cc3eec192_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市城市管理主管部门应当建立和完善生活垃圾分类全流程监督管理信息系统，定期向社会公开相关信息，并与商务主管部门的资源回收信息系统、生态环境主管部门的监管系统实现互联互通。 -/
def norm_7f6cc3eec192_37 : Norm := ⟨"市城市管理主管部门", "建立和完善生活垃圾分类全流程监督管理信息系统，定期向社会公开相关信息，并与商务主管部门的资源回收信息系统、生态环境主管部门的监管系统实现互联互通", .require⟩
theorem cases_7f6cc3eec192_37 : Cases norm_7f6cc3eec192_37 .aligned .opposed := obligation _ _

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
-/
/- 原文节选　第四条　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_c51bdda93d44_4 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_c51bdda93d44_4 : Cases norm_c51bdda93d44_4 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　常务委员会法制工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会或者常务委员会工作机构，并根据需要，印发常务委员会会议。 -/
def norm_c51bdda93d44_36 : Norm := ⟨"常务委员会法制工作机构", "收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会或者常务委员会工作机构，并根据需要，印发常务委员会会议", .require⟩
theorem cases_c51bdda93d44_36 : Cases norm_c51bdda93d44_36 .aligned .opposed := obligation _ _

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
-/
/- 原文节选　第四条　市人民政府应当统筹协调宜春明月山景区保护工作，制定和实施有关推进宜春明月山景区资源整合、产业融合的政策措施。 -/
def norm_18a097ee3813_4 : Norm := ⟨"市人民政府", "统筹协调宜春明月山景区保护工作，制定和实施有关推进宜春明月山景区资源整合、产业融合的政策措施", .require⟩
theorem cases_18a097ee3813_4 : Cases norm_18a097ee3813_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当对在宜春明月山景区的规划与管理、保护与利用、协同与合作等活动中作出显著成绩的单位和个人，按照国家和省有关规定给予表彰、奖励。 -/
def norm_18a097ee3813_6 : Norm := ⟨"市人民政府", "对在宜春明月山景区的规划与管理、保护与利用、协同与合作等活动中作出显著成绩的单位和个人，按照国家和省有关规定给予表彰、奖励", .require⟩
theorem cases_18a097ee3813_6 : Cases norm_18a097ee3813_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　宜春明月山景区内的单位和个人应当保护景观、资源、环境和公共设施。 -/
def norm_18a097ee3813_27 : Norm := ⟨"宜春明月山景区内的单位和个人", "保护景观、资源、环境和公共设施", .require⟩
theorem cases_18a097ee3813_27 : Cases norm_18a097ee3813_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府应当与萍乡市人民政府、吉安市人民政府联合协商推进环江西武功山旅游快速通道建设，采取多种方式串联各景区，提高游览效率并为周边旅游提供服务。 -/
def norm_18a097ee3813_36 : Norm := ⟨"市人民政府", "与萍乡市人民政府、吉安市人民政府联合协商推进环江西武功山旅游快速通道建设，采取多种方式串联各景区，提高游览效率并为周边旅游提供服务", .require⟩
theorem cases_18a097ee3813_36 : Cases norm_18a097ee3813_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民代表大会常务委员会应当与萍乡市人民代表大会常务委员会、吉安市人民代表大会常务委员会协商建立协同监督机制，采取听取和审议专项工作报告、执法检查、质询或者特定问题调查等方式监督武功山风景名胜区保护和管理情况，并向社会公布。 -/
def norm_18a097ee3813_37 : Norm := ⟨"市人民代表大会常务委员会", "与萍乡市人民代表大会常务委员会、吉安市人民代表大会常务委员会协商建立协同监督机制，采取听取和审议专项工作报告、执法检查、质询或者特定问题调查等方式监督武功山风景名胜区保护和管理情况，并向社会公布", .require⟩
theorem cases_18a097ee3813_37 : Cases norm_18a097ee3813_37 .aligned .opposed := obligation _ _

end LocalLaw.Duty
