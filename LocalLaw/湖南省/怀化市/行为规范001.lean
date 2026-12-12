import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《怀化市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b20aa41d4ef6
-/
/- 原文节选　第六条　公民应当爱党爱国爱社会主义，铸牢中华民族共同体意识，维护国家安全、荣誉和利益，践行社会主义核心价值观，遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，遵守宪法、法律、法规、公序良俗以及其他文明行为规范，注重国际交往文明礼仪，树立和提升怀化国际陆港之城文明形象。 -/
def norm_14cdf8b422bc_6 : Norm := ⟨"公民", "爱党爱国爱社会主义，铸牢中华民族共同体意识，维护国家安全、荣誉和利益，践行社会主义核心价值观，遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，遵守宪法、法律、法规、公序良俗以及其他文明行为规范，注重国际交往文明礼仪，树立和提升怀化国际陆港之城文明形象", .require⟩
theorem cases_14cdf8b422bc_6 : Cases norm_14cdf8b422bc_6 .aligned .opposed := obligation _ _

/- 《怀化国际陆港建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd78e11e2265a
-/
/- 原文节选　第八条　市人民政府应当组织协调有关主管部门，加快申报建设跨境电子商务综合试验区、海关指定监管场地、保税物流中心和综合保税区，推动口岸平台功能完善。 -/
def norm_c32f4876f2f3_8 : Norm := ⟨"市人民政府", "组织协调有关主管部门，加快申报建设跨境电子商务综合试验区、海关指定监管场地、保税物流中心和综合保税区，推动口岸平台功能完善", .require⟩
theorem cases_c32f4876f2f3_8 : Cases norm_c32f4876f2f3_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当鼓励、引导全社会加大科技创新研发经费投入，支持各类科技计划项目、科技基础设施在怀化国际陆港优先布局和建设，加强企业和高等院校、科研院所、产业园区的产学研合作，统筹推进关键共性技术和前沿引领技术研发、转化、利用。 -/
def norm_c32f4876f2f3_14 : Norm := ⟨"市人民政府", "鼓励、引导全社会加大科技创新研发经费投入，支持各类科技计划项目、科技基础设施在怀化国际陆港优先布局和建设，加强企业和高等院校、科研院所、产业园区的产学研合作，统筹推进关键共性技术和前沿引领技术研发、转化、利用", .require⟩
theorem cases_c32f4876f2f3_14 : Cases norm_c32f4876f2f3_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当统筹安排新增建设用地指标，优先保障怀化国际陆港建设用地需求。 -/
def norm_c32f4876f2f3_17 : Norm := ⟨"市人民政府", "统筹安排新增建设用地指标，优先保障怀化国际陆港建设用地需求", .require⟩
theorem cases_c32f4876f2f3_17 : Cases norm_c32f4876f2f3_17 .aligned .opposed := obligation _ _

/- 《怀化市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfdc4c2d0566
-/
/- 原文节选　第十七条　传统村落所在地乡（镇）人民政府应当组织村民委员会对传统村落内有损毁危险的传统建筑进行定期普查登记，并将结果报上一级人民政府住房和城乡建设主管部门。 -/
def norm_d9d0476b263e_17 : Norm := ⟨"传统村落所在地乡（镇）人民政府", "组织村民委员会对传统村落内有损毁危险的传统建筑进行定期普查登记，并将结果报上一级人民政府住房和城乡建设主管部门", .require⟩
theorem cases_d9d0476b263e_17 : Cases norm_d9d0476b263e_17 .aligned .opposed := obligation _ _

/- 《怀化市住宅物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017f01a378d81921
-/
/- 原文节选　第五条　新建住宅建设单位应当规范设置电动摩托车、电动自行车充电设施。 -/
def norm_6ec543ecdfa1_5 : Norm := ⟨"新建住宅建设单位", "规范设置电动摩托车、电动自行车充电设施", .require⟩
theorem cases_6ec543ecdfa1_5 : Cases norm_6ec543ecdfa1_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　新建住宅建设单位应当配套建设高空抛物监控系统，并与主体工程同时设计、同时施工、同时竣工验收、同时承接查验。 -/
def norm_6ec543ecdfa1_8 : Norm := ⟨"新建住宅建设单位", "配套建设高空抛物监控系统，并与主体工程同时设计、同时施工、同时竣工验收、同时承接查验", .require⟩
theorem cases_6ec543ecdfa1_8 : Cases norm_6ec543ecdfa1_8 .aligned .opposed := obligation _ _

