import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
-/
/- 原文节选　第五十六条　调查委员会应当向市人民代表大会提出调查报告。 -/
def norm_e0cec71978f7_56 : Norm := ⟨"调查委员会", "向市人民代表大会提出调查报告", .require⟩
theorem cases_e0cec71978f7_56 : Cases norm_e0cec71978f7_56 .aligned .opposed := obligation _ _

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
-/
/- 原文节选　第五条　葡萄干行业协会应当加强行业自律，建立行业规范，发挥服务协调作用，依法为葡萄干生产经营者提供生产技术、信息等服务。 -/
def norm_c22d4a6dd07b_5 : Norm := ⟨"葡萄干行业协会", "加强行业自律，建立行业规范，发挥服务协调作用，依法为葡萄干生产经营者提供生产技术、信息等服务", .require⟩
theorem cases_c22d4a6dd07b_5 : Cases norm_c22d4a6dd07b_5 .aligned .opposed := obligation _ _

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
-/
/- 原文节选　第十条　常务委员会应当编制立法规划和年度立法计划，根据需要编制专项立法计划。 -/
def norm_6a70113aa015_10 : Norm := ⟨"常务委员会", "编制立法规划和年度立法计划，根据需要编制专项立法计划", .require⟩
theorem cases_6a70113aa015_10 : Cases norm_6a70113aa015_10 .aligned .opposed := obligation _ _

/- 《吐鲁番市地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13f478c40e50
-/
/- 原文节选　第十一条　区（县）人民政府水行政主管部门应当根据自治区人民政府下达的地下水取水总量控制和地下水水位控制指标，制定地下水取水总量控制方案和地下水水位控制目标。 -/
def norm_ae5f29ab3957_11 : Norm := ⟨"区（县）人民政府水行政主管部门", "根据自治区人民政府下达的地下水取水总量控制和地下水水位控制指标，制定地下水取水总量控制方案和地下水水位控制目标", .require⟩
theorem cases_ae5f29ab3957_11 : Cases norm_ae5f29ab3957_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　区（县）人民政府水行政主管部门应当按照地下水取水总量控制方案和地下水水位控制目标制定年度地下水取水计划，并报市人民政府水行政主管部门备案。 -/
def norm_ae5f29ab3957_12 : Norm := ⟨"区（县）人民政府水行政主管部门", "按照地下水取水总量控制方案和地下水水位控制目标制定年度地下水取水计划，并报市人民政府水行政主管部门备案", .require⟩
theorem cases_ae5f29ab3957_12 : Cases norm_ae5f29ab3957_12 .aligned .opposed := obligation _ _

/- 《吐鲁番市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062
-/
/- 原文节选　第十八条　任何单位和个人不得占用、损坏、擅自迁移环境卫生设施。 -/
def norm_e4f296a0cd49_18 : Norm := ⟨"任何单位和个人", "占用、损坏、擅自迁移环境卫生设施", .forbid⟩
theorem cases_e4f296a0cd49_18 : Cases norm_e4f296a0cd49_18 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　乡（镇）人民政府应当建立农村环境卫生整治责任制，与农村网格化管理和联户长制度相衔接。 -/
def norm_e4f296a0cd49_20 : Norm := ⟨"乡（镇）人民政府", "建立农村环境卫生整治责任制，与农村网格化管理和联户长制度相衔接", .require⟩
theorem cases_e4f296a0cd49_20 : Cases norm_e4f296a0cd49_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　村（居）民委员会应当对环境卫生整治负责，通过召集村（居）民代表会议，依法将环境卫生整治纳入村规民约并组织实施。 -/
def norm_e4f296a0cd49_21 : Norm := ⟨"村（居）民委员会", "对环境卫生整治负责，通过召集村（居）民代表会议，依法将环境卫生整治纳入村规民约并组织实施", .require⟩
theorem cases_e4f296a0cd49_21 : Cases norm_e4f296a0cd49_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　区（县）人民政府住房和城乡建设部门应当科学确定农村垃圾分类、收集、转运、处置模式，逐步实现农村垃圾分类减量和资源化利用。 -/
def norm_e4f296a0cd49_23 : Norm := ⟨"区（县）人民政府住房和城乡建设部门", "科学确定农村垃圾分类、收集、转运、处置模式，逐步实现农村垃圾分类减量和资源化利用", .require⟩
theorem cases_e4f296a0cd49_23 : Cases norm_e4f296a0cd49_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　乡（镇）人民政府应当按照维护水生态安全和经济适用、村民接受、方便维护的原则普及卫生厕所，实施厕所粪污治理。 -/
def norm_e4f296a0cd49_27 : Norm := ⟨"乡（镇）人民政府", "按照维护水生态安全和经济适用、村民接受、方便维护的原则普及卫生厕所，实施厕所粪污治理", .require⟩
theorem cases_e4f296a0cd49_27 : Cases norm_e4f296a0cd49_27 .aligned .opposed := obligation _ _

