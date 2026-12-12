import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
-/
/- 原文节选　第二条　市人大常委会任免国家机关工作人员应当贯彻干部队伍革命化、年轻化、知识化、专业化的方针，坚持任人唯贤、德才兼备、群众公认、注重实绩原则，充分发扬民主，严格依法办事。 -/
def norm_bf5276af94bf_2 : Norm := ⟨"市人大常委会任免国家机关工作人员", "贯彻干部队伍革命化、年轻化、知识化、专业化的方针，坚持任人唯贤、德才兼备、群众公认、注重实绩原则，充分发扬民主，严格依法办事", .require⟩
theorem cases_bf5276af94bf_2 : Cases norm_bf5276af94bf_2 .aligned .opposed := obligation _ _

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
-/
/- 原文节选　第四条　市人民代表大会代表应当履行代表职责，出席代表大会会议，认真审议各项议案，积极参与选举等活动。 -/
def norm_ebd26707a46a_4 : Norm := ⟨"市人民代表大会代表", "履行代表职责，出席代表大会会议，认真审议各项议案，积极参与选举等活动", .require⟩
theorem cases_ebd26707a46a_4 : Cases norm_ebd26707a46a_4 .aligned .opposed := obligation _ _

/- 《拉萨市塑料购物袋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb
-/
/- 原文节选　第七条　任何组织和个人不得生产、运输、仓储、销售和使用超薄塑料购物袋。 -/
def norm_2d1ca9f2a705_7 : Norm := ⟨"任何组织和个人", "生产、运输、仓储、销售和使用超薄塑料购物袋", .forbid⟩
theorem cases_2d1ca9f2a705_7 : Cases norm_2d1ca9f2a705_7 .opposed .aligned := prohibition _ _

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
-/
/- 原文节选　第六条　乡镇（街道）和村（居）民委员会应当将文明行为促进工作纳入工作日程，鼓励村（居）民委员会加强文明行为的宣传、教育和引导，将文明行为规范纳入村规民约（居民公约），组织开展多种形式的社会主义精神文明建设活动。 -/
def norm_4f8c9b50beff_6 : Norm := ⟨"乡镇（街道）和村（居）民委员会", "将文明行为促进工作纳入工作日程，鼓励村（居）民委员会加强文明行为的宣传、教育和引导，将文明行为规范纳入村规民约（居民公约），组织开展多种形式的社会主义精神文明建设活动", .require⟩
theorem cases_4f8c9b50beff_6 : Cases norm_4f8c9b50beff_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　公民应当牢固树立国家观念，铸牢中华民族共同体意识，爱党爱国爱社会主义，坚决维护祖国统一和民族团结，旗帜鲜明反对分裂。 -/
def norm_4f8c9b50beff_8 : Norm := ⟨"公民", "牢固树立国家观念，铸牢中华民族共同体意识，爱党爱国爱社会主义，坚决维护祖国统一和民族团结，旗帜鲜明反对分裂", .require⟩
theorem cases_4f8c9b50beff_8 : Cases norm_4f8c9b50beff_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市精神文明建设指导机构应当根据重点治理清单，制定重点治理年度工作方案，确定实施重点治理的时段和区域，明确有关行政主管部门的工作任务、期限和工作目标等，并确定专人指导、督促年度工作方案的落实。 -/
def norm_4f8c9b50beff_22 : Norm := ⟨"市精神文明建设指导机构", "根据重点治理清单，制定重点治理年度工作方案，确定实施重点治理的时段和区域，明确有关行政主管部门的工作任务、期限和工作目标等，并确定专人指导、督促年度工作方案的落实", .require⟩
theorem cases_4f8c9b50beff_22 : Cases norm_4f8c9b50beff_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市精神文明建设指导机构应当定期组织开展文明城市、文明村镇、文明单位（社区、行业）、文明校园、文明家庭等群众性精神文明创建活动。 -/
def norm_4f8c9b50beff_24 : Norm := ⟨"市精神文明建设指导机构", "定期组织开展文明城市、文明村镇、文明单位（社区、行业）、文明校园、文明家庭等群众性精神文明创建活动", .require⟩
theorem cases_4f8c9b50beff_24 : Cases norm_4f8c9b50beff_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市精神文明建设指导机构应当建立健全文明行为先进人物的礼遇和困难帮扶制度，通过节日慰问、重大疾病补助等方式给予关爱帮扶。 -/
def norm_4f8c9b50beff_26 : Norm := ⟨"市精神文明建设指导机构", "建立健全文明行为先进人物的礼遇和困难帮扶制度，通过节日慰问、重大疾病补助等方式给予关爱帮扶", .require⟩
theorem cases_4f8c9b50beff_26 : Cases norm_4f8c9b50beff_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市精神文明建设指导机构应当每年组织推选学雷锋志愿服务先进典型，对优秀志愿者、优秀志愿服务组织、优秀志愿服务社区和优秀志愿服务项目，按照有关规定给予表彰和奖励。 -/
def norm_4f8c9b50beff_28 : Norm := ⟨"市精神文明建设指导机构", "每年组织推选学雷锋志愿服务先进典型，对优秀志愿者、优秀志愿服务组织、优秀志愿服务社区和优秀志愿服务项目，按照有关规定给予表彰和奖励", .require⟩
theorem cases_4f8c9b50beff_28 : Cases norm_4f8c9b50beff_28 .aligned .opposed := obligation _ _

