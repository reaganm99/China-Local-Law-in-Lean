import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
-/
/- 原文节选　第八条　市人民代表大会常务委员会应当根据本行政区域的实际需要，制定本届立法规划。 -/
def norm_b6c931c2d55c_8 : Norm := ⟨"市人民代表大会常务委员会", "根据本行政区域的实际需要，制定本届立法规划", .require⟩
theorem cases_b6c931c2d55c_8 : Cases norm_b6c931c2d55c_8 .aligned .opposed := obligation _ _

/- 《广元市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f
-/
/- 原文节选　第九条　公民应当遵守社会公德、恪守职业道德、弘扬家庭美德、提升个人品德，强化社会责任意识、法治意识、诚信意识、奉献意识，做文明行为的践行者。 -/
def norm_b4f5e94db980_9 : Norm := ⟨"公民", "遵守社会公德、恪守职业道德、弘扬家庭美德、提升个人品德，强化社会责任意识、法治意识、诚信意识、奉献意识，做文明行为的践行者", .require⟩
theorem cases_b4f5e94db980_9 : Cases norm_b4f5e94db980_9 .aligned .opposed := obligation _ _

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
-/
/- 原文节选　第十四条　公用企事业单位应当公开服务范围、标准、收费、流程、完成时限等信息，简化报装程序，压缩报装时间，降低报装成本。 -/
def norm_d8e580e6f49d_14 : Norm := ⟨"公用企事业单位", "公开服务范围、标准、收费、流程、完成时限等信息，简化报装程序，压缩报装时间，降低报装成本", .require⟩
theorem cases_d8e580e6f49d_14 : Cases norm_d8e580e6f49d_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　不动产登记主管部门应当加强与住建、税务、民政等有关部门以及公用企事业单位的协作，实行不动产登记、交易、缴税一窗受理、并行办理，实现供水供电供气通讯网络联动过户。 -/
def norm_d8e580e6f49d_29 : Norm := ⟨"不动产登记主管部门", "加强与住建、税务、民政等有关部门以及公用企事业单位的协作，实行不动产登记、交易、缴税一窗受理、并行办理，实现供水供电供气通讯网络联动过户", .require⟩
theorem cases_d8e580e6f49d_29 : Cases norm_d8e580e6f49d_29 .aligned .opposed := obligation _ _

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
-/
/- 原文节选　第十条　县（区）人民政府文物主管部门应当会同相关部门组织开展本行政区域内的剑门蜀道专项普查、调查，建立名录管理基础档案和信息管理数据库。 -/
def norm_d683bfa29475_10 : Norm := ⟨"县（区）人民政府文物主管部门", "会同相关部门组织开展本行政区域内的剑门蜀道专项普查、调查，建立名录管理基础档案和信息管理数据库", .require⟩
theorem cases_d683bfa29475_10 : Cases norm_d683bfa29475_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府文物主管部门应当根据保护名录组织编制剑门蜀道保护规划，划定保护范围，报市人民政府批准并公布。 -/
def norm_d683bfa29475_12 : Norm := ⟨"市人民政府文物主管部门", "根据保护名录组织编制剑门蜀道保护规划，划定保护范围，报市人民政府批准并公布", .require⟩
theorem cases_d683bfa29475_12 : Cases norm_d683bfa29475_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县（区）人民政府应当按照批准公布的剑门蜀道保护范围设立界桩和保护标识。 -/
def norm_d683bfa29475_13 : Norm := ⟨"县（区）人民政府", "按照批准公布的剑门蜀道保护范围设立界桩和保护标识", .require⟩
theorem cases_d683bfa29475_13 : Cases norm_d683bfa29475_13 .aligned .opposed := obligation _ _

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
-/
/- 原文节选　第二十七条　任何单位和个人不得擅自移植城市树木。 -/
def norm_861956b7227f_27 : Norm := ⟨"任何单位和个人", "擅自移植城市树木", .forbid⟩
theorem cases_861956b7227f_27 : Cases norm_861956b7227f_27 .opposed .aligned := prohibition _ _

