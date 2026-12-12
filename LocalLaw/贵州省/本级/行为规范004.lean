import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
-/
/- 原文节选　第五条　县级以上人民政府应当加强对本行政区域内地质环境管理工作的领导，组织制定地质环境保护规划，并将其纳入本级人民政府国民经济和社会发展规划。 -/
def norm_fcf593e694bf_5 : Norm := ⟨"县级以上人民政府", "加强对本行政区域内地质环境管理工作的领导，组织制定地质环境保护规划，并将其纳入本级人民政府国民经济和社会发展规划", .require⟩
theorem cases_fcf593e694bf_5 : Cases norm_fcf593e694bf_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府国土资源行政主管部门应当加强对地质环境保护的宣传和科普教育。 -/
def norm_fcf593e694bf_7 : Norm := ⟨"县级以上人民政府国土资源行政主管部门", "加强对地质环境保护的宣传和科普教育", .require⟩
theorem cases_fcf593e694bf_7 : Cases norm_fcf593e694bf_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　任何单位和个人不得侵占、损毁、擅自移动地质环境监测设施和标志。 -/
def norm_fcf593e694bf_11 : Norm := ⟨"任何单位和个人", "侵占、损毁、擅自移动地质环境监测设施和标志", .forbid⟩
theorem cases_fcf593e694bf_11 : Cases norm_fcf593e694bf_11 .opposed .aligned := prohibition _ _

/- 原文节选　第十二条　县级以上人民政府应当建立地质灾害防治专项资金，用于对因自然因素造成的地质灾害调查、监测和防治。 -/
def norm_fcf593e694bf_12 : Norm := ⟨"县级以上人民政府", "建立地质灾害防治专项资金，用于对因自然因素造成的地质灾害调查、监测和防治", .require⟩
theorem cases_fcf593e694bf_12 : Cases norm_fcf593e694bf_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府国土资源行政主管部门应当会同环保、林业、农业、水利等部门编制矿山生态环境保护与治理恢复规划，报同级人民政府批准后实施。 -/
def norm_fcf593e694bf_17 : Norm := ⟨"县级以上人民政府国土资源行政主管部门", "会同环保、林业、农业、水利等部门编制矿山生态环境保护与治理恢复规划，报同级人民政府批准后实施", .require⟩
theorem cases_fcf593e694bf_17 : Cases norm_fcf593e694bf_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　采矿权人应当如实对矿山地质环境状况定期记录，形成年度报告，并于每年年底前报送有管理权的县级以上人民政府国土资源行政主管部门备案。 -/
def norm_fcf593e694bf_21 : Norm := ⟨"采矿权人", "如实对矿山地质环境状况定期记录，形成年度报告，并于每年年底前报送有管理权的县级以上人民政府国土资源行政主管部门备案", .require⟩
theorem cases_fcf593e694bf_21 : Cases norm_fcf593e694bf_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　省人民政府国土资源行政主管部门应当会同文化、旅游、建设、林业、环保、农业等部门编制地质遗迹保护规划，报省人民政府批准后实施。 -/
def norm_fcf593e694bf_24 : Norm := ⟨"省人民政府国土资源行政主管部门", "会同文化、旅游、建设、林业、环保、农业等部门编制地质遗迹保护规划，报省人民政府批准后实施", .require⟩
theorem cases_fcf593e694bf_24 : Cases norm_fcf593e694bf_24 .aligned .opposed := obligation _ _

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
-/
/- 原文节选　第八条　县级以上人民政府应当完善城乡规划管理体制，建立城乡规划民主、科学决策机制，提高城乡规划管理效能，确保城乡规划的严肃性。 -/
def norm_92bb440979f4_8 : Norm := ⟨"县级以上人民政府", "完善城乡规划管理体制，建立城乡规划民主、科学决策机制，提高城乡规划管理效能，确保城乡规划的严肃性", .require⟩
theorem cases_92bb440979f4_8 : Cases norm_92bb440979f4_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当依法组织编制城镇体系规划、城市总体规划、镇总体规划、乡规划和村寨规划。 -/
def norm_92bb440979f4_10 : Norm := ⟨"各级人民政府", "依法组织编制城镇体系规划、城市总体规划、镇总体规划、乡规划和村寨规划", .require⟩
theorem cases_92bb440979f4_10 : Cases norm_92bb440979f4_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　城乡规划组织编制机关应当委托具有相应资质等级的单位承担城乡规划编制工作。 -/
def norm_92bb440979f4_11 : Norm := ⟨"城乡规划组织编制机关", "委托具有相应资质等级的单位承担城乡规划编制工作", .require⟩
theorem cases_92bb440979f4_11 : Cases norm_92bb440979f4_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　省人民政府城乡规划主管部门应当根据国家有关城乡规划技术标准和规定，结合本省实际，制定本省城乡规划技术标准和规定。 -/
def norm_92bb440979f4_22 : Norm := ⟨"省人民政府城乡规划主管部门", "根据国家有关城乡规划技术标准和规定，结合本省实际，制定本省城乡规划技术标准和规定", .require⟩
theorem cases_92bb440979f4_22 : Cases norm_92bb440979f4_22 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府及其城乡规划主管部门应当加强对城乡规划编制、审批、实施、修改的监督检查。 -/
def norm_92bb440979f4_44 : Norm := ⟨"县级以上人民政府及其城乡规划主管部门", "加强对城乡规划编制、审批、实施、修改的监督检查", .require⟩
theorem cases_92bb440979f4_44 : Cases norm_92bb440979f4_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府应当采取措施，建立健全城乡规划督察制度。 -/
def norm_92bb440979f4_45 : Norm := ⟨"县级以上人民政府", "采取措施，建立健全城乡规划督察制度", .require⟩
theorem cases_92bb440979f4_45 : Cases norm_92bb440979f4_45 .aligned .opposed := obligation _ _

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
-/
/- 原文节选　第三条　县级以上人民政府应当按照公交优先的原则，将城市公共交通发展纳入国民经济和社会发展规划，在资金、用地、设施建设、交通管理等方面建立保障体系，确立公共汽车客运在城市公共交通中的主体地位，并促进出租汽车客运与其他客运方式协调有序发展。 -/
def norm_92abd2f60118_3 : Norm := ⟨"县级以上人民政府", "按照公交优先的原则，将城市公共交通发展纳入国民经济和社会发展规划，在资金、用地、设施建设、交通管理等方面建立保障体系，确立公共汽车客运在城市公共交通中的主体地位，并促进出租汽车客运与其他客运方式协调有序发展", .require⟩
theorem cases_92abd2f60118_3 : Cases norm_92abd2f60118_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当建立城市公共交通管理协调机制，研究解决本行政区域内城市公共交通管理中的重大问题。 -/
def norm_92abd2f60118_5 : Norm := ⟨"县级以上人民政府", "建立城市公共交通管理协调机制，研究解决本行政区域内城市公共交通管理中的重大问题", .require⟩
theorem cases_92abd2f60118_5 : Cases norm_92abd2f60118_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　任何单位和个人不得毁坏城市公共交通设施或者擅自占用、移动、拆除城市公共交通设施。 -/
def norm_92abd2f60118_11 : Norm := ⟨"任何单位和个人", "毁坏城市公共交通设施或者擅自占用、移动、拆除城市公共交通设施", .forbid⟩
theorem cases_92abd2f60118_11 : Cases norm_92abd2f60118_11 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　客运管理机构应当按照城市公共交通经营许可方案（以下简称经营许可方案）实施经营许可。 -/
def norm_92abd2f60118_20 : Norm := ⟨"客运管理机构", "按照城市公共交通经营许可方案（以下简称经营许可方案）实施经营许可", .require⟩
theorem cases_92abd2f60118_20 : Cases norm_92abd2f60118_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　省人民政府交通运输主管部门应当制定城市公共交通服务质量信誉考核办法。 -/
def norm_92abd2f60118_25 : Norm := ⟨"省人民政府交通运输主管部门", "制定城市公共交通服务质量信誉考核办法", .require⟩
theorem cases_92abd2f60118_25 : Cases norm_92abd2f60118_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当组织有关部门定期对公共汽车客运运营成本进行审核，并将审核结果作为制定、调整票价或者补贴的主要依据。 -/
def norm_92abd2f60118_36 : Norm := ⟨"县级以上人民政府", "组织有关部门定期对公共汽车客运运营成本进行审核，并将审核结果作为制定、调整票价或者补贴的主要依据", .require⟩
theorem cases_92abd2f60118_36 : Cases norm_92abd2f60118_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　上级人民政府应当将下级人民政府优先发展公共汽车客运的政策措施、补贴、补偿及管理工作纳入考核内容。 -/
def norm_92abd2f60118_44 : Norm := ⟨"上级人民政府", "将下级人民政府优先发展公共汽车客运的政策措施、补贴、补偿及管理工作纳入考核内容", .require⟩
theorem cases_92abd2f60118_44 : Cases norm_92abd2f60118_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　上级客运管理机构应当对下级客运管理机构的管理活动进行监督检查，及时纠正下级客运管理机构违法、不适当和不作为的行为，并依法报请有关部门追究相关人员的责任。 -/
def norm_92abd2f60118_45 : Norm := ⟨"上级客运管理机构", "对下级客运管理机构的管理活动进行监督检查，及时纠正下级客运管理机构违法、不适当和不作为的行为，并依法报请有关部门追究相关人员的责任", .require⟩
theorem cases_92abd2f60118_45 : Cases norm_92abd2f60118_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　客运管理机构应当公开办事制度，建立举报和投诉制度，公开举报和投诉电话、通讯地址、电子邮箱等，接受社会监督。 -/
def norm_92abd2f60118_46 : Norm := ⟨"客运管理机构", "公开办事制度，建立举报和投诉制度，公开举报和投诉电话、通讯地址、电子邮箱等，接受社会监督", .require⟩
theorem cases_92abd2f60118_46 : Cases norm_92abd2f60118_46 .aligned .opposed := obligation _ _

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
-/
/- 原文节选　第十八条　居民选举委员会应当及时公布确定的居民委员会主任、副主任、委员的职数，分职位的候选人名额。 -/
def norm_4b702b7d787b_18 : Norm := ⟨"居民选举委员会", "及时公布确定的居民委员会主任、副主任、委员的职数，分职位的候选人名额", .require⟩
theorem cases_4b702b7d787b_18 : Cases norm_4b702b7d787b_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　居民选举委员会应当在投票选举前组织候选人与居民见面，由候选人介绍履行职责的设想，回答居民提出的问题。 -/
def norm_4b702b7d787b_20 : Norm := ⟨"居民选举委员会", "在投票选举前组织候选人与居民见面，由候选人介绍履行职责的设想，回答居民提出的问题", .require⟩
theorem cases_4b702b7d787b_20 : Cases norm_4b702b7d787b_20 .aligned .opposed := obligation _ _

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
-/
/- 原文节选　第四条　各级人民政府应当将城市市容和环境卫生事业纳入国民经济和社会发展计划，建立健全多元化投入机制，完善城市市容和环境卫生设施，提供城市市容和环境卫生公共服务。 -/
def norm_6e072db017af_4 : Norm := ⟨"各级人民政府", "将城市市容和环境卫生事业纳入国民经济和社会发展计划，建立健全多元化投入机制，完善城市市容和环境卫生设施，提供城市市容和环境卫生公共服务", .require⟩
theorem cases_6e072db017af_4 : Cases norm_6e072db017af_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府城市市容和环境卫生行政部门应当根据城市总体规划，编制市容环境卫生专业规划，报同级人民政府批准实施。 -/
def norm_6e072db017af_5 : Norm := ⟨"县级以上人民政府城市市容和环境卫生行政部门", "根据城市总体规划，编制市容环境卫生专业规划，报同级人民政府批准实施", .require⟩
theorem cases_6e072db017af_5 : Cases norm_6e072db017af_5 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　城市人民政府应当根据城市环境卫生需要，建设或者鼓励单位和个人投资建设环境卫生设施，并依法保障投资者的合法权益。 -/
def norm_6e072db017af_36 : Norm := ⟨"城市人民政府", "根据城市环境卫生需要，建设或者鼓励单位和个人投资建设环境卫生设施，并依法保障投资者的合法权益", .require⟩
theorem cases_6e072db017af_36 : Cases norm_6e072db017af_36 .aligned .opposed := obligation _ _

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
-/
/- 原文节选　第五条　房地产主管部门应当建立健全房地产市场信息系统，定期公布房地产市场相关信息和房地产企业诚信经营情况。 -/
def norm_ccc6e08697fc_5 : Norm := ⟨"房地产主管部门", "建立健全房地产市场信息系统，定期公布房地产市场相关信息和房地产企业诚信经营情况", .require⟩
theorem cases_ccc6e08697fc_5 : Cases norm_ccc6e08697fc_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　房地产主管部门应当建立健全房地产开发经营监督管理机制，向社会公布举报投诉方式，受理举报投诉，依法查处房地产开发经营活动中的违法行为，保障当事人的合法权益。 -/
def norm_ccc6e08697fc_6 : Norm := ⟨"房地产主管部门", "建立健全房地产开发经营监督管理机制，向社会公布举报投诉方式，受理举报投诉，依法查处房地产开发经营活动中的违法行为，保障当事人的合法权益", .require⟩
theorem cases_ccc6e08697fc_6 : Cases norm_ccc6e08697fc_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　房地产开发企业应当如实填写房地产开发项目手册，按照规定报项目所在地房地产主管部门备案。 -/
def norm_ccc6e08697fc_22 : Norm := ⟨"房地产开发企业", "如实填写房地产开发项目手册，按照规定报项目所在地房地产主管部门备案", .require⟩
theorem cases_ccc6e08697fc_22 : Cases norm_ccc6e08697fc_22 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　房地产主管部门应当将房地产经纪机构或者其分支机构的名称、住所、法定代表人或者负责人、注册资本、房地产经纪人员等备案信息向社会公告。 -/
def norm_ccc6e08697fc_47 : Norm := ⟨"房地产主管部门", "将房地产经纪机构或者其分支机构的名称、住所、法定代表人或者负责人、注册资本、房地产经纪人员等备案信息向社会公告", .require⟩
theorem cases_ccc6e08697fc_47 : Cases norm_ccc6e08697fc_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　县级以上人民政府房地产主管部门应当加强对本行政区域内房地产经纪活动的监督检查。 -/
def norm_ccc6e08697fc_55 : Norm := ⟨"县级以上人民政府房地产主管部门", "加强对本行政区域内房地产经纪活动的监督检查", .require⟩
theorem cases_ccc6e08697fc_55 : Cases norm_ccc6e08697fc_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　县级以上人民政府房地产主管部门应当建立房地产经纪人员和房地产经纪机构信用档案，并向社会公开。 -/
def norm_ccc6e08697fc_56 : Norm := ⟨"县级以上人民政府房地产主管部门", "建立房地产经纪人员和房地产经纪机构信用档案，并向社会公开", .require⟩
theorem cases_ccc6e08697fc_56 : Cases norm_ccc6e08697fc_56 .aligned .opposed := obligation _ _

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
-/
/- 原文节选　第四条　县级以上人民政府应当加强对燃气工作的领导，将燃气工作纳入国民经济和社会发展规划，并建立相关部门参与的燃气管理协调机制。 -/
def norm_fd9490a6d090_4 : Norm := ⟨"县级以上人民政府", "加强对燃气工作的领导，将燃气工作纳入国民经济和社会发展规划，并建立相关部门参与的燃气管理协调机制", .require⟩
theorem cases_fd9490a6d090_4 : Cases norm_fd9490a6d090_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当加大对燃气设施建设的投入，鼓励、支持各类资本参与投资建设统一规划的燃气基础设施。 -/
def norm_fd9490a6d090_7 : Norm := ⟨"县级以上人民政府", "加大对燃气设施建设的投入，鼓励、支持各类资本参与投资建设统一规划的燃气基础设施", .require⟩
theorem cases_fd9490a6d090_7 : Cases norm_fd9490a6d090_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府燃气管理部门应当会同有关部门编制本行政区域的城镇燃气发展规划，报本级人民政府批准后组织实施，并报上一级人民政府燃气管理部门备案。 -/
def norm_fd9490a6d090_8 : Norm := ⟨"县级以上人民政府燃气管理部门", "会同有关部门编制本行政区域的城镇燃气发展规划，报本级人民政府批准后组织实施，并报上一级人民政府燃气管理部门备案", .require⟩
theorem cases_fd9490a6d090_8 : Cases norm_fd9490a6d090_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　燃气经营者应当在燃气经营许可证载明的经营类别和经营区域内从事经营活动。 -/
def norm_fd9490a6d090_15 : Norm := ⟨"燃气经营者", "在燃气经营许可证载明的经营类别和经营区域内从事经营活动", .require⟩
theorem cases_fd9490a6d090_15 : Cases norm_fd9490a6d090_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　燃气经营者应当向燃气用户持续、稳定、安全供应符合国家质量标准的燃气，指导燃气用户安全用气、节约用气。 -/
def norm_fd9490a6d090_17 : Norm := ⟨"燃气经营者", "向燃气用户持续、稳定、安全供应符合国家质量标准的燃气，指导燃气用户安全用气、节约用气", .require⟩
theorem cases_fd9490a6d090_17 : Cases norm_fd9490a6d090_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　燃气经营者应当依据国家、行业服务标准，制定服务规程，公布服务标准，并履行服务承诺。 -/
def norm_fd9490a6d090_23 : Norm := ⟨"燃气经营者", "依据国家、行业服务标准，制定服务规程，公布服务标准，并履行服务承诺", .require⟩
theorem cases_fd9490a6d090_23 : Cases norm_fd9490a6d090_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　燃气行业协会应当加强行业自律管理，维护燃气经营者和燃气用户的合法权益，督促燃气经营者守法经营、诚实守信，促进行业提高服务质量和安全技术水平。 -/
def norm_fd9490a6d090_25 : Norm := ⟨"燃气行业协会", "加强行业自律管理，维护燃气经营者和燃气用户的合法权益，督促燃气经营者守法经营、诚实守信，促进行业提高服务质量和安全技术水平", .require⟩
theorem cases_fd9490a6d090_25 : Cases norm_fd9490a6d090_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　管道燃气经营者应当严格执行国家和本省管道燃气价格政策。 -/
def norm_fd9490a6d090_29 : Norm := ⟨"管道燃气经营者", "严格执行国家和本省管道燃气价格政策", .require⟩
theorem cases_fd9490a6d090_29 : Cases norm_fd9490a6d090_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当加强对燃气安全工作的领导，及时协调、解决燃气安全生产监督管理中存在的重大问题。 -/
def norm_fd9490a6d090_32 : Norm := ⟨"县级以上人民政府", "加强对燃气安全工作的领导，及时协调、解决燃气安全生产监督管理中存在的重大问题", .require⟩
theorem cases_fd9490a6d090_32 : Cases norm_fd9490a6d090_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　燃气经营者应当在燃气设施所在地设置明显的安全警示标志，定期巡检，按照标准配备消防设施，并定期检修、更新燃气设施和消防设施，排除事故隐患。 -/
def norm_fd9490a6d090_34 : Norm := ⟨"燃气经营者", "在燃气设施所在地设置明显的安全警示标志，定期巡检，按照标准配备消防设施，并定期检修、更新燃气设施和消防设施，排除事故隐患", .require⟩
theorem cases_fd9490a6d090_34 : Cases norm_fd9490a6d090_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级人民政府燃气管理部门应当会同城乡规划等有关部门按照国家有关标准和规定划定燃气设施保护范围，并向社会公布。 -/
def norm_fd9490a6d090_38 : Norm := ⟨"县级人民政府燃气管理部门", "会同城乡规划等有关部门按照国家有关标准和规定划定燃气设施保护范围，并向社会公布", .require⟩
theorem cases_fd9490a6d090_38 : Cases norm_fd9490a6d090_38 .aligned .opposed := obligation _ _

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
-/
/- 原文节选　第四条　各级人民政府应当将基本农田保护工作纳入国民经济和社会发展计划，作为本级人民政府目标管理和政府领导任期责任制的重要内容，并逐级签订基本农田保护责任书，由上一级人民政府监督实施。 -/
def norm_a5f4787c5811_4 : Norm := ⟨"各级人民政府", "将基本农田保护工作纳入国民经济和社会发展计划，作为本级人民政府目标管理和政府领导任期责任制的重要内容，并逐级签订基本农田保护责任书，由上一级人民政府监督实施", .require⟩
theorem cases_a5f4787c5811_4 : Cases norm_a5f4787c5811_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府应当制定特殊政策，引导、鼓励农业生产经营组织和个人增加对基本农田开发、复垦、整治的投入。 -/
def norm_a5f4787c5811_20 : Norm := ⟨"各级人民政府", "制定特殊政策，引导、鼓励农业生产经营组织和个人增加对基本农田开发、复垦、整治的投入", .require⟩
theorem cases_a5f4787c5811_20 : Cases norm_a5f4787c5811_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级人民政府应当制定基本农田保护区耕地地力分等定级办法、地力补偿和肥力保养制度。 -/
def norm_a5f4787c5811_22 : Norm := ⟨"县级人民政府", "制定基本农田保护区耕地地力分等定级办法、地力补偿和肥力保养制度", .require⟩
theorem cases_a5f4787c5811_22 : Cases norm_a5f4787c5811_22 .aligned .opposed := obligation _ _