/- 《拉萨市中心城区水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2
-/
/- 原文节选　第七条　市人民政府应当将水系保护工作纳入年度目标考核，考核结果作为考核评价的重要依据。 -/
def norm_235a1e614333_7 : Norm := ⟨"市人民政府", "将水系保护工作纳入年度目标考核，考核结果作为考核评价的重要依据", .require⟩
theorem cases_235a1e614333_7 : Cases norm_235a1e614333_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当组织林业草原、水行政、生态环境、城市管理、自然资源、农业农村、住房城乡建设、交通运输、发展改革、文化、旅游、体育等主管部门，编制水系保护规划，划定水系保护范围。 -/
def norm_235a1e614333_11 : Norm := ⟨"市人民政府", "组织林业草原、水行政、生态环境、城市管理、自然资源、农业农村、住房城乡建设、交通运输、发展改革、文化、旅游、体育等主管部门，编制水系保护规划，划定水系保护范围", .require⟩
theorem cases_235a1e614333_11 : Cases norm_235a1e614333_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　任何单位和个人不得擅自从水系取水，拦截抢占水资源。 -/
def norm_235a1e614333_14 : Norm := ⟨"任何单位和个人", "擅自从水系取水，拦截抢占水资源", .forbid⟩
theorem cases_235a1e614333_14 : Cases norm_235a1e614333_14 .opposed .aligned := prohibition _ _

/- 原文节选　第十五条　生态环境主管部门应当加强水质监测，及时公布监测结果。 -/
def norm_235a1e614333_15 : Norm := ⟨"生态环境主管部门", "加强水质监测，及时公布监测结果", .require⟩
theorem cases_235a1e614333_15 : Cases norm_235a1e614333_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　拉鲁湿地管理机构应当按照相关技术规范做好水系水体及堤坝的管护工作，清理水体杂物，清除堤坝杂草，清理水底淤泥，及时修复缺损堤坝，保持水面清洁、保证水流畅通和堤坝安全。 -/
def norm_235a1e614333_17 : Norm := ⟨"拉鲁湿地管理机构", "按照相关技术规范做好水系水体及堤坝的管护工作，清理水体杂物，清除堤坝杂草，清理水底淤泥，及时修复缺损堤坝，保持水面清洁、保证水流畅通和堤坝安全", .require⟩
theorem cases_235a1e614333_17 : Cases norm_235a1e614333_17 .aligned .opposed := obligation _ _

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
-/
/- 原文节选　第五条　代表必须模范遵守宪法、法律和法规，保守国家秘密，维护人民代表大会制度。 -/
def norm_fc288d91b5cd_5 : Norm := ⟨"代表", "模范遵守宪法、法律和法规，保守国家秘密，维护人民代表大会制度", .require⟩
theorem cases_fc288d91b5cd_5 : Cases norm_fc288d91b5cd_5 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　代表应当与原选举单位保持密切联系。 -/
def norm_fc288d91b5cd_18 : Norm := ⟨"代表", "与原选举单位保持密切联系", .require⟩
theorem cases_fc288d91b5cd_18 : Cases norm_fc288d91b5cd_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　承办单位应当将议案的办理情况向下次代表大会报告。 -/
def norm_fc288d91b5cd_34 : Norm := ⟨"承办单位", "将议案的办理情况向下次代表大会报告", .require⟩
theorem cases_fc288d91b5cd_34 : Cases norm_fc288d91b5cd_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　承办单位应当制定办理代表建议、批评和意见的工作方案，实行主管领导和具体承办人员分级负责制，严格办理程序，努力提高办理工作的效率和水平。 -/
def norm_fc288d91b5cd_41 : Norm := ⟨"承办单位", "制定办理代表建议、批评和意见的工作方案，实行主管领导和具体承办人员分级负责制，严格办理程序，努力提高办理工作的效率和水平", .require⟩
theorem cases_fc288d91b5cd_41 : Cases norm_fc288d91b5cd_41 .aligned .opposed := obligation _ _

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
-/
/- 原文节选　第二条　常务委员会应当坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导、坚持新时代党的治藏方略，围绕全市改革发展稳定生态强边大局和群众切身利益、社会普遍关注的重大问题，按照法定权限和程序，行使立法、监督、决定、任免等职权。 -/
def norm_53f650789672_2 : Norm := ⟨"常务委员会", "坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导、坚持新时代党的治藏方略，围绕全市改革发展稳定生态强边大局和群众切身利益、社会普遍关注的重大问题，按照法定权限和程序，行使立法、监督、决定、任免等职权", .require⟩
theorem cases_53f650789672_2 : Cases norm_53f650789672_2 .aligned .opposed := obligation _ _