/- 原文节选　第三十四条　住房城乡建设主管部门应当加强城市园林绿化资源调查、监测监控，建立城市园林绿化信息管理系统，对绿地种类、分布、权属、养护以及古树名木等资源情况进行定期普查，建立城市园林绿化档案并及时更新，实现信息资源共享。 -/
def norm_861956b7227f_34 : Norm := ⟨"住房城乡建设主管部门", "加强城市园林绿化资源调查、监测监控，建立城市园林绿化信息管理系统，对绿地种类、分布、权属、养护以及古树名木等资源情况进行定期普查，建立城市园林绿化档案并及时更新，实现信息资源共享", .require⟩
theorem cases_861956b7227f_34 : Cases norm_861956b7227f_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府住房城乡建设主管部门应当每五年发布全市园林绿化白皮书，向社会公布园林绿化资源状况以及发展成果、发展规划等基本情况。 -/
def norm_861956b7227f_35 : Norm := ⟨"市人民政府住房城乡建设主管部门", "每五年发布全市园林绿化白皮书，向社会公布园林绿化资源状况以及发展成果、发展规划等基本情况", .require⟩
theorem cases_861956b7227f_35 : Cases norm_861956b7227f_35 .aligned .opposed := obligation _ _

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
-/
/- 原文节选　第十条　城市市容和环境卫生工作人员应当规范作业，遵守职业道德。 -/
def norm_76ff025e8a28_10 : Norm := ⟨"城市市容和环境卫生工作人员", "规范作业，遵守职业道德", .require⟩
theorem cases_76ff025e8a28_10 : Cases norm_76ff025e8a28_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　单位和个人应当自觉维护城市市容和环境卫生，对破坏城市市容和环境卫生、损坏环境卫生设施的行为有权制止和举报。 -/
def norm_76ff025e8a28_11 : Norm := ⟨"单位和个人", "自觉维护城市市容和环境卫生，对破坏城市市容和环境卫生、损坏环境卫生设施的行为有权制止和举报", .require⟩
theorem cases_76ff025e8a28_11 : Cases norm_76ff025e8a28_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　户外广告设置单位或个人应当定期巡视、维护，保持户外广告设施的安全、整洁、美观。 -/
def norm_76ff025e8a28_24 : Norm := ⟨"户外广告设置单位或个人", "定期巡视、维护，保持户外广告设施的安全、整洁、美观", .require⟩
theorem cases_76ff025e8a28_24 : Cases norm_76ff025e8a28_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　招牌设置单位或个人应当保持招牌图案清晰、完整美观、安全牢固。 -/
def norm_76ff025e8a28_26 : Norm := ⟨"招牌设置单位或个人", "保持招牌图案清晰、完整美观、安全牢固", .require⟩
theorem cases_76ff025e8a28_26 : Cases norm_76ff025e8a28_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　排放油烟的餐饮服务业经营者应当安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，防止对附近居民的正常生活环境造成污染。 -/
def norm_76ff025e8a28_35 : Norm := ⟨"排放油烟的餐饮服务业经营者", "安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，防止对附近居民的正常生活环境造成污染", .require⟩
theorem cases_76ff025e8a28_35 : Cases norm_76ff025e8a28_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　负责环境卫生设施管理的单位应当做好环境卫生设施设备的维修、维护，保持整洁、完好。 -/
def norm_76ff025e8a28_48 : Norm := ⟨"负责环境卫生设施管理的单位", "做好环境卫生设施设备的维修、维护，保持整洁、完好", .require⟩
theorem cases_76ff025e8a28_48 : Cases norm_76ff025e8a28_48 .aligned .opposed := obligation _ _

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
-/
/- 原文节选　第二十二条　任何单位和个人不得擅自挖掘、拆除、改动、占用或者损坏海绵城市设施。 -/
def norm_f0810309e45a_22 : Norm := ⟨"任何单位和个人", "擅自挖掘、拆除、改动、占用或者损坏海绵城市设施", .forbid⟩
theorem cases_f0810309e45a_22 : Cases norm_f0810309e45a_22 .opposed .aligned := prohibition _ _