/- 《吐鲁番市城镇居民住宅小区电动车停放充电消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8e1df196031
-/
/- 原文节选　第五条　物业服务企业应当按照法律、法规和物业服务合同约定，履行居民住宅小区电动车停放充电消防安全职责。 -/
def norm_0e5ddd85cdab_5 : Norm := ⟨"物业服务企业", "按照法律、法规和物业服务合同约定，履行居民住宅小区电动车停放充电消防安全职责", .require⟩
theorem cases_0e5ddd85cdab_5 : Cases norm_0e5ddd85cdab_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　电动车使用人应当在符合消防安全要求的场所停放电动车、为电动车或者其电池充电，服从管理，履行消防安全义务。 -/
def norm_0e5ddd85cdab_8 : Norm := ⟨"电动车使用人", "在符合消防安全要求的场所停放电动车、为电动车或者其电池充电，服从管理，履行消防安全义务", .require⟩
theorem cases_0e5ddd85cdab_8 : Cases norm_0e5ddd85cdab_8 .aligned .opposed := obligation _ _

/- 《吐鲁番市婚丧事宜移风易俗规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940234d57b0edf
-/
/- 原文节选　第八条　民政部门应当对领取结婚证的公民现场进行移风易俗、婚事新办宣传教育，引导公民婚事新办，抵制高价彩礼、奢华婚礼。 -/
def norm_80b63f73ca76_8 : Norm := ⟨"民政部门", "对领取结婚证的公民现场进行移风易俗、婚事新办宣传教育，引导公民婚事新办，抵制高价彩礼、奢华婚礼", .require⟩
theorem cases_80b63f73ca76_8 : Cases norm_80b63f73ca76_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　民政等有关部门应当合理划定允许实施祭扫活动区域，引导群众在传统祭日规范开展祭扫活动。 -/
def norm_80b63f73ca76_11 : Norm := ⟨"民政等有关部门", "合理划定允许实施祭扫活动区域，引导群众在传统祭日规范开展祭扫活动", .require⟩
theorem cases_80b63f73ca76_11 : Cases norm_80b63f73ca76_11 .aligned .opposed := obligation _ _

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
-/
/- 原文节选　第九条　公民应当践行社会主义核心价值观，加强社会公德、职业道德、家庭美德、个人品德修养，遵守法律法规、公序良俗和文明行为规范。 -/
def norm_830dcdfbbb1d_9 : Norm := ⟨"公民", "践行社会主义核心价值观，加强社会公德、职业道德、家庭美德、个人品德修养，遵守法律法规、公序良俗和文明行为规范", .require⟩
theorem cases_830dcdfbbb1d_9 : Cases norm_830dcdfbbb1d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　医疗机构应当加强医务人员职业道德教育，优化医疗服务流程，提高医疗服务质量，加强医患沟通，营造温馨和谐就医环境。 -/
def norm_830dcdfbbb1d_17 : Norm := ⟨"医疗机构", "加强医务人员职业道德教育，优化医疗服务流程，提高医疗服务质量，加强医患沟通，营造温馨和谐就医环境", .require⟩
theorem cases_830dcdfbbb1d_17 : Cases norm_830dcdfbbb1d_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　商品经营者和服务人员应当依法经营，文明服务，保障消费者合法权益。 -/
def norm_830dcdfbbb1d_18 : Norm := ⟨"商品经营者和服务人员", "依法经营，文明服务，保障消费者合法权益", .require⟩
theorem cases_830dcdfbbb1d_18 : Cases norm_830dcdfbbb1d_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　区（县）人民政府及有关部门应当指导、支持居（村）民委员会和业主委员会，制定居民公约、村规民约和业主公约，引导文明行为。 -/
def norm_830dcdfbbb1d_27 : Norm := ⟨"区（县）人民政府及有关部门", "指导、支持居（村）民委员会和业主委员会，制定居民公约、村规民约和业主公约，引导文明行为", .require⟩
theorem cases_830dcdfbbb1d_27 : Cases norm_830dcdfbbb1d_27 .aligned .opposed := obligation _ _

