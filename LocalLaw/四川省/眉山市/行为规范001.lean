import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
-/
/- 原文节选　第二十三条　三苏遗址遗迹保护管理机构应当建立日常巡视检查制度，对遗址遗迹开展日常巡视检查，及时发现、制止损坏遗址遗迹及其环境风貌的行为，并将有关情况记录存档。 -/
def norm_75ab04cb9e41_23 : Norm := ⟨"三苏遗址遗迹保护管理机构", "建立日常巡视检查制度，对遗址遗迹开展日常巡视检查，及时发现、制止损坏遗址遗迹及其环境风貌的行为，并将有关情况记录存档", .require⟩
theorem cases_75ab04cb9e41_23 : Cases norm_75ab04cb9e41_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　三苏遗址遗迹保护管理机构应当加强对三苏有关文物、资料的征集和收藏。 -/
def norm_75ab04cb9e41_32 : Norm := ⟨"三苏遗址遗迹保护管理机构", "加强对三苏有关文物、资料的征集和收藏", .require⟩
theorem cases_75ab04cb9e41_32 : Cases norm_75ab04cb9e41_32 .aligned .opposed := obligation _ _

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
-/
/- 原文节选　第三十九条　政务数据主管部门应当按照统筹管理、统一标准、集约建设、依法应用、安全可控的原则，建立健全全市统一的政务数据管理平台，完善政务数据归集、共享和应用机制，规范政务数据管理。 -/
def norm_3d593e3ad18e_39 : Norm := ⟨"政务数据主管部门", "按照统筹管理、统一标准、集约建设、依法应用、安全可控的原则，建立健全全市统一的政务数据管理平台，完善政务数据归集、共享和应用机制，规范政务数据管理", .require⟩
theorem cases_3d593e3ad18e_39 : Cases norm_3d593e3ad18e_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　行政执法部门应当严格执行行政执法公示制度、行政执法全过程记录制度、重大执法决定法制审核制度。 -/
def norm_3d593e3ad18e_45 : Norm := ⟨"行政执法部门", "严格执行行政执法公示制度、行政执法全过程记录制度、重大执法决定法制审核制度", .require⟩
theorem cases_3d593e3ad18e_45 : Cases norm_3d593e3ad18e_45 .aligned .opposed := obligation _ _

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
-/
/- 原文节选　第十条　地方各级人民政府应当对农村人居环境治理工作中成绩显著的单位和个人，按照国家有关规定给予表扬和奖励。 -/
def norm_e94d9ca5beb4_10 : Norm := ⟨"地方各级人民政府", "对农村人居环境治理工作中成绩显著的单位和个人，按照国家有关规定给予表扬和奖励", .require⟩
theorem cases_e94d9ca5beb4_10 : Cases norm_e94d9ca5beb4_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　区县人民政府应当加强政府性投入资源的统筹，避免重复和不符合实际的基础设施建设。 -/
def norm_e94d9ca5beb4_15 : Norm := ⟨"区县人民政府", "加强政府性投入资源的统筹，避免重复和不符合实际的基础设施建设", .require⟩
theorem cases_e94d9ca5beb4_15 : Cases norm_e94d9ca5beb4_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　区县人民政府交通运输主管部门应当加强农村公路建设，推进农村公路与村组道路、田间机耕道互联互通，改善农村道路通行状况。 -/
def norm_e94d9ca5beb4_26 : Norm := ⟨"区县人民政府交通运输主管部门", "加强农村公路建设，推进农村公路与村组道路、田间机耕道互联互通，改善农村道路通行状况", .require⟩
theorem cases_e94d9ca5beb4_26 : Cases norm_e94d9ca5beb4_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　区县人民政府应当合理规划、建设、改造生活垃圾收集点、转运站、大件垃圾堆放站点、可回收物回收站点等设施。 -/
def norm_e94d9ca5beb4_32 : Norm := ⟨"区县人民政府", "合理规划、建设、改造生活垃圾收集点、转运站、大件垃圾堆放站点、可回收物回收站点等设施", .require⟩
theorem cases_e94d9ca5beb4_32 : Cases norm_e94d9ca5beb4_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　区县人民政府应当建立完善生活污水治理体系，提高污水治理能力。 -/
def norm_e94d9ca5beb4_45 : Norm := ⟨"区县人民政府", "建立完善生活污水治理体系，提高污水治理能力", .require⟩
theorem cases_e94d9ca5beb4_45 : Cases norm_e94d9ca5beb4_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　区县人民政府有关部门应当采取控源截污、垃圾清理、清淤疏浚、水体净化等措施消除黑臭水体，恢复水生态。 -/
def norm_e94d9ca5beb4_46 : Norm := ⟨"区县人民政府有关部门", "采取控源截污、垃圾清理、清淤疏浚、水体净化等措施消除黑臭水体，恢复水生态", .require⟩
theorem cases_e94d9ca5beb4_46 : Cases norm_e94d9ca5beb4_46 .aligned .opposed := obligation _ _

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
-/
/- 原文节选　第六条　市人民代表大会及其常务委员会应当发挥在地方立法工作中的主导作用，加强对立法工作的组织协调。 -/
def norm_6fd0924362eb_6 : Norm := ⟨"市人民代表大会及其常务委员会", "发挥在地方立法工作中的主导作用，加强对立法工作的组织协调", .require⟩
theorem cases_6fd0924362eb_6 : Cases norm_6fd0924362eb_6 .aligned .opposed := obligation _ _

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
-/
/- 原文节选　第六条　企业事业单位和其他生产经营者应当履行大气污染防治义务，采取有效措施，防止、减少大气污染，对造成的损害依法承担责任。 -/
def norm_5ab7482024a3_6 : Norm := ⟨"企业事业单位和其他生产经营者", "履行大气污染防治义务，采取有效措施，防止、减少大气污染，对造成的损害依法承担责任", .require⟩
theorem cases_5ab7482024a3_6 : Cases norm_5ab7482024a3_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　任何单位和个人应当遵守大气污染防治法律法规，自觉履行大气环境保护义务，践行绿色、低碳生产生活方式，积极参与保护大气环境的活动。 -/
def norm_5ab7482024a3_8 : Norm := ⟨"任何单位和个人", "遵守大气污染防治法律法规，自觉履行大气环境保护义务，践行绿色、低碳生产生活方式，积极参与保护大气环境的活动", .require⟩
theorem cases_5ab7482024a3_8 : Cases norm_5ab7482024a3_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当按照国家、省有关规定，依法划定并公布高污染燃料禁燃区，并根据大气环境质量改善要求，逐步扩大高污染燃料禁燃区范围。 -/
def norm_5ab7482024a3_23 : Norm := ⟨"市人民政府", "按照国家、省有关规定，依法划定并公布高污染燃料禁燃区，并根据大气环境质量改善要求，逐步扩大高污染燃料禁燃区范围", .require⟩
theorem cases_5ab7482024a3_23 : Cases norm_5ab7482024a3_23 .aligned .opposed := obligation _ _

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
-/
/- 原文节选　第六条　市容环境卫生行政主管部门应当会同城乡规划等有关部门，根据市容和环境卫生事业发展需要，编制市容和环境卫生事业发展规划。 -/
def norm_97d3876da6a5_6 : Norm := ⟨"市容环境卫生行政主管部门", "会同城乡规划等有关部门，根据市容和环境卫生事业发展需要，编制市容和环境卫生事业发展规划", .require⟩
theorem cases_97d3876da6a5_6 : Cases norm_97d3876da6a5_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市容环境卫生行政主管部门应当制作并送达市容和环境卫生责任告知书，告知责任人的责任区范围、标准和责任要求，明确双方的权利义务。 -/
def norm_97d3876da6a5_13 : Norm := ⟨"市容环境卫生行政主管部门", "制作并送达市容和环境卫生责任告知书，告知责任人的责任区范围、标准和责任要求，明确双方的权利义务", .require⟩
theorem cases_97d3876da6a5_13 : Cases norm_97d3876da6a5_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市容环境卫生行政主管部门应当明确大型户外广告设置期限。 -/
def norm_97d3876da6a5_28 : Norm := ⟨"市容环境卫生行政主管部门", "明确大型户外广告设置期限", .require⟩
theorem cases_97d3876da6a5_28 : Cases norm_97d3876da6a5_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　居（村）民委员会和物业服务企业应当选择适当地点，设置公共信息宣传栏，并负责日常维护、管理。 -/
def norm_97d3876da6a5_29 : Norm := ⟨"居（村）民委员会和物业服务企业", "选择适当地点，设置公共信息宣传栏，并负责日常维护、管理", .require⟩
theorem cases_97d3876da6a5_29 : Cases norm_97d3876da6a5_29 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　市容环境卫生行政主管部门和其他有关行政机关应当依法履行职责，按照法定程序公正、文明执法，依法保障当事人合法权利。 -/
def norm_97d3876da6a5_53 : Norm := ⟨"市容环境卫生行政主管部门和其他有关行政机关", "依法履行职责，按照法定程序公正、文明执法，依法保障当事人合法权利", .require⟩
theorem cases_97d3876da6a5_53 : Cases norm_97d3876da6a5_53 .aligned .opposed := obligation _ _