/- 《广元市白龙湖亭子湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
-/
/- 原文节选　第六条　市人民政府和有关县区人民政府应当建立湖区生态环境、资源保护投入和补偿机制，依法用于湖区水土保持、生态修复、污染防治、产业扶持等环境资源保护。 -/
def norm_4ee2f5f66ba0_6 : Norm := ⟨"市人民政府和有关县区人民政府", "建立湖区生态环境、资源保护投入和补偿机制，依法用于湖区水土保持、生态修复、污染防治、产业扶持等环境资源保护", .require⟩
theorem cases_4ee2f5f66ba0_6 : Cases norm_4ee2f5f66ba0_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府和有关县区人民政府应当组织环境保护、水务、农业、林业、气象等有关部门及湖区管理机构开展生态环境监测和调查，完善湖区生态环境监测、预警体系，建立监测数据共享机制。 -/
def norm_4ee2f5f66ba0_12 : Norm := ⟨"市人民政府和有关县区人民政府", "组织环境保护、水务、农业、林业、气象等有关部门及湖区管理机构开展生态环境监测和调查，完善湖区生态环境监测、预警体系，建立监测数据共享机制", .require⟩
theorem cases_4ee2f5f66ba0_12 : Cases norm_4ee2f5f66ba0_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府和有关县区人民政府及其相关部门应当建立湖区保护信息公开制度，依法公开水功能区、饮用水水源保护区、水环境质量、重点污染源环境监测、排污口设置、水环境保护责任区域、责任人、举报方式等信息。 -/
def norm_4ee2f5f66ba0_13 : Norm := ⟨"市人民政府和有关县区人民政府及其相关部门", "建立湖区保护信息公开制度，依法公开水功能区、饮用水水源保护区、水环境质量、重点污染源环境监测、排污口设置、水环境保护责任区域、责任人、举报方式等信息", .require⟩
theorem cases_4ee2f5f66ba0_13 : Cases norm_4ee2f5f66ba0_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　有关县区人民政府应当对出界断面水质负责，建立湖区水质监测预警制度。 -/
def norm_4ee2f5f66ba0_15 : Norm := ⟨"有关县区人民政府", "对出界断面水质负责，建立湖区水质监测预警制度", .require⟩
theorem cases_4ee2f5f66ba0_15 : Cases norm_4ee2f5f66ba0_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　有关县区人民政府应当在湖区水域最高水位线以上临水岸坡因地制宜建设植物缓冲带，开展湖区水位消落带生态修复治理工作，形成生态屏障，防止水土流失。 -/
def norm_4ee2f5f66ba0_16 : Norm := ⟨"有关县区人民政府", "在湖区水域最高水位线以上临水岸坡因地制宜建设植物缓冲带，开展湖区水位消落带生态修复治理工作，形成生态屏障，防止水土流失", .require⟩
theorem cases_4ee2f5f66ba0_16 : Cases norm_4ee2f5f66ba0_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　有关县区人民政府应当依法在湖区内集镇、乡村建设污水、垃圾收集和集中处理设施，并进行无害化处理。 -/
def norm_4ee2f5f66ba0_17 : Norm := ⟨"有关县区人民政府", "依法在湖区内集镇、乡村建设污水、垃圾收集和集中处理设施，并进行无害化处理", .require⟩
theorem cases_4ee2f5f66ba0_17 : Cases norm_4ee2f5f66ba0_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府和有关县区人民政府应当支持开展有利于湖区生态环境保护的科研工作，鼓励推广保护治理的创新技术，运用科学技术手段加强湖区保护与治理。 -/
def norm_4ee2f5f66ba0_18 : Norm := ⟨"市人民政府和有关县区人民政府", "支持开展有利于湖区生态环境保护的科研工作，鼓励推广保护治理的创新技术，运用科学技术手段加强湖区保护与治理", .require⟩
theorem cases_4ee2f5f66ba0_18 : Cases norm_4ee2f5f66ba0_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　有关县区人民政府应当加大湖区的营造林和低质低效林的改造力度，强化森林资源保护措施，加强对湖区水源涵养林、水土保持林、风景林的保护，提高森林覆盖率，防治林业有害生物，保护林区生物多样性。 -/
def norm_4ee2f5f66ba0_20 : Norm := ⟨"有关县区人民政府", "加大湖区的营造林和低质低效林的改造力度，强化森林资源保护措施，加强对湖区水源涵养林、水土保持林、风景林的保护，提高森林覆盖率，防治林业有害生物，保护林区生物多样性", .require⟩
theorem cases_4ee2f5f66ba0_20 : Cases norm_4ee2f5f66ba0_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府和有关县区人民政府应当对湖区依法划定的饮用水水源保护区勘界立桩，设立醒目的保护标识，公告管理制度。 -/
def norm_4ee2f5f66ba0_21 : Norm := ⟨"市人民政府和有关县区人民政府", "对湖区依法划定的饮用水水源保护区勘界立桩，设立醒目的保护标识，公告管理制度", .require⟩
theorem cases_4ee2f5f66ba0_21 : Cases norm_4ee2f5f66ba0_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府和有关县区人民政府应当加强渔业资源保护。 -/
def norm_4ee2f5f66ba0_22 : Norm := ⟨"市人民政府和有关县区人民政府", "加强渔业资源保护", .require⟩
theorem cases_4ee2f5f66ba0_22 : Cases norm_4ee2f5f66ba0_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府应当将湖区生态农业、生态渔业、生态康养产业发展纳入国民经济和社会发展规划，推广农业标准化，促进绿色生产，发展人工投放、自然散养的淡水生态有机鱼产业。 -/
def norm_4ee2f5f66ba0_35 : Norm := ⟨"市人民政府", "将湖区生态农业、生态渔业、生态康养产业发展纳入国民经济和社会发展规划，推广农业标准化，促进绿色生产，发展人工投放、自然散养的淡水生态有机鱼产业", .require⟩
theorem cases_4ee2f5f66ba0_35 : Cases norm_4ee2f5f66ba0_35 .aligned .opposed := obligation _ _