/- 《吐鲁番市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8e813ca4c64
-/
/- 原文节选　第四条　吐鲁番市人民政府应当加强百里风区极端天气监测网络建设，合理增设气象、地质、水文等监测站点，运用物联网、大数据等技术提升监测精度与时效性，实现对极端天气及气象因素引发的次生、衍生灾害的全时段、全方位监测。 -/
def norm_7881e297d18d_4 : Norm := ⟨"吐鲁番市人民政府", "加强百里风区极端天气监测网络建设，合理增设气象、地质、水文等监测站点，运用物联网、大数据等技术提升监测精度与时效性，实现对极端天气及气象因素引发的次生、衍生灾害的全时段、全方位监测", .require⟩
theorem cases_7881e297d18d_4 : Cases norm_7881e297d18d_4 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　吐鲁番市人民政府及其有关部门应当在百里风区公路沿线科学设置物资储备点位，储备生活必需品和应急处置装备等必要物资，动态更新、维护，确保应急物资储备充足、调配有序。 -/
def norm_7881e297d18d_12 : Norm := ⟨"吐鲁番市人民政府及其有关部门", "在百里风区公路沿线科学设置物资储备点位，储备生活必需品和应急处置装备等必要物资，动态更新、维护，确保应急物资储备充足、调配有序", .require⟩
theorem cases_7881e297d18d_12 : Cases norm_7881e297d18d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　吐鲁番市人民政府应当组织开展百里风区公路极端天气应对防范知识宣传教育活动和必要的应急演练，通过多种形式向公众普及防灾避险、自救互救知识，提高公众防范应对意识与应对能力。 -/
def norm_7881e297d18d_17 : Norm := ⟨"吐鲁番市人民政府", "组织开展百里风区公路极端天气应对防范知识宣传教育活动和必要的应急演练，通过多种形式向公众普及防灾避险、自救互救知识，提高公众防范应对意识与应对能力", .require⟩
theorem cases_7881e297d18d_17 : Cases norm_7881e297d18d_17 .aligned .opposed := obligation _ _

/- 《吐鲁番市艾丁湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc3187084ab8
-/
/- 原文节选　第八条　高昌区人民政府林业和草原主管部门应当会同有关部门，依据国土空间规划、自治区重点流域水生态环境保护规划和湿地保护规划，编制艾丁湖湿地保护规划，报高昌区人民政府批准后组织实施。 -/
def norm_32a54ee923d0_8 : Norm := ⟨"高昌区人民政府林业和草原主管部门", "会同有关部门，依据国土空间规划、自治区重点流域水生态环境保护规划和湿地保护规划，编制艾丁湖湿地保护规划，报高昌区人民政府批准后组织实施", .require⟩
theorem cases_32a54ee923d0_8 : Cases norm_32a54ee923d0_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　高昌区人民政府林业和草原主管部门应当定期组织开展艾丁湖湿地的资源调查和评估工作，对水环境、湿地生态特征、湿地植被演替、湿地保护类群的动态变化及时进行监测，并根据调查、评估和监测情况有针对性地制定保护和修复措施。 -/
def norm_32a54ee923d0_9 : Norm := ⟨"高昌区人民政府林业和草原主管部门", "定期组织开展艾丁湖湿地的资源调查和评估工作，对水环境、湿地生态特征、湿地植被演替、湿地保护类群的动态变化及时进行监测，并根据调查、评估和监测情况有针对性地制定保护和修复措施", .require⟩
theorem cases_32a54ee923d0_9 : Cases norm_32a54ee923d0_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　高昌区人民政府应当合理利用湿地资源，根据艾丁湖湿地保护规划和生态旅游等专项规划，依法依规开展符合湿地保护要求的生态旅游、生态农业、生态教育、自然体验等活动，适度控制种植、养殖等湿地利用规模。 -/
def norm_32a54ee923d0_10 : Norm := ⟨"高昌区人民政府", "合理利用湿地资源，根据艾丁湖湿地保护规划和生态旅游等专项规划，依法依规开展符合湿地保护要求的生态旅游、生态农业、生态教育、自然体验等活动，适度控制种植、养殖等湿地利用规模", .require⟩
theorem cases_32a54ee923d0_10 : Cases norm_32a54ee923d0_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当建立艾丁湖湿地生态补水协调机制，通过建设节水型社会、治理地下水超采、调整产业结构、合理配置水资源、优先使用再生水、推广应用农业高效节水灌溉技术等措施，保障艾丁湖湿地生态用水需求，提升艾丁湖湿地地下水位。 -/
def norm_32a54ee923d0_12 : Norm := ⟨"市人民政府", "建立艾丁湖湿地生态补水协调机制，通过建设节水型社会、治理地下水超采、调整产业结构、合理配置水资源、优先使用再生水、推广应用农业高效节水灌溉技术等措施，保障艾丁湖湿地生态用水需求，提升艾丁湖湿地地下水位", .require⟩
theorem cases_32a54ee923d0_12 : Cases norm_32a54ee923d0_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　高昌区人民政府应当建立艾丁湖湿地保护行政执法协调联动机制，定期召开联席会议，开展联合执法，依法查处破坏艾丁湖湿地的违法行为。 -/
def norm_32a54ee923d0_18 : Norm := ⟨"高昌区人民政府", "建立艾丁湖湿地保护行政执法协调联动机制，定期召开联席会议，开展联合执法，依法查处破坏艾丁湖湿地的违法行为", .require⟩
theorem cases_32a54ee923d0_18 : Cases norm_32a54ee923d0_18 .aligned .opposed := obligation _ _

end LocalLaw.Duty