/- 《怀化市促进快递业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181907350630190820c7eee3fb3
-/
/- 原文节选　第四条　怀化国际陆港经济开发区管理委员会应当加快推进国际快件监管平台和进出境快件集中作业设施建设。 -/
def norm_9aa399e23cf7_4 : Norm := ⟨"怀化国际陆港经济开发区管理委员会", "加快推进国际快件监管平台和进出境快件集中作业设施建设", .require⟩
theorem cases_9aa399e23cf7_4 : Cases norm_9aa399e23cf7_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市金融监督管理部门应当积极引导保险公司为快递业提供全面、优质的保险服务。 -/
def norm_9aa399e23cf7_6 : Norm := ⟨"市金融监督管理部门", "积极引导保险公司为快递业提供全面、优质的保险服务", .require⟩
theorem cases_9aa399e23cf7_6 : Cases norm_9aa399e23cf7_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　快递业主管部门应当会同乡镇人民政府、街道办事处，按照市场规律和网格化布局，在园区、社区和住宅小区等区域，组织推动快递驿站等快递末端服务设施合理布局。 -/
def norm_9aa399e23cf7_8 : Norm := ⟨"快递业主管部门", "会同乡镇人民政府、街道办事处，按照市场规律和网格化布局，在园区、社区和住宅小区等区域，组织推动快递驿站等快递末端服务设施合理布局", .require⟩
theorem cases_9aa399e23cf7_8 : Cases norm_9aa399e23cf7_8 .aligned .opposed := obligation _ _

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
-/
/- 原文节选　第二十一条　任何单位和个人不得在城市公园内举办营利性促销活动。 -/
def norm_946653ca0774_21 : Norm := ⟨"任何单位和个人", "在城市公园内举办营利性促销活动", .forbid⟩
theorem cases_946653ca0774_21 : Cases norm_946653ca0774_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　公安机关应当会同城市管理主管部门建立快捷、长效的执法保障机制，加强对城市公园执法的支持保障。 -/
def norm_946653ca0774_26 : Norm := ⟨"公安机关", "会同城市管理主管部门建立快捷、长效的执法保障机制，加强对城市公园执法的支持保障", .require⟩
theorem cases_946653ca0774_26 : Cases norm_946653ca0774_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　公园主管部门以及公园管理单位应当建立监督机制和巡查机制，在城市公园显著位置公布受理投诉、举报的电话，接受社会公众和新闻媒体的监督。 -/
def norm_946653ca0774_27 : Norm := ⟨"公园主管部门以及公园管理单位", "建立监督机制和巡查机制，在城市公园显著位置公布受理投诉、举报的电话，接受社会公众和新闻媒体的监督", .require⟩
theorem cases_946653ca0774_27 : Cases norm_946653ca0774_27 .aligned .opposed := obligation _ _

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
-/
/- 原文节选　第十三条　任何单位和个人不得擅自挖掘城市道路。 -/
def norm_4aadcdb051c4_13 : Norm := ⟨"任何单位和个人", "擅自挖掘城市道路", .forbid⟩
theorem cases_4aadcdb051c4_13 : Cases norm_4aadcdb051c4_13 .opposed .aligned := prohibition _ _