/- 《广元市皇泽寺和千佛崖摩崖造像保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b7a338534f2
-/
/- 原文节选　第七条　市人民政府文物行政部门应当建立健全信函、电话、网络等多种举报受理渠道，并主动向社会公开。 -/
def norm_c754e6bd564d_7 : Norm := ⟨"市人民政府文物行政部门", "建立健全信函、电话、网络等多种举报受理渠道，并主动向社会公开", .require⟩
theorem cases_c754e6bd564d_7 : Cases norm_c754e6bd564d_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　管理机构应当与所在地村（居）民委员会建立常态化沟通协调机制，促进保护利用事业与当地经济社会融合发展。 -/
def norm_c754e6bd564d_8 : Norm := ⟨"管理机构", "与所在地村（居）民委员会建立常态化沟通协调机制，促进保护利用事业与当地经济社会融合发展", .require⟩
theorem cases_c754e6bd564d_8 : Cases norm_c754e6bd564d_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当将皇泽寺和千佛崖摩崖造像保护、管理、研究和利用所需经费列入本级预算，确保文物保护事业发展与国民经济和社会发展水平相适应。 -/
def norm_c754e6bd564d_10 : Norm := ⟨"市人民政府", "将皇泽寺和千佛崖摩崖造像保护、管理、研究和利用所需经费列入本级预算，确保文物保护事业发展与国民经济和社会发展水平相适应", .require⟩
theorem cases_c754e6bd564d_10 : Cases norm_c754e6bd564d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府文物行政部门应当制定皇泽寺和千佛崖摩崖造像的具体保护措施，报市人民政府批准后公告施行。 -/
def norm_c754e6bd564d_13 : Norm := ⟨"市人民政府文物行政部门", "制定皇泽寺和千佛崖摩崖造像的具体保护措施，报市人民政府批准后公告施行", .require⟩
theorem cases_c754e6bd564d_13 : Cases norm_c754e6bd564d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　管理机构应当采取有效措施保持和改善保护范围内的山形水系、林木植被等自然环境。 -/
def norm_c754e6bd564d_14 : Norm := ⟨"管理机构", "采取有效措施保持和改善保护范围内的山形水系、林木植被等自然环境", .require⟩
theorem cases_c754e6bd564d_14 : Cases norm_c754e6bd564d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　管理机构应当按照相关行业标准和技术规范，加强对皇泽寺和千佛崖摩崖造像赋存崖体及附属建筑的稳定性评估和预防性保护治理。 -/
def norm_c754e6bd564d_15 : Norm := ⟨"管理机构", "按照相关行业标准和技术规范，加强对皇泽寺和千佛崖摩崖造像赋存崖体及附属建筑的稳定性评估和预防性保护治理", .require⟩
theorem cases_c754e6bd564d_15 : Cases norm_c754e6bd564d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府有关部门应当加强考古研究、文物修缮修复、陈列展览、宣传教育、文化创意等专业人才的引进培养，支持石窟寺专家工作站、科研基地等建设。 -/
def norm_c754e6bd564d_16 : Norm := ⟨"市人民政府有关部门", "加强考古研究、文物修缮修复、陈列展览、宣传教育、文化创意等专业人才的引进培养，支持石窟寺专家工作站、科研基地等建设", .require⟩
theorem cases_c754e6bd564d_16 : Cases norm_c754e6bd564d_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　管理机构应当加强皇泽寺和千佛崖摩崖造像历史文化艺术的挖掘、整理和研究，阐释文物价值，提升文化影响力。 -/
def norm_c754e6bd564d_17 : Norm := ⟨"管理机构", "加强皇泽寺和千佛崖摩崖造像历史文化艺术的挖掘、整理和研究，阐释文物价值，提升文化影响力", .require⟩
theorem cases_c754e6bd564d_17 : Cases norm_c754e6bd564d_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当加强文物保护信息化建设，建立皇泽寺和千佛崖摩崖造像数据库，运用现代科技手段实施数字化展示和传播，宣传皇泽寺和千佛崖摩崖造像的优秀历史文化和时代价值。 -/
def norm_c754e6bd564d_18 : Norm := ⟨"市人民政府", "加强文物保护信息化建设，建立皇泽寺和千佛崖摩崖造像数据库，运用现代科技手段实施数字化展示和传播，宣传皇泽寺和千佛崖摩崖造像的优秀历史文化和时代价值", .require⟩
theorem cases_c754e6bd564d_18 : Cases norm_c754e6bd564d_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府应当统一规划、合理布局、配套完善皇泽寺和千佛崖摩崖造像保护范围内的道路、停车场、游客服务中心、无障碍设施、环境卫生、医疗和应急救援等基础设施，改善旅游环境。 -/
def norm_c754e6bd564d_20 : Norm := ⟨"市人民政府", "统一规划、合理布局、配套完善皇泽寺和千佛崖摩崖造像保护范围内的道路、停车场、游客服务中心、无障碍设施、环境卫生、医疗和应急救援等基础设施，改善旅游环境", .require⟩
theorem cases_c754e6bd564d_20 : Cases norm_c754e6bd564d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　管理机构应当加强皇泽寺和千佛崖摩崖造像保护范围和建设控制地带内的安全监督管理，对发现的违法行为及时劝告、制止，并报告相关部门依法进行处理。 -/
def norm_c754e6bd564d_26 : Norm := ⟨"管理机构", "加强皇泽寺和千佛崖摩崖造像保护范围和建设控制地带内的安全监督管理，对发现的违法行为及时劝告、制止，并报告相关部门依法进行处理", .require⟩
theorem cases_c754e6bd564d_26 : Cases norm_c754e6bd564d_26 .aligned .opposed := obligation _ _

end LocalLaw.Duty
