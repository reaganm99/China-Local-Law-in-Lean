import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
-/
/- 原文节选　第十三条　城乡人居环境综合治理主管部门应当设立意见箱、联系电话等，收集公众建议和意见，受理投诉。 -/
def norm_37343e54f7f2_13 : Norm := ⟨"城乡人居环境综合治理主管部门", "设立意见箱、联系电话等，收集公众建议和意见，受理投诉", .require⟩
theorem cases_37343e54f7f2_13 : Cases norm_37343e54f7f2_13 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　单位和个人应当正确使用和保护城乡环境公共设施。 -/
def norm_37343e54f7f2_33 : Norm := ⟨"单位和个人", "正确使用和保护城乡环境公共设施", .require⟩
theorem cases_37343e54f7f2_33 : Cases norm_37343e54f7f2_33 .aligned .opposed := obligation _ _

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
-/
/- 原文节选　第十二条　住房城乡建设主管部门应当在已公布的信阳市传统村落名录中，按照省、国家有关规定，推荐、申报省级、国家级传统村落。 -/
def norm_ef7065c37e97_12 : Norm := ⟨"住房城乡建设主管部门", "在已公布的信阳市传统村落名录中，按照省、国家有关规定，推荐、申报省级、国家级传统村落", .require⟩
theorem cases_ef7065c37e97_12 : Cases norm_ef7065c37e97_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　传统村落所在地县级人民政府应当在传统村落公布后一年内组织编制完成传统村落保护发展规划。 -/
def norm_ef7065c37e97_13 : Norm := ⟨"传统村落所在地县级人民政府", "在传统村落公布后一年内组织编制完成传统村落保护发展规划", .require⟩
theorem cases_ef7065c37e97_13 : Cases norm_ef7065c37e97_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级住房城乡建设主管部门应当按照“一村一档”建立传统村落档案，并将有关信息录入“全国传统村落管理信息系统”。 -/
def norm_ef7065c37e97_18 : Norm := ⟨"县级住房城乡建设主管部门", "按照“一村一档”建立传统村落档案，并将有关信息录入“全国传统村落管理信息系统”", .require⟩
theorem cases_ef7065c37e97_18 : Cases norm_ef7065c37e97_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　传统村落所在地乡（镇）人民政府应当组织村民委员会对传统村落内有损毁危险的传统建筑进行普查登记，并将普查登记结果报上级人民政府住房城乡建设主管部门。 -/
def norm_ef7065c37e97_25 : Norm := ⟨"传统村落所在地乡（镇）人民政府", "组织村民委员会对传统村落内有损毁危险的传统建筑进行普查登记，并将普查登记结果报上级人民政府住房城乡建设主管部门", .require⟩
theorem cases_ef7065c37e97_25 : Cases norm_ef7065c37e97_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　传统村落所在地乡（镇）人民政府应当根据传统村落保护发展规划和传统建筑抢救修缮实施方案、传统村落风貌整治方案，组织有传统建筑维修资格的工匠参与传统建筑抢救修缮和传统村落风貌整治。 -/
def norm_ef7065c37e97_28 : Norm := ⟨"传统村落所在地乡（镇）人民政府", "根据传统村落保护发展规划和传统建筑抢救修缮实施方案、传统村落风貌整治方案，组织有传统建筑维修资格的工匠参与传统建筑抢救修缮和传统村落风貌整治", .require⟩
theorem cases_ef7065c37e97_28 : Cases norm_ef7065c37e97_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　乡（镇）人民政府应当统筹规划传统村落内的生产经营活动。 -/
def norm_ef7065c37e97_33 : Norm := ⟨"乡（镇）人民政府", "统筹规划传统村落内的生产经营活动", .require⟩
theorem cases_ef7065c37e97_33 : Cases norm_ef7065c37e97_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　住房城乡建设主管部门应当会同城乡规划、文化等部门建立传统村落巡查制度，对传统村落的保护状况和保护发展规划实施进行动态监测，并对传统村落保护利用情况进行年度评估。 -/
def norm_ef7065c37e97_35 : Norm := ⟨"住房城乡建设主管部门", "会同城乡规划、文化等部门建立传统村落巡查制度，对传统村落的保护状况和保护发展规划实施进行动态监测，并对传统村落保护利用情况进行年度评估", .require⟩
theorem cases_ef7065c37e97_35 : Cases norm_ef7065c37e97_35 .aligned .opposed := obligation _ _

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
-/
/- 原文节选　第八条　物业管理行业协会应当加强行业自律，开展业务培训，规范从业行为，引导物业服务人及其从业人员诚信经营，推动行业健康发展。 -/
def norm_f56bef3f9b7c_8 : Norm := ⟨"物业管理行业协会", "加强行业自律，开展业务培训，规范从业行为，引导物业服务人及其从业人员诚信经营，推动行业健康发展", .require⟩
theorem cases_f56bef3f9b7c_8 : Cases norm_f56bef3f9b7c_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府物业管理主管部门应当建立健全物业管理信息化平台，完善业主身份认证、投票表决、信息公示等平台功能，供业主、业主委员会、物业管理委员会和业主大会免费使用。 -/
def norm_f56bef3f9b7c_12 : Norm := ⟨"市人民政府物业管理主管部门", "建立健全物业管理信息化平台，完善业主身份认证、投票表决、信息公示等平台功能，供业主、业主委员会、物业管理委员会和业主大会免费使用", .require⟩
theorem cases_f56bef3f9b7c_12 : Cases norm_f56bef3f9b7c_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　建设单位应当在物业交付使用十五日前，与选聘的物业服务人完成对物业共用部位、共用设施设备的承接查验。 -/
def norm_f56bef3f9b7c_17 : Norm := ⟨"建设单位", "在物业交付使用十五日前，与选聘的物业服务人完成对物业共用部位、共用设施设备的承接查验", .require⟩
theorem cases_f56bef3f9b7c_17 : Cases norm_f56bef3f9b7c_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　业主应当按照约定支付物业费。 -/
def norm_f56bef3f9b7c_28 : Norm := ⟨"业主", "按照约定支付物业费", .require⟩
theorem cases_f56bef3f9b7c_28 : Cases norm_f56bef3f9b7c_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府物业管理主管部门应当建立物业服务信用管理制度，根据合同履行、事中事后监管、投诉处理等情况，对物业服务人实施公共信用信息采集，建立信用信息档案。 -/
def norm_f56bef3f9b7c_35 : Norm := ⟨"市人民政府物业管理主管部门", "建立物业服务信用管理制度，根据合同履行、事中事后监管、投诉处理等情况，对物业服务人实施公共信用信息采集，建立信用信息档案", .require⟩
theorem cases_f56bef3f9b7c_35 : Cases norm_f56bef3f9b7c_35 .aligned .opposed := obligation _ _

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
-/
/- 原文节选　第七条　市农业农村部门应当会同各县、区人民政府，编制茶树种质资源保护专项规划，经市人民政府批准后实施。 -/
def norm_c7aa218003b2_7 : Norm := ⟨"市农业农村部门", "会同各县、区人民政府，编制茶树种质资源保护专项规划，经市人民政府批准后实施", .require⟩
theorem cases_c7aa218003b2_7 : Cases norm_c7aa218003b2_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市农业农村部门应当对茶树种质资源进行普查，建立茶树种质资源档案，并向社会公布。 -/
def norm_c7aa218003b2_8 : Norm := ⟨"市农业农村部门", "对茶树种质资源进行普查，建立茶树种质资源档案，并向社会公布", .require⟩
theorem cases_c7aa218003b2_8 : Cases norm_c7aa218003b2_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市市场监督管理部门应当会同农业农村等部门依法开展信阳毛尖茶标准化建设，完善信阳毛尖茶种植、采摘、加工、包装、运输、贮存等标准体系，指导和监督生产经营者按照标准开展生产经营。 -/
def norm_c7aa218003b2_10 : Norm := ⟨"市市场监督管理部门", "会同农业农村等部门依法开展信阳毛尖茶标准化建设，完善信阳毛尖茶种植、采摘、加工、包装、运输、贮存等标准体系，指导和监督生产经营者按照标准开展生产经营", .require⟩
theorem cases_c7aa218003b2_10 : Cases norm_c7aa218003b2_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　生产经营者应当恪守社会公德，诚信经营，保障消费者的合法权益。 -/
def norm_c7aa218003b2_12 : Norm := ⟨"生产经营者", "恪守社会公德，诚信经营，保障消费者的合法权益", .require⟩
theorem cases_c7aa218003b2_12 : Cases norm_c7aa218003b2_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市场监督管理部门应当加强对信阳毛尖茶品牌的保护，开展线上线下一体化执法，建立跨区域执法协作机制，依法查处侵犯注册商标专用权和生产、销售假冒伪劣信阳毛尖茶等行为，维护信阳毛尖茶市场秩序。 -/
def norm_c7aa218003b2_13 : Norm := ⟨"市场监督管理部门", "加强对信阳毛尖茶品牌的保护，开展线上线下一体化执法，建立跨区域执法协作机制，依法查处侵犯注册商标专用权和生产、销售假冒伪劣信阳毛尖茶等行为，维护信阳毛尖茶市场秩序", .require⟩
theorem cases_c7aa218003b2_13 : Cases norm_c7aa218003b2_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当组织编制信阳毛尖茶产业发展规划。 -/
def norm_c7aa218003b2_18 : Norm := ⟨"市人民政府", "组织编制信阳毛尖茶产业发展规划", .require⟩
theorem cases_c7aa218003b2_18 : Cases norm_c7aa218003b2_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当设立信阳毛尖茶产业发展专项资金，重点支持茶树种质资源保护和利用、新品种选育和推广、标准化茶园建设、茶叶质量检测、茶叶品牌建设、科技研发和人才培养等，推动茶文化、茶产业、茶科技统筹发展。 -/
def norm_c7aa218003b2_19 : Norm := ⟨"市人民政府", "设立信阳毛尖茶产业发展专项资金，重点支持茶树种质资源保护和利用、新品种选育和推广、标准化茶园建设、茶叶质量检测、茶叶品牌建设、科技研发和人才培养等，推动茶文化、茶产业、茶科技统筹发展", .require⟩
theorem cases_c7aa218003b2_19 : Cases norm_c7aa218003b2_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市科技部门应当会同农业科研等部门，在新品种选育、标准化茶园建设、茶叶加工技术、茶树资源综合利用等方面进行研发，推动信阳毛尖茶产业高质量发展。 -/
def norm_c7aa218003b2_20 : Norm := ⟨"市科技部门", "会同农业科研等部门，在新品种选育、标准化茶园建设、茶叶加工技术、茶树资源综合利用等方面进行研发，推动信阳毛尖茶产业高质量发展", .require⟩
theorem cases_c7aa218003b2_20 : Cases norm_c7aa218003b2_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　信阳毛尖茶行业社会组织应当加强自律管理，建立健全行业规范和奖惩机制，引导会员依法生产经营，开展品质评价、知识产权保护、品牌推介、职业培训与技能竞赛等活动。 -/
def norm_c7aa218003b2_22 : Norm := ⟨"信阳毛尖茶行业社会组织", "加强自律管理，建立健全行业规范和奖惩机制，引导会员依法生产经营，开展品质评价、知识产权保护、品牌推介、职业培训与技能竞赛等活动", .require⟩
theorem cases_c7aa218003b2_22 : Cases norm_c7aa218003b2_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市农业农村部门应当会同人力资源社会保障、文化广电旅游等部门，定期举办信阳毛尖茶传统手工炒制赛事活动，传承和保护信阳毛尖茶传统手工炒制技艺。 -/
def norm_c7aa218003b2_27 : Norm := ⟨"市农业农村部门", "会同人力资源社会保障、文化广电旅游等部门，定期举办信阳毛尖茶传统手工炒制赛事活动，传承和保护信阳毛尖茶传统手工炒制技艺", .require⟩
theorem cases_c7aa218003b2_27 : Cases norm_c7aa218003b2_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　农业农村部门应当会同人力资源社会保障等部门，加强高技能人才队伍建设，引导组织评茶、茶艺、茶叶加工等从业人员参加职业技能等级认定。 -/
def norm_c7aa218003b2_28 : Norm := ⟨"农业农村部门", "会同人力资源社会保障等部门，加强高技能人才队伍建设，引导组织评茶、茶艺、茶叶加工等从业人员参加职业技能等级认定", .require⟩
theorem cases_c7aa218003b2_28 : Cases norm_c7aa218003b2_28 .aligned .opposed := obligation _ _

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
-/
/- 原文节选　第八条　城市管理部门应当建立健全停车场管理投诉举报制度。 -/
def norm_878f8b2750ab_8 : Norm := ⟨"城市管理部门", "建立健全停车场管理投诉举报制度", .require⟩
theorem cases_878f8b2750ab_8 : Cases norm_878f8b2750ab_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　城市管理部门应当会同自然资源和规划、公安机关交通管理、住房城乡建设等部门，根据城市建设发展需要编制停车场专项规划，报同级人民政府批准后实施。 -/
def norm_878f8b2750ab_9 : Norm := ⟨"城市管理部门", "会同自然资源和规划、公安机关交通管理、住房城乡建设等部门，根据城市建设发展需要编制停车场专项规划，报同级人民政府批准后实施", .require⟩
theorem cases_878f8b2750ab_9 : Cases norm_878f8b2750ab_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　自然资源和规划部门应当根据城市发展需要，依法定期组织评估、调整停车位配建标准。 -/
def norm_878f8b2750ab_16 : Norm := ⟨"自然资源和规划部门", "根据城市发展需要，依法定期组织评估、调整停车位配建标准", .require⟩
theorem cases_878f8b2750ab_16 : Cases norm_878f8b2750ab_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府大数据管理部门应当会同有关部门建设市区统一的智能化停车管理信息系统，推进现代信息技术融合应用，提高城市停车设施智能化水平。 -/
def norm_878f8b2750ab_17 : Norm := ⟨"市人民政府大数据管理部门", "会同有关部门建设市区统一的智能化停车管理信息系统，推进现代信息技术融合应用，提高城市停车设施智能化水平", .require⟩
theorem cases_878f8b2750ab_17 : Cases norm_878f8b2750ab_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　沿街单位应当加强自我管理，规范、有序停放本单位的非机动车。 -/
def norm_878f8b2750ab_37 : Norm := ⟨"沿街单位", "加强自我管理，规范、有序停放本单位的非机动车", .require⟩
theorem cases_878f8b2750ab_37 : Cases norm_878f8b2750ab_37 .aligned .opposed := obligation _ _

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
-/
/- 原文节选　第七条　居（村）民委员会应当以服务居（村）民为宗旨，发挥基层群众性自治组织作用，履行法定职责，依法协助人民政府及其派出机关做好城乡社区治理工作。 -/
def norm_dc728825f41d_7 : Norm := ⟨"居（村）民委员会", "以服务居（村）民为宗旨，发挥基层群众性自治组织作用，履行法定职责，依法协助人民政府及其派出机关做好城乡社区治理工作", .require⟩
theorem cases_dc728825f41d_7 : Cases norm_dc728825f41d_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　居（村）民委员会应当组织居（村）民依法制定、修改完善自治章程、居民公约、村规民约，并报街道办事处或者乡镇人民政府备案。 -/
def norm_dc728825f41d_30 : Norm := ⟨"居（村）民委员会", "组织居（村）民依法制定、修改完善自治章程、居民公约、村规民约，并报街道办事处或者乡镇人民政府备案", .require⟩
theorem cases_dc728825f41d_30 : Cases norm_dc728825f41d_30 .aligned .opposed := obligation _ _

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
-/
/- 原文节选　第七条　本市各级人民政府应当加强市容和环境卫生的宣传和普及工作，鼓励基层群众性自治组织、社会组织、环境卫生志愿者开展市容和环境卫生法律、法规和有关科学知识的宣传，营造维护市容和环境卫生的良好风气。 -/
def norm_e96b4b3ef705_7 : Norm := ⟨"本市各级人民政府", "加强市容和环境卫生的宣传和普及工作，鼓励基层群众性自治组织、社会组织、环境卫生志愿者开展市容和环境卫生法律、法规和有关科学知识的宣传，营造维护市容和环境卫生的良好风气", .require⟩
theorem cases_e96b4b3ef705_7 : Cases norm_e96b4b3ef705_7 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　任何单位和个人不得擅自占用城市道路、广场等其他公共场所从事商业活动以及超出店铺门窗店外经营。 -/
def norm_e96b4b3ef705_19 : Norm := ⟨"任何单位和个人", "擅自占用城市道路、广场等其他公共场所从事商业活动以及超出店铺门窗店外经营", .forbid⟩
theorem cases_e96b4b3ef705_19 : Cases norm_e96b4b3ef705_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　市容环境卫生行政主管部门应当会同规划部门，根据城市规划和城市容貌标准的要求，编制户外广告设施设置规划及户外广告设施设置技术规范，经本级人民政府批准后公布实施。 -/
def norm_e96b4b3ef705_23 : Norm := ⟨"市容环境卫生行政主管部门", "会同规划部门，根据城市规划和城市容貌标准的要求，编制户外广告设施设置规划及户外广告设施设置技术规范，经本级人民政府批准后公布实施", .require⟩
theorem cases_e96b4b3ef705_23 : Cases norm_e96b4b3ef705_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何单位和个人不得擅自在树木、电线杆、建筑物、构筑物、道路或者其他设施上张贴、设置横幅、标语等宣传品或者刻画、涂写。 -/
def norm_e96b4b3ef705_26 : Norm := ⟨"任何单位和个人", "擅自在树木、电线杆、建筑物、构筑物、道路或者其他设施上张贴、设置横幅、标语等宣传品或者刻画、涂写", .forbid⟩
theorem cases_e96b4b3ef705_26 : Cases norm_e96b4b3ef705_26 .opposed .aligned := prohibition _ _

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
-/
/- 原文节选　第十六条　排水主管部门应当参与排水建设项目竣工验收工作。 -/
def norm_667813961dc9_16 : Norm := ⟨"排水主管部门", "参与排水建设项目竣工验收工作", .require⟩
theorem cases_667813961dc9_16 : Cases norm_667813961dc9_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　排水主管部门应当对排入排水设施的污水水质、水量进行监测和检查。 -/
def norm_667813961dc9_21 : Norm := ⟨"排水主管部门", "对排入排水设施的污水水质、水量进行监测和检查", .require⟩
theorem cases_667813961dc9_21 : Cases norm_667813961dc9_21 .aligned .opposed := obligation _ _

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
-/
/- 原文节选　第十一条　自然资源和规划部门应当会同城市绿化行政主管部门根据国土空间总体规划、详细规划、城市绿地系统规划和城市绿化的现状，确定各类绿地界线坐标，划定绿线。 -/
def norm_413eaeab29a8_11 : Norm := ⟨"自然资源和规划部门", "会同城市绿化行政主管部门根据国土空间总体规划、详细规划、城市绿地系统规划和城市绿化的现状，确定各类绿地界线坐标，划定绿线", .require⟩
theorem cases_413eaeab29a8_11 : Cases norm_413eaeab29a8_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　城市绿化行政主管部门应当加强科技创新和成果转化，探索政府主导、院校参与、企业联动的科研模式，培养和引进绿化专业人才，加强科研型生产绿地建设，培育信阳特色树种和花卉品种。 -/
def norm_413eaeab29a8_18 : Norm := ⟨"城市绿化行政主管部门", "加强科技创新和成果转化，探索政府主导、院校参与、企业联动的科研模式，培养和引进绿化专业人才，加强科研型生产绿地建设，培育信阳特色树种和花卉品种", .require⟩
theorem cases_413eaeab29a8_18 : Cases norm_413eaeab29a8_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　城市绿化行政主管部门应当加强城市绿化资源调查、监测和监控，完善绿化资源档案，建立绿化管理信息系统，推进智慧化管理。 -/
def norm_413eaeab29a8_32 : Norm := ⟨"城市绿化行政主管部门", "加强城市绿化资源调查、监测和监控，完善绿化资源档案，建立绿化管理信息系统，推进智慧化管理", .require⟩
theorem cases_413eaeab29a8_32 : Cases norm_413eaeab29a8_32 .aligned .opposed := obligation _ _