/- 《贵州省夜郎湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aeda6ff15b5
-/
/- 原文节选　第十七条　县级以上人民政府应当加强夜郎湖水资源环境的保护工作，协调解决有关问题，跨行政区域难以解决的问题报上级人民政府处理。 -/
def norm_af61c35e1ea6_17 : Norm := ⟨"县级以上人民政府", "加强夜郎湖水资源环境的保护工作，协调解决有关问题，跨行政区域难以解决的问题报上级人民政府处理", .require⟩
theorem cases_af61c35e1ea6_17 : Cases norm_af61c35e1ea6_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　有关的县级以上人民政府生态环境主管部门应当建立水资源环境监测制度，对饮用水源保护区和准保护区内水体及入湖河流与夜郎湖交汇界面水体的水质进行监测。 -/
def norm_af61c35e1ea6_21 : Norm := ⟨"有关的县级以上人民政府生态环境主管部门", "建立水资源环境监测制度，对饮用水源保护区和准保护区内水体及入湖河流与夜郎湖交汇界面水体的水质进行监测", .require⟩
theorem cases_af61c35e1ea6_21 : Cases norm_af61c35e1ea6_21 .aligned .opposed := obligation _ _

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
-/
/- 原文节选　第十条　各级人民政府应当保障扶贫对象在扶贫开发活动中的发展权、选择权、参与权、知情权和监督权。 -/
def norm_fbfe4831ebdb_10 : Norm := ⟨"各级人民政府", "保障扶贫对象在扶贫开发活动中的发展权、选择权、参与权、知情权和监督权", .require⟩
theorem cases_fbfe4831ebdb_10 : Cases norm_fbfe4831ebdb_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当组织开展扶贫政策、法律法规的宣讲和解读，宣传报道先进典型，营造全社会关注扶贫、支持扶贫、参与扶贫的良好氛围。 -/
def norm_fbfe4831ebdb_11 : Norm := ⟨"各级人民政府", "组织开展扶贫政策、法律法规的宣讲和解读，宣传报道先进典型，营造全社会关注扶贫、支持扶贫、参与扶贫的良好氛围", .require⟩
theorem cases_fbfe4831ebdb_11 : Cases norm_fbfe4831ebdb_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当将扶贫对象纳入精准扶贫建档立卡信息系统。 -/
def norm_fbfe4831ebdb_14 : Norm := ⟨"县级以上人民政府", "将扶贫对象纳入精准扶贫建档立卡信息系统", .require⟩
theorem cases_fbfe4831ebdb_14 : Cases norm_fbfe4831ebdb_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当制定本行政区域脱贫攻坚规划，作为国民经济和社会发展规划的重要组成部分，与本级城乡规划、土地利用规划、产业发展规划、环境保护规划等相互衔接，并组织实施。 -/
def norm_fbfe4831ebdb_18 : Norm := ⟨"县级以上人民政府", "制定本行政区域脱贫攻坚规划，作为国民经济和社会发展规划的重要组成部分，与本级城乡规划、土地利用规划、产业发展规划、环境保护规划等相互衔接，并组织实施", .require⟩
theorem cases_fbfe4831ebdb_18 : Cases norm_fbfe4831ebdb_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级扶贫开发部门应当根据本级人民政府制定的脱贫攻坚规划，拟定年度脱贫攻坚实施方案，报本级人民政府批准后实施。 -/
def norm_fbfe4831ebdb_19 : Norm := ⟨"县级扶贫开发部门", "根据本级人民政府制定的脱贫攻坚规划，拟定年度脱贫攻坚实施方案，报本级人民政府批准后实施", .require⟩
theorem cases_fbfe4831ebdb_19 : Cases norm_fbfe4831ebdb_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府及其有关部门应当加强贫困地区道路、农村能源、农田水利、农业气象、危房改造、安全饮水、电力、广播电视、通信网络等基础设施建设，改善贫困地区生产生活条件。 -/
def norm_fbfe4831ebdb_20 : Norm := ⟨"县级以上人民政府及其有关部门", "加强贫困地区道路、农村能源、农田水利、农业气象、危房改造、安全饮水、电力、广播电视、通信网络等基础设施建设，改善贫困地区生产生活条件", .require⟩
theorem cases_fbfe4831ebdb_20 : Cases norm_fbfe4831ebdb_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级人民政府及有关部门应当加快县域经济发展，推进农业结构调整，培植壮大优势产业、现代山地特色高效农业、农林产品精深加工等，促进贫困地区农业生产增效、农民生活增收、农村生态增值。 -/
def norm_fbfe4831ebdb_21 : Norm := ⟨"各级人民政府及有关部门", "加快县域经济发展，推进农业结构调整，培植壮大优势产业、现代山地特色高效农业、农林产品精深加工等，促进贫困地区农业生产增效、农民生活增收、农村生态增值", .require⟩
theorem cases_fbfe4831ebdb_21 : Cases norm_fbfe4831ebdb_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府及有关部门应当把美丽乡村建设和发展乡村旅游、山地旅游作为精准扶贫的重要途径，推动乡村旅游全域化、特色化、精品化发展，带动贫困人口创业就业，增加贫困人口资产、劳动等权益性收益，实现脱贫致富。 -/
def norm_fbfe4831ebdb_22 : Norm := ⟨"各级人民政府及有关部门", "把美丽乡村建设和发展乡村旅游、山地旅游作为精准扶贫的重要途径，推动乡村旅游全域化、特色化、精品化发展，带动贫困人口创业就业，增加贫困人口资产、劳动等权益性收益，实现脱贫致富", .require⟩
theorem cases_fbfe4831ebdb_22 : Cases norm_fbfe4831ebdb_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府及其有关部门应当加强贫困地区生态建设和环境保护，建立健全生态补偿机制，增加重点生态功能区转移支付。 -/
def norm_fbfe4831ebdb_27 : Norm := ⟨"县级以上人民政府及其有关部门", "加强贫困地区生态建设和环境保护，建立健全生态补偿机制，增加重点生态功能区转移支付", .require⟩
theorem cases_fbfe4831ebdb_27 : Cases norm_fbfe4831ebdb_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府及其有关部门应当保障农村贫困人口享有基本医疗卫生服务，实施健康扶贫工程，防止因病返贫、因病致贫。 -/
def norm_fbfe4831ebdb_29 : Norm := ⟨"县级以上人民政府及其有关部门", "保障农村贫困人口享有基本医疗卫生服务，实施健康扶贫工程，防止因病返贫、因病致贫", .require⟩
theorem cases_fbfe4831ebdb_29 : Cases norm_fbfe4831ebdb_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府及其有关部门应当加强贫困地区图书馆、文化馆、体育活动中心等农村文化和体育设施的建设，实施文化、体育扶贫工程。 -/
def norm_fbfe4831ebdb_31 : Norm := ⟨"县级以上人民政府及其有关部门", "加强贫困地区图书馆、文化馆、体育活动中心等农村文化和体育设施的建设，实施文化、体育扶贫工程", .require⟩
theorem cases_fbfe4831ebdb_31 : Cases norm_fbfe4831ebdb_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府及其有关部门应当积极争取对口帮扶城市对本省贫困地区和贫困人口的精准帮扶，加强与对口帮扶城市在产业合作、人才交流、劳务协作、园区共建、教育卫生、文化旅游、新农村建设等领域的交流合作。 -/
def norm_fbfe4831ebdb_35 : Norm := ⟨"县级以上人民政府及其有关部门", "积极争取对口帮扶城市对本省贫困地区和贫困人口的精准帮扶，加强与对口帮扶城市在产业合作、人才交流、劳务协作、园区共建、教育卫生、文化旅游、新农村建设等领域的交流合作", .require⟩
theorem cases_fbfe4831ebdb_35 : Cases norm_fbfe4831ebdb_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当建立扶贫工作人才库，积极推进金融、农业林业技术、教育、卫生、科技、文化等专业技术人才到贫困地区从事扶贫工作。 -/
def norm_fbfe4831ebdb_41 : Norm := ⟨"县级以上人民政府", "建立扶贫工作人才库，积极推进金融、农业林业技术、教育、卫生、科技、文化等专业技术人才到贫困地区从事扶贫工作", .require⟩
theorem cases_fbfe4831ebdb_41 : Cases norm_fbfe4831ebdb_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府及其有关部门应当加强反贫困领域的国际交流与合作，积极引进项目、资金和技术等，开展扶贫开发项目合作。 -/
def norm_fbfe4831ebdb_42 : Norm := ⟨"县级以上人民政府及其有关部门", "加强反贫困领域的国际交流与合作，积极引进项目、资金和技术等，开展扶贫开发项目合作", .require⟩
theorem cases_fbfe4831ebdb_42 : Cases norm_fbfe4831ebdb_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　各级人民政府应当建立健全定点扶贫、对口扶贫等社会参与帮扶定期沟通、协调和联络机制，协调解决相关问题。 -/
def norm_fbfe4831ebdb_45 : Norm := ⟨"各级人民政府", "建立健全定点扶贫、对口扶贫等社会参与帮扶定期沟通、协调和联络机制，协调解决相关问题", .require⟩
theorem cases_fbfe4831ebdb_45 : Cases norm_fbfe4831ebdb_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　各级人民政府应当采取措施提高社会参与扶贫资源配置和使用效率，通过社会扶贫援助方和求助方信息发布与互动救助网络平台，及时发布供求信息，推动社会扶贫资源供给与扶贫需求有效衔接，实现援助人对求助人精准帮扶。 -/
def norm_fbfe4831ebdb_46 : Norm := ⟨"各级人民政府", "采取措施提高社会参与扶贫资源配置和使用效率，通过社会扶贫援助方和求助方信息发布与互动救助网络平台，及时发布供求信息，推动社会扶贫资源供给与扶贫需求有效衔接，实现援助人对求助人精准帮扶", .require⟩
theorem cases_fbfe4831ebdb_46 : Cases norm_fbfe4831ebdb_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级人民政府应当根据本行政区域发展情况与脱贫攻坚规划，建立完善扶贫项目库，并按照规定程序报扶贫项目管理部门备案。 -/
def norm_fbfe4831ebdb_49 : Norm := ⟨"县级人民政府", "根据本行政区域发展情况与脱贫攻坚规划，建立完善扶贫项目库，并按照规定程序报扶贫项目管理部门备案", .require⟩
theorem cases_fbfe4831ebdb_49 : Cases norm_fbfe4831ebdb_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　扶贫项目管理部门应当指导项目实施单位实施扶贫项目，并组织有关部门或者委托有相应资质的第三方对竣工项目进行验收。 -/
def norm_fbfe4831ebdb_55 : Norm := ⟨"扶贫项目管理部门", "指导项目实施单位实施扶贫项目，并组织有关部门或者委托有相应资质的第三方对竣工项目进行验收", .require⟩
theorem cases_fbfe4831ebdb_55 : Cases norm_fbfe4831ebdb_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　县级以上人民政府应当在本级财政预算中安排一定规模的财政专项扶贫资金，并建立与脱贫攻坚任务相适应的财政专项扶贫资金投入增长机制。 -/
def norm_fbfe4831ebdb_57 : Norm := ⟨"县级以上人民政府", "在本级财政预算中安排一定规模的财政专项扶贫资金，并建立与脱贫攻坚任务相适应的财政专项扶贫资金投入增长机制", .require⟩
theorem cases_fbfe4831ebdb_57 : Cases norm_fbfe4831ebdb_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　各级财政部门应当设立财政专项扶贫资金专户，做到专账核算、封闭运行、专款专用。 -/
def norm_fbfe4831ebdb_59 : Norm := ⟨"各级财政部门", "设立财政专项扶贫资金专户，做到专账核算、封闭运行、专款专用", .require⟩
theorem cases_fbfe4831ebdb_59 : Cases norm_fbfe4831ebdb_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　财政部门应当对财政专项扶贫资金的拨付、使用、报账和管理实行全程监控。 -/
def norm_fbfe4831ebdb_62 : Norm := ⟨"财政部门", "对财政专项扶贫资金的拨付、使用、报账和管理实行全程监控", .require⟩
theorem cases_fbfe4831ebdb_62 : Cases norm_fbfe4831ebdb_62 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　省人民政府应当建立健全全省统一的精准扶贫大数据管理平台，为本省扶贫工作提供信息技术支撑，实现各级各部门数据交换、联通与共享，推动扶贫工作动态化、数字化、常态化精准管理。 -/
def norm_fbfe4831ebdb_66 : Norm := ⟨"省人民政府", "建立健全全省统一的精准扶贫大数据管理平台，为本省扶贫工作提供信息技术支撑，实现各级各部门数据交换、联通与共享，推动扶贫工作动态化、数字化、常态化精准管理", .require⟩
theorem cases_fbfe4831ebdb_66 : Cases norm_fbfe4831ebdb_66 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　各级人民政府应当将农村扶贫与农村基层组织建设相结合，加强对贫困村村民委员会的建设和指导，帮助建立和发展村级集体经济组织，建立健全章程、财务会计和收益分配等制度，增强其带领村民自力更生、脱贫致富的发展能力。 -/
def norm_fbfe4831ebdb_67 : Norm := ⟨"各级人民政府", "将农村扶贫与农村基层组织建设相结合，加强对贫困村村民委员会的建设和指导，帮助建立和发展村级集体经济组织，建立健全章程、财务会计和收益分配等制度，增强其带领村民自力更生、脱贫致富的发展能力", .require⟩
theorem cases_fbfe4831ebdb_67 : Cases norm_fbfe4831ebdb_67 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　县级以上人民政府及其有关部门应当对扶贫项目的建设用地给予优先保障，新增用地计划指标优先满足扶贫项目建设用地需求。 -/
def norm_fbfe4831ebdb_68 : Norm := ⟨"县级以上人民政府及其有关部门", "对扶贫项目的建设用地给予优先保障，新增用地计划指标优先满足扶贫项目建设用地需求", .require⟩
theorem cases_fbfe4831ebdb_68 : Cases norm_fbfe4831ebdb_68 .aligned .opposed := obligation _ _