/- 原文节选　第四条　常务委员会组成人员应当忠于祖国，忠于人民，尊崇宪法和法律，认真履行法定职责，密切联系市人民代表大会代表和人民群众，带头遵守社会公德，树立良好形象。 -/
def norm_53f650789672_4 : Norm := ⟨"常务委员会组成人员", "忠于祖国，忠于人民，尊崇宪法和法律，认真履行法定职责，密切联系市人民代表大会代表和人民群众，带头遵守社会公德，树立良好形象", .require⟩
theorem cases_53f650789672_4 : Cases norm_53f650789672_4 .aligned .opposed := obligation _ _

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
-/
/- 原文节选　第二十四条　不动产登记机构应当会同有关部门按照国家有关规定提供不动产登记、交易和缴税一窗受理、并行办理服务，压缩办理时间，降低办理成本，免费提供不动产登记信息网上查询和现场自助查询服务。 -/
def norm_d487ee24f5d7_24 : Norm := ⟨"不动产登记机构", "会同有关部门按照国家有关规定提供不动产登记、交易和缴税一窗受理、并行办理服务，压缩办理时间，降低办理成本，免费提供不动产登记信息网上查询和现场自助查询服务", .require⟩
theorem cases_d487ee24f5d7_24 : Cases norm_d487ee24f5d7_24 .aligned .opposed := obligation _ _

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
-/
/- 原文节选　第四十二条　市文化和旅游主管部门应当统筹建设市级旅游智慧平台，与有关部门信息互联互通，为旅游者提供信息查询、线上预约、扫码入园、电子地图、语音导览、气象预警等服务。 -/
def norm_f15b0f499e32_42 : Norm := ⟨"市文化和旅游主管部门", "统筹建设市级旅游智慧平台，与有关部门信息互联互通，为旅游者提供信息查询、线上预约、扫码入园、电子地图、语音导览、气象预警等服务", .require⟩
theorem cases_f15b0f499e32_42 : Cases norm_f15b0f499e32_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市人民政府应当统筹发展旅游高等教育和职业教育，建立常态化旅游人才培养机制，系统培养旅游人才。 -/
def norm_f15b0f499e32_43 : Norm := ⟨"市人民政府", "统筹发展旅游高等教育和职业教育，建立常态化旅游人才培养机制，系统培养旅游人才", .require⟩
theorem cases_f15b0f499e32_43 : Cases norm_f15b0f499e32_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市文化和旅游主管部门应当与公安、市场监管等部门建立旅游经营者、从业者的信用评价制度，完善旅游经营者、从业者诚信记录。 -/
def norm_f15b0f499e32_47 : Norm := ⟨"市文化和旅游主管部门", "与公安、市场监管等部门建立旅游经营者、从业者的信用评价制度，完善旅游经营者、从业者诚信记录", .require⟩
theorem cases_f15b0f499e32_47 : Cases norm_f15b0f499e32_47 .aligned .opposed := obligation _ _

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
-/
/- 原文节选　第六十五条　市人民政府及其有关部门应当加强对地方性法规的宣传，使公众了解地方性法规的内容，提高地方性法规的实施效果。 -/
def norm_44fe35306cd6_65 : Norm := ⟨"市人民政府及其有关部门", "加强对地方性法规的宣传，使公众了解地方性法规的内容，提高地方性法规的实施效果", .require⟩
theorem cases_44fe35306cd6_65 : Cases norm_44fe35306cd6_65 .aligned .opposed := obligation _ _