/- 《信阳市城市道路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
-/
/- 原文节选　第八条　任何单位和个人应当爱护城市道路交通安全设施，有权对损害城市道路交通安全设施的行为进行制止、举报。 -/
def norm_946462194ae8_8 : Norm := ⟨"任何单位和个人", "爱护城市道路交通安全设施，有权对损害城市道路交通安全设施的行为进行制止、举报", .require⟩
theorem cases_946462194ae8_8 : Cases norm_946462194ae8_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何单位和个人不得擅自在道路停车泊位内设置地桩、地锁等障碍物或者以其他方式侵占停车泊位，影响停车泊位的正常使用。 -/
def norm_946462194ae8_21 : Norm := ⟨"任何单位和个人", "擅自在道路停车泊位内设置地桩、地锁等障碍物或者以其他方式侵占停车泊位，影响停车泊位的正常使用", .forbid⟩
theorem cases_946462194ae8_21 : Cases norm_946462194ae8_21 .opposed .aligned := prohibition _ _

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
-/
/- 原文节选　第七条　各级人民政府应当加强大气环境保护宣传，对在防治大气污染、保护和改善大气环境方面取得显著成绩的单位和个人，按照国家和省有关规定给予表彰和奖励。 -/
def norm_ea33ca1693db_7 : Norm := ⟨"各级人民政府", "加强大气环境保护宣传，对在防治大气污染、保护和改善大气环境方面取得显著成绩的单位和个人，按照国家和省有关规定给予表彰和奖励", .require⟩
theorem cases_ea33ca1693db_7 : Cases norm_ea33ca1693db_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当制定大气环境质量达标规划和阶段目标，采取严格的大气污染控制措施，保证本市在规定期限内达到国家规定的大气环境质量标准。 -/
def norm_ea33ca1693db_8 : Norm := ⟨"市人民政府", "制定大气环境质量达标规划和阶段目标，采取严格的大气污染控制措施，保证本市在规定期限内达到国家规定的大气环境质量标准", .require⟩
theorem cases_ea33ca1693db_8 : Cases norm_ea33ca1693db_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　生态环境主管部门和其他负有大气环境保护监督管理职责的部门应当公布举报电话、电子邮箱等高效便捷的举报渠道，建立健全大气污染举报处理机制。 -/
def norm_ea33ca1693db_13 : Norm := ⟨"生态环境主管部门和其他负有大气环境保护监督管理职责的部门", "公布举报电话、电子邮箱等高效便捷的举报渠道，建立健全大气污染举报处理机制", .require⟩
theorem cases_ea33ca1693db_13 : Cases norm_ea33ca1693db_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　建设单位应当将扬尘污染防治费用列入工程造价，在施工合同中明确施工单位的扬尘污染防治责任。 -/
def norm_ea33ca1693db_22 : Norm := ⟨"建设单位", "将扬尘污染防治费用列入工程造价，在施工合同中明确施工单位的扬尘污染防治责任", .require⟩
theorem cases_ea33ca1693db_22 : Cases norm_ea33ca1693db_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　纳入重污染天气应对预案的企业应当制定重污染天气应对响应操作方案，并报生态环境主管部门和有关部门备案。 -/
def norm_ea33ca1693db_32 : Norm := ⟨"纳入重污染天气应对预案的企业", "制定重污染天气应对响应操作方案，并报生态环境主管部门和有关部门备案", .require⟩
theorem cases_ea33ca1693db_32 : Cases norm_ea33ca1693db_32 .aligned .opposed := obligation _ _

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
-/
/- 原文节选　第七条　各级人民政府应当将政务服务中心、便民服务中心（站）纳入基本公共服务体系建设。 -/
def norm_1b4553b9c3f5_7 : Norm := ⟨"各级人民政府", "将政务服务中心、便民服务中心（站）纳入基本公共服务体系建设", .require⟩
theorem cases_1b4553b9c3f5_7 : Cases norm_1b4553b9c3f5_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当推进一体化政务服务平台建设，提升线上政务服务能力，提供申请受理、审查决定、结果送达、服务评价等全流程网上服务，实现一网通办、全程网办。 -/
def norm_1b4553b9c3f5_9 : Norm := ⟨"市人民政府", "推进一体化政务服务平台建设，提升线上政务服务能力，提供申请受理、审查决定、结果送达、服务评价等全流程网上服务，实现一网通办、全程网办", .require⟩
theorem cases_1b4553b9c3f5_9 : Cases norm_1b4553b9c3f5_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　政务服务部门应当依托一体化政务服务平台，推进教育、公安、社会保障、民政、卫生健康、税务、不动产、公积金、水电气等覆盖范围广、应用频率高的政务服务事项向移动端延伸，实现更多政务服务事项掌上办理。 -/
def norm_1b4553b9c3f5_10 : Norm := ⟨"政务服务部门", "依托一体化政务服务平台，推进教育、公安、社会保障、民政、卫生健康、税务、不动产、公积金、水电气等覆盖范围广、应用频率高的政务服务事项向移动端延伸，实现更多政务服务事项掌上办理", .require⟩
theorem cases_1b4553b9c3f5_10 : Cases norm_1b4553b9c3f5_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　政务服务部门应当将政务服务事项集中到一个内设机构，代表本部门整体进驻政务服务中心，统一受理、审批政务服务事项。 -/
def norm_1b4553b9c3f5_12 : Norm := ⟨"政务服务部门", "将政务服务事项集中到一个内设机构，代表本部门整体进驻政务服务中心，统一受理、审批政务服务事项", .require⟩
theorem cases_1b4553b9c3f5_12 : Cases norm_1b4553b9c3f5_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　政务服务管理部门应当依托一体化政务服务平台和政务服务移动端，完善智能语音、大字版等无障碍服务功能。 -/
def norm_1b4553b9c3f5_16 : Norm := ⟨"政务服务管理部门", "依托一体化政务服务平台和政务服务移动端，完善智能语音、大字版等无障碍服务功能", .require⟩
theorem cases_1b4553b9c3f5_16 : Cases norm_1b4553b9c3f5_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　政务服务管理部门和政务服务部门应当推进政务服务线上线下并行服务，由申请人自主选择办理渠道，实现线上线下无差别受理、同标准办理。 -/
def norm_1b4553b9c3f5_19 : Norm := ⟨"政务服务管理部门和政务服务部门", "推进政务服务线上线下并行服务，由申请人自主选择办理渠道，实现线上线下无差别受理、同标准办理", .require⟩
theorem cases_1b4553b9c3f5_19 : Cases norm_1b4553b9c3f5_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　政务服务管理部门应当整合进驻政务服务中心、便民服务中心事项，合理设置无差别或者分领域综合办事窗口，按照前台综合受理、后台分类审批、统一窗口出件模式，实现一窗受理、受审分离。 -/
def norm_1b4553b9c3f5_20 : Norm := ⟨"政务服务管理部门", "整合进驻政务服务中心、便民服务中心事项，合理设置无差别或者分领域综合办事窗口，按照前台综合受理、后台分类审批、统一窗口出件模式，实现一窗受理、受审分离", .require⟩
theorem cases_1b4553b9c3f5_20 : Cases norm_1b4553b9c3f5_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　政务服务部门应当完善容缺受理服务机制，编制并公布可容缺受理的政务服务事项清单，明确事项名称、主要申请材料和可容缺受理的材料。 -/
def norm_1b4553b9c3f5_24 : Norm := ⟨"政务服务部门", "完善容缺受理服务机制，编制并公布可容缺受理的政务服务事项清单，明确事项名称、主要申请材料和可容缺受理的材料", .require⟩
theorem cases_1b4553b9c3f5_24 : Cases norm_1b4553b9c3f5_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　政务服务部门应当以生育登记、就业创业、社保卡申领、不动产登记等个人高频政务服务事项和企业登记、经营、投资、工程建设等企业高频政务服务事项为重点，推动电子签名、电子印章、电子证照、电子材料应用尽用。 -/
def norm_1b4553b9c3f5_27 : Norm := ⟨"政务服务部门", "以生育登记、就业创业、社保卡申领、不动产登记等个人高频政务服务事项和企业登记、经营、投资、工程建设等企业高频政务服务事项为重点，推动电子签名、电子印章、电子证照、电子材料应用尽用", .require⟩
theorem cases_1b4553b9c3f5_27 : Cases norm_1b4553b9c3f5_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　政务服务管理部门应当对政务服务事项、集中审批、现场办理、数据共享等情况进行监督,建立政务服务质量和效率考评制度,并将考核情况向同级人民政府报告并通报政务服务部门。 -/
def norm_1b4553b9c3f5_34 : Norm := ⟨"政务服务管理部门", "对政务服务事项、集中审批、现场办理、数据共享等情况进行监督,建立政务服务质量和效率考评制度,并将考核情况向同级人民政府报告并通报政务服务部门", .require⟩
theorem cases_1b4553b9c3f5_34 : Cases norm_1b4553b9c3f5_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　政务服务管理部门应当建立政务服务社会监督员制度，聘请人大代表、政协委员、媒体记者、企业和群众代表等担任监督员，定期听取对政务服务工作的意见建议。 -/
def norm_1b4553b9c3f5_38 : Norm := ⟨"政务服务管理部门", "建立政务服务社会监督员制度，聘请人大代表、政协委员、媒体记者、企业和群众代表等担任监督员，定期听取对政务服务工作的意见建议", .require⟩
theorem cases_1b4553b9c3f5_38 : Cases norm_1b4553b9c3f5_38 .aligned .opposed := obligation _ _

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
-/
/- 原文节选　第三十二条　行政执法部门应当设立举报、投诉平台，受理、查处不文明行为，并向举报人、投诉人反馈处理结果，对举报人、投诉人的身份信息保密。 -/
def norm_75bcef496782_32 : Norm := ⟨"行政执法部门", "设立举报、投诉平台，受理、查处不文明行为，并向举报人、投诉人反馈处理结果，对举报人、投诉人的身份信息保密", .require⟩
theorem cases_75bcef496782_32 : Cases norm_75bcef496782_32 .aligned .opposed := obligation _ _

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
-/
/- 原文节选　第七条　民宿行业协会应当接受行业主管部门的业务指导，发挥行业自律和专业服务功能，制定服务规范，为会员提供信息咨询、产品推广、培训交流、争议协调等服务，引导会员诚信守法经营，维护经营者和消费者的合法权益。 -/
def norm_ab519164291f_7 : Norm := ⟨"民宿行业协会", "接受行业主管部门的业务指导，发挥行业自律和专业服务功能，制定服务规范，为会员提供信息咨询、产品推广、培训交流、争议协调等服务，引导会员诚信守法经营，维护经营者和消费者的合法权益", .require⟩
theorem cases_ab519164291f_7 : Cases norm_ab519164291f_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　民宿经营者应当将相关证照、住宿须知、投诉方式等置于经营场所醒目位置，并公示服务项目和收费标准。 -/
def norm_ab519164291f_22 : Norm := ⟨"民宿经营者", "将相关证照、住宿须知、投诉方式等置于经营场所醒目位置，并公示服务项目和收费标准", .require⟩
theorem cases_ab519164291f_22 : Cases norm_ab519164291f_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　民宿经营者应当承担安全生产和消防安全的主体责任，制定安全管理制度和应急预案，配备必要的安全和消防设施设备以及管理人员，设置应急疏散、防火警示等安全图示，定期检验、监测和评估用水、用电、用气安全，采取必要措施防止危害发生。 -/
def norm_ab519164291f_26 : Norm := ⟨"民宿经营者", "承担安全生产和消防安全的主体责任，制定安全管理制度和应急预案，配备必要的安全和消防设施设备以及管理人员，设置应急疏散、防火警示等安全图示，定期检验、监测和评估用水、用电、用气安全，采取必要措施防止危害发生", .require⟩
theorem cases_ab519164291f_26 : Cases norm_ab519164291f_26 .aligned .opposed := obligation _ _

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
-/
/- 原文节选　第八条　任何单位和个人不得损毁、破坏红色资源，有权举报损害红色资源的行为。 -/
def norm_9d14e8868137_8 : Norm := ⟨"任何单位和个人", "损毁、破坏红色资源，有权举报损害红色资源的行为", .forbid⟩
theorem cases_9d14e8868137_8 : Cases norm_9d14e8868137_8 .opposed .aligned := prohibition _ _

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
-/
/- 原文节选　第六条　各级人民政府及其有关部门应当组织开展饮用水水源保护宣传，普及饮用水水源保护的法律、法规和科学知识，提高公众保护饮用水水源的意识。 -/
def norm_d080b10cadfd_6 : Norm := ⟨"各级人民政府及其有关部门", "组织开展饮用水水源保护宣传，普及饮用水水源保护的法律、法规和科学知识，提高公众保护饮用水水源的意识", .require⟩
theorem cases_d080b10cadfd_6 : Cases norm_d080b10cadfd_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县人民政府应当在饮用水水源保护区的边界，设立明确的地理界标、明显的警示标志和隔离防护设施。 -/
def norm_d080b10cadfd_9 : Norm := ⟨"县人民政府", "在饮用水水源保护区的边界，设立明确的地理界标、明显的警示标志和隔离防护设施", .require⟩
theorem cases_d080b10cadfd_9 : Cases norm_d080b10cadfd_9 .aligned .opposed := obligation _ _

end LocalLaw.Duty