/- 原文节选　第六十九条　县级以上人民政府及其有关部门应当加强扶贫诚信体系建设，建立和完善项目管理、资金使用等扶贫脱贫全过程诚信记录及违法信息归集、共享和公开机制，实行守信激励和失信惩戒。 -/
def norm_fbfe4831ebdb_69 : Norm := ⟨"县级以上人民政府及其有关部门", "加强扶贫诚信体系建设，建立和完善项目管理、资金使用等扶贫脱贫全过程诚信记录及违法信息归集、共享和公开机制，实行守信激励和失信惩戒", .require⟩
theorem cases_fbfe4831ebdb_69 : Cases norm_fbfe4831ebdb_69 .aligned .opposed := obligation _ _

/- 原文节选　第七十三条　县级以上人民政府统计部门和扶贫开发部门应当建立扶贫开发监测、统计体系，加强对贫困状况、变化趋势、资金使用和扶贫成效的监测评估，联合发布贫困地区扶贫情况，准确反映贫困状况和贫困人口变化趋势。 -/
def norm_fbfe4831ebdb_73 : Norm := ⟨"县级以上人民政府统计部门和扶贫开发部门", "建立扶贫开发监测、统计体系，加强对贫困状况、变化趋势、资金使用和扶贫成效的监测评估，联合发布贫困地区扶贫情况，准确反映贫困状况和贫困人口变化趋势", .require⟩
theorem cases_fbfe4831ebdb_73 : Cases norm_fbfe4831ebdb_73 .aligned .opposed := obligation _ _