/- 《眉山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea
-/
/- 原文节选　第八条　公民应当践行社会主义核心价值观，加强社会公德、职业道德、家庭美德、个人品德建设，弘扬以爱国主义为核心的民族精神和以改革创新为核心的时代精神，推动新时代社会文明进步。 -/
def norm_35ace803d647_8 : Norm := ⟨"公民", "践行社会主义核心价值观，加强社会公德、职业道德、家庭美德、个人品德建设，弘扬以爱国主义为核心的民族精神和以改革创新为核心的时代精神，推动新时代社会文明进步", .require⟩
theorem cases_35ace803d647_8 : Cases norm_35ace803d647_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　互联网租赁车辆经营者应当遵守政府主管部门管理规定，做好车辆日常维护，保持车辆干净整洁，对故障、报废车辆进行维修更换，及时清理乱停车辆。 -/
def norm_35ace803d647_13 : Norm := ⟨"互联网租赁车辆经营者", "遵守政府主管部门管理规定，做好车辆日常维护，保持车辆干净整洁，对故障、报废车辆进行维修更换，及时清理乱停车辆", .require⟩
theorem cases_35ace803d647_13 : Cases norm_35ace803d647_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　餐饮服务机构应当推广配备公筷公勺或者提供分餐服务。 -/
def norm_35ace803d647_16 : Norm := ⟨"餐饮服务机构", "推广配备公筷公勺或者提供分餐服务", .require⟩
theorem cases_35ace803d647_16 : Cases norm_35ace803d647_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市精神文明建设工作机构应当指导建立和完善本市新时代文明实践组织体系，整合各级各类公共服务资源。 -/
def norm_35ace803d647_22 : Norm := ⟨"市精神文明建设工作机构", "指导建立和完善本市新时代文明实践组织体系，整合各级各类公共服务资源", .require⟩
theorem cases_35ace803d647_22 : Cases norm_35ace803d647_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　行政执法部门应当制定和完善岗位文明执法规范，加强执法人员的管理和培训，规范执法行为。 -/
def norm_35ace803d647_25 : Norm := ⟨"行政执法部门", "制定和完善岗位文明执法规范，加强执法人员的管理和培训，规范执法行为", .require⟩
theorem cases_35ace803d647_25 : Cases norm_35ace803d647_25 .aligned .opposed := obligation _ _

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
-/
/- 原文节选　第七条　市人民政府住房和城乡建设主管部门应当依法指导物业服务行业协会有序开展相关工作，监督物业服务行业协会加强自律管理，制定实施服务规范，培训从业人员，规范从业行为，促进依法诚信经营，推动行业健康有序发展。 -/
def norm_f8d46ccd85fa_7 : Norm := ⟨"市人民政府住房和城乡建设主管部门", "依法指导物业服务行业协会有序开展相关工作，监督物业服务行业协会加强自律管理，制定实施服务规范，培训从业人员，规范从业行为，促进依法诚信经营，推动行业健康有序发展", .require⟩
theorem cases_f8d46ccd85fa_7 : Cases norm_f8d46ccd85fa_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府住房和城乡建设主管部门应当按照公平公正、开放透明的原则建立全市统一的物业服务招投标平台，无偿为建设单位或者业主选聘物业服务人提供服务，并完善物业服务招标评标专家库，制定具体管理办法。 -/
def norm_f8d46ccd85fa_33 : Norm := ⟨"市人民政府住房和城乡建设主管部门", "按照公平公正、开放透明的原则建立全市统一的物业服务招投标平台，无偿为建设单位或者业主选聘物业服务人提供服务，并完善物业服务招标评标专家库，制定具体管理办法", .require⟩
theorem cases_f8d46ccd85fa_33 : Cases norm_f8d46ccd85fa_33 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　建设单位应当根据经济社会发展和实际需求在物业服务区域内规划非机动车集中停放区域。 -/
def norm_f8d46ccd85fa_55 : Norm := ⟨"建设单位", "根据经济社会发展和实际需求在物业服务区域内规划非机动车集中停放区域", .require⟩
theorem cases_f8d46ccd85fa_55 : Cases norm_f8d46ccd85fa_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　建设单位应当依照国家有关规定对物业保修期内的建设工程质量承担保修义务。 -/
def norm_f8d46ccd85fa_58 : Norm := ⟨"建设单位", "依照国家有关规定对物业保修期内的建设工程质量承担保修义务", .require⟩
theorem cases_f8d46ccd85fa_58 : Cases norm_f8d46ccd85fa_58 .aligned .opposed := obligation _ _