/- 《拉萨市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a967b3d1717
-/
/- 原文节选　第七条　南北山绿化主管部门应当协调发展和改革、财政、自然资源、生态环境、水利、交通运输等部门根据南北山的自然资源状况和保护发展需要编制南北山绿化专项规划和年度实施计划，按规定程序报请批准后实施。 -/
def norm_3a6084630615_7 : Norm := ⟨"南北山绿化主管部门", "协调发展和改革、财政、自然资源、生态环境、水利、交通运输等部门根据南北山的自然资源状况和保护发展需要编制南北山绿化专项规划和年度实施计划，按规定程序报请批准后实施", .require⟩
theorem cases_3a6084630615_7 : Cases norm_3a6084630615_7 .aligned .opposed := obligation _ _

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
-/
/- 原文节选　第五条　拉萨市人民政府应当加强对古村落保护工作的统一领导，将古村落保护纳入国民经济和社会发展规划，所需资金列入财政预算，并建立古村落保护工作协调机制。 -/
def norm_726544264685_5 : Norm := ⟨"拉萨市人民政府", "加强对古村落保护工作的统一领导，将古村落保护纳入国民经济和社会发展规划，所需资金列入财政预算，并建立古村落保护工作协调机制", .require⟩
theorem cases_726544264685_5 : Cases norm_726544264685_5 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县（区）人民政府应当在古村落公布后一年内组织编制完成古村落保护规划。 -/
def norm_726544264685_12 : Norm := ⟨"县（区）人民政府", "在古村落公布后一年内组织编制完成古村落保护规划", .require⟩
theorem cases_726544264685_12 : Cases norm_726544264685_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　乡（镇）人民政府应当组织村（居）民委员会对古村落内有损毁危险的历史建筑物进行普查登记，并将普查登记结果报县（区）文化、文物行政主管部门。 -/
def norm_726544264685_18 : Norm := ⟨"乡（镇）人民政府", "组织村（居）民委员会对古村落内有损毁危险的历史建筑物进行普查登记，并将普查登记结果报县（区）文化、文物行政主管部门", .require⟩
theorem cases_726544264685_18 : Cases norm_726544264685_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县（区）自然资源行政主管部门应当会同县(区)文化、文物行政主管部门、住房和城乡建设行政主管部门实行古村落动态监测信息化管理，对古村落的保护状况和规划实施动态监测，并对古村落保护利用情况进行年度评估。 -/
def norm_726544264685_21 : Norm := ⟨"县（区）自然资源行政主管部门", "会同县(区)文化、文物行政主管部门、住房和城乡建设行政主管部门实行古村落动态监测信息化管理，对古村落的保护状况和规划实施动态监测，并对古村落保护利用情况进行年度评估", .require⟩
theorem cases_726544264685_21 : Cases norm_726544264685_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　村（居）民委员会应当建立古村落保护监督员制度，委派村（居）民或者相关人士担任监督员。 -/
def norm_726544264685_24 : Norm := ⟨"村（居）民委员会", "建立古村落保护监督员制度，委派村（居）民或者相关人士担任监督员", .require⟩
theorem cases_726544264685_24 : Cases norm_726544264685_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当自本条例公布之日起一年内，制定古村落保护名录。 -/
def norm_726544264685_32 : Norm := ⟨"市人民政府", "自本条例公布之日起一年内，制定古村落保护名录", .require⟩
theorem cases_726544264685_32 : Cases norm_726544264685_32 .aligned .opposed := obligation _ _

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
-/
/- 原文节选　第十五条　市自然资源行政主管部门应当会同县人民政府和乡（镇）人民政府，根据城市总体规划的要求组织编制城市规划区的控制性详细规划，经市人民政府批准后，报市人民代表大会常务委员会和自治区人民政府备案。 -/
def norm_e7117aa80d4e_15 : Norm := ⟨"市自然资源行政主管部门", "会同县人民政府和乡（镇）人民政府，根据城市总体规划的要求组织编制城市规划区的控制性详细规划，经市人民政府批准后，报市人民代表大会常务委员会和自治区人民政府备案", .require⟩
theorem cases_e7117aa80d4e_15 : Cases norm_e7117aa80d4e_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　城乡规划组织编制机关应当委托具备相应资质等级的单位承担城乡规划的具体编制工作。 -/
def norm_e7117aa80d4e_18 : Norm := ⟨"城乡规划组织编制机关", "委托具备相应资质等级的单位承担城乡规划的具体编制工作", .require⟩
theorem cases_e7117aa80d4e_18 : Cases norm_e7117aa80d4e_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当根据城乡总体规划，制定近期建设规划，有计划、分步骤地组织实施城乡规划。 -/
def norm_e7117aa80d4e_22 : Norm := ⟨"各级人民政府", "根据城乡总体规划，制定近期建设规划，有计划、分步骤地组织实施城乡规划", .require⟩
theorem cases_e7117aa80d4e_22 : Cases norm_e7117aa80d4e_22 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　建设单位必须按照建设工程规划许可证的要求完成建设项目相关配套设施和绿地的建设。 -/
def norm_e7117aa80d4e_43 : Norm := ⟨"建设单位", "按照建设工程规划许可证的要求完成建设项目相关配套设施和绿地的建设", .require⟩
theorem cases_e7117aa80d4e_43 : Cases norm_e7117aa80d4e_43 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　各级人民政府应当采取措施，建立健全城乡规划督察制度。 -/
def norm_e7117aa80d4e_60 : Norm := ⟨"各级人民政府", "采取措施，建立健全城乡规划督察制度", .require⟩
theorem cases_e7117aa80d4e_60 : Cases norm_e7117aa80d4e_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　各级人民政府应当每年向本级人民代表大会或常务委员会报告城乡规划的实施情况，并接受监督。 -/
def norm_e7117aa80d4e_61 : Norm := ⟨"各级人民政府", "每年向本级人民代表大会或常务委员会报告城乡规划的实施情况，并接受监督", .require⟩
theorem cases_e7117aa80d4e_61 : Cases norm_e7117aa80d4e_61 .aligned .opposed := obligation _ _

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
-/
/- 原文节选　第十五条　城市公共供水单位应当对其负责管理的城市公共供水设施定期进行检查和维护，确保设施安全运行。 -/
def norm_5dca7e863091_15 : Norm := ⟨"城市公共供水单位", "对其负责管理的城市公共供水设施定期进行检查和维护，确保设施安全运行", .require⟩
theorem cases_5dca7e863091_15 : Cases norm_5dca7e863091_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　城市公共供水单位应当按照国家规定及相关行业标准，对供水设施设定安全保护范围，在安全保护范围内设置安全警示标志，并采取保护措施。 -/
def norm_5dca7e863091_16 : Norm := ⟨"城市公共供水单位", "按照国家规定及相关行业标准，对供水设施设定安全保护范围，在安全保护范围内设置安全警示标志，并采取保护措施", .require⟩
theorem cases_5dca7e863091_16 : Cases norm_5dca7e863091_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　任何单位和个人不得擅自改装、拆除或者迁移城市公共供水设施。 -/
def norm_5dca7e863091_19 : Norm := ⟨"任何单位和个人", "擅自改装、拆除或者迁移城市公共供水设施", .forbid⟩
theorem cases_5dca7e863091_19 : Cases norm_5dca7e863091_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　生态环境主管部门应当会同有关部门，共同做好城市公共供水水源保护工作。 -/
def norm_5dca7e863091_23 : Norm := ⟨"生态环境主管部门", "会同有关部门，共同做好城市公共供水水源保护工作", .require⟩
theorem cases_5dca7e863091_23 : Cases norm_5dca7e863091_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　任何单位和个人不得在饮用水水源保护区内从事污染和破坏水源的活动。 -/
def norm_5dca7e863091_24 : Norm := ⟨"任何单位和个人", "在饮用水水源保护区内从事污染和破坏水源的活动", .forbid⟩
theorem cases_5dca7e863091_24 : Cases norm_5dca7e863091_24 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　城市公共供水单位应当建立健全水质检测制度，按照国家规定对水质进行检测，保证供水水质符合国家规定标准。 -/
def norm_5dca7e863091_28 : Norm := ⟨"城市公共供水单位", "建立健全水质检测制度，按照国家规定对水质进行检测，保证供水水质符合国家规定标准", .require⟩
theorem cases_5dca7e863091_28 : Cases norm_5dca7e863091_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　城市公共供水单位应当与用水单位和个人签订供水用水合同。 -/
def norm_5dca7e863091_29 : Norm := ⟨"城市公共供水单位", "与用水单位和个人签订供水用水合同", .require⟩
theorem cases_5dca7e863091_29 : Cases norm_5dca7e863091_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　二次供水设施运行管理单位应当采取污染防治措施，保证水质符合国家标准，确保供水安全。 -/
def norm_5dca7e863091_38 : Norm := ⟨"二次供水设施运行管理单位", "采取污染防治措施，保证水质符合国家标准，确保供水安全", .require⟩
theorem cases_5dca7e863091_38 : Cases norm_5dca7e863091_38 .aligned .opposed := obligation _ _

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
-/
/- 原文节选　第十三条　城市道路养护单位应当严格执行城市道路养护、维修的技术规范，定期对城市道路进行养护、维修，确保养护、维修工程的质量。 -/
def norm_4cba56d63f79_13 : Norm := ⟨"城市道路养护单位", "严格执行城市道路养护、维修的技术规范，定期对城市道路进行养护、维修，确保养护、维修工程的质量", .require⟩
theorem cases_4cba56d63f79_13 : Cases norm_4cba56d63f79_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　排放油烟污染物的餐饮服务业经营者应当按照规定安装油烟净化等污染防治设施并保持正常使用。 -/
def norm_4cba56d63f79_25 : Norm := ⟨"排放油烟污染物的餐饮服务业经营者", "按照规定安装油烟净化等污染防治设施并保持正常使用", .require⟩
theorem cases_4cba56d63f79_25 : Cases norm_4cba56d63f79_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　负有城市管理职责的部门应当落实行政执法责任制，坚持执法与普法、管理与服务、处罚与教育相结合，严格规范公正文明执法。 -/
def norm_4cba56d63f79_31 : Norm := ⟨"负有城市管理职责的部门", "落实行政执法责任制，坚持执法与普法、管理与服务、处罚与教育相结合，严格规范公正文明执法", .require⟩
theorem cases_4cba56d63f79_31 : Cases norm_4cba56d63f79_31 .aligned .opposed := obligation _ _

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
-/
/- 原文节选　第三条　本市各级人民政府应当依法保障公民行使集会、游行、示威的权利。 -/
def norm_4ea976024e74_3 : Norm := ⟨"本市各级人民政府", "依法保障公民行使集会、游行、示威的权利", .require⟩
theorem cases_4ea976024e74_3 : Cases norm_4ea976024e74_3 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　国家机关工作人员不得组织或者参加违背有关法律、法规规定的国家机关工作人员职责、义务的集会、游行、示威。 -/
def norm_4ea976024e74_16 : Norm := ⟨"国家机关工作人员", "组织或者参加违背有关法律、法规规定的国家机关工作人员职责、义务的集会、游行、示威", .forbid⟩
theorem cases_4ea976024e74_16 : Cases norm_4ea976024e74_16 .opposed .aligned := prohibition _ _

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
-/
/- 原文节选　第十八条　市政市容主管部门应当建立市容环境卫生责任考评制度，并组织检查。 -/
def norm_bd5b83cfad63_18 : Norm := ⟨"市政市容主管部门", "建立市容环境卫生责任考评制度，并组织检查", .require⟩
theorem cases_bd5b83cfad63_18 : Cases norm_bd5b83cfad63_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　任何单位和个人不得占用城市道路、人行地下过街通道及其它公共场所堆放物料、摆摊设点，影响市容环境卫生。 -/
def norm_bd5b83cfad63_23 : Norm := ⟨"任何单位和个人", "占用城市道路、人行地下过街通道及其它公共场所堆放物料、摆摊设点，影响市容环境卫生", .forbid⟩
theorem cases_bd5b83cfad63_23 : Cases norm_bd5b83cfad63_23 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　市市政市容主管部门应当会同有关部门，依据拉萨市城市总体规划，组织编制夜景照明专项规划，报市人民政府批准后组织实施。 -/
def norm_bd5b83cfad63_30 : Norm := ⟨"市市政市容主管部门", "会同有关部门，依据拉萨市城市总体规划，组织编制夜景照明专项规划，报市人民政府批准后组织实施", .require⟩
theorem cases_bd5b83cfad63_30 : Cases norm_bd5b83cfad63_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　道路以及公共场所的清扫作业单位应当按照作业规范和环境卫生标准要求，定时清扫，及时保洁。 -/
def norm_bd5b83cfad63_33 : Norm := ⟨"道路以及公共场所的清扫作业单位", "按照作业规范和环境卫生标准要求，定时清扫，及时保洁", .require⟩
theorem cases_bd5b83cfad63_33 : Cases norm_bd5b83cfad63_33 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　国土资源规划主管部门以及住房和城乡建设主管部门应当会同市政市容主管部门共同做好环境卫生设施建设规划管理工作。 -/
def norm_bd5b83cfad63_52 : Norm := ⟨"国土资源规划主管部门以及住房和城乡建设主管部门", "会同市政市容主管部门共同做好环境卫生设施建设规划管理工作", .require⟩
theorem cases_bd5b83cfad63_52 : Cases norm_bd5b83cfad63_52 .aligned .opposed := obligation _ _

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
-/
/- 原文节选　第十二条　施工单位应当建立建筑垃圾管理台账，分类收集、贮存和及时清运施工过程中产生的建筑垃圾，采取有效措施防止混合已分类的建筑垃圾，并将建筑垃圾的产生量与种类、清运时间、处置去向等信息在施工现场公示，接受社会监督。 -/
def norm_d62f32ccbf35_12 : Norm := ⟨"施工单位", "建立建筑垃圾管理台账，分类收集、贮存和及时清运施工过程中产生的建筑垃圾，采取有效措施防止混合已分类的建筑垃圾，并将建筑垃圾的产生量与种类、清运时间、处置去向等信息在施工现场公示，接受社会监督", .require⟩
theorem cases_d62f32ccbf35_12 : Cases norm_d62f32ccbf35_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　施工单位应当编制建筑垃圾处理方案，采取污染防治措施，并向工程所在地县（区）建筑垃圾主管部门备案。 -/
def norm_d62f32ccbf35_13 : Norm := ⟨"施工单位", "编制建筑垃圾处理方案，采取污染防治措施，并向工程所在地县（区）建筑垃圾主管部门备案", .require⟩
theorem cases_d62f32ccbf35_13 : Cases norm_d62f32ccbf35_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市城市管理主管部门应当会同发展改革、自然资源、住房和城乡建设等部门，根据城市国土空间总体规划，对建筑垃圾消纳等设施的设置编制专项规划，明确建筑垃圾消纳场所设置布局、规模及建设计划等内容，报本级人民政府批准后向社会公布。 -/
def norm_d62f32ccbf35_21 : Norm := ⟨"市城市管理主管部门", "会同发展改革、自然资源、住房和城乡建设等部门，根据城市国土空间总体规划，对建筑垃圾消纳等设施的设置编制专项规划，明确建筑垃圾消纳场所设置布局、规模及建设计划等内容，报本级人民政府批准后向社会公布", .require⟩
theorem cases_d62f32ccbf35_21 : Cases norm_d62f32ccbf35_21 .aligned .opposed := obligation _ _