/- 原文节选　第七十六条　县级以上人民政府应当建立健全扶贫开发考核机制，优化细化扶贫成效考核指标，实行分级考核、排名公示和结果通报制度，将扶贫政策落实情况及目标任务完成情况作为各级人民政府和有关部门及其主要负责人考核评价的重要内容。 -/
def norm_fbfe4831ebdb_76 : Norm := ⟨"县级以上人民政府", "建立健全扶贫开发考核机制，优化细化扶贫成效考核指标，实行分级考核、排名公示和结果通报制度，将扶贫政策落实情况及目标任务完成情况作为各级人民政府和有关部门及其主要负责人考核评价的重要内容", .require⟩
theorem cases_fbfe4831ebdb_76 : Cases norm_fbfe4831ebdb_76 .aligned .opposed := obligation _ _

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
-/
/- 原文节选　第八条　县级以上人民政府及有关部门应当加强大数据发展应用宣传教育，提高全社会大数据发展应用意识和能力。 -/
def norm_825fbb2010b8_8 : Norm := ⟨"县级以上人民政府及有关部门", "加强大数据发展应用宣传教育，提高全社会大数据发展应用意识和能力", .require⟩
theorem cases_825fbb2010b8_8 : Cases norm_825fbb2010b8_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府有关部门应当推动数据中心绿色低碳发展，建立数据中心绿电供给机制，支持采用新型节能技术和绿色建筑技术、利用本地气候和地形地貌等方式降低数据中心能耗。 -/
def norm_825fbb2010b8_10 : Norm := ⟨"省人民政府有关部门", "推动数据中心绿色低碳发展，建立数据中心绿电供给机制，支持采用新型节能技术和绿色建筑技术、利用本地气候和地形地貌等方式降低数据中心能耗", .require⟩
theorem cases_825fbb2010b8_10 : Cases norm_825fbb2010b8_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　通信管理部门应当统筹推进算力网络建设，推动高速直连网建设。 -/
def norm_825fbb2010b8_12 : Norm := ⟨"通信管理部门", "统筹推进算力网络建设，推动高速直连网建设", .require⟩
theorem cases_825fbb2010b8_12 : Cases norm_825fbb2010b8_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省人民政府数据主管部门应当强化算力品牌打造和宣传推介，加强与其他全国一体化算力网络国家枢纽节点及其他省（自治区、直辖市）的算力供需对接和协同联动，制定政策措施降低用算成本。 -/
def norm_825fbb2010b8_13 : Norm := ⟨"省人民政府数据主管部门", "强化算力品牌打造和宣传推介，加强与其他全国一体化算力网络国家枢纽节点及其他省（自治区、直辖市）的算力供需对接和协同联动，制定政策措施降低用算成本", .require⟩
theorem cases_825fbb2010b8_13 : Cases norm_825fbb2010b8_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省人民政府数据主管部门应当加强数据统筹管理，按照国家和省的有关规定制定数据分类分级基本规则，建立数据资源目录编制规范。 -/
def norm_825fbb2010b8_14 : Norm := ⟨"省人民政府数据主管部门", "加强数据统筹管理，按照国家和省的有关规定制定数据分类分级基本规则，建立数据资源目录编制规范", .require⟩
theorem cases_825fbb2010b8_14 : Cases norm_825fbb2010b8_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府及有关部门应当按照有关要求，制定公共数据共享开放和开发利用的措施，在维护国家数据安全、保护个人信息和商业秘密前提下，依法依规共享开放和开发利用公共数据，推动公共数据价值释放。 -/
def norm_825fbb2010b8_16 : Norm := ⟨"县级以上人民政府及有关部门", "按照有关要求，制定公共数据共享开放和开发利用的措施，在维护国家数据安全、保护个人信息和商业秘密前提下，依法依规共享开放和开发利用公共数据，推动公共数据价值释放", .require⟩
theorem cases_825fbb2010b8_16 : Cases norm_825fbb2010b8_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府数据主管部门应当会同有关部门推进数据基础设施建设，面向社会提供数据采集、汇聚、传输、加工、流通、利用、运营、安全服务等。 -/
def norm_825fbb2010b8_17 : Norm := ⟨"县级以上人民政府数据主管部门", "会同有关部门推进数据基础设施建设，面向社会提供数据采集、汇聚、传输、加工、流通、利用、运营、安全服务等", .require⟩
theorem cases_825fbb2010b8_17 : Cases norm_825fbb2010b8_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省人民政府数据主管部门应当建立健全培育数据市场的政策措施，完善数据流通交易规则，指导、推动数据市场建设。 -/
def norm_825fbb2010b8_20 : Norm := ⟨"省人民政府数据主管部门", "建立健全培育数据市场的政策措施，完善数据流通交易规则，指导、推动数据市场建设", .require⟩
theorem cases_825fbb2010b8_20 : Cases norm_825fbb2010b8_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府及有关部门应当推动数智技术在经济调节、市场监管、社会治理、公共服务、生态环境保护等领域中的创新应用，构建面向政府治理、企业服务、个人服务的数智化应用体系，推动治理流程优化、模式创新，提升数智化治理能力。 -/
def norm_825fbb2010b8_21 : Norm := ⟨"县级以上人民政府及有关部门", "推动数智技术在经济调节、市场监管、社会治理、公共服务、生态环境保护等领域中的创新应用，构建面向政府治理、企业服务、个人服务的数智化应用体系，推动治理流程优化、模式创新，提升数智化治理能力", .require⟩
theorem cases_825fbb2010b8_21 : Cases norm_825fbb2010b8_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　省人民政府及有关部门应当加强政务办公一网协同建设，提升跨部门业务协同联动智能化水平。 -/
def norm_825fbb2010b8_22 : Norm := ⟨"省人民政府及有关部门", "加强政务办公一网协同建设，提升跨部门业务协同联动智能化水平", .require⟩
theorem cases_825fbb2010b8_22 : Cases norm_825fbb2010b8_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府及有关部门应当加强政务服务一网通办建设，推动政务服务办件数据共享和流程再造，增强服务的便捷性。 -/
def norm_825fbb2010b8_23 : Norm := ⟨"县级以上人民政府及有关部门", "加强政务服务一网通办建设，推动政务服务办件数据共享和流程再造，增强服务的便捷性", .require⟩
theorem cases_825fbb2010b8_23 : Cases norm_825fbb2010b8_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当推动城市公共服务一网通享，加快推进智慧教育、智慧医疗、智慧交通、智慧养老、智慧文旅等建设，促进数字公共服务普惠化，普及数字生活智能化。 -/
def norm_825fbb2010b8_25 : Norm := ⟨"县级以上人民政府", "推动城市公共服务一网通享，加快推进智慧教育、智慧医疗、智慧交通、智慧养老、智慧文旅等建设，促进数字公共服务普惠化，普及数字生活智能化", .require⟩
theorem cases_825fbb2010b8_25 : Cases norm_825fbb2010b8_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府及有关部门应当推动大数据和文化融合，加强公共数字文化资源建设，丰富优质数字文化产品供给，提升数字文化服务能力。 -/
def norm_825fbb2010b8_26 : Norm := ⟨"县级以上人民政府及有关部门", "推动大数据和文化融合，加强公共数字文化资源建设，丰富优质数字文化产品供给，提升数字文化服务能力", .require⟩
theorem cases_825fbb2010b8_26 : Cases norm_825fbb2010b8_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府及有关部门应当推动数字生态文明建设，优化完善生态环境监测网络和智能监管体系，提升生态环境智慧治理能力。 -/
def norm_825fbb2010b8_27 : Norm := ⟨"县级以上人民政府及有关部门", "推动数字生态文明建设，优化完善生态环境监测网络和智能监管体系，提升生态环境智慧治理能力", .require⟩
theorem cases_825fbb2010b8_27 : Cases norm_825fbb2010b8_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当促进实体经济和数字经济深度融合，建立数据主管部门统筹、行业主管部门主推的数字化转型推进机制，创新多元投入机制，促进传统产业数字化智能化转型。 -/
def norm_825fbb2010b8_28 : Norm := ⟨"县级以上人民政府", "促进实体经济和数字经济深度融合，建立数据主管部门统筹、行业主管部门主推的数字化转型推进机制，创新多元投入机制，促进传统产业数字化智能化转型", .require⟩
theorem cases_825fbb2010b8_28 : Cases norm_825fbb2010b8_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　省人民政府应当统筹布局、系统推进算力产业、数据产业、人工智能产业、电子信息产业等数字产业发展，强化数字产业园区和创新基地建设，培育数字产业集群，提升数字产业整体竞争力。 -/
def norm_825fbb2010b8_30 : Norm := ⟨"省人民政府", "统筹布局、系统推进算力产业、数据产业、人工智能产业、电子信息产业等数字产业发展，强化数字产业园区和创新基地建设，培育数字产业集群，提升数字产业整体竞争力", .require⟩
theorem cases_825fbb2010b8_30 : Cases norm_825fbb2010b8_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府及其有关部门应当按照国家规定，引导和支持数字产业龙头企业、高新技术企业，以及科技型中小企业和专精特新中小企业发展，培育多层次、递进式的数字产业企业梯队，形成以行业龙头为引领、大中小微企业协同发展格局。 -/
def norm_825fbb2010b8_35 : Norm := ⟨"县级以上人民政府及其有关部门", "按照国家规定，引导和支持数字产业龙头企业、高新技术企业，以及科技型中小企业和专精特新中小企业发展，培育多层次、递进式的数字产业企业梯队，形成以行业龙头为引领、大中小微企业协同发展格局", .require⟩
theorem cases_825fbb2010b8_35 : Cases norm_825fbb2010b8_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府及有关部门应当结合本行政区域大数据发展应用重点领域，明确大数据人才引进培养目标及措施，完善人才激励机制，将提高大数据发展应用能力纳入教育培训体系，积极引进、培养高层次人才，并为大数据人才开展教学科研和创业创新等活动创造条件。 -/
def norm_825fbb2010b8_38 : Norm := ⟨"县级以上人民政府及有关部门", "结合本行政区域大数据发展应用重点领域，明确大数据人才引进培养目标及措施，完善人才激励机制，将提高大数据发展应用能力纳入教育培训体系，积极引进、培养高层次人才，并为大数据人才开展教学科研和创业创新等活动创造条件", .require⟩
theorem cases_825fbb2010b8_38 : Cases norm_825fbb2010b8_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府应当支持大数据关键技术、解决方案、重点产品、配套服务、商业模式创新和应用研究，促进大数据技术创新，推动成果转化。 -/
def norm_825fbb2010b8_39 : Norm := ⟨"县级以上人民政府", "支持大数据关键技术、解决方案、重点产品、配套服务、商业模式创新和应用研究，促进大数据技术创新，推动成果转化", .require⟩
theorem cases_825fbb2010b8_39 : Cases norm_825fbb2010b8_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　省人民政府应当组织有关单位积极开展大数据发展应用相关标准研究，推动国家技术标准创新基地建设，建立完善大数据发展应用标准体系。 -/
def norm_825fbb2010b8_40 : Norm := ⟨"省人民政府", "组织有关单位积极开展大数据发展应用相关标准研究，推动国家技术标准创新基地建设，建立完善大数据发展应用标准体系", .require⟩
theorem cases_825fbb2010b8_40 : Cases norm_825fbb2010b8_40 .aligned .opposed := obligation _ _

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
-/
/- 原文节选　第九条　县级以上人民政府应当建立大数据安全保障工作领导协调机制和责任机制，协调和指导本行政区域内大数据安全保障有关事项。 -/
def norm_a29264758ec6_9 : Norm := ⟨"县级以上人民政府", "建立大数据安全保障工作领导协调机制和责任机制，协调和指导本行政区域内大数据安全保障有关事项", .require⟩
theorem cases_a29264758ec6_9 : Cases norm_a29264758ec6_9 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　省人民政府应当建立统一的大数据安全监管平台，负责大数据安全信息收集、分析评估和通报，监测大数据安全状况，发布大数据安全监测预警信息，统筹协调大数据安全事件处置。 -/
def norm_a29264758ec6_32 : Norm := ⟨"省人民政府", "建立统一的大数据安全监管平台，负责大数据安全信息收集、分析评估和通报，监测大数据安全状况，发布大数据安全监测预警信息，统筹协调大数据安全事件处置", .require⟩
theorem cases_a29264758ec6_32 : Cases norm_a29264758ec6_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上公安机关应当建立大数据安全日常监测制度，加强对大数据安全责任人履行安全职责情况的巡查、检查，指导、监督安全责任人建立安全管理制度，加强安全风险防范，落实安全保障责任。 -/
def norm_a29264758ec6_37 : Norm := ⟨"县级以上公安机关", "建立大数据安全日常监测制度，加强对大数据安全责任人履行安全职责情况的巡查、检查，指导、监督安全责任人建立安全管理制度，加强安全风险防范，落实安全保障责任", .require⟩
theorem cases_a29264758ec6_37 : Cases norm_a29264758ec6_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上社会信用管理部门应当建立大数据安全诚信档案，记录大数据安全责任人数据采集、管理、使用等信用信息，并按照有关规定纳入社会信用体系。 -/
def norm_a29264758ec6_41 : Norm := ⟨"县级以上社会信用管理部门", "建立大数据安全诚信档案，记录大数据安全责任人数据采集、管理、使用等信用信息，并按照有关规定纳入社会信用体系", .require⟩
theorem cases_a29264758ec6_41 : Cases norm_a29264758ec6_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　省人民政府应当支持大数据安全技术创新，推进大数据安全产业基地、园区和大数据安全城市建设，推动形成大数据安全产品研发、生产、应用的大数据安全产业链。 -/
def norm_a29264758ec6_42 : Norm := ⟨"省人民政府", "支持大数据安全技术创新，推进大数据安全产业基地、园区和大数据安全城市建设，推动形成大数据安全产品研发、生产、应用的大数据安全产业链", .require⟩
theorem cases_a29264758ec6_42 : Cases norm_a29264758ec6_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　省人民政府标准化部门应当会同有关部门制定并适时修订有关大数据安全以及大数据产品、服务和运行安全的地方标准，建立和完善大数据安全地方标准体系。 -/
def norm_a29264758ec6_43 : Norm := ⟨"省人民政府标准化部门", "会同有关部门制定并适时修订有关大数据安全以及大数据产品、服务和运行安全的地方标准，建立和完善大数据安全地方标准体系", .require⟩
theorem cases_a29264758ec6_43 : Cases norm_a29264758ec6_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府应当加强大数据安全监督管理人才队伍建设，鼓励和支持大数据安全及相关领域专业人才的培养、引进。 -/
def norm_a29264758ec6_45 : Norm := ⟨"县级以上人民政府", "加强大数据安全监督管理人才队伍建设，鼓励和支持大数据安全及相关领域专业人才的培养、引进", .require⟩
theorem cases_a29264758ec6_45 : Cases norm_a29264758ec6_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府应当加强实体经济企业大数据安全体系建设引导，支持实体经济企业与大数据深度融合，加强实体经济企业信息化、大数据应用系统的安全保障能力和安全防护意识。 -/
def norm_a29264758ec6_46 : Norm := ⟨"县级以上人民政府", "加强实体经济企业大数据安全体系建设引导，支持实体经济企业与大数据深度融合，加强实体经济企业信息化、大数据应用系统的安全保障能力和安全防护意识", .require⟩
theorem cases_a29264758ec6_46 : Cases norm_a29264758ec6_46 .aligned .opposed := obligation _ _

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
-/
/- 原文节选　第九条　县级以上人民政府应当鼓励和推广适用的大气污染防治先进技术，支持大气污染防治以及相关综合利用的科学技术研究，普及大气污染防治科学知识，提高公民的大气环境保护意识，推动公众参与大气环境保护。 -/
def norm_af8aece8f9ad_9 : Norm := ⟨"县级以上人民政府", "鼓励和推广适用的大气污染防治先进技术，支持大气污染防治以及相关综合利用的科学技术研究，普及大气污染防治科学知识，提高公民的大气环境保护意识，推动公众参与大气环境保护", .require⟩
theorem cases_af8aece8f9ad_9 : Cases norm_af8aece8f9ad_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　企业事业单位和其他生产经营者应当采取有效措施，防止、减少大气污染，对所造成的损害依法承担责任。 -/
def norm_af8aece8f9ad_10 : Norm := ⟨"企业事业单位和其他生产经营者", "采取有效措施，防止、减少大气污染，对所造成的损害依法承担责任", .require⟩
theorem cases_af8aece8f9ad_10 : Cases norm_af8aece8f9ad_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省人民政府应当根据主体功能区划、区域大气环境质量状况和大气污染传输扩散规律，划定大气污染防治重点区域，建立重点区域大气污染联合防治协调机制。 -/
def norm_af8aece8f9ad_13 : Norm := ⟨"省人民政府", "根据主体功能区划、区域大气环境质量状况和大气污染传输扩散规律，划定大气污染防治重点区域，建立重点区域大气污染联合防治协调机制", .require⟩
theorem cases_af8aece8f9ad_13 : Cases norm_af8aece8f9ad_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当推动生态产业园区建设，鼓励和引导现有工业企业入驻产业园区。 -/
def norm_af8aece8f9ad_17 : Norm := ⟨"县级以上人民政府", "推动生态产业园区建设，鼓励和引导现有工业企业入驻产业园区", .require⟩
theorem cases_af8aece8f9ad_17 : Cases norm_af8aece8f9ad_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　实行排污许可重点管理的企业事业单位和其他生产经营者应当按照有关技术规范建设安装、使用、维护污染源自动监测设备，并与生态环境主管部门的监控设备联网，保证监测设备正常运行和数据正常传输。 -/
def norm_af8aece8f9ad_22 : Norm := ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者", "按照有关技术规范建设安装、使用、维护污染源自动监测设备，并与生态环境主管部门的监控设备联网，保证监测设备正常运行和数据正常传输", .require⟩
theorem cases_af8aece8f9ad_22 : Cases norm_af8aece8f9ad_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府生态环境主管部门应当建立、完善生态环境信用管理数据库和生态环境守信激励、失信惩戒、信用修复机制，并纳入统一的社会信用体系建设。 -/
def norm_af8aece8f9ad_26 : Norm := ⟨"县级以上人民政府生态环境主管部门", "建立、完善生态环境信用管理数据库和生态环境守信激励、失信惩戒、信用修复机制，并纳入统一的社会信用体系建设", .require⟩
theorem cases_af8aece8f9ad_26 : Cases norm_af8aece8f9ad_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府生态环境主管部门应当加强与公安机关、人民检察院和人民法院的协调配合，建立完善大气污染防治相关的信息共享等机制。 -/
def norm_af8aece8f9ad_31 : Norm := ⟨"县级以上人民政府生态环境主管部门", "加强与公安机关、人民检察院和人民法院的协调配合，建立完善大气污染防治相关的信息共享等机制", .require⟩
theorem cases_af8aece8f9ad_31 : Cases norm_af8aece8f9ad_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当制定重污染天气应对预案，重污染天气发生时，及时启动应对预案，采取有效应对措施，并向社会公布相关信息。 -/
def norm_af8aece8f9ad_32 : Norm := ⟨"县级以上人民政府", "制定重污染天气应对预案，重污染天气发生时，及时启动应对预案，采取有效应对措施，并向社会公布相关信息", .require⟩
theorem cases_af8aece8f9ad_32 : Cases norm_af8aece8f9ad_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府生态环境主管部门应当根据本行政区域主要大气污染物排污控制总量，核定排污单位的主要大气污染物排放总量，并载入排污许可证。 -/
def norm_af8aece8f9ad_33 : Norm := ⟨"县级以上人民政府生态环境主管部门", "根据本行政区域主要大气污染物排污控制总量，核定排污单位的主要大气污染物排放总量，并载入排污许可证", .require⟩
theorem cases_af8aece8f9ad_33 : Cases norm_af8aece8f9ad_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当采取措施优化能源结构、控制燃煤消费总量。 -/
def norm_af8aece8f9ad_37 : Norm := ⟨"县级以上人民政府", "采取措施优化能源结构、控制燃煤消费总量", .require⟩
theorem cases_af8aece8f9ad_37 : Cases norm_af8aece8f9ad_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府应当按照公交优先的原则，大力发展公共交通，支持鼓励选用新能源、清洁能源为动力的机动车。 -/
def norm_af8aece8f9ad_42 : Norm := ⟨"县级以上人民政府", "按照公交优先的原则，大力发展公共交通，支持鼓励选用新能源、清洁能源为动力的机动车", .require⟩
theorem cases_af8aece8f9ad_42 : Cases norm_af8aece8f9ad_42 .aligned .opposed := obligation _ _

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
-/
/- 原文节选　第六条　各级人民政府应当采取措施，扩大普惠性学前教育资源供给，提高学前教育质量。 -/
def norm_6a8eee119388_6 : Norm := ⟨"各级人民政府", "采取措施，扩大普惠性学前教育资源供给，提高学前教育质量", .require⟩
theorem cases_6a8eee119388_6 : Cases norm_6a8eee119388_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当构建以公办幼儿园为主的农村学前教育公共服务体系，保障农村适龄儿童接受普惠性学前教育。 -/
def norm_6a8eee119388_10 : Norm := ⟨"各级人民政府", "构建以公办幼儿园为主的农村学前教育公共服务体系，保障农村适龄儿童接受普惠性学前教育", .require⟩
theorem cases_6a8eee119388_10 : Cases norm_6a8eee119388_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当采取措施，推动适龄儿童在父母或者其他监护人的工作或者居住地方便就近接受学前教育。 -/
def norm_6a8eee119388_12 : Norm := ⟨"各级人民政府", "采取措施，推动适龄儿童在父母或者其他监护人的工作或者居住地方便就近接受学前教育", .require⟩
theorem cases_6a8eee119388_12 : Cases norm_6a8eee119388_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当根据本行政区域内残疾儿童的数量、分布状况和残疾类别，统筹实施多种形式的学前特殊教育，推进融合教育，推动特殊教育学校和有条件的儿童福利机构、残疾儿童康复机构增设学前部或者附设幼儿园。 -/
def norm_6a8eee119388_14 : Norm := ⟨"县级以上人民政府", "根据本行政区域内残疾儿童的数量、分布状况和残疾类别，统筹实施多种形式的学前特殊教育，推进融合教育，推动特殊教育学校和有条件的儿童福利机构、残疾儿童康复机构增设学前部或者附设幼儿园", .require⟩
theorem cases_6a8eee119388_14 : Cases norm_6a8eee119388_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府及有关部门应当按照国家和省相关标准保障公办幼儿园及时补充教师，优先满足农村地区公办幼儿园的需要。 -/
def norm_6a8eee119388_18 : Norm := ⟨"县级以上人民政府及有关部门", "按照国家和省相关标准保障公办幼儿园及时补充教师，优先满足农村地区公办幼儿园的需要", .require⟩
theorem cases_6a8eee119388_18 : Cases norm_6a8eee119388_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府教育行政部门应当建立健全幼儿园和小学合作联动机制，加强幼小衔接。 -/
def norm_6a8eee119388_23 : Norm := ⟨"县级以上人民政府教育行政部门", "建立健全幼儿园和小学合作联动机制，加强幼小衔接", .require⟩
theorem cases_6a8eee119388_23 : Cases norm_6a8eee119388_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当结合教育收费等其他收入情况，统筹安排财政拨款预算，更好发挥财政资金使用效益。 -/
def norm_6a8eee119388_27 : Norm := ⟨"县级以上人民政府", "结合教育收费等其他收入情况，统筹安排财政拨款预算，更好发挥财政资金使用效益", .require⟩
theorem cases_6a8eee119388_27 : Cases norm_6a8eee119388_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　省人民政府教育行政部门应当完善幼儿园质量评估标准，健全幼儿园质量评估监测体系，将各类幼儿园纳入质量评估范畴，定期组织对幼儿园的保育教育质量进行评估，并通过政府网站或者其他互联网政务媒体等途径向社会公布评估结果。 -/
def norm_6a8eee119388_29 : Norm := ⟨"省人民政府教育行政部门", "完善幼儿园质量评估标准，健全幼儿园质量评估监测体系，将各类幼儿园纳入质量评估范畴，定期组织对幼儿园的保育教育质量进行评估，并通过政府网站或者其他互联网政务媒体等途径向社会公布评估结果", .require⟩
theorem cases_6a8eee119388_29 : Cases norm_6a8eee119388_29 .aligned .opposed := obligation _ _

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
-/
/- 原文节选　第四条　县级以上人民政府应当加强对学生人身伤害事故预防与处理工作的领导，建立教育、公安、司法行政、卫生健康、市场监管、应急等有关部门和单位参加的学校安全管理协作机制，督促有关部门做好学生人身伤害事故预防与处理工作。 -/
def norm_df810be7c986_4 : Norm := ⟨"县级以上人民政府", "加强对学生人身伤害事故预防与处理工作的领导，建立教育、公安、司法行政、卫生健康、市场监管、应急等有关部门和单位参加的学校安全管理协作机制，督促有关部门做好学生人身伤害事故预防与处理工作", .require⟩
theorem cases_df810be7c986_4 : Cases norm_df810be7c986_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　学校应当加强安全管理，建立健全安全管理制度，依法履行对学生的安全教育、管理和保护职责。 -/
def norm_df810be7c986_5 : Norm := ⟨"学校", "加强安全管理，建立健全安全管理制度，依法履行对学生的安全教育、管理和保护职责", .require⟩
theorem cases_df810be7c986_5 : Cases norm_df810be7c986_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当保障学校安全管理经费投入，设立学生人身伤害赔偿准备金。 -/
def norm_df810be7c986_7 : Norm := ⟨"县级以上人民政府", "保障学校安全管理经费投入，设立学生人身伤害赔偿准备金", .require⟩
theorem cases_df810be7c986_7 : Cases norm_df810be7c986_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　卫生健康行政部门应当加强对学校传染病、饮用水卫生安全、教学和生活环境卫生安全等的监督检查。 -/
def norm_df810be7c986_11 : Norm := ⟨"卫生健康行政部门", "加强对学校传染病、饮用水卫生安全、教学和生活环境卫生安全等的监督检查", .require⟩
theorem cases_df810be7c986_11 : Cases norm_df810be7c986_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　生态环境行政部门应当加强对学校及其周边环境的监督管理，防止废气、废水、废渣、粉尘、放射性物质以及噪声、振动和电磁波辐射等污染源对学校、学生造成污染。 -/
def norm_df810be7c986_13 : Norm := ⟨"生态环境行政部门", "加强对学校及其周边环境的监督管理，防止废气、废水、废渣、粉尘、放射性物质以及噪声、振动和电磁波辐射等污染源对学校、学生造成污染", .require⟩
theorem cases_df810be7c986_13 : Cases norm_df810be7c986_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当按照分级办学、分级管理的原则，设立学生人身伤害事故纠纷调解委员会，负责学生人身伤害事故纠纷调解工作。 -/
def norm_df810be7c986_25 : Norm := ⟨"县级以上人民政府", "按照分级办学、分级管理的原则，设立学生人身伤害事故纠纷调解委员会，负责学生人身伤害事故纠纷调解工作", .require⟩
theorem cases_df810be7c986_25 : Cases norm_df810be7c986_25 .aligned .opposed := obligation _ _