/- 《眉山市黑龙滩水库保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
-/
/- 原文节选　第六条　市人民政府应当建立黑龙滩水库生态环境保护补偿机制，依法筹集黑龙滩水库生态环境保护资金，专项用于黑龙滩水库污染防治、水土保持、生态修复、水源涵养等相关工作。 -/
def norm_1b8df62c3d2f_6 : Norm := ⟨"市人民政府", "建立黑龙滩水库生态环境保护补偿机制，依法筹集黑龙滩水库生态环境保护资金，专项用于黑龙滩水库污染防治、水土保持、生态修复、水源涵养等相关工作", .require⟩
theorem cases_1b8df62c3d2f_6 : Cases norm_1b8df62c3d2f_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当加强黑龙滩水库生态环境保护宣传工作，增强公民保护意识，大力推广应用国内外水库保护治理的成熟科学技术，促进黑龙滩水库生态环境保护。 -/
def norm_1b8df62c3d2f_8 : Norm := ⟨"市人民政府", "加强黑龙滩水库生态环境保护宣传工作，增强公民保护意识，大力推广应用国内外水库保护治理的成熟科学技术，促进黑龙滩水库生态环境保护", .require⟩
theorem cases_1b8df62c3d2f_8 : Cases norm_1b8df62c3d2f_8 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　仁寿县人民政府应当建立水生态保护与修复的长效机制，综合采取截污治污、垃圾清理、种植水生植物，放养鱼类和底栖动物等方式，促进黑龙滩水库水生态功能的保护和修复，提高水体净化能力。 -/
def norm_1b8df62c3d2f_17 : Norm := ⟨"仁寿县人民政府", "建立水生态保护与修复的长效机制，综合采取截污治污、垃圾清理、种植水生植物，放养鱼类和底栖动物等方式，促进黑龙滩水库水生态功能的保护和修复，提高水体净化能力", .require⟩
theorem cases_1b8df62c3d2f_17 : Cases norm_1b8df62c3d2f_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　仁寿县人民政府应当加强黑龙滩水库水生生物多样性保护工作，对库区水生生物开展调查、监测、评估，促进种群濒危的野生水生生物的科学保护。 -/
def norm_1b8df62c3d2f_20 : Norm := ⟨"仁寿县人民政府", "加强黑龙滩水库水生生物多样性保护工作，对库区水生生物开展调查、监测、评估，促进种群濒危的野生水生生物的科学保护", .require⟩
theorem cases_1b8df62c3d2f_20 : Cases norm_1b8df62c3d2f_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　仁寿县人民政府应当开展黑龙滩水库陆生生物多样性调查、监测、评估工作，预防和控制人为活动对生物多样性的不利影响。 -/
def norm_1b8df62c3d2f_27 : Norm := ⟨"仁寿县人民政府", "开展黑龙滩水库陆生生物多样性调查、监测、评估工作，预防和控制人为活动对生物多样性的不利影响", .require⟩
theorem cases_1b8df62c3d2f_27 : Cases norm_1b8df62c3d2f_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　仁寿县人民政府应当采取增加植被、实施水土保持工程等生态修复措施，推进黑龙滩水库水土流失综合治理。 -/
def norm_1b8df62c3d2f_28 : Norm := ⟨"仁寿县人民政府", "采取增加植被、实施水土保持工程等生态修复措施，推进黑龙滩水库水土流失综合治理", .require⟩
theorem cases_1b8df62c3d2f_28 : Cases norm_1b8df62c3d2f_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　仁寿县人民政府农业农村主管部门应当组织开展黑龙滩水库退化耕地生态系统修复，实施农田综合整治，指导农业生产者科学处置农用包装物、生产废弃物，防止农业面源污染。 -/
def norm_1b8df62c3d2f_29 : Norm := ⟨"仁寿县人民政府农业农村主管部门", "组织开展黑龙滩水库退化耕地生态系统修复，实施农田综合整治，指导农业生产者科学处置农用包装物、生产废弃物，防止农业面源污染", .require⟩
theorem cases_1b8df62c3d2f_29 : Cases norm_1b8df62c3d2f_29 .aligned .opposed := obligation _ _

end LocalLaw.Duty