/- 《拉萨市拉鲁湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f78a1f1a23a2
-/
/- 原文节选　第五条　市人民政府应当加强对自然保护区保护和管理工作的领导，将自然保护区发展规划纳入国民经济和社会发展计划，保护和管理经费列入财政预算。 -/
def norm_debea8418514_5 : Norm := ⟨"市人民政府", "加强对自然保护区保护和管理工作的领导，将自然保护区发展规划纳入国民经济和社会发展计划，保护和管理经费列入财政预算", .require⟩
theorem cases_debea8418514_5 : Cases norm_debea8418514_5 .aligned .opposed := obligation _ _

/- 《拉萨市拉鲁湿地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813fede5498
-/
/- 原文节选　第五条　市人民政府应当加强对保护区及其水源区保护和管理工作的领导，将湿地保护规划纳入国民经济和社会发展计划。 -/
def norm_49b6eea29375_5 : Norm := ⟨"市人民政府", "加强对保护区及其水源区保护和管理工作的领导，将湿地保护规划纳入国民经济和社会发展计划", .require⟩
theorem cases_49b6eea29375_5 : Cases norm_49b6eea29375_5 .aligned .opposed := obligation _ _

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
-/
/- 原文节选　第八条　各县（区）人民政府应当根据机动车停车场专项规划，制定公共停车场年度建设计划并组织实施。 -/
def norm_a19eb95e29a2_8 : Norm := ⟨"各县（区）人民政府", "根据机动车停车场专项规划，制定公共停车场年度建设计划并组织实施", .require⟩
theorem cases_a19eb95e29a2_8 : Cases norm_a19eb95e29a2_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　城市管理主管部门应当会同大数据主管部门，组织建设智慧停车信息平台，将经营性机动车停车场的使用情况、收费标准等信息向社会公开，实现信息共享。 -/
def norm_a19eb95e29a2_11 : Norm := ⟨"城市管理主管部门", "会同大数据主管部门，组织建设智慧停车信息平台，将经营性机动车停车场的使用情况、收费标准等信息向社会公开，实现信息共享", .require⟩
theorem cases_a19eb95e29a2_11 : Cases norm_a19eb95e29a2_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　自然资源主管部门应当加强独立新建机动车停车场用地保障，积极利用城市边角空地、疏解腾退用地、可利用预留用地增建停车场。 -/
def norm_a19eb95e29a2_13 : Norm := ⟨"自然资源主管部门", "加强独立新建机动车停车场用地保障，积极利用城市边角空地、疏解腾退用地、可利用预留用地增建停车场", .require⟩
theorem cases_a19eb95e29a2_13 : Cases norm_a19eb95e29a2_13 .aligned .opposed := obligation _ _

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
-/
/- 原文节选　第二十七条　县（区）人民政府住房和城乡建设行政主管部门应当加强对村庄建筑施工人员的技能培训，鼓励农牧民将住房交由建筑施工企业、建筑劳务承包队伍或者经过技能培训的施工人员承建。 -/
def norm_b75d8a82e50c_27 : Norm := ⟨"县（区）人民政府住房和城乡建设行政主管部门", "加强对村庄建筑施工人员的技能培训，鼓励农牧民将住房交由建筑施工企业、建筑劳务承包队伍或者经过技能培训的施工人员承建", .require⟩
theorem cases_b75d8a82e50c_27 : Cases norm_b75d8a82e50c_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　村民委员会应当加强对村庄基础设施、公共设施的后期管理，指定专人负责管护工作，明确管护责任，确保村庄内建筑和公共设施的正常使用。 -/
def norm_b75d8a82e50c_33 : Norm := ⟨"村民委员会", "加强对村庄基础设施、公共设施的后期管理，指定专人负责管护工作，明确管护责任，确保村庄内建筑和公共设施的正常使用", .require⟩
theorem cases_b75d8a82e50c_33 : Cases norm_b75d8a82e50c_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　乡（镇）人民政府应当采取措施，保护村庄饮用水水源，防治水污染，改善供水条件，保证水质达到国家规定的生活饮用水卫生标准。 -/
def norm_b75d8a82e50c_34 : Norm := ⟨"乡（镇）人民政府", "采取措施，保护村庄饮用水水源，防治水污染，改善供水条件，保证水质达到国家规定的生活饮用水卫生标准", .require⟩
theorem cases_b75d8a82e50c_34 : Cases norm_b75d8a82e50c_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　乡（镇）人民政府应当加强对村庄周边的土地、林地、草场等自然生态景观、周边绿色山野空间景观的保护，有计划地进行绿化造林，美化环境。 -/
def norm_b75d8a82e50c_35 : Norm := ⟨"乡（镇）人民政府", "加强对村庄周边的土地、林地、草场等自然生态景观、周边绿色山野空间景观的保护，有计划地进行绿化造林，美化环境", .require⟩
theorem cases_b75d8a82e50c_35 : Cases norm_b75d8a82e50c_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　乡（镇）人民政府应当加强对村庄建设的监督管理，建立巡查报告制度，定期巡查村庄建设情况。 -/
def norm_b75d8a82e50c_36 : Norm := ⟨"乡（镇）人民政府", "加强对村庄建设的监督管理，建立巡查报告制度，定期巡查村庄建设情况", .require⟩
theorem cases_b75d8a82e50c_36 : Cases norm_b75d8a82e50c_36 .aligned .opposed := obligation _ _

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
-/
/- 原文节选　第六条　各级人民政府应当提高对水利工程投入的总体水平，并逐年加大水利工程维修、养护、加固的投入比例。 -/
def norm_f6f1d07f3e52_6 : Norm := ⟨"各级人民政府", "提高对水利工程投入的总体水平，并逐年加大水利工程维修、养护、加固的投入比例", .require⟩
theorem cases_f6f1d07f3e52_6 : Cases norm_f6f1d07f3e52_6 .aligned .opposed := obligation _ _

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
-/
/- 原文节选　第十一条　水主管部门应当根据开发、利用水资源和防治水害的综合规划，制定中长期实施计划，有步骤地组织实施。 -/
def norm_d3f1b09438f5_11 : Norm := ⟨"水主管部门", "根据开发、利用水资源和防治水害的综合规划，制定中长期实施计划，有步骤地组织实施", .require⟩
theorem cases_d3f1b09438f5_11 : Cases norm_d3f1b09438f5_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　开采地下水的单位和个人应当按照统一规划，接受水主管部门监督管理。 -/
def norm_d3f1b09438f5_19 : Norm := ⟨"开采地下水的单位和个人", "按照统一规划，接受水主管部门监督管理", .require⟩
theorem cases_d3f1b09438f5_19 : Cases norm_d3f1b09438f5_19 .aligned .opposed := obligation _ _

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
-/
/- 原文节选　第十条　市人民政府应当组织发展改革、财政、自然资源、生态环境、住房和城乡建设、农业农村、水行政、交通运输、应急管理、林业和草原、城市管理、气象等部门，编制相关工程建设标准图集和技术导则，指导海绵城市建设。 -/
def norm_f4b7430b8971_10 : Norm := ⟨"市人民政府", "组织发展改革、财政、自然资源、生态环境、住房和城乡建设、农业农村、水行政、交通运输、应急管理、林业和草原、城市管理、气象等部门，编制相关工程建设标准图集和技术导则，指导海绵城市建设", .require⟩
theorem cases_f4b7430b8971_10 : Cases norm_f4b7430b8971_10 .aligned .opposed := obligation _ _