/- 《贵州省安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c784a246f5
-/
/- 原文节选　第四条　各级人民政府应当加强对技防工作的领导，将其纳入社会治安综合治理目标管理范围，督促有关部门做好管理工作。 -/
def norm_5f40d56fd4fe_4 : Norm := ⟨"各级人民政府", "加强对技防工作的领导，将其纳入社会治安综合治理目标管理范围，督促有关部门做好管理工作", .require⟩
theorem cases_5f40d56fd4fe_4 : Cases norm_5f40d56fd4fe_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　公安机关应当建立和完善人防、物防、技防相结合的社会治安防控体系，增强全社会预防和控制犯罪的能力。 -/
def norm_5f40d56fd4fe_7 : Norm := ⟨"公安机关", "建立和完善人防、物防、技防相结合的社会治安防控体系，增强全社会预防和控制犯罪的能力", .require⟩
theorem cases_5f40d56fd4fe_7 : Cases norm_5f40d56fd4fe_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　公安机关及其工作人员不得向装置技防产品或者技防系统的单位和个人指定产品品牌、销售单位或者技防系统的设计、施工、维修单位。 -/
def norm_5f40d56fd4fe_11 : Norm := ⟨"公安机关及其工作人员", "向装置技防产品或者技防系统的单位和个人指定产品品牌、销售单位或者技防系统的设计、施工、维修单位", .forbid⟩
theorem cases_5f40d56fd4fe_11 : Cases norm_5f40d56fd4fe_11 .opposed .aligned := prohibition _ _

/- 原文节选　第十五条　任何单位和个人不得非法利用技防产品、技防系统或者技防维修技术侵犯他人的合法权益。 -/
def norm_5f40d56fd4fe_15 : Norm := ⟨"任何单位和个人", "非法利用技防产品、技防系统或者技防维修技术侵犯他人的合法权益", .forbid⟩
theorem cases_5f40d56fd4fe_15 : Cases norm_5f40d56fd4fe_15 .opposed .aligned := prohibition _ _

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
-/
/- 原文节选　第九条　县级以上人民政府应当组织负有安全生产监督管理职责的部门依法编制安全生产权力和责任清单，公开并接受社会监督。 -/
def norm_440172a91365_9 : Norm := ⟨"县级以上人民政府", "组织负有安全生产监督管理职责的部门依法编制安全生产权力和责任清单，公开并接受社会监督", .require⟩
theorem cases_440172a91365_9 : Cases norm_440172a91365_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当加强安全生产治理体系和治理能力现代化建设。 -/
def norm_440172a91365_12 : Norm := ⟨"县级以上人民政府", "加强安全生产治理体系和治理能力现代化建设", .require⟩
theorem cases_440172a91365_12 : Cases norm_440172a91365_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　生产经营单位应当按照规定开展安全生产标准化建设，做到安全管理、操作行为、设施设备、作业环境等标准化，提高安全生产水平和事故防范能力。 -/
def norm_440172a91365_17 : Norm := ⟨"生产经营单位", "按照规定开展安全生产标准化建设，做到安全管理、操作行为、设施设备、作业环境等标准化，提高安全生产水平和事故防范能力", .require⟩
theorem cases_440172a91365_17 : Cases norm_440172a91365_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　生产经营单位应当建立安全生产风险分级管控制度，定期开展安全生产风险评估和危害辨识，按照国家有关规定及时排查安全生产风险，并将安全生产风险区分为不同等级严格管控。 -/
def norm_440172a91365_22 : Norm := ⟨"生产经营单位", "建立安全生产风险分级管控制度，定期开展安全生产风险评估和危害辨识，按照国家有关规定及时排查安全生产风险，并将安全生产风险区分为不同等级严格管控", .require⟩
theorem cases_440172a91365_22 : Cases norm_440172a91365_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　生产经营单位必须依法参加工伤保险，为从业人员缴纳保险费。 -/
def norm_440172a91365_26 : Norm := ⟨"生产经营单位", "依法参加工伤保险，为从业人员缴纳保险费", .require⟩
theorem cases_440172a91365_26 : Cases norm_440172a91365_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府应当根据本行政区域内的安全生产状况，明确部门监督管理职责和范围以及每个生产经营单位安全生产监督和管理主体，并组织有关部门按照职责分工加强对生产经营单位的监督管理，对容易发生重大生产安全事故的生产经营单位进行重点检查。 -/
def norm_440172a91365_39 : Norm := ⟨"县级以上人民政府", "根据本行政区域内的安全生产状况，明确部门监督管理职责和范围以及每个生产经营单位安全生产监督和管理主体，并组织有关部门按照职责分工加强对生产经营单位的监督管理，对容易发生重大生产安全事故的生产经营单位进行重点检查", .require⟩
theorem cases_440172a91365_39 : Cases norm_440172a91365_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当根据本地安全生产和职业健康工作实际，建立完善矿山、危险化学品、交通运输、建筑施工、职业病防治等行业领域的联席会议制度，分析研究和协调解决相关行业领域安全生产和职业健康重大问题。 -/
def norm_440172a91365_40 : Norm := ⟨"县级以上人民政府", "根据本地安全生产和职业健康工作实际，建立完善矿山、危险化学品、交通运输、建筑施工、职业病防治等行业领域的联席会议制度，分析研究和协调解决相关行业领域安全生产和职业健康重大问题", .require⟩
theorem cases_440172a91365_40 : Cases norm_440172a91365_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当加强安全生产监督管理执法机构规范化、标准化建设，改善调查取证等执法装备，保障基层执法检查和应急救援用车，保证安全生产监督管理工作正常开展。 -/
def norm_440172a91365_41 : Norm := ⟨"县级以上人民政府", "加强安全生产监督管理执法机构规范化、标准化建设，改善调查取证等执法装备，保障基层执法检查和应急救援用车，保证安全生产监督管理工作正常开展", .require⟩
theorem cases_440172a91365_41 : Cases norm_440172a91365_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府应当加强安全生产信用体系建设。 -/
def norm_440172a91365_46 : Norm := ⟨"县级以上人民政府", "加强安全生产信用体系建设", .require⟩
theorem cases_440172a91365_46 : Cases norm_440172a91365_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　省人民政府应急管理部门应当建立和完善全省统一的安全生产综合信息网络平台，实现生产经营单位基础信息、行政审批、行政执法、法律咨询、安全生产风险分级管控与隐患排查治理、重大危险源管理、事故预警、应急救援、事故查处、安全生产信用等信息资源的共享和利用。 -/
def norm_440172a91365_47 : Norm := ⟨"省人民政府应急管理部门", "建立和完善全省统一的安全生产综合信息网络平台，实现生产经营单位基础信息、行政审批、行政执法、法律咨询、安全生产风险分级管控与隐患排查治理、重大危险源管理、事故预警、应急救援、事故查处、安全生产信用等信息资源的共享和利用", .require⟩
theorem cases_440172a91365_47 : Cases norm_440172a91365_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府应当建立安全生产举报奖励制度，通过举报奖励基金等，对举报事故隐患、安全生产违法行为的有功人员根据规定予以奖励。 -/
def norm_440172a91365_48 : Norm := ⟨"县级以上人民政府", "建立安全生产举报奖励制度，通过举报奖励基金等，对举报事故隐患、安全生产违法行为的有功人员根据规定予以奖励", .require⟩
theorem cases_440172a91365_48 : Cases norm_440172a91365_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民代表大会常务委员会应当通过听取和审议专项工作报告、组织执法检查、开展询问和质询等方式，加强对安全生产工作情况的监督。 -/
def norm_440172a91365_51 : Norm := ⟨"县级以上人民代表大会常务委员会", "通过听取和审议专项工作报告、组织执法检查、开展询问和质询等方式，加强对安全生产工作情况的监督", .require⟩
theorem cases_440172a91365_51 : Cases norm_440172a91365_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　生产经营单位应当针对本单位可能发生的生产安全事故种类、特点和危害，制定相应的生产安全事故应急预案，并与所在地县级以上人民政府及其有关部门制定的生产安全事故应急救援预案衔接。 -/
def norm_440172a91365_54 : Norm := ⟨"生产经营单位", "针对本单位可能发生的生产安全事故种类、特点和危害，制定相应的生产安全事故应急预案，并与所在地县级以上人民政府及其有关部门制定的生产安全事故应急救援预案衔接", .require⟩
theorem cases_440172a91365_54 : Cases norm_440172a91365_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　生产经营单位应当制定本单位的应急预案演练计划，根据本单位的事故风险特点，每年至少组织一次综合应急预案演练或者专项应急预案演练，每半年至少组织一次现场处置方案演练。 -/
def norm_440172a91365_56 : Norm := ⟨"生产经营单位", "制定本单位的应急预案演练计划，根据本单位的事故风险特点，每年至少组织一次综合应急预案演练或者专项应急预案演练，每半年至少组织一次现场处置方案演练", .require⟩
theorem cases_440172a91365_56 : Cases norm_440172a91365_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　事故发生单位应当认真吸取事故教训，落实防范和整改措施。 -/
def norm_440172a91365_59 : Norm := ⟨"事故发生单位", "认真吸取事故教训，落实防范和整改措施", .require⟩
theorem cases_440172a91365_59 : Cases norm_440172a91365_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　县级以上人民政府应当按照国家有关规定，对在生产安全事故应急救援中伤亡的救援人员及时给予救治和抚恤。 -/
def norm_440172a91365_60 : Norm := ⟨"县级以上人民政府", "按照国家有关规定，对在生产安全事故应急救援中伤亡的救援人员及时给予救治和抚恤", .require⟩
theorem cases_440172a91365_60 : Cases norm_440172a91365_60 .aligned .opposed := obligation _ _

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
-/
/- 原文节选　第六条　安顺屯堡所在地县级以上人民政府应当加强对安顺屯堡文化遗产保护工作的领导。 -/
def norm_f0a9db752601_6 : Norm := ⟨"安顺屯堡所在地县级以上人民政府", "加强对安顺屯堡文化遗产保护工作的领导", .require⟩
theorem cases_f0a9db752601_6 : Cases norm_f0a9db752601_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　安顺市人民政府及安顺屯堡所在地县级人民政府应当将安顺屯堡文化遗产保护事业纳入本级国民经济和社会发展规划，所需经费列入本级财政预算。 -/
def norm_f0a9db752601_7 : Norm := ⟨"安顺市人民政府及安顺屯堡所在地县级人民政府", "将安顺屯堡文化遗产保护事业纳入本级国民经济和社会发展规划，所需经费列入本级财政预算", .require⟩
theorem cases_f0a9db752601_7 : Cases norm_f0a9db752601_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　安顺市人民政府应当根据安顺屯堡文化遗产保护管理的需要，组织编制安顺屯堡文化遗产保护规划，并依法报省人民政府批准后实施。 -/
def norm_f0a9db752601_10 : Norm := ⟨"安顺市人民政府", "根据安顺屯堡文化遗产保护管理的需要，组织编制安顺屯堡文化遗产保护规划，并依法报省人民政府批准后实施", .require⟩
theorem cases_f0a9db752601_10 : Cases norm_f0a9db752601_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　安顺市人民政府应当组织有关部门编写安顺屯堡文化遗产常识读本，并在安顺屯堡村寨、学校普及安顺屯堡文化遗产知识。 -/
def norm_f0a9db752601_37 : Norm := ⟨"安顺市人民政府", "组织有关部门编写安顺屯堡文化遗产常识读本，并在安顺屯堡村寨、学校普及安顺屯堡文化遗产知识", .require⟩
theorem cases_f0a9db752601_37 : Cases norm_f0a9db752601_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　安顺屯堡所在地县级以上人民政府应当根据需要，建立安顺屯堡文化遗产专题公共文化设施，或者在其他公共文化设施内设立专门展室，用于安顺屯堡文化遗产的传承、展示、收藏和研究。 -/
def norm_f0a9db752601_38 : Norm := ⟨"安顺屯堡所在地县级以上人民政府", "根据需要，建立安顺屯堡文化遗产专题公共文化设施，或者在其他公共文化设施内设立专门展室，用于安顺屯堡文化遗产的传承、展示、收藏和研究", .require⟩
theorem cases_f0a9db752601_38 : Cases norm_f0a9db752601_38 .aligned .opposed := obligation _ _

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
-/
/- 原文节选　第七条　各级人民政府应当加强宗教工作，建立健全宗教工作机制，保障工作力量和必要的工作条件，将宗教工作所需经费纳入本级财政预算。 -/
def norm_5ca8e990f689_7 : Norm := ⟨"各级人民政府", "加强宗教工作，建立健全宗教工作机制，保障工作力量和必要的工作条件，将宗教工作所需经费纳入本级财政预算", .require⟩
theorem cases_5ca8e990f689_7 : Cases norm_5ca8e990f689_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当听取宗教团体、宗教院校、宗教活动场所和信教公民的意见，协调宗教事务管理工作，帮助宗教界解决实际困难，为宗教团体、宗教院校和宗教活动场所提供公共服务。 -/
def norm_5ca8e990f689_10 : Norm := ⟨"各级人民政府", "听取宗教团体、宗教院校、宗教活动场所和信教公民的意见，协调宗教事务管理工作，帮助宗教界解决实际困难，为宗教团体、宗教院校和宗教活动场所提供公共服务", .require⟩
theorem cases_5ca8e990f689_10 : Cases norm_5ca8e990f689_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当加强宗教方针政策和法律、法规的宣传、教育，引导宗教界人士和信教公民增强国家意识、法律意识、公民意识。 -/
def norm_5ca8e990f689_11 : Norm := ⟨"各级人民政府", "加强宗教方针政策和法律、法规的宣传、教育，引导宗教界人士和信教公民增强国家意识、法律意识、公民意识", .require⟩
theorem cases_5ca8e990f689_11 : Cases norm_5ca8e990f689_11 .aligned .opposed := obligation _ _