/- 原文节选　第十四条　任何单位和个人不得擅自占用城市道路、人行天桥、地下通道及其他公共场所从事设摊经营、兜售物品等活动。 -/
def norm_4aadcdb051c4_14 : Norm := ⟨"任何单位和个人", "擅自占用城市道路、人行天桥、地下通道及其他公共场所从事设摊经营、兜售物品等活动", .forbid⟩
theorem cases_4aadcdb051c4_14 : Cases norm_4aadcdb051c4_14 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　任何单位和个人不得在道路、广场等户外公共场所悬挂、张贴、涂写、刻画、散发广告品影响市容环境卫生。 -/
def norm_4aadcdb051c4_19 : Norm := ⟨"任何单位和个人", "在道路、广场等户外公共场所悬挂、张贴、涂写、刻画、散发广告品影响市容环境卫生", .forbid⟩
theorem cases_4aadcdb051c4_19 : Cases norm_4aadcdb051c4_19 .opposed .aligned := prohibition _ _

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
-/
/- 原文节选　第六条　工程建设单位应当将扬尘污染防治费用列入工程造价，并督促施工单位落实扬尘污染防治措施，督促监理单位落实扬尘污染防治监督管理责任。 -/
def norm_0abd37a36a3b_6 : Norm := ⟨"工程建设单位", "将扬尘污染防治费用列入工程造价，并督促施工单位落实扬尘污染防治措施，督促监理单位落实扬尘污染防治监督管理责任", .require⟩
theorem cases_0abd37a36a3b_6 : Cases norm_0abd37a36a3b_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　施工单位应当制定并落实具体的施工扬尘污染防治实施方案，在施工工地公示扬尘污染防治措施、责任人、扬尘监督管理主管部门等信息，落实扬尘污染防治费用专款专用制度。 -/
def norm_0abd37a36a3b_7 : Norm := ⟨"施工单位", "制定并落实具体的施工扬尘污染防治实施方案，在施工工地公示扬尘污染防治措施、责任人、扬尘监督管理主管部门等信息，落实扬尘污染防治费用专款专用制度", .require⟩
theorem cases_0abd37a36a3b_7 : Cases norm_0abd37a36a3b_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　负有扬尘污染防治管理监督职责的主管部门应当建立日常巡查制度，依法对扬尘污染防治工作进行现场监督检查，生态环境主管部门会同有关主管部门实施联合执法检查。 -/
def norm_0abd37a36a3b_24 : Norm := ⟨"负有扬尘污染防治管理监督职责的主管部门", "建立日常巡查制度，依法对扬尘污染防治工作进行现场监督检查，生态环境主管部门会同有关主管部门实施联合执法检查", .require⟩
theorem cases_0abd37a36a3b_24 : Cases norm_0abd37a36a3b_24 .aligned .opposed := obligation _ _

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
-/
/- 原文节选　第七条　市自然资源和规划主管部门应当会同公安机关交通管理、城市管理等有关主管部门根据建设项目使用性质、机动车停放需求和机动车总量发展趋势制定停车设施配建标准，报市人民政府批准后实施，并向社会公布。 -/
def norm_30470bf9a6cb_7 : Norm := ⟨"市自然资源和规划主管部门", "会同公安机关交通管理、城市管理等有关主管部门根据建设项目使用性质、机动车停放需求和机动车总量发展趋势制定停车设施配建标准，报市人民政府批准后实施，并向社会公布", .require⟩
theorem cases_30470bf9a6cb_7 : Cases norm_30470bf9a6cb_7 .aligned .opposed := obligation _ _

/- 《怀化市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a7724d3f25bb
-/
/- 原文节选　第五条　村民委员会应当结合实际，依托村务监督委员会，建立村民建房管理机制，掌握村民建房动向，规范村民建房行为，做好管理、指导和服务工作。 -/
def norm_b4ed4de3f226_5 : Norm := ⟨"村民委员会", "结合实际，依托村务监督委员会，建立村民建房管理机制，掌握村民建房动向，规范村民建房行为，做好管理、指导和服务工作", .require⟩
theorem cases_b4ed4de3f226_5 : Cases norm_b4ed4de3f226_5 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　乡（镇）人民政府应当整合村民建房规划许可和用地审批服务流程，推行一件事一次办，一张表格、一次申请、一同审批、一并发证。 -/
def norm_b4ed4de3f226_13 : Norm := ⟨"乡（镇）人民政府", "整合村民建房规划许可和用地审批服务流程，推行一件事一次办，一张表格、一次申请、一同审批、一并发证", .require⟩
theorem cases_b4ed4de3f226_13 : Cases norm_b4ed4de3f226_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　乡（镇）人民政府应当制作村民建房审批公示牌，将审批内容在施工现场醒目位置进行公示，方便群众监督。 -/
def norm_b4ed4de3f226_15 : Norm := ⟨"乡（镇）人民政府", "制作村民建房审批公示牌，将审批内容在施工现场醒目位置进行公示，方便群众监督", .require⟩
theorem cases_b4ed4de3f226_15 : Cases norm_b4ed4de3f226_15 .aligned .opposed := obligation _ _