/- 《拉萨市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
-/
/- 原文节选　第八条　单位和个人应当积极参加爱国卫生活动，有权投诉、举报妨害和破坏爱国卫生活动的行为。 -/
def norm_89b5bd1e1f8d_8 : Norm := ⟨"单位和个人", "积极参加爱国卫生活动，有权投诉、举报妨害和破坏爱国卫生活动的行为", .require⟩
theorem cases_89b5bd1e1f8d_8 : Cases norm_89b5bd1e1f8d_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当按照国家卫生城市标准持续开展卫生城市巩固提升活动，全面提升公共卫生环境建设管理水平。 -/
def norm_89b5bd1e1f8d_10 : Norm := ⟨"市人民政府", "按照国家卫生城市标准持续开展卫生城市巩固提升活动，全面提升公共卫生环境建设管理水平", .require⟩
theorem cases_89b5bd1e1f8d_10 : Cases norm_89b5bd1e1f8d_10 .aligned .opposed := obligation _ _

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
-/
/- 原文节选　第六条　物业管理行业组织应当加强物业服务人从业人员培训，按照属地管理原则协助当地政府有关部门调解处理物业管理纠纷。 -/
def norm_6ce3c5d2fad8_6 : Norm := ⟨"物业管理行业组织", "加强物业服务人从业人员培训，按照属地管理原则协助当地政府有关部门调解处理物业管理纠纷", .require⟩
theorem cases_6ce3c5d2fad8_6 : Cases norm_6ce3c5d2fad8_6 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　业主应当按照物业服务合同的约定，按时交纳物业服务费用。 -/
def norm_6ce3c5d2fad8_57 : Norm := ⟨"业主", "按照物业服务合同的约定，按时交纳物业服务费用", .require⟩
theorem cases_6ce3c5d2fad8_57 : Cases norm_6ce3c5d2fad8_57 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　建设单位应当按照法律、法规规定的保修期限和保修范围，承担物业的保修责任。 -/
def norm_6ce3c5d2fad8_65 : Norm := ⟨"建设单位", "按照法律、法规规定的保修期限和保修范围，承担物业的保修责任", .require⟩
theorem cases_6ce3c5d2fad8_65 : Cases norm_6ce3c5d2fad8_65 .aligned .opposed := obligation _ _

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
-/
/- 原文节选　第二十四条　乡镇人民政府应当指导村民委员会，充分利用水旁、路旁、村旁、宅旁的地势和条件实施绿化美化。 -/
def norm_e4e2300e5ea0_24 : Norm := ⟨"乡镇人民政府", "指导村民委员会，充分利用水旁、路旁、村旁、宅旁的地势和条件实施绿化美化", .require⟩
theorem cases_e4e2300e5ea0_24 : Cases norm_e4e2300e5ea0_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　林业和草原主管部门及其有关部门应当加强城市周边山体植树造林，突出森林的生态效益和社会效益，打造集生态保护、游园休憩、视觉景观等多重成果为一体的山体绿化工程。 -/
def norm_e4e2300e5ea0_26 : Norm := ⟨"林业和草原主管部门及其有关部门", "加强城市周边山体植树造林，突出森林的生态效益和社会效益，打造集生态保护、游园休憩、视觉景观等多重成果为一体的山体绿化工程", .require⟩
theorem cases_e4e2300e5ea0_26 : Cases norm_e4e2300e5ea0_26 .aligned .opposed := obligation _ _