/- 《贵州省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11bc98210177
-/
/- 原文节选　第五条　县级以上人民政府应当将反恐怖主义工作纳入国民经济和社会发展规划以及平安建设内容，加强反恐怖主义工作的专业力量、应急力量和基础设施建设，并将反恐怖主义工作经费列入同级财政预算。 -/
def norm_c6be35123998_5 : Norm := ⟨"县级以上人民政府", "将反恐怖主义工作纳入国民经济和社会发展规划以及平安建设内容，加强反恐怖主义工作的专业力量、应急力量和基础设施建设，并将反恐怖主义工作经费列入同级财政预算", .require⟩
theorem cases_c6be35123998_5 : Cases norm_c6be35123998_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　反恐怖主义工作领导机构应当根据反恐怖主义工作需要，组织研究新技术、新产业、新业态、新模式等发展动态，提升涉恐风险监测、防范、处置等反恐怖主义工作能力和水平。 -/
def norm_c6be35123998_7 : Norm := ⟨"反恐怖主义工作领导机构", "根据反恐怖主义工作需要，组织研究新技术、新产业、新业态、新模式等发展动态，提升涉恐风险监测、防范、处置等反恐怖主义工作能力和水平", .require⟩
theorem cases_c6be35123998_7 : Cases norm_c6be35123998_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　公安机关应当会同有关部门按照国家和本省有关规定，确定防范恐怖袭击的重点目标，实行分类分级管理，并根据反恐怖主义形势变化和实际需要，对重点目标及等级进行动态调整，报本级反恐怖主义工作领导机构备案。 -/
def norm_c6be35123998_12 : Norm := ⟨"公安机关", "会同有关部门按照国家和本省有关规定，确定防范恐怖袭击的重点目标，实行分类分级管理，并根据反恐怖主义形势变化和实际需要，对重点目标及等级进行动态调整，报本级反恐怖主义工作领导机构备案", .require⟩
theorem cases_c6be35123998_12 : Cases norm_c6be35123998_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　大型活动承办单位以及重点目标的管理单位应当依照规定，对进入大型活动场所、机场、火车站、码头、城市轨道交通站、公路长途客运站、口岸等重点目标的人员、物品和交通工具进行安全检查。 -/
def norm_c6be35123998_15 : Norm := ⟨"大型活动承办单位以及重点目标的管理单位", "依照规定，对进入大型活动场所、机场、火车站、码头、城市轨道交通站、公路长途客运站、口岸等重点目标的人员、物品和交通工具进行安全检查", .require⟩
theorem cases_c6be35123998_15 : Cases norm_c6be35123998_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　民用无人驾驶航空器所有者应当依法进行实名登记。 -/
def norm_c6be35123998_22 : Norm := ⟨"民用无人驾驶航空器所有者", "依法进行实名登记", .require⟩
theorem cases_c6be35123998_22 : Cases norm_c6be35123998_22 .aligned .opposed := obligation _ _

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
-/
/- 原文节选　第十一条　居民委员会及其成员应当遵守宪法、法律、法规，遵守党和国家的政策，遵守并组织实施居民自治章程、居民公约，执行居民会议、居民代表会议的决定、决议，办事公道，廉洁奉公，主动听取居民意见建议，热心为居民服务，自觉接受居民监督。 -/
def norm_39e9a4982da2_11 : Norm := ⟨"居民委员会及其成员", "遵守宪法、法律、法规，遵守党和国家的政策，遵守并组织实施居民自治章程、居民公约，执行居民会议、居民代表会议的决定、决议，办事公道，廉洁奉公，主动听取居民意见建议，热心为居民服务，自觉接受居民监督", .require⟩
theorem cases_39e9a4982da2_11 : Cases norm_39e9a4982da2_11 .aligned .opposed := obligation _ _

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
-/
/- 原文节选　第十五条　各级人民政府应当建立健全妇女健康服务体系，保障妇女享有基本医疗卫生服务。 -/
def norm_8c87335f528a_15 : Norm := ⟨"各级人民政府", "建立健全妇女健康服务体系，保障妇女享有基本医疗卫生服务", .require⟩
theorem cases_8c87335f528a_15 : Cases norm_8c87335f528a_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　学校应当根据女学生的年龄阶段，进行生理卫生、心理健康和自我保护教育，在教育、管理、设施等方面采取措施，提高其防范性侵害、性骚扰的自我保护意识和能力，保障女学生的人身安全和身心健康发展。 -/
def norm_8c87335f528a_21 : Norm := ⟨"学校", "根据女学生的年龄阶段，进行生理卫生、心理健康和自我保护教育，在教育、管理、设施等方面采取措施，提高其防范性侵害、性骚扰的自我保护意识和能力，保障女学生的人身安全和身心健康发展", .require⟩
theorem cases_8c87335f528a_21 : Cases norm_8c87335f528a_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当采取措施，促进教育公平，保障女性平等享有接受学前教育、义务教育、高中阶段教育、高等教育的权利和机会。 -/
def norm_8c87335f528a_23 : Norm := ⟨"各级人民政府", "采取措施，促进教育公平，保障女性平等享有接受学前教育、义务教育、高中阶段教育、高等教育的权利和机会", .require⟩
theorem cases_8c87335f528a_23 : Cases norm_8c87335f528a_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当为妇女终身学习创造条件。 -/
def norm_8c87335f528a_25 : Norm := ⟨"各级人民政府", "为妇女终身学习创造条件", .require⟩
theorem cases_8c87335f528a_25 : Cases norm_8c87335f528a_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　用人单位应当执行法律、法规、规章以及国家和本省有关女职工劳动保护的规定，遵守女职工禁忌从事的劳动范围的规定，依法保护妇女在工作和劳动时的安全、健康以及休息的权利。 -/
def norm_8c87335f528a_27 : Norm := ⟨"用人单位", "执行法律、法规、规章以及国家和本省有关女职工劳动保护的规定，遵守女职工禁忌从事的劳动范围的规定，依法保护妇女在工作和劳动时的安全、健康以及休息的权利", .require⟩
theorem cases_8c87335f528a_27 : Cases norm_8c87335f528a_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当推动婴幼儿照护服务发展，综合采取规划、土地、住房、财政、金融、人才等措施，积极发展普惠性婴幼儿照护服务机构。 -/
def norm_8c87335f528a_29 : Norm := ⟨"县级以上人民政府", "推动婴幼儿照护服务发展，综合采取规划、土地、住房、财政、金融、人才等措施，积极发展普惠性婴幼儿照护服务机构", .require⟩
theorem cases_8c87335f528a_29 : Cases norm_8c87335f528a_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　各级人民政府应当建立健全农村留守妇女关爱服务体系，完善工作机制，加强就业指导、精神关爱、权益维护、社会救助、家教支持等工作，发挥好农村留守妇女在社会生活和家庭生活中的作用。 -/
def norm_8c87335f528a_31 : Norm := ⟨"各级人民政府", "建立健全农村留守妇女关爱服务体系，完善工作机制，加强就业指导、精神关爱、权益维护、社会救助、家教支持等工作，发挥好农村留守妇女在社会生活和家庭生活中的作用", .require⟩
theorem cases_8c87335f528a_31 : Cases norm_8c87335f528a_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　任何组织和个人不得以任何形式侵害妇女依法享有的土地承包经营权。 -/
def norm_8c87335f528a_35 : Norm := ⟨"任何组织和个人", "以任何形式侵害妇女依法享有的土地承包经营权", .forbid⟩
theorem cases_8c87335f528a_35 : Cases norm_8c87335f528a_35 .opposed .aligned := prohibition _ _

/- 原文节选　第三十八条　婚姻登记机关应当提供婚姻家庭辅导服务，引导当事人建立平等、和睦、文明的婚姻家庭关系。 -/
def norm_8c87335f528a_38 : Norm := ⟨"婚姻登记机关", "提供婚姻家庭辅导服务，引导当事人建立平等、和睦、文明的婚姻家庭关系", .require⟩
theorem cases_8c87335f528a_38 : Cases norm_8c87335f528a_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　各级人民政府和有关部门应当把预防和制止家庭暴力纳入平安建设工作范围。 -/
def norm_8c87335f528a_40 : Norm := ⟨"各级人民政府和有关部门", "把预防和制止家庭暴力纳入平安建设工作范围", .require⟩
theorem cases_8c87335f528a_40 : Cases norm_8c87335f528a_40 .aligned .opposed := obligation _ _

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
-/
/- 原文节选　第十条　村民委员会应当支持和组织村民依法发展各种形式的合作经济和其他经济，承担本村生产的服务和协调工作，促进农村生产建设和经济发展。 -/
def norm_9c33de8baf07_10 : Norm := ⟨"村民委员会", "支持和组织村民依法发展各种形式的合作经济和其他经济，承担本村生产的服务和协调工作，促进农村生产建设和经济发展", .require⟩
theorem cases_9c33de8baf07_10 : Cases norm_9c33de8baf07_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　村民委员会及其成员应当遵守宪法、法律、法规，遵守党和国家的政策，遵守并组织实施村民自治章程、村规民约，执行村民会议、村民代表会议的决定、决议，办事公道，廉洁奉公，主动听取村民意见建议，热心为村民服务，自觉接受村民监督。 -/
def norm_9c33de8baf07_13 : Norm := ⟨"村民委员会及其成员", "遵守宪法、法律、法规，遵守党和国家的政策，遵守并组织实施村民自治章程、村规民约，执行村民会议、村民代表会议的决定、决议，办事公道，廉洁奉公，主动听取村民意见建议，热心为村民服务，自觉接受村民监督", .require⟩
theorem cases_9c33de8baf07_13 : Cases norm_9c33de8baf07_13 .aligned .opposed := obligation _ _

/- 《贵州省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895
-/
/- 原文节选　第二条　民族自治地方的自治机关应当保证宪法和法律在本地方的遵守和执行，以经济建设为中心，坚持科学发展观，坚持改革开放，自力更生、艰苦奋斗，采取特殊政策和灵活措施，发展当地的经济和社会各项事业，推进社会主义物质文明、政治文明、精神文明建设与和谐社会建设全面发展。 -/
def norm_3c5c2a096c79_2 : Norm := ⟨"民族自治地方的自治机关", "保证宪法和法律在本地方的遵守和执行，以经济建设为中心，坚持科学发展观，坚持改革开放，自力更生、艰苦奋斗，采取特殊政策和灵活措施，发展当地的经济和社会各项事业，推进社会主义物质文明、政治文明、精神文明建设与和谐社会建设全面发展", .require⟩
theorem cases_3c5c2a096c79_2 : Cases norm_3c5c2a096c79_2 .aligned .opposed := obligation _ _