/- 《怀化市柑橘产业高质量发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c417c529b34c9
-/
/- 原文节选　第九条　柑橘主产区人民政府农业农村主管部门应当指导行业协会发布柑橘各品种最早采摘指导日期，引导柑橘生产经营者科学、合理采摘销售。 -/
def norm_a863abc8dabb_9 : Norm := ⟨"柑橘主产区人民政府农业农村主管部门", "指导行业协会发布柑橘各品种最早采摘指导日期，引导柑橘生产经营者科学、合理采摘销售", .require⟩
theorem cases_a863abc8dabb_9 : Cases norm_a863abc8dabb_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当加强规划布局，统筹推进全国性柑橘集散交易中心和冷链仓储设施建设，推动共建共享产地供货仓和异地销售仓，实现统仓统配、仓配一体。 -/
def norm_a863abc8dabb_10 : Norm := ⟨"市人民政府", "加强规划布局，统筹推进全国性柑橘集散交易中心和冷链仓储设施建设，推动共建共享产地供货仓和异地销售仓，实现统仓统配、仓配一体", .require⟩
theorem cases_a863abc8dabb_10 : Cases norm_a863abc8dabb_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当制定区域公用品牌授权使用、管理保护和宣传推广的具体办法。 -/
def norm_a863abc8dabb_11 : Norm := ⟨"市人民政府", "制定区域公用品牌授权使用、管理保护和宣传推广的具体办法", .require⟩
theorem cases_a863abc8dabb_11 : Cases norm_a863abc8dabb_11 .aligned .opposed := obligation _ _

/- 《怀化市革命文物保护利用若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855c3201998f9d82711445
-/
/- 原文节选　第十一条　检察机关应当加强与文物行政等相关部门的协作配合，建立健全信息共享、线索移送、联合调查等工作机制，共同推动革命文物保护利用。 -/
def norm_632cbe3493c1_11 : Norm := ⟨"检察机关", "加强与文物行政等相关部门的协作配合，建立健全信息共享、线索移送、联合调查等工作机制，共同推动革命文物保护利用", .require⟩
theorem cases_632cbe3493c1_11 : Cases norm_632cbe3493c1_11 .aligned .opposed := obligation _ _

/- 《怀化市鹤中一体化发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4521d7106d1
-/
/- 原文节选　第四条　市人民政府应当明确规划区域内基础设施功能定位，统筹基础设施建设时序和技术标准，推进规划区域内交通、水利、能源、信息等基础设施互连互通、共建共享，构建鹤中一体化区域高效便捷、安全可靠、智能绿色的现代化基础设施体系。 -/
def norm_fc8c8d485acb_4 : Norm := ⟨"市人民政府", "明确规划区域内基础设施功能定位，统筹基础设施建设时序和技术标准，推进规划区域内交通、水利、能源、信息等基础设施互连互通、共建共享，构建鹤中一体化区域高效便捷、安全可靠、智能绿色的现代化基础设施体系", .require⟩
theorem cases_fc8c8d485acb_4 : Cases norm_fc8c8d485acb_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　市人民政府相关部门应当编制鹤中一体化产业发展目录，统筹规划区域内重大产业项目布局，构建错位发展、特色明显、相互配套的产业协同发展格局。 -/
def norm_fc8c8d485acb_5 : Norm := ⟨"市人民政府相关部门", "编制鹤中一体化产业发展目录，统筹规划区域内重大产业项目布局，构建错位发展、特色明显、相互配套的产业协同发展格局", .require⟩
theorem cases_fc8c8d485acb_5 : Cases norm_fc8c8d485acb_5 .aligned .opposed := obligation _ _

end LocalLaw.Duty