/- 《拉萨市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b
-/
/- 原文节选　第十四条　县（区）网格化工作机构应当统一专职网格员标志标识，发放工作证件，配备必要的装备设备。 -/
def norm_03d3aea62d63_14 : Norm := ⟨"县（区）网格化工作机构", "统一专职网格员标志标识，发放工作证件，配备必要的装备设备", .require⟩
theorem cases_03d3aea62d63_14 : Cases norm_03d3aea62d63_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市网格化服务管理工作主管部门应当加强网格员队伍建设，建立健全网格员教育培训、考核评价、奖惩激励等工作机制，建立专职网格员员额管理、动态补充机制，提高网格员服务管理能力。 -/
def norm_03d3aea62d63_16 : Norm := ⟨"市网格化服务管理工作主管部门", "加强网格员队伍建设，建立健全网格员教育培训、考核评价、奖惩激励等工作机制，建立专职网格员员额管理、动态补充机制，提高网格员服务管理能力", .require⟩
theorem cases_03d3aea62d63_16 : Cases norm_03d3aea62d63_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　乡镇（街道）网格化工作机构应当通过设立公示牌、发放联系卡等方式以国家通用文字和藏文公布网格名称、区域范围、网格员姓名以及联系方式、监督举报电话等信息。 -/
def norm_03d3aea62d63_20 : Norm := ⟨"乡镇（街道）网格化工作机构", "通过设立公示牌、发放联系卡等方式以国家通用文字和藏文公布网格名称、区域范围、网格员姓名以及联系方式、监督举报电话等信息", .require⟩
theorem cases_03d3aea62d63_20 : Cases norm_03d3aea62d63_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市网格化服务管理工作主管部门应当会同相关部门加强网格化服务管理数字化建设，建立全市统一、共享共用的网格化服务管理信息平台，负责平台的运营和维护。 -/
def norm_03d3aea62d63_25 : Norm := ⟨"市网格化服务管理工作主管部门", "会同相关部门加强网格化服务管理数字化建设，建立全市统一、共享共用的网格化服务管理信息平台，负责平台的运营和维护", .require⟩
theorem cases_03d3aea62d63_25 : Cases norm_03d3aea62d63_25 .aligned .opposed := obligation _ _

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
-/
/- 原文节选　第五条　拉萨市人民政府应当加强对老城区保护工作的统一领导，将老城区保护纳入国民经济和社会发展计划，所需经费列入财政预算。 -/
def norm_f03be32c6508_5 : Norm := ⟨"拉萨市人民政府", "加强对老城区保护工作的统一领导，将老城区保护纳入国民经济和社会发展计划，所需经费列入财政预算", .require⟩
theorem cases_f03be32c6508_5 : Cases norm_f03be32c6508_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　拉萨市人民政府应当鼓励企业、事业单位、社会团体，其他组织和个人参与老城区的保护。 -/
def norm_f03be32c6508_7 : Norm := ⟨"拉萨市人民政府", "鼓励企业、事业单位、社会团体，其他组织和个人参与老城区的保护", .require⟩
theorem cases_f03be32c6508_7 : Cases norm_f03be32c6508_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　拉萨市人民政府应当对保护老城区作出突出贡献的组织和个人，给予表彰、奖励。 -/
def norm_f03be32c6508_8 : Norm := ⟨"拉萨市人民政府", "对保护老城区作出突出贡献的组织和个人，给予表彰、奖励", .require⟩
theorem cases_f03be32c6508_8 : Cases norm_f03be32c6508_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　任何单位和个人不得损毁传统建（构）筑物的保护标志。 -/
def norm_f03be32c6508_18 : Norm := ⟨"任何单位和个人", "损毁传统建（构）筑物的保护标志", .forbid⟩
theorem cases_f03be32c6508_18 : Cases norm_f03be32c6508_18 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　老城区保护机构应当加强垃圾网点的标准化建设，推行生活垃圾分类和袋装化，实行定时定点清理。 -/
def norm_f03be32c6508_21 : Norm := ⟨"老城区保护机构", "加强垃圾网点的标准化建设，推行生活垃圾分类和袋装化，实行定时定点清理", .require⟩
theorem cases_f03be32c6508_21 : Cases norm_f03be32c6508_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　拉萨市人民政府应当有计划地将老城区内的单位向新城区分流。 -/
def norm_f03be32c6508_30 : Norm := ⟨"拉萨市人民政府", "有计划地将老城区内的单位向新城区分流", .require⟩
theorem cases_f03be32c6508_30 : Cases norm_f03be32c6508_30 .aligned .opposed := obligation _ _

end LocalLaw.Duty