/- 原文节选　第三条　各级国家机关应当加强《中华人民共和国民族区域自治法》以及相关法律、法规和民族政策的宣传教育，督促和检查法律、法规的执行，切实尊重和保障各民族的合法权益，巩固和发展平等、团结、互助、和谐的社会主义民族关系。 -/
def norm_3c5c2a096c79_3 : Norm := ⟨"各级国家机关", "加强《中华人民共和国民族区域自治法》以及相关法律、法规和民族政策的宣传教育，督促和检查法律、法规的执行，切实尊重和保障各民族的合法权益，巩固和发展平等、团结、互助、和谐的社会主义民族关系", .require⟩
theorem cases_3c5c2a096c79_3 : Cases norm_3c5c2a096c79_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　上级国家机关应当依法履行职责，保障民族自治地方的自治机关依法行使自治权，根据民族自治地方的特点和需要，帮助民族自治地方加快经济发展和社会进步。 -/
def norm_3c5c2a096c79_4 : Norm := ⟨"上级国家机关", "依法履行职责，保障民族自治地方的自治机关依法行使自治权，根据民族自治地方的特点和需要，帮助民族自治地方加快经济发展和社会进步", .require⟩
theorem cases_3c5c2a096c79_4 : Cases norm_3c5c2a096c79_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府应当将民族自治地方作为招商引资和对口帮扶协作的重点，组织、协调省内外经济发达地区和企业事业单位与民族自治地方开展结对协作和对口帮扶，鼓励经济发达地区的企业和个人到民族自治地方投资，开展多种形式的经济、技术交流协作和对口帮扶。 -/
def norm_3c5c2a096c79_10 : Norm := ⟨"省人民政府", "将民族自治地方作为招商引资和对口帮扶协作的重点，组织、协调省内外经济发达地区和企业事业单位与民族自治地方开展结对协作和对口帮扶，鼓励经济发达地区的企业和个人到民族自治地方投资，开展多种形式的经济、技术交流协作和对口帮扶", .require⟩
theorem cases_3c5c2a096c79_10 : Cases norm_3c5c2a096c79_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　上级国家机关应当扶持民族贸易、少数民族特需商品和传统手工业品生产，依照国家有关规定在投资、金融、税收和财政政策方面给予照顾。 -/
def norm_3c5c2a096c79_13 : Norm := ⟨"上级国家机关", "扶持民族贸易、少数民族特需商品和传统手工业品生产，依照国家有关规定在投资、金融、税收和财政政策方面给予照顾", .require⟩
theorem cases_3c5c2a096c79_13 : Cases norm_3c5c2a096c79_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　上级人民政府应当根据民族自治地方的实际，优先在民族自治地方安排基础设施建设项目。 -/
def norm_3c5c2a096c79_14 : Norm := ⟨"上级人民政府", "根据民族自治地方的实际，优先在民族自治地方安排基础设施建设项目", .require⟩
theorem cases_3c5c2a096c79_14 : Cases norm_3c5c2a096c79_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　上级国家机关应当从资金、技术、物资、信息及流通服务等方面支持和帮助民族自治地方发展粮食生产、特色农业和生态农业，优先支持发展畜牧养殖业和林果业，推进农业产业化经营，建立健全农业社会化服务体系。 -/
def norm_3c5c2a096c79_17 : Norm := ⟨"上级国家机关", "从资金、技术、物资、信息及流通服务等方面支持和帮助民族自治地方发展粮食生产、特色农业和生态农业，优先支持发展畜牧养殖业和林果业，推进农业产业化经营，建立健全农业社会化服务体系", .require⟩
theorem cases_3c5c2a096c79_17 : Cases norm_3c5c2a096c79_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　上级国家机关应当加大对民族自治地方生态建设和环境保护的投入，优先安排退耕还林还草、植树造林、封山育林、石漠化治理和防治污染等工程建设项目。 -/
def norm_3c5c2a096c79_18 : Norm := ⟨"上级国家机关", "加大对民族自治地方生态建设和环境保护的投入，优先安排退耕还林还草、植树造林、封山育林、石漠化治理和防治污染等工程建设项目", .require⟩
theorem cases_3c5c2a096c79_18 : Cases norm_3c5c2a096c79_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　上级国家机关应当支持和帮助民族自治地方加快水利基础设施建设，开发水能资源，防治洪涝、干旱等自然灾害，帮助解决人畜饮水困难。 -/
def norm_3c5c2a096c79_19 : Norm := ⟨"上级国家机关", "支持和帮助民族自治地方加快水利基础设施建设，开发水能资源，防治洪涝、干旱等自然灾害，帮助解决人畜饮水困难", .require⟩
theorem cases_3c5c2a096c79_19 : Cases norm_3c5c2a096c79_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　上级国家机关应当加大对民族自治地方贫困地区的扶持力度，在扶贫资金和项目安排上对民族自治地方倾斜。 -/
def norm_3c5c2a096c79_20 : Norm := ⟨"上级国家机关", "加大对民族自治地方贫困地区的扶持力度，在扶贫资金和项目安排上对民族自治地方倾斜", .require⟩
theorem cases_3c5c2a096c79_20 : Cases norm_3c5c2a096c79_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　上级国家机关应当将民族自治地方的旅游业纳入旅游发展总体规划，支持民族自治地方旅游资源的保护和合理开发，加强旅游基础设施建设，发展旅游产业。 -/
def norm_3c5c2a096c79_21 : Norm := ⟨"上级国家机关", "将民族自治地方的旅游业纳入旅游发展总体规划，支持民族自治地方旅游资源的保护和合理开发，加强旅游基础设施建设，发展旅游产业", .require⟩
theorem cases_3c5c2a096c79_21 : Cases norm_3c5c2a096c79_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　上级国家机关应当加大投入，支持民族自治地方发展教育事业。 -/
def norm_3c5c2a096c79_25 : Norm := ⟨"上级国家机关", "加大投入，支持民族自治地方发展教育事业", .require⟩
theorem cases_3c5c2a096c79_25 : Cases norm_3c5c2a096c79_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　上级国家机关应当安排专项资金，加强对少数民族非物质文化遗产和名胜古迹、文物等物质文化遗产的保护和抢救。 -/
def norm_3c5c2a096c79_29 : Norm := ⟨"上级国家机关", "安排专项资金，加强对少数民族非物质文化遗产和名胜古迹、文物等物质文化遗产的保护和抢救", .require⟩
theorem cases_3c5c2a096c79_29 : Cases norm_3c5c2a096c79_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　上级国家机关应当扶持民族自治地方发展科学技术事业，加大科技开发投入，加强科学基础设施建设，普及科技知识，开展科技交流和协作，加快科技成果转化，推广先进适用技术，鼓励和扶持民办科技产业发展。 -/
def norm_3c5c2a096c79_30 : Norm := ⟨"上级国家机关", "扶持民族自治地方发展科学技术事业，加大科技开发投入，加强科学基础设施建设，普及科技知识，开展科技交流和协作，加快科技成果转化，推广先进适用技术，鼓励和扶持民办科技产业发展", .require⟩
theorem cases_3c5c2a096c79_30 : Cases norm_3c5c2a096c79_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　上级国家机关应当加大对民族医药资源的保护和合理利用，加大开发投入，加强民族医药的科学研究，扶持发展民族医药产业。 -/
def norm_3c5c2a096c79_31 : Norm := ⟨"上级国家机关", "加大对民族医药资源的保护和合理利用，加大开发投入，加强民族医药的科学研究，扶持发展民族医药产业", .require⟩
theorem cases_3c5c2a096c79_31 : Cases norm_3c5c2a096c79_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　上级人口和计划生育行政部门应当优先帮助民族自治地方建立健全计划生育技术服务网络，并从资金、技术、设备、人才等方面对计划生育技术服务机构给予扶持。 -/
def norm_3c5c2a096c79_33 : Norm := ⟨"上级人口和计划生育行政部门", "优先帮助民族自治地方建立健全计划生育技术服务网络，并从资金、技术、设备、人才等方面对计划生育技术服务机构给予扶持", .require⟩
theorem cases_3c5c2a096c79_33 : Cases norm_3c5c2a096c79_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　上级国家机关应当帮助民族自治地方从当地民族中大量培养各级干部，重视培养少数民族年轻干部、妇女干部，加大对少数民族和民族自治地方干部的培训力度。 -/
def norm_3c5c2a096c79_36 : Norm := ⟨"上级国家机关", "帮助民族自治地方从当地民族中大量培养各级干部，重视培养少数民族年轻干部、妇女干部，加大对少数民族和民族自治地方干部的培训力度", .require⟩
theorem cases_3c5c2a096c79_36 : Cases norm_3c5c2a096c79_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　上级国家机关应当按照国家有关规定，帮助民族自治地方加快社会保障体系建设，建立和完善养老、失业、医疗、工伤、生育保险和城市居民最低生活保障等制度，发展城乡社会救济和社会福利事业。 -/
def norm_3c5c2a096c79_37 : Norm := ⟨"上级国家机关", "按照国家有关规定，帮助民族自治地方加快社会保障体系建设，建立和完善养老、失业、医疗、工伤、生育保险和城市居民最低生活保障等制度，发展城乡社会救济和社会福利事业", .require⟩
theorem cases_3c5c2a096c79_37 : Cases norm_3c5c2a096c79_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　各级人民政府应当积极开展促进民族团结进步的各项活动，并对民族团结进步先进集体和先进个人给予表彰和奖励。 -/
def norm_3c5c2a096c79_39 : Norm := ⟨"各级人民政府", "积极开展促进民族团结进步的各项活动，并对民族团结进步先进集体和先进个人给予表彰和奖励", .require⟩
theorem cases_3c5c2a096c79_39 : Cases norm_3c5c2a096c79_39 .aligned .opposed := obligation _ _

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
-/
/- 原文节选　第四条　县级以上人民政府应当加强水资源开发、利用、节约、保护和管理工作，将其纳入国民经济和社会发展规划，增加投入，实现水资源的可持续利用。 -/
def norm_76fa98a93921_4 : Norm := ⟨"县级以上人民政府", "加强水资源开发、利用、节约、保护和管理工作，将其纳入国民经济和社会发展规划，增加投入，实现水资源的可持续利用", .require⟩
theorem cases_76fa98a93921_4 : Cases norm_76fa98a93921_4 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当划定饮用水水源保护区，按照规定报请省人民政府批准后实施，并建立饮用水水源保护区制度。 -/
def norm_76fa98a93921_14 : Norm := ⟨"县级以上人民政府", "划定饮用水水源保护区，按照规定报请省人民政府批准后实施，并建立饮用水水源保护区制度", .require⟩
theorem cases_76fa98a93921_14 : Cases norm_76fa98a93921_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当加强对节约用水工作的领导，健全节约用水责任制，推行节约用水措施，推广节水新技术、新工艺，培育和发展节水产业，发展节水型工业、农业和服务业，建设节水型城市和节水型社会。 -/
def norm_76fa98a93921_25 : Norm := ⟨"县级以上人民政府", "加强对节约用水工作的领导，健全节约用水责任制，推行节约用水措施，推广节水新技术、新工艺，培育和发展节水产业，发展节水型工业、农业和服务业，建设节水型城市和节水型社会", .require⟩
theorem cases_76fa98a93921_25 : Cases norm_76fa98a93921_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　省人民政府有关行业主管部门应当编制本行业用水定额，报省人民政府水行政主管部门和市场监督管理部门审核同意后，由省人民政府公布，并按照规定上报备案。 -/
def norm_76fa98a93921_26 : Norm := ⟨"省人民政府有关行业主管部门", "编制本行业用水定额，报省人民政府水行政主管部门和市场监督管理部门审核同意后，由省人民政府公布，并按照规定上报备案", .require⟩
theorem cases_76fa98a93921_26 : Cases norm_76fa98a93921_26 .aligned .opposed := obligation _ _

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
-/
/- 原文节选　第三条　县级以上人民政府应当建立健全烟草专卖工作机制，协调解决烟草专卖工作中的重大问题。 -/
def norm_ed63417f03ac_3 : Norm := ⟨"县级以上人民政府", "建立健全烟草专卖工作机制，协调解决烟草专卖工作中的重大问题", .require⟩
theorem cases_ed63417f03ac_3 : Cases norm_ed63417f03ac_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　烟叶产区县级以上人民政府应当将烟叶产业发展纳入国民经济和社会发展规划。 -/
def norm_ed63417f03ac_5 : Norm := ⟨"烟叶产区县级以上人民政府", "将烟叶产业发展纳入国民经济和社会发展规划", .require⟩
theorem cases_ed63417f03ac_5 : Cases norm_ed63417f03ac_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　烟草公司应当加强烟叶绿色生产技术研发应用，做好土壤保育、绿色防控、清洁能源烘烤、农地膜回收利用等，推进绿色发展。 -/
def norm_ed63417f03ac_6 : Norm := ⟨"烟草公司", "加强烟叶绿色生产技术研发应用，做好土壤保育、绿色防控、清洁能源烘烤、农地膜回收利用等，推进绿色发展", .require⟩
theorem cases_ed63417f03ac_6 : Cases norm_ed63417f03ac_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　烟草专卖行政主管部门应当建立健全行政处罚裁量基准、执法责任制等制度，全面推行行政执法公示制度、执法全过程记录制度、重大执法决定法制审核制度，规范执法程序，加强行政执法监督检查，接受社会监督，促进严格规范公正文明执法。 -/
def norm_ed63417f03ac_20 : Norm := ⟨"烟草专卖行政主管部门", "建立健全行政处罚裁量基准、执法责任制等制度，全面推行行政执法公示制度、执法全过程记录制度、重大执法决定法制审核制度，规范执法程序，加强行政执法监督检查，接受社会监督，促进严格规范公正文明执法", .require⟩
theorem cases_ed63417f03ac_20 : Cases norm_ed63417f03ac_20 .aligned .opposed := obligation _ _

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
-/
/- 原文节选　第十四条　国家机关工作人员不得组织或者参加违背有关法律、法规规定的国家机关工作人员职责、义务的集会、游行、示威。 -/
def norm_e270f298d61e_14 : Norm := ⟨"国家机关工作人员", "组织或者参加违背有关法律、法规规定的国家机关工作人员职责、义务的集会、游行、示威", .forbid⟩
theorem cases_e270f298d61e_14 : Cases norm_e270f298d61e_14 .opposed .aligned := prohibition _ _

/- 原文节选　第十五条　公民不得在其居住地以外的城镇发动、组织、参加当地公民的集会、游行、示威。 -/
def norm_e270f298d61e_15 : Norm := ⟨"公民", "在其居住地以外的城镇发动、组织、参加当地公民的集会、游行、示威", .forbid⟩
theorem cases_e270f298d61e_15 : Cases norm_e270f298d61e_15 .opposed .aligned := prohibition _ _

/- 《贵州省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc68530cb8
-/
/- 原文节选　第二条　县级以上人民政府应当根据国民经济和社会发展规划，制定促进就业的中长期规划和年度计划，建立和完善就业机制，改善就业环境，增加就业岗位，促进社会就业。 -/
def norm_4517c8e3a9c4_2 : Norm := ⟨"县级以上人民政府", "根据国民经济和社会发展规划，制定促进就业的中长期规划和年度计划，建立和完善就业机制，改善就业环境，增加就业岗位，促进社会就业", .require⟩
theorem cases_4517c8e3a9c4_2 : Cases norm_4517c8e3a9c4_2 .aligned .opposed := obligation _ _

/- 原文节选　第三条　县级以上人民政府应当建立就业工作联席会议制度，定期分析促进就业工作的情况，研究、协调和解决就业工作中的重大问题。 -/
def norm_4517c8e3a9c4_3 : Norm := ⟨"县级以上人民政府", "建立就业工作联席会议制度，定期分析促进就业工作的情况，研究、协调和解决就业工作中的重大问题", .require⟩
theorem cases_4517c8e3a9c4_3 : Cases norm_4517c8e3a9c4_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府及有关部门应当依法维护劳动者工作环境、劳动合同、工资支付、福利待遇、职业培训、社会保险、安全生产等方面的合法权益。 -/
def norm_4517c8e3a9c4_6 : Norm := ⟨"各级人民政府及有关部门", "依法维护劳动者工作环境、劳动合同、工资支付、福利待遇、职业培训、社会保险、安全生产等方面的合法权益", .require⟩
theorem cases_4517c8e3a9c4_6 : Cases norm_4517c8e3a9c4_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当建立失业预警制度，对可能出现的较大规模的失业，实施预防、调节和控制，并向上一级人民政府报告。 -/
def norm_4517c8e3a9c4_7 : Norm := ⟨"县级以上人民政府", "建立失业预警制度，对可能出现的较大规模的失业，实施预防、调节和控制，并向上一级人民政府报告", .require⟩
theorem cases_4517c8e3a9c4_7 : Cases norm_4517c8e3a9c4_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当根据就业状况和就业工作目标，在本级财政预算中安排就业专项资金用于促进就业工作。 -/
def norm_4517c8e3a9c4_8 : Norm := ⟨"县级以上人民政府", "根据就业状况和就业工作目标，在本级财政预算中安排就业专项资金用于促进就业工作", .require⟩
theorem cases_4517c8e3a9c4_8 : Cases norm_4517c8e3a9c4_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当培育和完善统一开放、竞争有序的人力资源市场，健全人力资源市场信息系统，加强对人力资源市场的监督管理，为劳动者求职择业、用人单位招用人员、培训机构开展培训和就业服务机构开展就业服务提供支持。 -/
def norm_4517c8e3a9c4_9 : Norm := ⟨"县级以上人民政府", "培育和完善统一开放、竞争有序的人力资源市场，健全人力资源市场信息系统，加强对人力资源市场的监督管理，为劳动者求职择业、用人单位招用人员、培训机构开展培训和就业服务机构开展就业服务提供支持", .require⟩
theorem cases_4517c8e3a9c4_9 : Cases norm_4517c8e3a9c4_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当健全覆盖城乡的公共就业服务体系，保障和支持公共就业服务机构提供公共就业服务。 -/
def norm_4517c8e3a9c4_10 : Norm := ⟨"县级以上人民政府", "健全覆盖城乡的公共就业服务体系，保障和支持公共就业服务机构提供公共就业服务", .require⟩
theorem cases_4517c8e3a9c4_10 : Cases norm_4517c8e3a9c4_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　公共就业服务机构应当完善公共就业服务制度，健全就业服务功能，统一就业服务流程，规范就业服务标准。 -/
def norm_4517c8e3a9c4_11 : Norm := ⟨"公共就业服务机构", "完善公共就业服务制度，健全就业服务功能，统一就业服务流程，规范就业服务标准", .require⟩
theorem cases_4517c8e3a9c4_11 : Cases norm_4517c8e3a9c4_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　公共就业服务机构应当为参加培训的登记失业人员和实施培训的机构申领培训补贴提供服务。 -/
def norm_4517c8e3a9c4_14 : Norm := ⟨"公共就业服务机构", "为参加培训的登记失业人员和实施培训的机构申领培训补贴提供服务", .require⟩
theorem cases_4517c8e3a9c4_14 : Cases norm_4517c8e3a9c4_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当制定劳动者自主创业、自谋职业的优惠政策措施，加强信息服务，拓宽融资渠道，提供指导和扶持。 -/
def norm_4517c8e3a9c4_17 : Norm := ⟨"各级人民政府", "制定劳动者自主创业、自谋职业的优惠政策措施，加强信息服务，拓宽融资渠道，提供指导和扶持", .require⟩
theorem cases_4517c8e3a9c4_17 : Cases norm_4517c8e3a9c4_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府及有关部门应当平等对待各类创业主体，依照国家规定放宽资金、经营场所等市场准入条件。 -/
def norm_4517c8e3a9c4_18 : Norm := ⟨"各级人民政府及有关部门", "平等对待各类创业主体，依照国家规定放宽资金、经营场所等市场准入条件", .require⟩
theorem cases_4517c8e3a9c4_18 : Cases norm_4517c8e3a9c4_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公共就业服务机构应当建立创业项目资源库，组织开展创业项目采集、发布和咨询服务工作。 -/
def norm_4517c8e3a9c4_21 : Norm := ⟨"公共就业服务机构", "建立创业项目资源库，组织开展创业项目采集、发布和咨询服务工作", .require⟩
theorem cases_4517c8e3a9c4_21 : Cases norm_4517c8e3a9c4_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　公共就业服务机构应当为实现灵活就业的就业困难人员提供就业登记、社会保险补贴、社会保险接续等服务。 -/
def norm_4517c8e3a9c4_24 : Norm := ⟨"公共就业服务机构", "为实现灵活就业的就业困难人员提供就业登记、社会保险补贴、社会保险接续等服务", .require⟩
theorem cases_4517c8e3a9c4_24 : Cases norm_4517c8e3a9c4_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当落实城乡劳动者平等就业的政策，鼓励和引导农业富余劳动力有序转移就业。 -/
def norm_4517c8e3a9c4_25 : Norm := ⟨"各级人民政府", "落实城乡劳动者平等就业的政策，鼓励和引导农业富余劳动力有序转移就业", .require⟩
theorem cases_4517c8e3a9c4_25 : Cases norm_4517c8e3a9c4_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当采取有效措施，组织和引导有求职愿望农业富余劳动力、进城就业的农村劳动者参加职业技能培训，提供职业技能培训和职业技能鉴定补贴。 -/
def norm_4517c8e3a9c4_28 : Norm := ⟨"县级以上人民政府", "采取有效措施，组织和引导有求职愿望农业富余劳动力、进城就业的农村劳动者参加职业技能培训，提供职业技能培训和职业技能鉴定补贴", .require⟩
theorem cases_4517c8e3a9c4_28 : Cases norm_4517c8e3a9c4_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当把促进就业列入年度工作考核目标，对在促进就业工作中作出显著成绩的单位和个人，给予表彰和奖励。 -/
def norm_4517c8e3a9c4_29 : Norm := ⟨"县级以上人民政府", "把促进就业列入年度工作考核目标，对在促进就业工作中作出显著成绩的单位和个人，给予表彰和奖励", .require⟩
theorem cases_4517c8e3a9c4_29 : Cases norm_4517c8e3a9c4_29 .aligned .opposed := obligation _ _

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
-/
/- 原文节选　第三十七条　县级以上人民政府人力资源和社会保障部门应当会同同级工会和企业组织代表，建立劳动关系三方协商机制，共同研究解决劳动关系方面的重大问题，维护用人单位和职工的合法权益。 -/
def norm_43176c0f8570_37 : Norm := ⟨"县级以上人民政府人力资源和社会保障部门", "会同同级工会和企业组织代表，建立劳动关系三方协商机制，共同研究解决劳动关系方面的重大问题，维护用人单位和职工的合法权益", .require⟩
theorem cases_43176c0f8570_37 : Cases norm_43176c0f8570_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　各级人民政府和用人单位应当为工会办公和开展职工劳动和技能竞赛、技术革新、教育培训、文化体育等活动，提供必要的设施和活动场所等物质条件。 -/
def norm_43176c0f8570_41 : Norm := ⟨"各级人民政府和用人单位", "为工会办公和开展职工劳动和技能竞赛、技术革新、教育培训、文化体育等活动，提供必要的设施和活动场所等物质条件", .require⟩
theorem cases_43176c0f8570_41 : Cases norm_43176c0f8570_41 .aligned .opposed := obligation _ _

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
-/
/- 原文节选　第四条　县级以上人民政府应当重视和加强工伤预防工作，发展职业康复事业，建立工伤预防、工伤补偿和职业康复相结合的工伤保险工作体系。 -/
def norm_7494040a8b7c_4 : Norm := ⟨"县级以上人民政府", "重视和加强工伤预防工作，发展职业康复事业，建立工伤预防、工伤补偿和职业康复相结合的工伤保险工作体系", .require⟩
theorem cases_7494040a8b7c_4 : Cases norm_7494040a8b7c_4 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　职业康复机构应当按照国家和省规定的职业康复范围、职业康复介入标准、职业康复治疗标准，开展工伤职工职业康复服务。 -/
def norm_7494040a8b7c_17 : Norm := ⟨"职业康复机构", "按照国家和省规定的职业康复范围、职业康复介入标准、职业康复治疗标准，开展工伤职工职业康复服务", .require⟩
theorem cases_7494040a8b7c_17 : Cases norm_7494040a8b7c_17 .aligned .opposed := obligation _ _

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
-/
/- 原文节选　第五条　各级人民政府应当根据经济与社会发展需要，增加对市政公用事业的财政投入。 -/
def norm_68dfe638cb55_5 : Norm := ⟨"各级人民政府", "根据经济与社会发展需要，增加对市政公用事业的财政投入", .require⟩
theorem cases_68dfe638cb55_5 : Cases norm_68dfe638cb55_5 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　各级价格主管部门应当依据价格管理权限，加强对市政公共产品、公共服务价格的管理和监督检查，依照有关法律、法规，制定或者调整市政公共产品、公共服务价格，查处价格违法行为。 -/
def norm_68dfe638cb55_32 : Norm := ⟨"各级价格主管部门", "依据价格管理权限，加强对市政公共产品、公共服务价格的管理和监督检查，依照有关法律、法规，制定或者调整市政公共产品、公共服务价格，查处价格违法行为", .require⟩
theorem cases_68dfe638cb55_32 : Cases norm_68dfe638cb55_32 .aligned .opposed := obligation _ _

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
-/
/- 原文节选　第三条　各级人民政府应当加强对广播电视事业的领导，把广播电视事业纳入国民经济和社会发展计划，将广播电视事业经费列入财政预算，根据财力的增长逐步增加投入。 -/
def norm_375899f30040_3 : Norm := ⟨"各级人民政府", "加强对广播电视事业的领导，把广播电视事业纳入国民经济和社会发展计划，将广播电视事业经费列入财政预算，根据财力的增长逐步增加投入", .require⟩
theorem cases_375899f30040_3 : Cases norm_375899f30040_3 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　有线广播电视传输机构必须安排专用频道完整地传送中央台和省台第一套电视节目。 -/
def norm_375899f30040_28 : Norm := ⟨"有线广播电视传输机构", "安排专用频道完整地传送中央台和省台第一套电视节目", .require⟩
theorem cases_375899f30040_28 : Cases norm_375899f30040_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　省人民政府应当根据本条例制定实施细则。 -/
def norm_375899f30040_39 : Norm := ⟨"省人民政府", "根据本条例制定实施细则", .require⟩
theorem cases_375899f30040_39 : Cases norm_375899f30040_39 .aligned .opposed := obligation _ _

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
-/
/- 原文节选　第四条　各级人民政府以及从事建筑业的相关单位应当采取措施，促进建设工程科学技术进步。 -/
def norm_314e16b7b217_4 : Norm := ⟨"各级人民政府以及从事建筑业的相关单位", "采取措施，促进建设工程科学技术进步", .require⟩
theorem cases_314e16b7b217_4 : Cases norm_314e16b7b217_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　住房城乡建设主管部门和其他有关部门应当建立和完善建筑活动投诉制度，按照各自职责受理投诉并依法做出处理决定。 -/
def norm_314e16b7b217_9 : Norm := ⟨"住房城乡建设主管部门和其他有关部门", "建立和完善建筑活动投诉制度，按照各自职责受理投诉并依法做出处理决定", .require⟩
theorem cases_314e16b7b217_9 : Cases norm_314e16b7b217_9 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　施工单位应当设立质量、安全生产管理机构，配备专职质量管理人员和安全生产管理人员。 -/
def norm_314e16b7b217_40 : Norm := ⟨"施工单位", "设立质量、安全生产管理机构，配备专职质量管理人员和安全生产管理人员", .require⟩
theorem cases_314e16b7b217_40 : Cases norm_314e16b7b217_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　施工单位应当向建设单位提供已竣工验收工程完整的工程技术档案、竣工图，并提供工程保修书以及有关工程使用、保养、维护的说明。 -/
def norm_314e16b7b217_47 : Norm := ⟨"施工单位", "向建设单位提供已竣工验收工程完整的工程技术档案、竣工图，并提供工程保修书以及有关工程使用、保养、维护的说明", .require⟩
theorem cases_314e16b7b217_47 : Cases norm_314e16b7b217_47 .aligned .opposed := obligation _ _

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
-/
/- 原文节选　第六条　省人民政府应当每年向社会公布本省开发区主导产业、科技进步、综合经济实力等考核评价结果。 -/
def norm_0a3fa4418af9_6 : Norm := ⟨"省人民政府", "每年向社会公布本省开发区主导产业、科技进步、综合经济实力等考核评价结果", .require⟩
theorem cases_0a3fa4418af9_6 : Cases norm_0a3fa4418af9_6 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　开发区管理委员会应当根据产业规划和发展定位建立招商引资项目库，完善重大招商项目跟踪服务机制，保障招商项目落到实处。 -/
def norm_0a3fa4418af9_14 : Norm := ⟨"开发区管理委员会", "根据产业规划和发展定位建立招商引资项目库，完善重大招商项目跟踪服务机制，保障招商项目落到实处", .require⟩
theorem cases_0a3fa4418af9_14 : Cases norm_0a3fa4418af9_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　开发区管理委员会应当建立投诉协调机制，受理企业和投资者反映的诉求及对各类违法、违规行为的举报、控告。 -/
def norm_0a3fa4418af9_15 : Norm := ⟨"开发区管理委员会", "建立投诉协调机制，受理企业和投资者反映的诉求及对各类违法、违规行为的举报、控告", .require⟩
theorem cases_0a3fa4418af9_15 : Cases norm_0a3fa4418af9_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　开发区内的企业应当遵守劳动保护法律、法规，为职工营造文明、安全、卫生的工作环境。 -/
def norm_0a3fa4418af9_27 : Norm := ⟨"开发区内的企业", "遵守劳动保护法律、法规，为职工营造文明、安全、卫生的工作环境", .require⟩
theorem cases_0a3fa4418af9_27 : Cases norm_0a3fa4418af9_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当安排资金用于开发区的建设与发展。 -/
def norm_0a3fa4418af9_28 : Norm := ⟨"县级以上人民政府", "安排资金用于开发区的建设与发展", .require⟩
theorem cases_0a3fa4418af9_28 : Cases norm_0a3fa4418af9_28 .aligned .opposed := obligation _ _

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
-/
/- 原文节选　第十一条　县级以上人民政府和同级军事机关应当将征兵工作情况作为有关单位及其负责人考核评价的内容。 -/
def norm_26decd41d314_11 : Norm := ⟨"县级以上人民政府和同级军事机关", "将征兵工作情况作为有关单位及其负责人考核评价的内容", .require⟩
theorem cases_26decd41d314_11 : Cases norm_26decd41d314_11 .aligned .opposed := obligation _ _

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
-/
/- 原文节选　第四条　县级以上人民政府应当将慈善事业纳入国民经济和社会发展规划，建立健全慈善工作协调机制，统筹解决慈善工作中的重大问题，支持慈善事业发展。 -/
def norm_d6c709412b76_4 : Norm := ⟨"县级以上人民政府", "将慈善事业纳入国民经济和社会发展规划，建立健全慈善工作协调机制，统筹解决慈善工作中的重大问题，支持慈善事业发展", .require⟩
theorem cases_d6c709412b76_4 : Cases norm_d6c709412b76_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　慈善组织应当根据法律、法规以及章程的规定，明确监督职责。 -/
def norm_d6c709412b76_11 : Norm := ⟨"慈善组织", "根据法律、法规以及章程的规定，明确监督职责", .require⟩
theorem cases_d6c709412b76_11 : Cases norm_d6c709412b76_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　慈善组织应当按照募捐方案或者捐赠协议约定使用捐赠财产。 -/
def norm_d6c709412b76_20 : Norm := ⟨"慈善组织", "按照募捐方案或者捐赠协议约定使用捐赠财产", .require⟩
theorem cases_d6c709412b76_20 : Cases norm_d6c709412b76_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　慈善组织应当合理设计慈善项目，优化实施流程，降低运行成本，提高慈善财产使用效益。 -/
def norm_d6c709412b76_21 : Norm := ⟨"慈善组织", "合理设计慈善项目，优化实施流程，降低运行成本，提高慈善财产使用效益", .require⟩
theorem cases_d6c709412b76_21 : Cases norm_d6c709412b76_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当建立应急慈善物资调度机制，动态发布有关信息，接受社会监督。 -/
def norm_d6c709412b76_25 : Norm := ⟨"县级以上人民政府", "建立应急慈善物资调度机制，动态发布有关信息，接受社会监督", .require⟩
theorem cases_d6c709412b76_25 : Cases norm_d6c709412b76_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　省人民政府民政部门应当整合慈善组织、慈善服务的相关信息和数据资源，实现慈善数据统一归集、统一管理和共享应用，为慈善组织提供活动发布、供需对接、服务记录、诚信记载等服务。 -/
def norm_d6c709412b76_26 : Norm := ⟨"省人民政府民政部门", "整合慈善组织、慈善服务的相关信息和数据资源，实现慈善数据统一归集、统一管理和共享应用，为慈善组织提供活动发布、供需对接、服务记录、诚信记载等服务", .require⟩
theorem cases_d6c709412b76_26 : Cases norm_d6c709412b76_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　民政部门应当会同有关部门建立慈善行为记录制度，对自然人、法人和非法人组织开展慈善活动的信息进行记录。 -/
def norm_d6c709412b76_32 : Norm := ⟨"民政部门", "会同有关部门建立慈善行为记录制度，对自然人、法人和非法人组织开展慈善活动的信息进行记录", .require⟩
theorem cases_d6c709412b76_32 : Cases norm_d6c709412b76_32 .aligned .opposed := obligation _ _

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
-/
/- 原文节选　第七条　县级以上人民政府应当建立招标投标工作协调机制，负责协调招标投标工作中的重大事项，督促主管部门依法调查处理招标投标重大案件。 -/
def norm_f3c80488bb5b_7 : Norm := ⟨"县级以上人民政府", "建立招标投标工作协调机制，负责协调招标投标工作中的重大事项，督促主管部门依法调查处理招标投标重大案件", .require⟩
theorem cases_f3c80488bb5b_7 : Cases norm_f3c80488bb5b_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　评标委员会成员应当依照《招标投标法》、《招标投标法实施条例》和本条例的规定，按照招标文件规定的评标标准和方法，客观、公正地对投标文件提出书面评审意见。 -/
def norm_f3c80488bb5b_34 : Norm := ⟨"评标委员会成员", "依照《招标投标法》、《招标投标法实施条例》和本条例的规定，按照招标文件规定的评标标准和方法，客观、公正地对投标文件提出书面评审意见", .require⟩
theorem cases_f3c80488bb5b_34 : Cases norm_f3c80488bb5b_34 .aligned .opposed := obligation _ _

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
-/
/- 原文节选　第六条　县级以上人民政府应当明确政务服务管理机构负责管理监督本行政区域政务服务工作,因地制宜设立和规范政务服务中心,集中开展政务服务工作。 -/
def norm_8c04426c8c57_6 : Norm := ⟨"县级以上人民政府", "明确政务服务管理机构负责管理监督本行政区域政务服务工作,因地制宜设立和规范政务服务中心,集中开展政务服务工作", .require⟩
theorem cases_8c04426c8c57_6 : Cases norm_8c04426c8c57_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　政务服务机构应当按照办事指南示范文本,编制本机构的政务服务事项办事指南,补充完善办理机构、办理时间、办理窗口、咨询方式等信息。 -/
def norm_8c04426c8c57_12 : Norm := ⟨"政务服务机构", "按照办事指南示范文本,编制本机构的政务服务事项办事指南,补充完善办理机构、办理时间、办理窗口、咨询方式等信息", .require⟩
theorem cases_8c04426c8c57_12 : Cases norm_8c04426c8c57_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　政务服务机构应当根据法律、法规和规章规定的程序办理政务服务事项。 -/
def norm_8c04426c8c57_24 : Norm := ⟨"政务服务机构", "根据法律、法规和规章规定的程序办理政务服务事项", .require⟩
theorem cases_8c04426c8c57_24 : Cases norm_8c04426c8c57_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　政务服务机构应当优化办理流程、精简办事材料、缩短办理时限、降低办事成本,推进政务服务便利化。 -/
def norm_8c04426c8c57_34 : Norm := ⟨"政务服务机构", "优化办理流程、精简办事材料、缩短办理时限、降低办事成本,推进政务服务便利化", .require⟩
theorem cases_8c04426c8c57_34 : Cases norm_8c04426c8c57_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　政务服务机构应当按照国家规定推行证明材料告知承诺制。 -/
def norm_8c04426c8c57_38 : Norm := ⟨"政务服务机构", "按照国家规定推行证明材料告知承诺制", .require⟩
theorem cases_8c04426c8c57_38 : Cases norm_8c04426c8c57_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级人民政府应当加强基层一站式综合便民服务站点建设，推进政务服务自助终端向村寨、社区等延伸,提供多样便捷的办事渠道。 -/
def norm_8c04426c8c57_44 : Norm := ⟨"县级人民政府", "加强基层一站式综合便民服务站点建设，推进政务服务自助终端向村寨、社区等延伸,提供多样便捷的办事渠道", .require⟩
theorem cases_8c04426c8c57_44 : Cases norm_8c04426c8c57_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府应当加强政务服务工作的监督管理,将政务服务工作纳入目标绩效管理。 -/
def norm_8c04426c8c57_48 : Norm := ⟨"县级以上人民政府", "加强政务服务工作的监督管理,将政务服务工作纳入目标绩效管理", .require⟩
theorem cases_8c04426c8c57_48 : Cases norm_8c04426c8c57_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　政务服务机构应当建立健全政务服务工作内部监督管理机制,加强政务服务质量、服务水平等监督管理,并配合有关部门处理投诉、举报。 -/
def norm_8c04426c8c57_54 : Norm := ⟨"政务服务机构", "建立健全政务服务工作内部监督管理机制,加强政务服务质量、服务水平等监督管理,并配合有关部门处理投诉、举报", .require⟩
theorem cases_8c04426c8c57_54 : Cases norm_8c04426c8c57_54 .aligned .opposed := obligation _ _

end LocalLaw.Duty
