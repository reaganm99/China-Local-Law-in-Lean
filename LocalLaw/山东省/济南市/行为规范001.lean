import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《济南市促进乡镇企业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e08c581f73
-/
/- 原文节选　第四条　各级人民政府应当把发展乡镇企业纳入国民经济和社会发展计划,对在发展乡镇企业工作中做出显著成绩的单位和个人给予表彰奖励。 -/
def norm_e36ff1fd41be_4 : Norm := ⟨"各级人民政府", "把发展乡镇企业纳入国民经济和社会发展计划,对在发展乡镇企业工作中做出显著成绩的单位和个人给予表彰奖励", .require⟩
theorem cases_e36ff1fd41be_4 : Cases norm_e36ff1fd41be_4 .aligned .opposed := obligation _ _

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
-/
/- 原文节选　第十四条　老年人所在的工作单位应当优先为老年人支付规定由本单位承担的医疗费用。 -/
def norm_a7c6648bb08a_14 : Norm := ⟨"老年人所在的工作单位", "优先为老年人支付规定由本单位承担的医疗费用", .require⟩
theorem cases_a7c6648bb08a_14 : Cases norm_a7c6648bb08a_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级卫生行政部门和医疗机构应当开展老年人健康教育，普及老年人保健知识，增强老年人自我保健意识。 -/
def norm_a7c6648bb08a_15 : Norm := ⟨"各级卫生行政部门和医疗机构", "开展老年人健康教育，普及老年人保健知识，增强老年人自我保健意识", .require⟩
theorem cases_a7c6648bb08a_15 : Cases norm_a7c6648bb08a_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当将老年人教育列入成人教育发展规划。 -/
def norm_a7c6648bb08a_23 : Norm := ⟨"各级人民政府", "将老年人教育列入成人教育发展规划", .require⟩
theorem cases_a7c6648bb08a_23 : Cases norm_a7c6648bb08a_23 .aligned .opposed := obligation _ _

/- 《济南市农村成人教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d476861388
-/
/- 原文节选　第五条　各级人民政府应当将发展农村成人教育纳入国民经济和社会发展规划，有计划地实施农村成人教育，实行目标责任制。 -/
def norm_90ac9de26bfd_5 : Norm := ⟨"各级人民政府", "将发展农村成人教育纳入国民经济和社会发展规划，有计划地实施农村成人教育，实行目标责任制", .require⟩
theorem cases_90ac9de26bfd_5 : Cases norm_90ac9de26bfd_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当制定优惠政策，鼓励和支持行业、企业、事业组织、社会团体及其他社会组织和个人依法投资兴办农村成人学校和培训机构。 -/
def norm_90ac9de26bfd_11 : Norm := ⟨"各级人民政府", "制定优惠政策，鼓励和支持行业、企业、事业组织、社会团体及其他社会组织和个人依法投资兴办农村成人学校和培训机构", .require⟩
theorem cases_90ac9de26bfd_11 : Cases norm_90ac9de26bfd_11 .aligned .opposed := obligation _ _

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
-/
/- 原文节选　第五条　市人民政府应当把中小学校的规划和建设，纳入国民经济和社会发展计划、城市总体规划，实行优惠政策，合理布局，逐步实施。 -/
def norm_321077a1d650_5 : Norm := ⟨"市人民政府", "把中小学校的规划和建设，纳入国民经济和社会发展计划、城市总体规划，实行优惠政策，合理布局，逐步实施", .require⟩
theorem cases_321077a1d650_5 : Cases norm_321077a1d650_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　教育行政部门和有关部门的工作人员应当严格履行职责，依法进行管理。 -/
def norm_321077a1d650_23 : Norm := ⟨"教育行政部门和有关部门的工作人员", "严格履行职责，依法进行管理", .require⟩
theorem cases_321077a1d650_23 : Cases norm_321077a1d650_23 .aligned .opposed := obligation _ _

/- 《济南市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d197d0bdb
-/
/- 原文节选　第四条　各级人民政府以及基层单位应当对同级红十字会给予支持和资助，保障红十字会依法履行职责，并对其活动进行监督。 -/
def norm_f609506ae778_4 : Norm := ⟨"各级人民政府以及基层单位", "对同级红十字会给予支持和资助，保障红十字会依法履行职责，并对其活动进行监督", .require⟩
theorem cases_f609506ae778_4 : Cases norm_f609506ae778_4 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　任何组织和个人不得侵占和挪用红十字会的经费与财产。 -/
def norm_f609506ae778_14 : Norm := ⟨"任何组织和个人", "侵占和挪用红十字会的经费与财产", .forbid⟩
theorem cases_f609506ae778_14 : Cases norm_f609506ae778_14 .opposed .aligned := prohibition _ _

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
-/
/- 原文节选　第六条　各级人民政府应当鼓励和支持志愿服务活动，为志愿服务活动提供必要的保障。 -/
def norm_11dc18d790f9_6 : Norm := ⟨"各级人民政府", "鼓励和支持志愿服务活动，为志愿服务活动提供必要的保障", .require⟩
theorem cases_11dc18d790f9_6 : Cases norm_11dc18d790f9_6 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　志愿服务组织应当安排志愿者从事与其年龄、技能和身体状况相适应的志愿服务。 -/
def norm_11dc18d790f9_16 : Norm := ⟨"志愿服务组织", "安排志愿者从事与其年龄、技能和身体状况相适应的志愿服务", .require⟩
theorem cases_11dc18d790f9_16 : Cases norm_11dc18d790f9_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　志愿服务组织应当发给志愿者志愿服务证和志愿者标志，并建立志愿者档案，如实记录志愿者的志愿服务情况。 -/
def norm_11dc18d790f9_17 : Norm := ⟨"志愿服务组织", "发给志愿者志愿服务证和志愿者标志，并建立志愿者档案，如实记录志愿者的志愿服务情况", .require⟩
theorem cases_11dc18d790f9_17 : Cases norm_11dc18d790f9_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　国家机关应当鼓励和支持公务员参加志愿服务活动，并对志愿服务工作给予支持。 -/
def norm_11dc18d790f9_27 : Norm := ⟨"国家机关", "鼓励和支持公务员参加志愿服务活动，并对志愿服务工作给予支持", .require⟩
theorem cases_11dc18d790f9_27 : Cases norm_11dc18d790f9_27 .aligned .opposed := obligation _ _

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
-/
/- 原文节选　第五条　文化和旅游主管部门应当发挥综合协调职能，负责本行政区域内旅游资源普查、规划编制、产业促进、宣传推广、行业指导和监督管理，推进旅游公共服务体系及设施建设。 -/
def norm_ea6bed7598ef_5 : Norm := ⟨"文化和旅游主管部门", "发挥综合协调职能，负责本行政区域内旅游资源普查、规划编制、产业促进、宣传推广、行业指导和监督管理，推进旅游公共服务体系及设施建设", .require⟩
theorem cases_ea6bed7598ef_5 : Cases norm_ea6bed7598ef_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　旅游行业组织应当加强行业自律，规范行业竞争，促进诚信经营，提升服务质量。 -/
def norm_ea6bed7598ef_7 : Norm := ⟨"旅游行业组织", "加强行业自律，规范行业竞争，促进诚信经营，提升服务质量", .require⟩
theorem cases_ea6bed7598ef_7 : Cases norm_ea6bed7598ef_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市文化和旅游主管部门应当建立健全济南都市圈、黄河流域城市等旅游合作机制，统筹跨区域旅游资源，推动旅游协同发展。 -/
def norm_ea6bed7598ef_8 : Norm := ⟨"市文化和旅游主管部门", "建立健全济南都市圈、黄河流域城市等旅游合作机制，统筹跨区域旅游资源，推动旅游协同发展", .require⟩
theorem cases_ea6bed7598ef_8 : Cases norm_ea6bed7598ef_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　文化和旅游主管部门应当对本行政区域内的旅游资源进行普查和分类、评价，建立旅游资源数据库，实行动态管理。 -/
def norm_ea6bed7598ef_10 : Norm := ⟨"文化和旅游主管部门", "对本行政区域内的旅游资源进行普查和分类、评价，建立旅游资源数据库，实行动态管理", .require⟩
theorem cases_ea6bed7598ef_10 : Cases norm_ea6bed7598ef_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　文化和旅游主管部门应当根据国民经济和社会发展规划，编制本行政区域旅游发展规划，并开展环境影响评价，征求上一级人民政府文化和旅游主管部门意见后，报同级人民政府批准后公布实施。 -/
def norm_ea6bed7598ef_11 : Norm := ⟨"文化和旅游主管部门", "根据国民经济和社会发展规划，编制本行政区域旅游发展规划，并开展环境影响评价，征求上一级人民政府文化和旅游主管部门意见后，报同级人民政府批准后公布实施", .require⟩
theorem cases_ea6bed7598ef_11 : Cases norm_ea6bed7598ef_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市文化和旅游主管部门应当以“泉城济南”为地方旅游品牌，统筹全市旅游形象推介，创新旅游宣传营销方式，鼓励利用网络直播、短视频等新媒体渠道进行旅游宣传，扩大城市旅游品牌国内和国际影响力。 -/
def norm_ea6bed7598ef_30 : Norm := ⟨"市文化和旅游主管部门", "以“泉城济南”为地方旅游品牌，统筹全市旅游形象推介，创新旅游宣传营销方式，鼓励利用网络直播、短视频等新媒体渠道进行旅游宣传，扩大城市旅游品牌国内和国际影响力", .require⟩
theorem cases_ea6bed7598ef_30 : Cases norm_ea6bed7598ef_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　体育部门应当举办群众性大型体育活动，组织开展足球、冬泳、马拉松、滑雪、电子竞技等赛事和航空运动，推动体育旅游业态发展。 -/
def norm_ea6bed7598ef_37 : Norm := ⟨"体育部门", "举办群众性大型体育活动，组织开展足球、冬泳、马拉松、滑雪、电子竞技等赛事和航空运动，推动体育旅游业态发展", .require⟩
theorem cases_ea6bed7598ef_37 : Cases norm_ea6bed7598ef_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　文化和旅游主管部门应当推进文化创意、影视制作、演艺娱乐、文化会展和动漫游戏等各类文化产业与旅游相融合，发挥“曲山艺海”传统资源优势，鼓励传统艺术创新发展，打造特色型文化旅游演艺产品。 -/
def norm_ea6bed7598ef_39 : Norm := ⟨"文化和旅游主管部门", "推进文化创意、影视制作、演艺娱乐、文化会展和动漫游戏等各类文化产业与旅游相融合，发挥“曲山艺海”传统资源优势，鼓励传统艺术创新发展，打造特色型文化旅游演艺产品", .require⟩
theorem cases_ea6bed7598ef_39 : Cases norm_ea6bed7598ef_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市人民政府应当制定促进入境旅游高质量发展的政策措施，推进拓展洲际直航航线，提升入境旅游产品服务供给质量，加大旅游产品的国际化推介营销，提升入境旅游的便利化水平。 -/
def norm_ea6bed7598ef_42 : Norm := ⟨"市人民政府", "制定促进入境旅游高质量发展的政策措施，推进拓展洲际直航航线，提升入境旅游产品服务供给质量，加大旅游产品的国际化推介营销，提升入境旅游的便利化水平", .require⟩
theorem cases_ea6bed7598ef_42 : Cases norm_ea6bed7598ef_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　文化和旅游主管部门应当鼓励、引导旅行社高质量发展，鼓励和支持旅行社创新经营模式和旅游产品，依法开展地接业务，拓展国内和国际客源，实现线上线下融合发展。 -/
def norm_ea6bed7598ef_43 : Norm := ⟨"文化和旅游主管部门", "鼓励、引导旅行社高质量发展，鼓励和支持旅行社创新经营模式和旅游产品，依法开展地接业务，拓展国内和国际客源，实现线上线下融合发展", .require⟩
theorem cases_ea6bed7598ef_43 : Cases norm_ea6bed7598ef_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　交通运输部门应当加强旅游交通基础设施规划建设，加强机场、车站等交通枢纽和交通干线与主要旅游景区、重点乡村旅游点的衔接，形成畅通便捷的旅游交通网络。 -/
def norm_ea6bed7598ef_46 : Norm := ⟨"交通运输部门", "加强旅游交通基础设施规划建设，加强机场、车站等交通枢纽和交通干线与主要旅游景区、重点乡村旅游点的衔接，形成畅通便捷的旅游交通网络", .require⟩
theorem cases_ea6bed7598ef_46 : Cases norm_ea6bed7598ef_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市交通运输部门应当根据客流需求规划设置旅游交通专线，增加公共交通产品供给，推进主要交通枢纽与景区间的专线直达。 -/
def norm_ea6bed7598ef_47 : Norm := ⟨"市交通运输部门", "根据客流需求规划设置旅游交通专线，增加公共交通产品供给，推进主要交通枢纽与景区间的专线直达", .require⟩
theorem cases_ea6bed7598ef_47 : Cases norm_ea6bed7598ef_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　市人民政府应当推进智慧旅游公共服务模式创新，建设全市统一的智慧旅游公共服务平台，综合运用大数据、人工智能等技术，向游客提供景区、交通、旅游路线、餐饮住宿、气象、预警、投诉、医疗急救等信息服务，提升旅游信息化和智能化服务水平。 -/
def norm_ea6bed7598ef_50 : Norm := ⟨"市人民政府", "推进智慧旅游公共服务模式创新，建设全市统一的智慧旅游公共服务平台，综合运用大数据、人工智能等技术，向游客提供景区、交通、旅游路线、餐饮住宿、气象、预警、投诉、医疗急救等信息服务，提升旅游信息化和智能化服务水平", .require⟩
theorem cases_ea6bed7598ef_50 : Cases norm_ea6bed7598ef_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　文化和旅游主管部门应当完善旅游标准化推进机制，鼓励旅游企业参与旅游标准化试点，支持市场主体、行业组织等参与制订和修改涉及旅游的相关标准。 -/
def norm_ea6bed7598ef_52 : Norm := ⟨"文化和旅游主管部门", "完善旅游标准化推进机制，鼓励旅游企业参与旅游标准化试点，支持市场主体、行业组织等参与制订和修改涉及旅游的相关标准", .require⟩
theorem cases_ea6bed7598ef_52 : Cases norm_ea6bed7598ef_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　文化和旅游主管部门应当会同公安机关、城市管理、交通运输、园林和林业绿化、市场监督管理、商务等有关部门，建立健全综合协调、投诉快速反应、执法信息共享等监管机制，加强监督检查，按照职责依法查处有关违法行为，维护旅游者、旅游经营者和旅游从业人员的合法权益。 -/
def norm_ea6bed7598ef_56 : Norm := ⟨"文化和旅游主管部门", "会同公安机关、城市管理、交通运输、园林和林业绿化、市场监督管理、商务等有关部门，建立健全综合协调、投诉快速反应、执法信息共享等监管机制，加强监督检查，按照职责依法查处有关违法行为，维护旅游者、旅游经营者和旅游从业人员的合法权益", .require⟩
theorem cases_ea6bed7598ef_56 : Cases norm_ea6bed7598ef_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　旅游经营者应当承担旅游安全的主体责任，建立健全安全管理制度，制定旅游应急预案并开展经常性应急演练和救助技能培训。 -/
def norm_ea6bed7598ef_59 : Norm := ⟨"旅游经营者", "承担旅游安全的主体责任，建立健全安全管理制度，制定旅游应急预案并开展经常性应急演练和救助技能培训", .require⟩
theorem cases_ea6bed7598ef_59 : Cases norm_ea6bed7598ef_59 .aligned .opposed := obligation _ _

/- 《济南市既有多层住宅增设电梯规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f02ce8313ecb
-/
/- 原文节选　第十一条　建设单位应当将增设电梯初步方案和实施方案在住宅小区和拟增设电梯所在住宅楼的各单元（梯）显著位置公示，公示期限为十五日。 -/
def norm_42993a6cb260_11 : Norm := ⟨"建设单位", "将增设电梯初步方案和实施方案在住宅小区和拟增设电梯所在住宅楼的各单元（梯）显著位置公示，公示期限为十五日", .require⟩
theorem cases_42993a6cb260_11 : Cases norm_42993a6cb260_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　建设单位应当按照基本建设程序依法委托具有相应资质的设计、施工、监理单位进行施工图设计、审查和工程施工、监理，并依法办理施工许可、消防设计变更备案等手续。 -/
def norm_42993a6cb260_13 : Norm := ⟨"建设单位", "按照基本建设程序依法委托具有相应资质的设计、施工、监理单位进行施工图设计、审查和工程施工、监理，并依法办理施工许可、消防设计变更备案等手续", .require⟩
theorem cases_42993a6cb260_13 : Cases norm_42993a6cb260_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　电梯使用单位应当委托电梯制造单位或者取得许可的电梯安装、改造、修理单位进行电梯维护保养，并按照相关规定向市场监督管理行政主管部门办理使用登记，做好安全使用管理工作。 -/
def norm_42993a6cb260_16 : Norm := ⟨"电梯使用单位", "委托电梯制造单位或者取得许可的电梯安装、改造、修理单位进行电梯维护保养，并按照相关规定向市场监督管理行政主管部门办理使用登记，做好安全使用管理工作", .require⟩
theorem cases_42993a6cb260_16 : Cases norm_42993a6cb260_16 .aligned .opposed := obligation _ _

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
-/
/- 原文节选　第十七条　市生态环境主管部门应当会同交通运输、住房城乡建设、农业农村、水行政等相关部门，制定高排放在用机动车和非道路移动机械阶段性改善治理方案并报市人民政府批准公布后组织实施。 -/
def norm_e93ddb2ef599_17 : Norm := ⟨"市生态环境主管部门", "会同交通运输、住房城乡建设、农业农村、水行政等相关部门，制定高排放在用机动车和非道路移动机械阶段性改善治理方案并报市人民政府批准公布后组织实施", .require⟩
theorem cases_e93ddb2ef599_17 : Cases norm_e93ddb2ef599_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　生态环境主管部门应当会同相关部门建立健全机动车和非道路移动机械排气污染防治监管机制和网络监控系统，实施对机动车和非道路移动机械污染物排放状况的监督检查。 -/
def norm_e93ddb2ef599_18 : Norm := ⟨"生态环境主管部门", "会同相关部门建立健全机动车和非道路移动机械排气污染防治监管机制和网络监控系统，实施对机动车和非道路移动机械污染物排放状况的监督检查", .require⟩
theorem cases_e93ddb2ef599_18 : Cases norm_e93ddb2ef599_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　生态环境主管部门应当逐步通过电子标签、电子围栏、远程排放管理系统等手段对非道路移动机械的污染物排放状况进行监督管理。 -/
def norm_e93ddb2ef599_27 : Norm := ⟨"生态环境主管部门", "逐步通过电子标签、电子围栏、远程排放管理系统等手段对非道路移动机械的污染物排放状况进行监督管理", .require⟩
theorem cases_e93ddb2ef599_27 : Cases norm_e93ddb2ef599_27 .aligned .opposed := obligation _ _

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
-/
/- 原文节选　第五条　村民委员会应当坚持统筹安排、量入为出、留有余地的原则，根据生产经营计划、承包合同和其他经济合同编制年度财务计划。 -/
def norm_d3bbc6e4d1fc_5 : Norm := ⟨"村民委员会", "坚持统筹安排、量入为出、留有余地的原则，根据生产经营计划、承包合同和其他经济合同编制年度财务计划", .require⟩
theorem cases_d3bbc6e4d1fc_5 : Cases norm_d3bbc6e4d1fc_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　村民委员会应当按照法律、法规的规定和本村实际情况组织收入。 -/
def norm_d3bbc6e4d1fc_6 : Norm := ⟨"村民委员会", "按照法律、法规的规定和本村实际情况组织收入", .require⟩
theorem cases_d3bbc6e4d1fc_6 : Cases norm_d3bbc6e4d1fc_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　村民委员会应当建立健全财务开支审批制度，各项开支由主管财务的负责人按制度审批。 -/
def norm_d3bbc6e4d1fc_13 : Norm := ⟨"村民委员会", "建立健全财务开支审批制度，各项开支由主管财务的负责人按制度审批", .require⟩
theorem cases_d3bbc6e4d1fc_13 : Cases norm_d3bbc6e4d1fc_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　村民委员会应当建立固定资产台账和产品物资明细账，定期检查盘点，完善出入库手续。 -/
def norm_d3bbc6e4d1fc_19 : Norm := ⟨"村民委员会", "建立固定资产台账和产品物资明细账，定期检查盘点，完善出入库手续", .require⟩
theorem cases_d3bbc6e4d1fc_19 : Cases norm_d3bbc6e4d1fc_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　村民委员会应当配备会计员和出纳员，根据实际需要配备保管员。 -/
def norm_d3bbc6e4d1fc_25 : Norm := ⟨"村民委员会", "配备会计员和出纳员，根据实际需要配备保管员", .require⟩
theorem cases_d3bbc6e4d1fc_25 : Cases norm_d3bbc6e4d1fc_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　财会人员应当保持相对稳定。 -/
def norm_d3bbc6e4d1fc_26 : Norm := ⟨"财会人员", "保持相对稳定", .require⟩
theorem cases_d3bbc6e4d1fc_26 : Cases norm_d3bbc6e4d1fc_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　村民委员会应当组织建立以村民代表为主的民主理财小组。 -/
def norm_d3bbc6e4d1fc_30 : Norm := ⟨"村民委员会", "组织建立以村民代表为主的民主理财小组", .require⟩
theorem cases_d3bbc6e4d1fc_30 : Cases norm_d3bbc6e4d1fc_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　村民委员会应当接受民主理财小组对财务管理的监督，并为其履行职责提供方便。 -/
def norm_d3bbc6e4d1fc_32 : Norm := ⟨"村民委员会", "接受民主理财小组对财务管理的监督，并为其履行职责提供方便", .require⟩
theorem cases_d3bbc6e4d1fc_32 : Cases norm_d3bbc6e4d1fc_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　村民委员会应当加强对财务档案的管理。 -/
def norm_d3bbc6e4d1fc_37 : Norm := ⟨"村民委员会", "加强对财务档案的管理", .require⟩
theorem cases_d3bbc6e4d1fc_37 : Cases norm_d3bbc6e4d1fc_37 .aligned .opposed := obligation _ _

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
-/
/- 原文节选　第十二条　教育部门应当加强对在校学生的法制教育和道德教育，加强校风校纪建设，预防和减少学生违法犯罪。 -/
def norm_fae13ab59e26_12 : Norm := ⟨"教育部门", "加强对在校学生的法制教育和道德教育，加强校风校纪建设，预防和减少学生违法犯罪", .require⟩
theorem cases_fae13ab59e26_12 : Cases norm_fae13ab59e26_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公安机关应当加强户口管理。 -/
def norm_fae13ab59e26_15 : Norm := ⟨"公安机关", "加强户口管理", .require⟩
theorem cases_fae13ab59e26_15 : Cases norm_fae13ab59e26_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公安机关应当与工商、税务及特种行业的主管部门密切配合，加强对旅馆、印刷、刻字、废旧物品回收等行业的监督管理，使其依法经营。 -/
def norm_fae13ab59e26_17 : Norm := ⟨"公安机关", "与工商、税务及特种行业的主管部门密切配合，加强对旅馆、印刷、刻字、废旧物品回收等行业的监督管理，使其依法经营", .require⟩
theorem cases_fae13ab59e26_17 : Cases norm_fae13ab59e26_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　公安机关应当协助各主管单位，加强对公共交通和出租车辆的治安管理，维护正常的营运秩序和治安秩序。 -/
def norm_fae13ab59e26_20 : Norm := ⟨"公安机关", "协助各主管单位，加强对公共交通和出租车辆的治安管理，维护正常的营运秩序和治安秩序", .require⟩
theorem cases_fae13ab59e26_20 : Cases norm_fae13ab59e26_20 .aligned .opposed := obligation _ _

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
-/
/- 原文节选　第九条　企业应当根据国际、国内市场需求，吸收和开发新技术、新工艺，增强市场竞争力。 -/
def norm_a73b39daba73_9 : Norm := ⟨"企业", "根据国际、国内市场需求，吸收和开发新技术、新工艺，增强市场竞争力", .require⟩
theorem cases_a73b39daba73_9 : Cases norm_a73b39daba73_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　科学技术行政管理部门和农业行政管理部门应当建立多种形式的农业科学技术开发和推广服务机构，稳定、健全县（市、区）、乡（镇）、村农业科学技术服务网络，进行农业新品种、新技术的开发、试验和示范推广，对农业生产实行产前、产中、产后服务，发展高产、优质、高效的现代化农业。 -/
def norm_a73b39daba73_10 : Norm := ⟨"科学技术行政管理部门和农业行政管理部门", "建立多种形式的农业科学技术开发和推广服务机构，稳定、健全县（市、区）、乡（镇）、村农业科学技术服务网络，进行农业新品种、新技术的开发、试验和示范推广，对农业生产实行产前、产中、产后服务，发展高产、优质、高效的现代化农业", .require⟩
theorem cases_a73b39daba73_10 : Cases norm_a73b39daba73_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府及其有关部门应当加强软科学研究，实现决策的科学化、民主化，并有计划地建立科学技术信息网络，促进科学技术信息资源的开发、利用和产业化的发展，为科学技术信息的社会共享创造条件。 -/
def norm_a73b39daba73_29 : Norm := ⟨"市人民政府及其有关部门", "加强软科学研究，实现决策的科学化、民主化，并有计划地建立科学技术信息网络，促进科学技术信息资源的开发、利用和产业化的发展，为科学技术信息的社会共享创造条件", .require⟩
theorem cases_a73b39daba73_29 : Cases norm_a73b39daba73_29 .aligned .opposed := obligation _ _

/- 《济南市钢结构建筑应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba466d23642d
-/
/- 原文节选　第四条　各级人民政府应当加强对钢结构应用促进工作的领导和协调，将钢结构建筑应用促进纳入国民经济和社会发展规划，采取有效措施促进钢结构建筑应用。 -/
def norm_f3f9f3acdb3d_4 : Norm := ⟨"各级人民政府", "加强对钢结构应用促进工作的领导和协调，将钢结构建筑应用促进纳入国民经济和社会发展规划，采取有效措施促进钢结构建筑应用", .require⟩
theorem cases_f3f9f3acdb3d_4 : Cases norm_f3f9f3acdb3d_4 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市住房城乡建设部门应当建立钢结构建筑应用调度、督办制度，对本条例执行情况加强监督管理。 -/
def norm_f3f9f3acdb3d_17 : Norm := ⟨"市住房城乡建设部门", "建立钢结构建筑应用调度、督办制度，对本条例执行情况加强监督管理", .require⟩
theorem cases_f3f9f3acdb3d_17 : Cases norm_f3f9f3acdb3d_17 .aligned .opposed := obligation _ _

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
-/
/- 原文节选　第六条　市人民政府应当制定市民服务热线工作建设发展规划，推进市民服务热线工作的信息化、智能化建设，加强热线大数据建设管理和开发应用。 -/
def norm_55188a4fd589_6 : Norm := ⟨"市人民政府", "制定市民服务热线工作建设发展规划，推进市民服务热线工作的信息化、智能化建设，加强热线大数据建设管理和开发应用", .require⟩
theorem cases_55188a4fd589_6 : Cases norm_55188a4fd589_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当向市人民代表大会常务委员会报告市民服务热线工作。 -/
def norm_55188a4fd589_9 : Norm := ⟨"市人民政府", "向市人民代表大会常务委员会报告市民服务热线工作", .require⟩
theorem cases_55188a4fd589_9 : Cases norm_55188a4fd589_9 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市热线工作机构应当制定热线工作考核办法，报市人民政府批准后实施。 -/
def norm_55188a4fd589_31 : Norm := ⟨"市热线工作机构", "制定热线工作考核办法，报市人民政府批准后实施", .require⟩
theorem cases_55188a4fd589_31 : Cases norm_55188a4fd589_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市热线工作机构应当组织建立热线知识库，为来电人提供法律政策、业务事项、办事流程等政务公开与公共服务信息的咨询服务。 -/
def norm_55188a4fd589_34 : Norm := ⟨"市热线工作机构", "组织建立热线知识库，为来电人提供法律政策、业务事项、办事流程等政务公开与公共服务信息的咨询服务", .require⟩
theorem cases_55188a4fd589_34 : Cases norm_55188a4fd589_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市热线工作机构应当建立完善热线大数据分析应用系统，对重要的社情民意和事关经济社会发展的信息进行分析研究，为城乡发展和社会治理提供决策参考。 -/
def norm_55188a4fd589_35 : Norm := ⟨"市热线工作机构", "建立完善热线大数据分析应用系统，对重要的社情民意和事关经济社会发展的信息进行分析研究，为城乡发展和社会治理提供决策参考", .require⟩
theorem cases_55188a4fd589_35 : Cases norm_55188a4fd589_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府应当建立热线大数据信息共享机制，实现信息共享共用。 -/
def norm_55188a4fd589_36 : Norm := ⟨"市人民政府", "建立热线大数据信息共享机制，实现信息共享共用", .require⟩
theorem cases_55188a4fd589_36 : Cases norm_55188a4fd589_36 .aligned .opposed := obligation _ _

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
-/
/- 原文节选　第三条　企业应当依法建立民主管理制度。 -/
def norm_441b8cf717e2_3 : Norm := ⟨"企业", "依法建立民主管理制度", .require⟩
theorem cases_441b8cf717e2_3 : Cases norm_441b8cf717e2_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　企业职工应当依法行使民主权利，参与企业民主管理活动，遵守企业规章制度，支持企业依法经营和管理。 -/
def norm_441b8cf717e2_5 : Norm := ⟨"企业职工", "依法行使民主权利，参与企业民主管理活动，遵守企业规章制度，支持企业依法经营和管理", .require⟩
theorem cases_441b8cf717e2_5 : Cases norm_441b8cf717e2_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　企业应当建立和健全职工代表大会制度或者职工大会制度。 -/
def norm_441b8cf717e2_8 : Norm := ⟨"企业", "建立和健全职工代表大会制度或者职工大会制度", .require⟩
theorem cases_441b8cf717e2_8 : Cases norm_441b8cf717e2_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　职工代表应当由职工民主选举产生。 -/
def norm_441b8cf717e2_25 : Norm := ⟨"职工代表", "由职工民主选举产生", .require⟩
theorem cases_441b8cf717e2_25 : Cases norm_441b8cf717e2_25 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　企业应当按照国家有关规定，设立厂务公开领导机构和工作机构。 -/
def norm_441b8cf717e2_42 : Norm := ⟨"企业", "按照国家有关规定，设立厂务公开领导机构和工作机构", .require⟩
theorem cases_441b8cf717e2_42 : Cases norm_441b8cf717e2_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　企业应当向职工代表大会通报厂务公开实施情况。 -/
def norm_441b8cf717e2_44 : Norm := ⟨"企业", "向职工代表大会通报厂务公开实施情况", .require⟩
theorem cases_441b8cf717e2_44 : Cases norm_441b8cf717e2_44 .aligned .opposed := obligation _ _

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
-/
/- 原文节选　第七条　市人民政府应当主动对接国家发展战略，争取国家、省综合授权和改革试点，支持济南新旧动能转换起步区、中国(山东)自由贸易试验区济南片区等区域在优化营商环境方面先行先试，鼓励创新体制机制，发挥引领示范作用。 -/
def norm_3f81740941e3_7 : Norm := ⟨"市人民政府", "主动对接国家发展战略，争取国家、省综合授权和改革试点，支持济南新旧动能转换起步区、中国(山东)自由贸易试验区济南片区等区域在优化营商环境方面先行先试，鼓励创新体制机制，发挥引领示范作用", .require⟩
theorem cases_3f81740941e3_7 : Cases norm_3f81740941e3_7 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　行政执法机关应当全面落实行政执法公示制度、执法全过程记录制度和重大执法决定法制审核制度。 -/
def norm_3f81740941e3_43 : Norm := ⟨"行政执法机关", "全面落实行政执法公示制度、执法全过程记录制度和重大执法决定法制审核制度", .require⟩
theorem cases_3f81740941e3_43 : Cases norm_3f81740941e3_43 .aligned .opposed := obligation _ _

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
-/
/- 原文节选　第七条　市人民政府应当根据年度预算安排，优化完善财政支持方式，运用多元化政策工具，统筹财政资金，重点用于支持企业技术创新、技术改造等活动。 -/
def norm_0a7fa5f7b162_7 : Norm := ⟨"市人民政府", "根据年度预算安排，优化完善财政支持方式，运用多元化政策工具，统筹财政资金，重点用于支持企业技术创新、技术改造等活动", .require⟩
theorem cases_0a7fa5f7b162_7 : Cases norm_0a7fa5f7b162_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　企业应当加强职工技能提升培训，鼓励职工参与促进企业技术进步相关的创新创业活动。 -/
def norm_0a7fa5f7b162_29 : Norm := ⟨"企业", "加强职工技能提升培训，鼓励职工参与促进企业技术进步相关的创新创业活动", .require⟩
theorem cases_0a7fa5f7b162_29 : Cases norm_0a7fa5f7b162_29 .aligned .opposed := obligation _ _

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
-/
/- 原文节选　第十二条　区县人民政府应当至少设立一所康复医院或者残疾人康复中心等专业化的残疾人康复机构，作为残疾人康复科研、服务和技术指导基地。 -/
def norm_1f90cda263ef_12 : Norm := ⟨"区县人民政府", "至少设立一所康复医院或者残疾人康复中心等专业化的残疾人康复机构，作为残疾人康复科研、服务和技术指导基地", .require⟩
theorem cases_1f90cda263ef_12 : Cases norm_1f90cda263ef_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　用人单位应当按照不低于本单位在职职工总数百分之一点五的比例安排残疾人就业，并逐步建立按照比例安排残疾人就业岗位预留制度。 -/
def norm_1f90cda263ef_17 : Norm := ⟨"用人单位", "按照不低于本单位在职职工总数百分之一点五的比例安排残疾人就业，并逐步建立按照比例安排残疾人就业岗位预留制度", .require⟩
theorem cases_1f90cda263ef_17 : Cases norm_1f90cda263ef_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市和有条件的区县人民政府应当建立残疾人文化活动中心和体育训练中心。 -/
def norm_1f90cda263ef_20 : Norm := ⟨"市和有条件的区县人民政府", "建立残疾人文化活动中心和体育训练中心", .require⟩
theorem cases_1f90cda263ef_20 : Cases norm_1f90cda263ef_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当组织实施困难残疾人生活补贴和重度残疾人护理补贴标准调整工作，健全补贴标准动态调整机制。 -/
def norm_1f90cda263ef_25 : Norm := ⟨"市人民政府", "组织实施困难残疾人生活补贴和重度残疾人护理补贴标准调整工作，健全补贴标准动态调整机制", .require⟩
theorem cases_1f90cda263ef_25 : Cases norm_1f90cda263ef_25 .aligned .opposed := obligation _ _

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
-/
/- 原文节选　第四条　市人民政府应当建立综合协调机制，研究解决停车工作中的重大问题。 -/
def norm_097c51d32d21_4 : Norm := ⟨"市人民政府", "建立综合协调机制，研究解决停车工作中的重大问题", .require⟩
theorem cases_097c51d32d21_4 : Cases norm_097c51d32d21_4 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　任何单位和个人不得将废弃的机动车在公共停车场内停放。 -/
def norm_097c51d32d21_30 : Norm := ⟨"任何单位和个人", "将废弃的机动车在公共停车场内停放", .forbid⟩
theorem cases_097c51d32d21_30 : Cases norm_097c51d32d21_30 .opposed .aligned := prohibition _ _

/- 原文节选　第三十七条　停车工作主管部门应当建立完善全市停车综合管理服务平台，整合停车数据信息，向社会提供实时泊位、停车引导、泊位共享、收费信息等服务。 -/
def norm_097c51d32d21_37 : Norm := ⟨"停车工作主管部门", "建立完善全市停车综合管理服务平台，整合停车数据信息，向社会提供实时泊位、停车引导、泊位共享、收费信息等服务", .require⟩
theorem cases_097c51d32d21_37 : Cases norm_097c51d32d21_37 .aligned .opposed := obligation _ _

/- 《济南市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840056c7f81
-/
/- 原文节选　第十三条　检查人员应当严格履行职责，依法进行管理。 -/
def norm_b2e6a5198328_13 : Norm := ⟨"检查人员", "严格履行职责，依法进行管理", .require⟩
theorem cases_b2e6a5198328_13 : Cases norm_b2e6a5198328_13 .aligned .opposed := obligation _ _

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
-/
/- 原文节选　第四条　市人民政府应当加强对预付卡管理工作的领导，建立健全部门联合治理机制，统筹解决预付卡监督管理工作中的重大问题。 -/
def norm_d69e5555fb81_4 : Norm := ⟨"市人民政府", "加强对预付卡管理工作的领导，建立健全部门联合治理机制，统筹解决预付卡监督管理工作中的重大问题", .require⟩
theorem cases_d69e5555fb81_4 : Cases norm_d69e5555fb81_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　市场监督管理部门应当协调做好本条例实施的相关工作，依法查处与预付卡相关的不公平格式条款、违法广告、不正当竞争和不正当价格行为等违法违规行为。 -/
def norm_d69e5555fb81_5 : Norm := ⟨"市场监督管理部门", "协调做好本条例实施的相关工作，依法查处与预付卡相关的不公平格式条款、违法广告、不正当竞争和不正当价格行为等违法违规行为", .require⟩
theorem cases_d69e5555fb81_5 : Cases norm_d69e5555fb81_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　消费者协会应当依法履行公益性职责，为消费者提供消费信息和咨询服务，调解预付卡消费投诉，披露损害消费者合法权益的行为，对预付卡涉及的商品和服务进行社会监督，保护消费者合法权益。 -/
def norm_d69e5555fb81_7 : Norm := ⟨"消费者协会", "依法履行公益性职责，为消费者提供消费信息和咨询服务，调解预付卡消费投诉，披露损害消费者合法权益的行为，对预付卡涉及的商品和服务进行社会监督，保护消费者合法权益", .require⟩
theorem cases_d69e5555fb81_7 : Cases norm_d69e5555fb81_7 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市行业主管部门应当结合实际依托预付服务平台，加强本行业、本领域预付卡经营活动的监督管理。 -/
def norm_d69e5555fb81_18 : Norm := ⟨"市行业主管部门", "结合实际依托预付服务平台，加强本行业、本领域预付卡经营活动的监督管理", .require⟩
theorem cases_d69e5555fb81_18 : Cases norm_d69e5555fb81_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　行业主管部门应当根据经营者规模、信用状况及风险程度等，对发行预付卡的经营者推行差异化分类监督管理，定期或者不定期进行监督检查，建立相应的监测、预警等机制，并按照国家规定实施守信激励和失信惩戒。 -/
def norm_d69e5555fb81_21 : Norm := ⟨"行业主管部门", "根据经营者规模、信用状况及风险程度等，对发行预付卡的经营者推行差异化分类监督管理，定期或者不定期进行监督检查，建立相应的监测、预警等机制，并按照国家规定实施守信激励和失信惩戒", .require⟩
theorem cases_d69e5555fb81_21 : Cases norm_d69e5555fb81_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　行业主管部门和市场监督管理部门应当加强执法协作和信息共享。 -/
def norm_d69e5555fb81_23 : Norm := ⟨"行业主管部门和市场监督管理部门", "加强执法协作和信息共享", .require⟩
theorem cases_d69e5555fb81_23 : Cases norm_d69e5555fb81_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　行业主管部门应当畅通投诉举报和社会监督渠道，及时查处预付卡违法违规经营活动，防范化解消费风险。 -/
def norm_d69e5555fb81_24 : Norm := ⟨"行业主管部门", "畅通投诉举报和社会监督渠道，及时查处预付卡违法违规经营活动，防范化解消费风险", .require⟩
theorem cases_d69e5555fb81_24 : Cases norm_d69e5555fb81_24 .aligned .opposed := obligation _ _

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
-/
/- 原文节选　第十二条　市人民政府应当建立历史文化名城保护名录制度。 -/
def norm_bf198918c95b_12 : Norm := ⟨"市人民政府", "建立历史文化名城保护名录制度", .require⟩
theorem cases_bf198918c95b_12 : Cases norm_bf198918c95b_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市自然资源和规划主管部门应当建立包含地理信息、地名信息、历史文化信息等内容的历史文化名城保护信息管理平台，负责历史文化名城保护信息管理平台的管理和维护。 -/
def norm_bf198918c95b_24 : Norm := ⟨"市自然资源和规划主管部门", "建立包含地理信息、地名信息、历史文化信息等内容的历史文化名城保护信息管理平台，负责历史文化名城保护信息管理平台的管理和维护", .require⟩
theorem cases_bf198918c95b_24 : Cases norm_bf198918c95b_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县（区）人民政府应当建立历史建筑结构安全年度核查制度，进行修缮评估，并在听取历史建筑保护责任人意见后制定历史建筑的年度修缮计划。 -/
def norm_bf198918c95b_33 : Norm := ⟨"县（区）人民政府", "建立历史建筑结构安全年度核查制度，进行修缮评估，并在听取历史建筑保护责任人意见后制定历史建筑的年度修缮计划", .require⟩
theorem cases_bf198918c95b_33 : Cases norm_bf198918c95b_33 .aligned .opposed := obligation _ _

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
-/
/- 原文节选　第十五条　市名泉保护主管部门应当组织专家制定名泉认定标准，将具有历史、观赏、文化、科研、利用价值等作为名泉认定的主要内容，符合名泉认定标准的，由市名泉保护主管部门提请市人民政府命名，并向社会公布。 -/
def norm_c423a8a4710f_15 : Norm := ⟨"市名泉保护主管部门", "组织专家制定名泉认定标准，将具有历史、观赏、文化、科研、利用价值等作为名泉认定的主要内容，符合名泉认定标准的，由市名泉保护主管部门提请市人民政府命名，并向社会公布", .require⟩
theorem cases_c423a8a4710f_15 : Cases norm_c423a8a4710f_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市名泉保护主管部门应当调度有关部门，收集自然资源、住房城乡建设、生态环境、气象、水文、林业等与名泉保护相关信息资料并开展综合分析，及时向市人民政府提出保泉建议。 -/
def norm_c423a8a4710f_17 : Norm := ⟨"市名泉保护主管部门", "调度有关部门，收集自然资源、住房城乡建设、生态环境、气象、水文、林业等与名泉保护相关信息资料并开展综合分析，及时向市人民政府提出保泉建议", .require⟩
theorem cases_c423a8a4710f_17 : Cases norm_c423a8a4710f_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市名泉保护主管部门应当拟订保持泉水喷涌应急预案，经市人民政府批准后统一调度实施。 -/
def norm_c423a8a4710f_18 : Norm := ⟨"市名泉保护主管部门", "拟订保持泉水喷涌应急预案，经市人民政府批准后统一调度实施", .require⟩
theorem cases_c423a8a4710f_18 : Cases norm_c423a8a4710f_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市名泉保护主管部门应当会同有关部门开展泉水自然文化遗产保护工作。 -/
def norm_c423a8a4710f_19 : Norm := ⟨"市名泉保护主管部门", "会同有关部门开展泉水自然文化遗产保护工作", .require⟩
theorem cases_c423a8a4710f_19 : Cases norm_c423a8a4710f_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当在有条件的泉池、泉渠及沿岸周边设置泉水游泳池、泉水取水点等场所，方便市民亲水、用水。 -/
def norm_c423a8a4710f_32 : Norm := ⟨"市人民政府", "在有条件的泉池、泉渠及沿岸周边设置泉水游泳池、泉水取水点等场所，方便市民亲水、用水", .require⟩
theorem cases_c423a8a4710f_32 : Cases norm_c423a8a4710f_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府应当组织有关部门在有条件的区域逐步推进泉水直饮工程，按照优水优用原则实施分质供水。 -/
def norm_c423a8a4710f_33 : Norm := ⟨"市人民政府", "组织有关部门在有条件的区域逐步推进泉水直饮工程，按照优水优用原则实施分质供水", .require⟩
theorem cases_c423a8a4710f_33 : Cases norm_c423a8a4710f_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人民政府应当定期向市人民代表大会常务委员会报告名泉保护工作情况。 -/
def norm_c423a8a4710f_41 : Norm := ⟨"市人民政府", "定期向市人民代表大会常务委员会报告名泉保护工作情况", .require⟩
theorem cases_c423a8a4710f_41 : Cases norm_c423a8a4710f_41 .aligned .opposed := obligation _ _

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
-/
/- 原文节选　第十七条　任何单位和个人不得擅自命名或者变更地名。 -/
def norm_d29f06259dff_17 : Norm := ⟨"任何单位和个人", "擅自命名或者变更地名", .forbid⟩
theorem cases_d29f06259dff_17 : Cases norm_d29f06259dff_17 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　民政部门应当与取得地名有偿冠名资格的申请人签订合同。 -/
def norm_d29f06259dff_24 : Norm := ⟨"民政部门", "与取得地名有偿冠名资格的申请人签订合同", .require⟩
theorem cases_d29f06259dff_24 : Cases norm_d29f06259dff_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　民政部门应当建立地名档案管理制度，保持地名资料完整，并提供查询服务。 -/
def norm_d29f06259dff_29 : Norm := ⟨"民政部门", "建立地名档案管理制度，保持地名资料完整，并提供查询服务", .require⟩
theorem cases_d29f06259dff_29 : Cases norm_d29f06259dff_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　任何单位和个人不得毁损和擅自设置、移动、涂改、遮盖地名标志。 -/
def norm_d29f06259dff_33 : Norm := ⟨"任何单位和个人", "毁损和擅自设置、移动、涂改、遮盖地名标志", .forbid⟩
theorem cases_d29f06259dff_33 : Cases norm_d29f06259dff_33 .opposed .aligned := prohibition _ _

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
-/
/- 原文节选　第五十九条　有关单位应当按照年度立法计划及各自职责，做好地方性法规草案起草工作。 -/
def norm_c6e29f0666d5_59 : Norm := ⟨"有关单位", "按照年度立法计划及各自职责，做好地方性法规草案起草工作", .require⟩
theorem cases_c6e29f0666d5_59 : Cases norm_c6e29f0666d5_59 .aligned .opposed := obligation _ _

/- 原文节选　第七十条　市人民代表大会常务委员会工作机构应当加强立法宣传工作，通过多种形式发布立法信息、介绍立法情况、回应社会关切。 -/
def norm_c6e29f0666d5_70 : Norm := ⟨"市人民代表大会常务委员会工作机构", "加强立法宣传工作，通过多种形式发布立法信息、介绍立法情况、回应社会关切", .require⟩
theorem cases_c6e29f0666d5_70 : Cases norm_c6e29f0666d5_70 .aligned .opposed := obligation _ _

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
-/
/- 原文节选　第十条　市人民政府应当制定城乡发展战略，统筹各类空间规划的编制，促进土地利用总体规划、城市总体规划、生态环境保护规划相互衔接、协调一致。 -/
def norm_e171b07aa5df_10 : Norm := ⟨"市人民政府", "制定城乡发展战略，统筹各类空间规划的编制，促进土地利用总体规划、城市总体规划、生态环境保护规划相互衔接、协调一致", .require⟩
theorem cases_e171b07aa5df_10 : Cases norm_e171b07aa5df_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市城乡规划主管部门应当会同有关区人民政府和镇人民政府，根据济南市城市总体规划的要求，以片区和街区为控制单元组织编制济南市城市规划区的控制性详细规划，经市人民政府批准后，报市人民代表大会常务委员会和省人民政府备案。 -/
def norm_e171b07aa5df_17 : Norm := ⟨"市城乡规划主管部门", "会同有关区人民政府和镇人民政府，根据济南市城市总体规划的要求，以片区和街区为控制单元组织编制济南市城市规划区的控制性详细规划，经市人民政府批准后，报市人民代表大会常务委员会和省人民政府备案", .require⟩
theorem cases_e171b07aa5df_17 : Cases norm_e171b07aa5df_17 .aligned .opposed := obligation _ _

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
-/
/- 原文节选　第六条　供水主管部门应当会同有关部门，编制供水水源建设相关规划，并与国土空间规划相衔接。 -/
def norm_9af1d8333214_6 : Norm := ⟨"供水主管部门", "会同有关部门，编制供水水源建设相关规划，并与国土空间规划相衔接", .require⟩
theorem cases_9af1d8333214_6 : Cases norm_9af1d8333214_6 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　供水主管部门应当按照国家技术规范划定城市公共供水设施安全保护区。 -/
def norm_9af1d8333214_14 : Norm := ⟨"供水主管部门", "按照国家技术规范划定城市公共供水设施安全保护区", .require⟩
theorem cases_9af1d8333214_14 : Cases norm_9af1d8333214_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　供水主管部门应当加强对供水企业、自建设施供水单位、二次供水单位执行国家城市供水水质标准情况的监督检查，委托具有相应资质的检测机构对水质进行检测，至少每季度向社会发布水质公告。 -/
def norm_9af1d8333214_27 : Norm := ⟨"供水主管部门", "加强对供水企业、自建设施供水单位、二次供水单位执行国家城市供水水质标准情况的监督检查，委托具有相应资质的检测机构对水质进行检测，至少每季度向社会发布水质公告", .require⟩
theorem cases_9af1d8333214_27 : Cases norm_9af1d8333214_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　供水企业应当按照价格主管部门核准的水价和国家法定计量检定机构检定的用水计量装置的记录，按照合同约定的期限和方式向用户收取水费。 -/
def norm_9af1d8333214_39 : Norm := ⟨"供水企业", "按照价格主管部门核准的水价和国家法定计量检定机构检定的用水计量装置的记录，按照合同约定的期限和方式向用户收取水费", .require⟩
theorem cases_9af1d8333214_39 : Cases norm_9af1d8333214_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　供水企业应当通过新闻媒体或者张贴告示等方式公告计划停水的原因、时间和范围。 -/
def norm_9af1d8333214_41 : Norm := ⟨"供水企业", "通过新闻媒体或者张贴告示等方式公告计划停水的原因、时间和范围", .require⟩
theorem cases_9af1d8333214_41 : Cases norm_9af1d8333214_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　供水主管部门应当加强城市供水的监督管理，并与卫生健康、生态环境、综合行政执法等有关部门加强工作协调，建立工作联动机制，实现城市供水管理信息共享。 -/
def norm_9af1d8333214_44 : Norm := ⟨"供水主管部门", "加强城市供水的监督管理，并与卫生健康、生态环境、综合行政执法等有关部门加强工作协调，建立工作联动机制，实现城市供水管理信息共享", .require⟩
theorem cases_9af1d8333214_44 : Cases norm_9af1d8333214_44 .aligned .opposed := obligation _ _

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
-/
/- 原文节选　第九条　市和县（市）交通运输主管部门应当会同国土资源、公安机关交通管理等部门，根据城市总体规划编制城市公共交通规划，经规划部门审查同意，报同级人民政府审批。 -/
def norm_480ef3e46de0_9 : Norm := ⟨"市和县（市）交通运输主管部门", "会同国土资源、公安机关交通管理等部门，根据城市总体规划编制城市公共交通规划，经规划部门审查同意，报同级人民政府审批", .require⟩
theorem cases_480ef3e46de0_9 : Cases norm_480ef3e46de0_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　交通运输主管部门应当推进城市公共交通智能化发展，完善公众出行信息服务系统、车辆运营调度系统、安全监控系统和应急处置系统。 -/
def norm_480ef3e46de0_17 : Norm := ⟨"交通运输主管部门", "推进城市公共交通智能化发展，完善公众出行信息服务系统、车辆运营调度系统、安全监控系统和应急处置系统", .require⟩
theorem cases_480ef3e46de0_17 : Cases norm_480ef3e46de0_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　交通运输主管部门应当会同市政公用、公安机关交通管理部门确定城市公共交通线路、站点，并向社会公告。 -/
def norm_480ef3e46de0_22 : Norm := ⟨"交通运输主管部门", "会同市政公用、公安机关交通管理部门确定城市公共交通线路、站点，并向社会公告", .require⟩
theorem cases_480ef3e46de0_22 : Cases norm_480ef3e46de0_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　交通运输主管部门应当定期组织城市公共交通客流调查和线路普查，公开征求社会公众对线路、站点设置的意见，对线网布局状况进行评估。 -/
def norm_480ef3e46de0_23 : Norm := ⟨"交通运输主管部门", "定期组织城市公共交通客流调查和线路普查，公开征求社会公众对线路、站点设置的意见，对线网布局状况进行评估", .require⟩
theorem cases_480ef3e46de0_23 : Cases norm_480ef3e46de0_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　公交经营者应当按照行业服务规范诚信经营、规范服务、安全运营。 -/
def norm_480ef3e46de0_25 : Norm := ⟨"公交经营者", "按照行业服务规范诚信经营、规范服务、安全运营", .require⟩
theorem cases_480ef3e46de0_25 : Cases norm_480ef3e46de0_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　交通运输主管部门应当定期对公交经营者进行质量信誉考核。 -/
def norm_480ef3e46de0_35 : Norm := ⟨"交通运输主管部门", "定期对公交经营者进行质量信誉考核", .require⟩
theorem cases_480ef3e46de0_35 : Cases norm_480ef3e46de0_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　交通运输主管部门应当建立城市公共交通社会评价机制，定期征询社会公众对城市公共交通运营服务的意见和建议。 -/
def norm_480ef3e46de0_36 : Norm := ⟨"交通运输主管部门", "建立城市公共交通社会评价机制，定期征询社会公众对城市公共交通运营服务的意见和建议", .require⟩
theorem cases_480ef3e46de0_36 : Cases norm_480ef3e46de0_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　价格主管部门应当会同交通运输主管部门根据城市公共交通运营成本和经济社会发展水平确定城市公共交通票价，报同级人民政府批准后施行。 -/
def norm_480ef3e46de0_38 : Norm := ⟨"价格主管部门", "会同交通运输主管部门根据城市公共交通运营成本和经济社会发展水平确定城市公共交通票价，报同级人民政府批准后施行", .require⟩
theorem cases_480ef3e46de0_38 : Cases norm_480ef3e46de0_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　财政部门应当会同交通运输主管部门、价格主管部门、审计部门建立城市公共交通成本核算和财政补贴制度。 -/
def norm_480ef3e46de0_39 : Norm := ⟨"财政部门", "会同交通运输主管部门、价格主管部门、审计部门建立城市公共交通成本核算和财政补贴制度", .require⟩
theorem cases_480ef3e46de0_39 : Cases norm_480ef3e46de0_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　交通运输主管部门应当会同有关部门对影响城市公共交通正常运营的突发事件制定应急预案，报同级人民政府批准。 -/
def norm_480ef3e46de0_40 : Norm := ⟨"交通运输主管部门", "会同有关部门对影响城市公共交通正常运营的突发事件制定应急预案，报同级人民政府批准", .require⟩
theorem cases_480ef3e46de0_40 : Cases norm_480ef3e46de0_40 .aligned .opposed := obligation _ _

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
-/
/- 原文节选　第四条　市人民政府应当加强对城市市容管理工作的领导，完善城市市容管理体制，提高城市市容管理水平。 -/
def norm_62465ef20e47_4 : Norm := ⟨"市人民政府", "加强对城市市容管理工作的领导，完善城市市容管理体制，提高城市市容管理水平", .require⟩
theorem cases_62465ef20e47_4 : Cases norm_62465ef20e47_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当加强城市市容法律法规和相关知识的宣传，提高市民维护城市市容的意识。 -/
def norm_62465ef20e47_7 : Norm := ⟨"各级人民政府", "加强城市市容法律法规和相关知识的宣传，提高市民维护城市市容的意识", .require⟩
theorem cases_62465ef20e47_7 : Cases norm_62465ef20e47_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　城市管理部门应当加强对市容维护责任制工作的监督指导，建立定期考核制度，落实市容维护责任，推进城市市容维护责任诚信体系建设。 -/
def norm_62465ef20e47_12 : Norm := ⟨"城市管理部门", "加强对市容维护责任制工作的监督指导，建立定期考核制度，落实市容维护责任，推进城市市容维护责任诚信体系建设", .require⟩
theorem cases_62465ef20e47_12 : Cases norm_62465ef20e47_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　任何单位和个人不得利用建（构）筑物违法搭建附属设施。 -/
def norm_62465ef20e47_17 : Norm := ⟨"任何单位和个人", "利用建（构）筑物违法搭建附属设施", .forbid⟩
theorem cases_62465ef20e47_17 : Cases norm_62465ef20e47_17 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　任何单位和个人不得擅自在城市道路两侧和公共场地堆放物料，搭建建（构）筑物或者其他设施。 -/
def norm_62465ef20e47_25 : Norm := ⟨"任何单位和个人", "擅自在城市道路两侧和公共场地堆放物料，搭建建（构）筑物或者其他设施", .forbid⟩
theorem cases_62465ef20e47_25 : Cases norm_62465ef20e47_25 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　任何单位和个人不得擅自占用城市道路摆摊设点以及从事生产、销售、修理、加工等经营活动。 -/
def norm_62465ef20e47_30 : Norm := ⟨"任何单位和个人", "擅自占用城市道路摆摊设点以及从事生产、销售、修理、加工等经营活动", .forbid⟩
theorem cases_62465ef20e47_30 : Cases norm_62465ef20e47_30 .opposed .aligned := prohibition _ _

/- 原文节选　第五十条　市城市管理主管部门应当加强城市市容的监督管理，并与市自然资源和规划、住房城乡建设、交通运输、园林和林业绿化、市场监督管理、公安、生态环境、工业和信息化、综合行政执法等部门加强工作协调，建立工作联动机制，实现城市市容管理信息共享。 -/
def norm_62465ef20e47_50 : Norm := ⟨"市城市管理主管部门", "加强城市市容的监督管理，并与市自然资源和规划、住房城乡建设、交通运输、园林和林业绿化、市场监督管理、公安、生态环境、工业和信息化、综合行政执法等部门加强工作协调，建立工作联动机制，实现城市市容管理信息共享", .require⟩
theorem cases_62465ef20e47_50 : Cases norm_62465ef20e47_50 .aligned .opposed := obligation _ _

/- 《济南市城市建设档案管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b143109ea
-/
/- 原文节选　第十四条　城建档案管理机构应当定期公布开放档案目录和其他档案目录信息。 -/
def norm_5c7b1c73ca37_14 : Norm := ⟨"城建档案管理机构", "定期公布开放档案目录和其他档案目录信息", .require⟩
theorem cases_5c7b1c73ca37_14 : Cases norm_5c7b1c73ca37_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　城建档案管理机构应当加强信息化建设，采用数字化信息管理技术，并形成城建档案信息网络，为城建档案的利用提供便利。 -/
def norm_5c7b1c73ca37_17 : Norm := ⟨"城建档案管理机构", "加强信息化建设，采用数字化信息管理技术，并形成城建档案信息网络，为城建档案的利用提供便利", .require⟩
theorem cases_5c7b1c73ca37_17 : Cases norm_5c7b1c73ca37_17 .aligned .opposed := obligation _ _

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
-/
/- 原文节选　第四条　市人民政府应当加强对城市更新工作的领导，将城市更新工作纳入国民经济和社会发展规划，发挥市城市更新工作机制作用，统筹全市城市更新工作，研究决定城市更新相关重大事项。 -/
def norm_ee104240cedd_4 : Norm := ⟨"市人民政府", "加强对城市更新工作的领导，将城市更新工作纳入国民经济和社会发展规划，发挥市城市更新工作机制作用，统筹全市城市更新工作，研究决定城市更新相关重大事项", .require⟩
theorem cases_ee104240cedd_4 : Cases norm_ee104240cedd_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当建立全市统一的城市更新信息系统，推进全市城市更新工作信息化、数字化、智能化管理。 -/
def norm_ee104240cedd_7 : Norm := ⟨"市人民政府", "建立全市统一的城市更新信息系统，推进全市城市更新工作信息化、数字化、智能化管理", .require⟩
theorem cases_ee104240cedd_7 : Cases norm_ee104240cedd_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市住房城乡建设部门应当会同市自然资源和规划等部门组织编制市城市更新专项规划，报市人民政府批准后实施。 -/
def norm_ee104240cedd_9 : Norm := ⟨"市住房城乡建设部门", "会同市自然资源和规划等部门组织编制市城市更新专项规划，报市人民政府批准后实施", .require⟩
theorem cases_ee104240cedd_9 : Cases norm_ee104240cedd_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　区县城市更新部门应当会同有关部门，根据控制性详细规划、城市更新专项规划，结合城市体检评估结果，组织划定城市更新片区，编制更新片区策划方案，报本级人民政府批准。 -/
def norm_ee104240cedd_10 : Norm := ⟨"区县城市更新部门", "会同有关部门，根据控制性详细规划、城市更新专项规划，结合城市体检评估结果，组织划定城市更新片区，编制更新片区策划方案，报本级人民政府批准", .require⟩
theorem cases_ee104240cedd_10 : Cases norm_ee104240cedd_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府应当组织住房城乡建设部门以及自然资源和规划、发展改革、行政审批、财政等部门，制定完善推进城市更新项目的规划和用地安排、行政许可办理、融资支持等保障措施，深化制度创新，加大资源统筹力度，支持和保障城市更新。 -/
def norm_ee104240cedd_27 : Norm := ⟨"市人民政府", "组织住房城乡建设部门以及自然资源和规划、发展改革、行政审批、财政等部门，制定完善推进城市更新项目的规划和用地安排、行政许可办理、融资支持等保障措施，深化制度创新，加大资源统筹力度，支持和保障城市更新", .require⟩
theorem cases_ee104240cedd_27 : Cases norm_ee104240cedd_27 .aligned .opposed := obligation _ _

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
-/
/- 原文节选　第四条　市人民政府应当将城市轨道交通纳入国民经济和社会发展规划，加强组织领导，统筹协调城市轨道交通涉及的重大事项。 -/
def norm_43b306a64e48_4 : Norm := ⟨"市人民政府", "将城市轨道交通纳入国民经济和社会发展规划，加强组织领导，统筹协调城市轨道交通涉及的重大事项", .require⟩
theorem cases_43b306a64e48_4 : Cases norm_43b306a64e48_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府有关部门以及城市轨道交通经营单位应当组织开展城市轨道交通安全教育和文明乘车等宣传活动。 -/
def norm_43b306a64e48_7 : Norm := ⟨"市人民政府有关部门以及城市轨道交通经营单位", "组织开展城市轨道交通安全教育和文明乘车等宣传活动", .require⟩
theorem cases_43b306a64e48_7 : Cases norm_43b306a64e48_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城市轨道交通经营单位应当对城市轨道交通沿线建（构）筑物、管线以及其他设施采取安全保护措施，避免或者减少施工影响。 -/
def norm_43b306a64e48_22 : Norm := ⟨"城市轨道交通经营单位", "对城市轨道交通沿线建（构）筑物、管线以及其他设施采取安全保护措施，避免或者减少施工影响", .require⟩
theorem cases_43b306a64e48_22 : Cases norm_43b306a64e48_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市交通运输主管部门应当加强对城市轨道交通运营服务的监督管理，制定运营服务管理规范和乘客守则，并向社会公布。 -/
def norm_43b306a64e48_34 : Norm := ⟨"市交通运输主管部门", "加强对城市轨道交通运营服务的监督管理，制定运营服务管理规范和乘客守则，并向社会公布", .require⟩
theorem cases_43b306a64e48_34 : Cases norm_43b306a64e48_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　城市轨道交通经营单位应当制定运营管理制度，做好轨道交通设施设备的检查、维修和养护，保障安全规范运营。 -/
def norm_43b306a64e48_35 : Norm := ⟨"城市轨道交通经营单位", "制定运营管理制度，做好轨道交通设施设备的检查、维修和养护，保障安全规范运营", .require⟩
theorem cases_43b306a64e48_35 : Cases norm_43b306a64e48_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　城市轨道交通经营单位应当向社会公开运营服务质量承诺，加强运营服务管理，保证运营服务质量。 -/
def norm_43b306a64e48_36 : Norm := ⟨"城市轨道交通经营单位", "向社会公开运营服务质量承诺，加强运营服务管理，保证运营服务质量", .require⟩
theorem cases_43b306a64e48_36 : Cases norm_43b306a64e48_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　城市轨道交通经营单位应当利用车站空间或者设施开展公益宣传，传播泉水文化、历史文化、民俗文化、红色文化，营造开放包容、现代活力、诚信友善、和谐奋进的城市形象。 -/
def norm_43b306a64e48_44 : Norm := ⟨"城市轨道交通经营单位", "利用车站空间或者设施开展公益宣传，传播泉水文化、历史文化、民俗文化、红色文化，营造开放包容、现代活力、诚信友善、和谐奋进的城市形象", .require⟩
theorem cases_43b306a64e48_44 : Cases norm_43b306a64e48_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　城市轨道交通经营单位应当依法承担安全生产主体责任，按照规定设立专门的安全管理机构，配备专职安全生产管理人员，建立健全安全生产责任制和安全生产规章制度，定期对从业人员进行安全教育和业务技能培训。 -/
def norm_43b306a64e48_46 : Norm := ⟨"城市轨道交通经营单位", "依法承担安全生产主体责任，按照规定设立专门的安全管理机构，配备专职安全生产管理人员，建立健全安全生产责任制和安全生产规章制度，定期对从业人员进行安全教育和业务技能培训", .require⟩
theorem cases_43b306a64e48_46 : Cases norm_43b306a64e48_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　城市轨道交通经营单位应当建立完善风险分级管控和隐患排查治理双重预防机制，建立风险数据库和隐患排查手册，定期进行安全检查，及时消除安全隐患，并向市交通运输主管部门报告。 -/
def norm_43b306a64e48_47 : Norm := ⟨"城市轨道交通经营单位", "建立完善风险分级管控和隐患排查治理双重预防机制，建立风险数据库和隐患排查手册，定期进行安全检查，及时消除安全隐患，并向市交通运输主管部门报告", .require⟩
theorem cases_43b306a64e48_47 : Cases norm_43b306a64e48_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　市交通运输主管部门应当加强城市轨道交通安全运营的日常监测。 -/
def norm_43b306a64e48_48 : Norm := ⟨"市交通运输主管部门", "加强城市轨道交通安全运营的日常监测", .require⟩
theorem cases_43b306a64e48_48 : Cases norm_43b306a64e48_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　市交通运输主管部门应当制定城市轨道交通突发事件应急预案，报市人民政府同意后实施。 -/
def norm_43b306a64e48_52 : Norm := ⟨"市交通运输主管部门", "制定城市轨道交通突发事件应急预案，报市人民政府同意后实施", .require⟩
theorem cases_43b306a64e48_52 : Cases norm_43b306a64e48_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　城市轨道交通经营单位应当建立应急救援队伍，对从业人员进行应急教育和培训。 -/
def norm_43b306a64e48_53 : Norm := ⟨"城市轨道交通经营单位", "建立应急救援队伍，对从业人员进行应急教育和培训", .require⟩
theorem cases_43b306a64e48_53 : Cases norm_43b306a64e48_53 .aligned .opposed := obligation _ _

/- 《济南市城市道路井盖设施管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eed4e32ea3
-/
/- 原文节选　第五条　市市政公用事业管理部门应当制定本市通用的井盖设施规格标准。 -/
def norm_50cc0b53432a_5 : Norm := ⟨"市市政公用事业管理部门", "制定本市通用的井盖设施规格标准", .require⟩
theorem cases_50cc0b53432a_5 : Cases norm_50cc0b53432a_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市政设施管理部门应当加强井盖设施的监督管理。 -/
def norm_50cc0b53432a_6 : Norm := ⟨"市政设施管理部门", "加强井盖设施的监督管理", .require⟩
theorem cases_50cc0b53432a_6 : Cases norm_50cc0b53432a_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市市政公用事业管理部门应当会同公安部门共同指定井盖设施定点回收单位，并向社会公布。 -/
def norm_50cc0b53432a_9 : Norm := ⟨"市市政公用事业管理部门", "会同公安部门共同指定井盖设施定点回收单位，并向社会公布", .require⟩
theorem cases_50cc0b53432a_9 : Cases norm_50cc0b53432a_9 .aligned .opposed := obligation _ _

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
-/
/- 原文节选　第九条　规划行政主管部门应当会同供热主管部门依据城市总体规划编制城市集中供热规划，报经市人民政府批准后，由供热主管部门组织实施。 -/
def norm_85792f03d51e_9 : Norm := ⟨"规划行政主管部门", "会同供热主管部门依据城市总体规划编制城市集中供热规划，报经市人民政府批准后，由供热主管部门组织实施", .require⟩
theorem cases_85792f03d51e_9 : Cases norm_85792f03d51e_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　供热单位应当按照特许经营合同约定的供热范围向热用户供热。 -/
def norm_85792f03d51e_21 : Norm := ⟨"供热单位", "按照特许经营合同约定的供热范围向热用户供热", .require⟩
theorem cases_85792f03d51e_21 : Cases norm_85792f03d51e_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　供热单位应当与热用户签订供用热合同。 -/
def norm_85792f03d51e_22 : Norm := ⟨"供热单位", "与热用户签订供用热合同", .require⟩
theorem cases_85792f03d51e_22 : Cases norm_85792f03d51e_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　供热单位应当实行规范化服务，将服务的内容、标准、时间向社会公开，接受监督。 -/
def norm_85792f03d51e_24 : Norm := ⟨"供热单位", "实行规范化服务，将服务的内容、标准、时间向社会公开，接受监督", .require⟩
theorem cases_85792f03d51e_24 : Cases norm_85792f03d51e_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　供热单位应当按照供用热合同按时、连续、保质供热。 -/
def norm_85792f03d51e_25 : Norm := ⟨"供热单位", "按照供用热合同按时、连续、保质供热", .require⟩
theorem cases_85792f03d51e_25 : Cases norm_85792f03d51e_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　供热单位应当按照规定在其负责维修管理的城市集中供热设施及其安全距离范围内设置明显的安全警示标志。 -/
def norm_85792f03d51e_34 : Norm := ⟨"供热单位", "按照规定在其负责维修管理的城市集中供热设施及其安全距离范围内设置明显的安全警示标志", .require⟩
theorem cases_85792f03d51e_34 : Cases norm_85792f03d51e_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　任何单位和个人不得有危害城市集中供用热设施安全运行的行为。 -/
def norm_85792f03d51e_35 : Norm := ⟨"任何单位和个人", "有危害城市集中供用热设施安全运行的行为", .forbid⟩
theorem cases_85792f03d51e_35 : Cases norm_85792f03d51e_35 .opposed .aligned := prohibition _ _

/- 原文节选　第三十七条　任何单位和个人不得擅自改装、拆除、迁移城市集中供用热设施。 -/
def norm_85792f03d51e_37 : Norm := ⟨"任何单位和个人", "擅自改装、拆除、迁移城市集中供用热设施", .forbid⟩
theorem cases_85792f03d51e_37 : Cases norm_85792f03d51e_37 .opposed .aligned := prohibition _ _

/- 原文节选　第五十一条　市人民政府应当依照本条例制定实施细则。 -/
def norm_85792f03d51e_51 : Norm := ⟨"市人民政府", "依照本条例制定实施细则", .require⟩
theorem cases_85792f03d51e_51 : Cases norm_85792f03d51e_51 .aligned .opposed := obligation _ _

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
-/
/- 原文节选　第十条　市人民政府应当根据省下达的重点大气污染物排放总量控制指标，制定总量控制计划，分解落实到区县人民政府，并监督实施。 -/
def norm_c779bbecc27a_10 : Norm := ⟨"市人民政府", "根据省下达的重点大气污染物排放总量控制指标，制定总量控制计划，分解落实到区县人民政府，并监督实施", .require⟩
theorem cases_c779bbecc27a_10 : Cases norm_c779bbecc27a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市生态环境主管部门应当加强大气环境质量和大气污染源监测网络的建设和管理，对大气环境质量和污染源实行监测。 -/
def norm_c779bbecc27a_13 : Norm := ⟨"市生态环境主管部门", "加强大气环境质量和大气污染源监测网络的建设和管理，对大气环境质量和污染源实行监测", .require⟩
theorem cases_c779bbecc27a_13 : Cases norm_c779bbecc27a_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　实行排污许可重点管理的企业事业单位和其他生产经营者应当按照国家规定安装使用大气污染物排放自动监测设备，与生态环境主管部门监控设备联网，确保大气污染物排放自动监测设备正常运行，数据真实准确，并保存原始监测记录。 -/
def norm_c779bbecc27a_14 : Norm := ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者", "按照国家规定安装使用大气污染物排放自动监测设备，与生态环境主管部门监控设备联网，确保大气污染物排放自动监测设备正常运行，数据真实准确，并保存原始监测记录", .require⟩
theorem cases_c779bbecc27a_14 : Cases norm_c779bbecc27a_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　负有大气环境保护监督管理职责的部门应当加强工作协调，实行大气污染防治管理信息共享。 -/
def norm_c779bbecc27a_19 : Norm := ⟨"负有大气环境保护监督管理职责的部门", "加强工作协调，实行大气污染防治管理信息共享", .require⟩
theorem cases_c779bbecc27a_19 : Cases norm_c779bbecc27a_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　负有大气环境保护监督管理职责的部门应当公布举报投诉电话等，方便公众举报、投诉。 -/
def norm_c779bbecc27a_20 : Norm := ⟨"负有大气环境保护监督管理职责的部门", "公布举报投诉电话等，方便公众举报、投诉", .require⟩
theorem cases_c779bbecc27a_20 : Cases norm_c779bbecc27a_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城市管理部门应当加强施工工地周边区域、城乡结合部等易产生扬尘区域的城市道路保洁管理，科学增加机械化清扫和高压清洗频次，减少道路扬尘。 -/
def norm_c779bbecc27a_22 : Norm := ⟨"城市管理部门", "加强施工工地周边区域、城乡结合部等易产生扬尘区域的城市道路保洁管理，科学增加机械化清扫和高压清洗频次，减少道路扬尘", .require⟩
theorem cases_c779bbecc27a_22 : Cases norm_c779bbecc27a_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　交通运输部门应当加强对市政道路养护活动的监督管理，制定道路养护计划，缩短施工时间，及时修复破损路面，减少扬尘。 -/
def norm_c779bbecc27a_23 : Norm := ⟨"交通运输部门", "加强对市政道路养护活动的监督管理，制定道路养护计划，缩短施工时间，及时修复破损路面，减少扬尘", .require⟩
theorem cases_c779bbecc27a_23 : Cases norm_c779bbecc27a_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　交通运输部门应当加强对辖区内普通国道、省道养护管理，及时修复破损路面。 -/
def norm_c779bbecc27a_24 : Norm := ⟨"交通运输部门", "加强对辖区内普通国道、省道养护管理，及时修复破损路面", .require⟩
theorem cases_c779bbecc27a_24 : Cases norm_c779bbecc27a_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　建设单位应当在与施工单位签订的合同中明确约定建设过程中的扬尘污染防治责任，并将扬尘污染防治费用列入工程造价。 -/
def norm_c779bbecc27a_28 : Norm := ⟨"建设单位", "在与施工单位签订的合同中明确约定建设过程中的扬尘污染防治责任，并将扬尘污染防治费用列入工程造价", .require⟩
theorem cases_c779bbecc27a_28 : Cases norm_c779bbecc27a_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　交通运输部门应当逐步对公交车、出租车以及其他从事客运、货运的车辆进行技术升级，推行使用新能源。 -/
def norm_c779bbecc27a_34 : Norm := ⟨"交通运输部门", "逐步对公交车、出租车以及其他从事客运、货运的车辆进行技术升级，推行使用新能源", .require⟩
theorem cases_c779bbecc27a_34 : Cases norm_c779bbecc27a_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民政府应当实行民用散煤管理制度，制定奖励或者补贴政策，推广优质煤炭、洁净型煤和节能环保型炉灶的供应和使用。 -/
def norm_c779bbecc27a_37 : Norm := ⟨"市人民政府", "实行民用散煤管理制度，制定奖励或者补贴政策，推广优质煤炭、洁净型煤和节能环保型炉灶的供应和使用", .require⟩
theorem cases_c779bbecc27a_37 : Cases norm_c779bbecc27a_37 .aligned .opposed := obligation _ _

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
-/
/- 原文节选　第十六条　用人单位应当与企业职工方经平等协商，签订女职工权益保护专项集体合同，或者将女职工的特殊保护内容纳入集体合同。 -/
def norm_579dbfe4c4c3_16 : Norm := ⟨"用人单位", "与企业职工方经平等协商，签订女职工权益保护专项集体合同，或者将女职工的特殊保护内容纳入集体合同", .require⟩
theorem cases_579dbfe4c4c3_16 : Cases norm_579dbfe4c4c3_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　用人单位应当依法参加生育保险，及时足额缴纳生育保险费，保障女职工依法享受生育保险待遇。 -/
def norm_579dbfe4c4c3_19 : Norm := ⟨"用人单位", "依法参加生育保险，及时足额缴纳生育保险费，保障女职工依法享受生育保险待遇", .require⟩
theorem cases_579dbfe4c4c3_19 : Cases norm_579dbfe4c4c3_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府应当组织开展预防和制止家庭暴力的法制宣传教育，做好预防和制止家庭暴力工作。 -/
def norm_579dbfe4c4c3_26 : Norm := ⟨"各级人民政府", "组织开展预防和制止家庭暴力的法制宣传教育，做好预防和制止家庭暴力工作", .require⟩
theorem cases_579dbfe4c4c3_26 : Cases norm_579dbfe4c4c3_26 .aligned .opposed := obligation _ _

/- 《济南市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c
-/
/- 原文节选　第七条　宗教团体应当接受人民政府相关部门的管理和监督，协助人民政府宣传贯彻执行法律、法规、规章和政策。 -/
def norm_4ffb1ac4cf33_7 : Norm := ⟨"宗教团体", "接受人民政府相关部门的管理和监督，协助人民政府宣传贯彻执行法律、法规、规章和政策", .require⟩
theorem cases_4ffb1ac4cf33_7 : Cases norm_4ffb1ac4cf33_7 .aligned .opposed := obligation _ _

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
-/
/- 原文节选　第七条　市国土资源主管部门应当会同相关部门对本市行政区域内的山体进行统一登记，建立山体保护名录。 -/
def norm_f1add642c296_7 : Norm := ⟨"市国土资源主管部门", "会同相关部门对本市行政区域内的山体进行统一登记，建立山体保护名录", .require⟩
theorem cases_f1add642c296_7 : Cases norm_f1add642c296_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市国土资源主管部门应当会同市城乡规划主管部门编制山体保护规划，并征求各县、区人民政府和相关部门意见，报市人民政府批准公布后实施。 -/
def norm_f1add642c296_9 : Norm := ⟨"市国土资源主管部门", "会同市城乡规划主管部门编制山体保护规划，并征求各县、区人民政府和相关部门意见，报市人民政府批准公布后实施", .require⟩
theorem cases_f1add642c296_9 : Cases norm_f1add642c296_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府应当落实国家生态补偿制度，对单位或者个人因遵守山体保护规定致使合法权益受到损失的，依法给予补偿。 -/
def norm_f1add642c296_20 : Norm := ⟨"市人民政府", "落实国家生态补偿制度，对单位或者个人因遵守山体保护规定致使合法权益受到损失的，依法给予补偿", .require⟩
theorem cases_f1add642c296_20 : Cases norm_f1add642c296_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市国土资源主管部门应当建立山体保护工作信息平台，与各县、区人民政府和负有山体保护管理职责的相关部门共享山体保护信息。 -/
def norm_f1add642c296_29 : Norm := ⟨"市国土资源主管部门", "建立山体保护工作信息平台，与各县、区人民政府和负有山体保护管理职责的相关部门共享山体保护信息", .require⟩
theorem cases_f1add642c296_29 : Cases norm_f1add642c296_29 .aligned .opposed := obligation _ _

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
-/
/- 原文节选　第三条　各级人民政府及其有关部门应当按照各自的职责实施本条例，并支持工会组织依法开展工作。 -/
def norm_8565113714bb_3 : Norm := ⟨"各级人民政府及其有关部门", "按照各自的职责实施本条例，并支持工会组织依法开展工作", .require⟩
theorem cases_8565113714bb_3 : Cases norm_8565113714bb_3 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　各级人民政府劳动保障部门应当会同同级工会和企业方面的代表，建立劳动关系三方协商会议制度，对地方性劳动法规、规章、政策、劳动标准的制定实施和有重大影响的集体劳动争议案件的调查处理等事项提出意见和建议，共同协商研究解决有关劳动关系方面的重大问题。 -/
def norm_8565113714bb_31 : Norm := ⟨"各级人民政府劳动保障部门", "会同同级工会和企业方面的代表，建立劳动关系三方协商会议制度，对地方性劳动法规、规章、政策、劳动标准的制定实施和有重大影响的集体劳动争议案件的调查处理等事项提出意见和建议，共同协商研究解决有关劳动关系方面的重大问题", .require⟩
theorem cases_8565113714bb_31 : Cases norm_8565113714bb_31 .aligned .opposed := obligation _ _

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
-/
/- 原文节选　第九条　市政设施主管部门应当组织编制本级市政设施的专项规划，经城乡规划主管部门审查同意，报同级人民政府批准后组织实施。 -/
def norm_1d68ba7b3e30_9 : Norm := ⟨"市政设施主管部门", "组织编制本级市政设施的专项规划，经城乡规划主管部门审查同意，报同级人民政府批准后组织实施", .require⟩
theorem cases_1d68ba7b3e30_9 : Cases norm_1d68ba7b3e30_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市政设施主管部门应当制定本级市政设施年度建设计划。 -/
def norm_1d68ba7b3e30_10 : Norm := ⟨"市政设施主管部门", "制定本级市政设施年度建设计划", .require⟩
theorem cases_1d68ba7b3e30_10 : Cases norm_1d68ba7b3e30_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市政设施主管部门应当依据有关建设工程质量的法律、法规和国家强制性标准，加强对市政设施建设质量的监督检查，确保工程质量。 -/
def norm_1d68ba7b3e30_16 : Norm := ⟨"市政设施主管部门", "依据有关建设工程质量的法律、法规和国家强制性标准，加强对市政设施建设质量的监督检查，确保工程质量", .require⟩
theorem cases_1d68ba7b3e30_16 : Cases norm_1d68ba7b3e30_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市政设施主管部门和区市政设施管理部门应当制定市政设施年度养护、维修计划，报同级人民政府批准后组织实施。 -/
def norm_1d68ba7b3e30_20 : Norm := ⟨"市政设施主管部门和区市政设施管理部门", "制定市政设施年度养护、维修计划，报同级人民政府批准后组织实施", .require⟩
theorem cases_1d68ba7b3e30_20 : Cases norm_1d68ba7b3e30_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市政设施主管部门应当制定市政设施管理标准，加强对市政设施的资源调查、监控预警和建设、维护、运行状况的监督检查，建立和完善管理信息系统，及时公布相关信息，并设立公开电话，及时受理投诉。 -/
def norm_1d68ba7b3e30_25 : Norm := ⟨"市政设施主管部门", "制定市政设施管理标准，加强对市政设施的资源调查、监控预警和建设、维护、运行状况的监督检查，建立和完善管理信息系统，及时公布相关信息，并设立公开电话，及时受理投诉", .require⟩
theorem cases_1d68ba7b3e30_25 : Cases norm_1d68ba7b3e30_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市政设施主管部门应当严格控制城市道路设施占用、挖掘，加强养护维修工作的监督管理，保证道路设施完好和安全。 -/
def norm_1d68ba7b3e30_26 : Norm := ⟨"市政设施主管部门", "严格控制城市道路设施占用、挖掘，加强养护维修工作的监督管理，保证道路设施完好和安全", .require⟩
theorem cases_1d68ba7b3e30_26 : Cases norm_1d68ba7b3e30_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　任何单位和个人不得擅自占用、挖掘城市道路。 -/
def norm_1d68ba7b3e30_27 : Norm := ⟨"任何单位和个人", "擅自占用、挖掘城市道路", .forbid⟩
theorem cases_1d68ba7b3e30_27 : Cases norm_1d68ba7b3e30_27 .opposed .aligned := prohibition _ _

/- 原文节选　第四十一条　市政设施主管部门应当定期组织安全检查，建立桥梁检测评估制度。 -/
def norm_1d68ba7b3e30_41 : Norm := ⟨"市政设施主管部门", "定期组织安全检查，建立桥梁检测评估制度", .require⟩
theorem cases_1d68ba7b3e30_41 : Cases norm_1d68ba7b3e30_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　负责城市桥涵维护管理的单位应当加强对城市桥涵设施的经常性检查、定期检测和特殊检测，保证桥涵设施安全。 -/
def norm_1d68ba7b3e30_42 : Norm := ⟨"负责城市桥涵维护管理的单位", "加强对城市桥涵设施的经常性检查、定期检测和特殊检测，保证桥涵设施安全", .require⟩
theorem cases_1d68ba7b3e30_42 : Cases norm_1d68ba7b3e30_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市政设施主管部门应当会同城乡规划主管部门确定城市桥涵安全保护范围并设置标识。 -/
def norm_1d68ba7b3e30_44 : Norm := ⟨"市政设施主管部门", "会同城乡规划主管部门确定城市桥涵安全保护范围并设置标识", .require⟩
theorem cases_1d68ba7b3e30_44 : Cases norm_1d68ba7b3e30_44 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　市政设施主管部门应当确定雨水收集利用设施建设标准，建立城市排涝风险评估制度，加强对污水、雨水排放口设置以及预处理设施建设的指导和监督。 -/
def norm_1d68ba7b3e30_64 : Norm := ⟨"市政设施主管部门", "确定雨水收集利用设施建设标准，建立城市排涝风险评估制度，加强对污水、雨水排放口设置以及预处理设施建设的指导和监督", .require⟩
theorem cases_1d68ba7b3e30_64 : Cases norm_1d68ba7b3e30_64 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　城市功能照明设施维护管理单位应当加强日常巡查和维护，保证城市功能照明设施正常使用，确保亮灯率和设施完好率符合国家规范标准。 -/
def norm_1d68ba7b3e30_66 : Norm := ⟨"城市功能照明设施维护管理单位", "加强日常巡查和维护，保证城市功能照明设施正常使用，确保亮灯率和设施完好率符合国家规范标准", .require⟩
theorem cases_1d68ba7b3e30_66 : Cases norm_1d68ba7b3e30_66 .aligned .opposed := obligation _ _

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
-/
/- 原文节选　第七条　城市管理部门应当完善并利用户外广告和牌匾标识管理信息系统，依法公开户外广告和牌匾标识专项规划以及户外广告设置方案等有关信息，方便设置人、利害关系人、社会公众和有关管理部门查询和监督。 -/
def norm_3dd15d4afca7_7 : Norm := ⟨"城市管理部门", "完善并利用户外广告和牌匾标识管理信息系统，依法公开户外广告和牌匾标识专项规划以及户外广告设置方案等有关信息，方便设置人、利害关系人、社会公众和有关管理部门查询和监督", .require⟩
theorem cases_3dd15d4afca7_7 : Cases norm_3dd15d4afca7_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　公益广告管理部门应当制定并公布年度公益广告活动计划，对公益广告实行设置点位统筹使用、设置内容统一审定、设置时间统一发布。 -/
def norm_3dd15d4afca7_35 : Norm := ⟨"公益广告管理部门", "制定并公布年度公益广告活动计划，对公益广告实行设置点位统筹使用、设置内容统一审定、设置时间统一发布", .require⟩
theorem cases_3dd15d4afca7_35 : Cases norm_3dd15d4afca7_35 .aligned .opposed := obligation _ _

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
-/
/- 原文节选　第二十三条　房屋登记机构应当按照国家规定的标准收取房屋登记费。 -/
def norm_94a182d77e32_23 : Norm := ⟨"房屋登记机构", "按照国家规定的标准收取房屋登记费", .require⟩
theorem cases_94a182d77e32_23 : Cases norm_94a182d77e32_23 .aligned .opposed := obligation _ _

/- 《济南市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f042173005
-/
/- 原文节选　第十八条　教育督导机构应当每年向本级人民政府提交教育督导工作报告。 -/
def norm_193bb6ef1ee3_18 : Norm := ⟨"教育督导机构", "每年向本级人民政府提交教育督导工作报告", .require⟩
theorem cases_193bb6ef1ee3_18 : Cases norm_193bb6ef1ee3_18 .aligned .opposed := obligation _ _

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
-/
/- 原文节选　第九条　市人民政府应当组织大数据等有关部门按照集约共享、智能高效、绿色低碳、适度超前、安全可控的原则，编制数字基础设施建设专项规划，将其纳入国土空间规划，并与市政、交通、能源、水利等相关基础设施规划相衔接。 -/
def norm_bc4d8377eac5_9 : Norm := ⟨"市人民政府", "组织大数据等有关部门按照集约共享、智能高效、绿色低碳、适度超前、安全可控的原则，编制数字基础设施建设专项规划，将其纳入国土空间规划，并与市政、交通、能源、水利等相关基础设施规划相衔接", .require⟩
theorem cases_bc4d8377eac5_9 : Cases norm_bc4d8377eac5_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　工业和信息化部门应当会同有关部门开展新一代移动通信网络、高速固定宽带网络建设，推动发展卫星互联网、量子互联网等未来网络设施。 -/
def norm_bc4d8377eac5_10 : Norm := ⟨"工业和信息化部门", "会同有关部门开展新一代移动通信网络、高速固定宽带网络建设，推动发展卫星互联网、量子互联网等未来网络设施", .require⟩
theorem cases_bc4d8377eac5_10 : Cases norm_bc4d8377eac5_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　大数据部门应当会同有关部门建设算力基础设施，推进通用数据中心、超级计算中心、智能计算中心、边缘数据中心等数据中心建设，引导市场主体构建多元计算、高效协同的算力网络，提升算力供给服务和一体化调度应用效率。 -/
def norm_bc4d8377eac5_11 : Norm := ⟨"大数据部门", "会同有关部门建设算力基础设施，推进通用数据中心、超级计算中心、智能计算中心、边缘数据中心等数据中心建设，引导市场主体构建多元计算、高效协同的算力网络，提升算力供给服务和一体化调度应用效率", .require⟩
theorem cases_bc4d8377eac5_11 : Cases norm_bc4d8377eac5_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　大数据部门应当会同有关部门推进物联网建设，支持基础设施、城市治理、物流仓储、生产制造、生活服务等领域建设和应用感知系统，推动感知系统互联互通和数据共享。 -/
def norm_bc4d8377eac5_12 : Norm := ⟨"大数据部门", "会同有关部门推进物联网建设，支持基础设施、城市治理、物流仓储、生产制造、生活服务等领域建设和应用感知系统，推动感知系统互联互通和数据共享", .require⟩
theorem cases_bc4d8377eac5_12 : Cases norm_bc4d8377eac5_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　工业和信息化部门应当会同有关部门统筹推进人工智能、区块链、工业互联网、云计算等数字技术基础设施，加强底层技术平台、算法平台、开源平台等基础平台建设，建立通用技术能力和安全支撑体系。 -/
def norm_bc4d8377eac5_13 : Norm := ⟨"工业和信息化部门", "会同有关部门统筹推进人工智能、区块链、工业互联网、云计算等数字技术基础设施，加强底层技术平台、算法平台、开源平台等基础平台建设，建立通用技术能力和安全支撑体系", .require⟩
theorem cases_bc4d8377eac5_13 : Cases norm_bc4d8377eac5_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　大数据部门应当会同有关部门推动工业、建筑业、农业、交通、医疗、教育、能源、水务、市政、自然资源、生态环境保护、物流、广播电视网等领域传统基础设施数字化、网络化、智能化改造。 -/
def norm_bc4d8377eac5_14 : Norm := ⟨"大数据部门", "会同有关部门推动工业、建筑业、农业、交通、医疗、教育、能源、水务、市政、自然资源、生态环境保护、物流、广播电视网等领域传统基础设施数字化、网络化、智能化改造", .require⟩
theorem cases_bc4d8377eac5_14 : Cases norm_bc4d8377eac5_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当坚持创新驱动，推动数字经济相关领域的前瞻性基础研究与应用基础研究，构建数字科技创新平台，健全完善规则、标准及测评体系，完善平台和基础设施共享机制。 -/
def norm_bc4d8377eac5_17 : Norm := ⟨"市人民政府", "坚持创新驱动，推动数字经济相关领域的前瞻性基础研究与应用基础研究，构建数字科技创新平台，健全完善规则、标准及测评体系，完善平台和基础设施共享机制", .require⟩
theorem cases_bc4d8377eac5_17 : Cases norm_bc4d8377eac5_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　工业和信息化部门应当会同有关部门培育壮大基础软件、工业软件、应用软件、信息安全软件等优势软件产业，鼓励研发具有自主知识产权的首版次软件产品，推进软件产品迭代、适配测试和产业化规模化应用。 -/
def norm_bc4d8377eac5_18 : Norm := ⟨"工业和信息化部门", "会同有关部门培育壮大基础软件、工业软件、应用软件、信息安全软件等优势软件产业，鼓励研发具有自主知识产权的首版次软件产品，推进软件产品迭代、适配测试和产业化规模化应用", .require⟩
theorem cases_bc4d8377eac5_18 : Cases norm_bc4d8377eac5_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　发展改革部门应当会同工业和信息化、科学技术等部门推动集成电路产业发展，优化集成电路产业链重点环节，引导企业加大半导体材料及光电子材料等研发和产能投入，打造特色集成电路产业基地。 -/
def norm_bc4d8377eac5_20 : Norm := ⟨"发展改革部门", "会同工业和信息化、科学技术等部门推动集成电路产业发展，优化集成电路产业链重点环节，引导企业加大半导体材料及光电子材料等研发和产能投入，打造特色集成电路产业基地", .require⟩
theorem cases_bc4d8377eac5_20 : Cases norm_bc4d8377eac5_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　工业和信息化等部门应当推动数字技术普及应用，引导工业企业数字化转型。 -/
def norm_bc4d8377eac5_24 : Norm := ⟨"工业和信息化等部门", "推动数字技术普及应用，引导工业企业数字化转型", .require⟩
theorem cases_bc4d8377eac5_24 : Cases norm_bc4d8377eac5_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　农业农村等部门应当加快打造农业农村数字化应用场景，推进种植业、畜牧业、种业数字化智能化发展，推动数字技术在大田种植、设施园艺、畜牧养殖等领域的融合应用，鼓励农产品电商发展，提升农业生产、加工、销售等环节数字化水平。 -/
def norm_bc4d8377eac5_25 : Norm := ⟨"农业农村等部门", "加快打造农业农村数字化应用场景，推进种植业、畜牧业、种业数字化智能化发展，推动数字技术在大田种植、设施园艺、畜牧养殖等领域的融合应用，鼓励农产品电商发展，提升农业生产、加工、销售等环节数字化水平", .require⟩
theorem cases_bc4d8377eac5_25 : Cases norm_bc4d8377eac5_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　住房和城乡建设部门应当推动建筑业信息化、数字化、智能化转型升级，推进建筑信息模型技术应用，支持企业建设建筑产业互联网平台，推动智能建造与新型建筑工业化协同发展。 -/
def norm_bc4d8377eac5_26 : Norm := ⟨"住房和城乡建设部门", "推动建筑业信息化、数字化、智能化转型升级，推进建筑信息模型技术应用，支持企业建设建筑产业互联网平台，推动智能建造与新型建筑工业化协同发展", .require⟩
theorem cases_bc4d8377eac5_26 : Cases norm_bc4d8377eac5_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　交通运输部门应当会同公安机关交通管理等部门加快发展智慧交通，建设可视化智慧交通系统，实行交通流量监测、道路状况分析、交通信号控制等智能化管控。 -/
def norm_bc4d8377eac5_31 : Norm := ⟨"交通运输部门", "会同公安机关交通管理等部门加快发展智慧交通，建设可视化智慧交通系统，实行交通流量监测、道路状况分析、交通信号控制等智能化管控", .require⟩
theorem cases_bc4d8377eac5_31 : Cases norm_bc4d8377eac5_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　教育部门应当建设智慧教育公共服务平台，推动智慧校园、智慧课堂建设，加强人工智能基础教育，促进教育数据和数字教学资源的共建、共享、开放、流通，强化农村和偏远地区教育数字化建设。 -/
def norm_bc4d8377eac5_33 : Norm := ⟨"教育部门", "建设智慧教育公共服务平台，推动智慧校园、智慧课堂建设，加强人工智能基础教育，促进教育数据和数字教学资源的共建、共享、开放、流通，强化农村和偏远地区教育数字化建设", .require⟩
theorem cases_bc4d8377eac5_33 : Cases norm_bc4d8377eac5_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府及其部门应当推动数据开放共享、流通交易和保护利用，制定数据要素管理、流通交易等制度规则，建立完善数据要素流通体系，培育数据要素市场，推动数据要素有序流动，提高数据要素配置效率。 -/
def norm_bc4d8377eac5_35 : Norm := ⟨"市人民政府及其部门", "推动数据开放共享、流通交易和保护利用，制定数据要素管理、流通交易等制度规则，建立完善数据要素流通体系，培育数据要素市场，推动数据要素有序流动，提高数据要素配置效率", .require⟩
theorem cases_bc4d8377eac5_35 : Cases norm_bc4d8377eac5_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市大数据部门应当会同有关部门支持数据企业发展，培育合规认证、资产评估等第三方专业服务机构，提升数据流通和交易全流程服务能力。 -/
def norm_bc4d8377eac5_39 : Norm := ⟨"市大数据部门", "会同有关部门支持数据企业发展，培育合规认证、资产评估等第三方专业服务机构，提升数据流通和交易全流程服务能力", .require⟩
theorem cases_bc4d8377eac5_39 : Cases norm_bc4d8377eac5_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　各行业主管部门应当指导、引导各类市场主体对数据资源实行分类管理，开展数据资产入表，推动数据流通利用。 -/
def norm_bc4d8377eac5_40 : Norm := ⟨"各行业主管部门", "指导、引导各类市场主体对数据资源实行分类管理，开展数据资产入表，推动数据流通利用", .require⟩
theorem cases_bc4d8377eac5_40 : Cases norm_bc4d8377eac5_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市人民政府应当统筹各类财政专项资金、政府引导基金，重点用于支持数字经济领域关键核心技术攻关、重大创新平台和产业载体平台建设、典型示范应用和重大项目建设。 -/
def norm_bc4d8377eac5_44 : Norm := ⟨"市人民政府", "统筹各类财政专项资金、政府引导基金，重点用于支持数字经济领域关键核心技术攻关、重大创新平台和产业载体平台建设、典型示范应用和重大项目建设", .require⟩
theorem cases_bc4d8377eac5_44 : Cases norm_bc4d8377eac5_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　地方金融管理部门应当发挥科创金融改革试验区作用，鼓励和引导金融机构、地方金融组织对符合国家和省、市数字经济产业政策的项目、企业、平台和创新人才，在贷款、上市、政策性融资担保以及其他金融服务等方面给予支持。 -/
def norm_bc4d8377eac5_46 : Norm := ⟨"地方金融管理部门", "发挥科创金融改革试验区作用，鼓励和引导金融机构、地方金融组织对符合国家和省、市数字经济产业政策的项目、企业、平台和创新人才，在贷款、上市、政策性融资担保以及其他金融服务等方面给予支持", .require⟩
theorem cases_bc4d8377eac5_46 : Cases norm_bc4d8377eac5_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　市统计部门应当开展数字经济统计调查和监测分析，并依法向社会公布。 -/
def norm_bc4d8377eac5_56 : Norm := ⟨"市统计部门", "开展数字经济统计调查和监测分析，并依法向社会公布", .require⟩
theorem cases_bc4d8377eac5_56 : Cases norm_bc4d8377eac5_56 .aligned .opposed := obligation _ _

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
-/
/- 原文节选　第九条　各级人民政府和相关部门应当通过多种形式加强依法养犬、文明养犬以及狂犬病防治等宣传教育。 -/
def norm_d8558067ceb3_9 : Norm := ⟨"各级人民政府和相关部门", "通过多种形式加强依法养犬、文明养犬以及狂犬病防治等宣传教育", .require⟩
theorem cases_d8558067ceb3_9 : Cases norm_d8558067ceb3_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公安机关应当在居民委员会、村民委员会设立便民服务点，对养犬人进行依法文明养犬教育，为养犬人办理犬只登记提供方便。 -/
def norm_d8558067ceb3_21 : Norm := ⟨"公安机关", "在居民委员会、村民委员会设立便民服务点，对养犬人进行依法文明养犬教育，为养犬人办理犬只登记提供方便", .require⟩
theorem cases_d8558067ceb3_21 : Cases norm_d8558067ceb3_21 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　公安机关应当建立养犬管理信息系统和电子档案，与农业农村、综合行政执法、卫生健康、市场监督管理等部门实行犬只免疫、登记和监管等信息共享。 -/
def norm_d8558067ceb3_40 : Norm := ⟨"公安机关", "建立养犬管理信息系统和电子档案，与农业农村、综合行政执法、卫生健康、市场监督管理等部门实行犬只免疫、登记和监管等信息共享", .require⟩
theorem cases_d8558067ceb3_40 : Cases norm_d8558067ceb3_40 .aligned .opposed := obligation _ _

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
-/
/- 原文节选　第七条　市和区县人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，所需经费列入同级年度财政预算。 -/
def norm_4a785150e67e_7 : Norm := ⟨"市和区县人民政府", "将文明行为促进工作纳入国民经济和社会发展规划，所需经费列入同级年度财政预算", .require⟩
theorem cases_4a785150e67e_7 : Cases norm_4a785150e67e_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市和区县精神文明建设工作机构应当根据本区域文明行为促进工作的现状和目标，提出重点治理工作方案，经本级精神文明建设委员会同意后组织实施。 -/
def norm_4a785150e67e_20 : Norm := ⟨"市和区县精神文明建设工作机构", "根据本区域文明行为促进工作的现状和目标，提出重点治理工作方案，经本级精神文明建设委员会同意后组织实施", .require⟩
theorem cases_4a785150e67e_20 : Cases norm_4a785150e67e_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市和区县人民政府应当建立、健全文明行为表扬奖励制度，加强组织领导，完善评选机制。 -/
def norm_4a785150e67e_23 : Norm := ⟨"市和区县人民政府", "建立、健全文明行为表扬奖励制度，加强组织领导，完善评选机制", .require⟩
theorem cases_4a785150e67e_23 : Cases norm_4a785150e67e_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　教育主管部门和教育机构应当将文明行为规范纳入教育、教学内容，培养文明行为习惯。 -/
def norm_4a785150e67e_25 : Norm := ⟨"教育主管部门和教育机构", "将文明行为规范纳入教育、教学内容，培养文明行为习惯", .require⟩
theorem cases_4a785150e67e_25 : Cases norm_4a785150e67e_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　公安机关交通管理部门应当加强交通管理和文明出行宣传，保持道路交通信号灯、交通标志、交通标线的规范、清晰、完好。 -/
def norm_4a785150e67e_26 : Norm := ⟨"公安机关交通管理部门", "加强交通管理和文明出行宣传，保持道路交通信号灯、交通标志、交通标线的规范、清晰、完好", .require⟩
theorem cases_4a785150e67e_26 : Cases norm_4a785150e67e_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　民政部门应当建立健全志愿服务登记注册、服务记录等机制，加强志愿服务管理，规范和促进志愿服务。 -/
def norm_4a785150e67e_27 : Norm := ⟨"民政部门", "建立健全志愿服务登记注册、服务记录等机制，加强志愿服务管理，规范和促进志愿服务", .require⟩
theorem cases_4a785150e67e_27 : Cases norm_4a785150e67e_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　城市管理和城市管理行政执法部门应当完善市容环境管理网络，对城市管理中的不文明行为加强监管，依法查处。 -/
def norm_4a785150e67e_28 : Norm := ⟨"城市管理和城市管理行政执法部门", "完善市容环境管理网络，对城市管理中的不文明行为加强监管，依法查处", .require⟩
theorem cases_4a785150e67e_28 : Cases norm_4a785150e67e_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　精神文明建设工作机构和政府有关部门应当将受到表彰的文明行为或者受到行政处罚的不文明行为，依法录入公共信用信息系统。 -/
def norm_4a785150e67e_33 : Norm := ⟨"精神文明建设工作机构和政府有关部门", "将受到表彰的文明行为或者受到行政处罚的不文明行为，依法录入公共信用信息系统", .require⟩
theorem cases_4a785150e67e_33 : Cases norm_4a785150e67e_33 .aligned .opposed := obligation _ _

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
-/
/- 原文节选　第八条　市文物行政主管部门应当将本市行政区域内核定公布的各级文物保护单位、登记的不可移动文物（以下统称不可移动文物）的名称、位置、权属性质，自公布之日起三十日内函告市规划、建设、国土资源、房管、宗教、园林、林业等承担文物保护相应职责的有关管理部门。 -/
def norm_6c4074b13540_8 : Norm := ⟨"市文物行政主管部门", "将本市行政区域内核定公布的各级文物保护单位、登记的不可移动文物（以下统称不可移动文物）的名称、位置、权属性质，自公布之日起三十日内函告市规划、建设、国土资源、房管、宗教、园林、林业等承担文物保护相应职责的有关管理部门", .require⟩
theorem cases_6c4074b13540_8 : Cases norm_6c4074b13540_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市文物行政主管部门应当根据确认的地下文物分布情况划定本市地下文物保护区，征求规划行政主管部门意见后，报经市人民政府批准并向社会公布，纳入土地利用总体规划和城乡建设规划。 -/
def norm_6c4074b13540_20 : Norm := ⟨"市文物行政主管部门", "根据确认的地下文物分布情况划定本市地下文物保护区，征求规划行政主管部门意见后，报经市人民政府批准并向社会公布，纳入土地利用总体规划和城乡建设规划", .require⟩
theorem cases_6c4074b13540_20 : Cases norm_6c4074b13540_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　考古发掘单位应当妥善保管考古调查、勘探、发掘中获得的各类文字、图片、音像等资料，并为市、县级人民政府建立同级文物保护单位档案提供相关资料。 -/
def norm_6c4074b13540_28 : Norm := ⟨"考古发掘单位", "妥善保管考古调查、勘探、发掘中获得的各类文字、图片、音像等资料，并为市、县级人民政府建立同级文物保护单位档案提供相关资料", .require⟩
theorem cases_6c4074b13540_28 : Cases norm_6c4074b13540_28 .aligned .opposed := obligation _ _

/- 《济南市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a9a433a9
-/
/- 原文节选　第三条　各级人民政府应当加强对档案工作的领导，做好档案保护、抢救、收集等工作，将所需经费列入财政预算，保证档案事业发展。 -/
def norm_ccc88742b8a6_3 : Norm := ⟨"各级人民政府", "加强对档案工作的领导，做好档案保护、抢救、收集等工作，将所需经费列入财政预算，保证档案事业发展", .require⟩
theorem cases_ccc88742b8a6_3 : Cases norm_ccc88742b8a6_3 .aligned .opposed := obligation _ _

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
-/
/- 原文节选　第五条　单位和个人应当依法履行全民植树义务，并按照人民政府的统一安排参加植树造林、育林活动，在植树造林、育林、护林等方面做出显著成绩的，由人民政府给予奖励。 -/
def norm_600cb1eb0c98_5 : Norm := ⟨"单位和个人", "依法履行全民植树义务，并按照人民政府的统一安排参加植树造林、育林活动，在植树造林、育林、护林等方面做出显著成绩的，由人民政府给予奖励", .require⟩
theorem cases_600cb1eb0c98_5 : Cases norm_600cb1eb0c98_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市林业主管部门应当对珍贵树木和林区内具有特殊价值的植物进行资源调查，建立档案，设立标志，并采取严格保护措施。 -/
def norm_600cb1eb0c98_20 : Norm := ⟨"市林业主管部门", "对珍贵树木和林区内具有特殊价值的植物进行资源调查，建立档案，设立标志，并采取严格保护措施", .require⟩
theorem cases_600cb1eb0c98_20 : Cases norm_600cb1eb0c98_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　林业主管部门执法人员应当遵守法律、法规，秉公执法。 -/
def norm_600cb1eb0c98_35 : Norm := ⟨"林业主管部门执法人员", "遵守法律、法规，秉公执法", .require⟩
theorem cases_600cb1eb0c98_35 : Cases norm_600cb1eb0c98_35 .aligned .opposed := obligation _ _

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
-/
/- 原文节选　第十四条　气象主管机构应当组织对国土空间规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目进行气候可行性论证。 -/
def norm_556720ee47d8_14 : Norm := ⟨"气象主管机构", "组织对国土空间规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目进行气候可行性论证", .require⟩
theorem cases_556720ee47d8_14 : Cases norm_556720ee47d8_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　水行政主管部门应当加强山体拦蓄调蓄设施建设，有效拦截山体坡面汇水，调节雨水径流，削减洪峰流量，提升滞蓄能力，避免或者减轻暴雨造成的山洪灾害。 -/
def norm_556720ee47d8_20 : Norm := ⟨"水行政主管部门", "加强山体拦蓄调蓄设施建设，有效拦截山体坡面汇水，调节雨水径流，削减洪峰流量，提升滞蓄能力，避免或者减轻暴雨造成的山洪灾害", .require⟩
theorem cases_556720ee47d8_20 : Cases norm_556720ee47d8_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　气象主管机构应当根据气象防灾减灾需要，适时组织开展人工增雨（雪）、防雹作业，加强对干旱、冰雹等气象灾害的防御。 -/
def norm_556720ee47d8_24 : Norm := ⟨"气象主管机构", "根据气象防灾减灾需要，适时组织开展人工增雨（雪）、防雹作业，加强对干旱、冰雹等气象灾害的防御", .require⟩
theorem cases_556720ee47d8_24 : Cases norm_556720ee47d8_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各相关部门应当加强气象监测设施的日常维护和监督管理，确保监测设施正常运行和数据准确。 -/
def norm_556720ee47d8_26 : Norm := ⟨"各相关部门", "加强气象监测设施的日常维护和监督管理，确保监测设施正常运行和数据准确", .require⟩
theorem cases_556720ee47d8_26 : Cases norm_556720ee47d8_26 .aligned .opposed := obligation _ _

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
-/
/- 原文节选　第二十七条　市水行政主管部门应当合理设置监测站点，对水土流失类型、面积、强度、分布状况和变化趋势等进行动态监测。 -/
def norm_3c9b7394c1ce_27 : Norm := ⟨"市水行政主管部门", "合理设置监测站点，对水土流失类型、面积、强度、分布状况和变化趋势等进行动态监测", .require⟩
theorem cases_3c9b7394c1ce_27 : Cases norm_3c9b7394c1ce_27 .aligned .opposed := obligation _ _

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
-/
/- 原文节选　第二十一条　水行政主管部门应当对本辖区的水土流失及防治情况进行监督检查。 -/
def norm_6dd2040e348e_21 : Norm := ⟨"水行政主管部门", "对本辖区的水土流失及防治情况进行监督检查", .require⟩
theorem cases_6dd2040e348e_21 : Cases norm_6dd2040e348e_21 .aligned .opposed := obligation _ _

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
-/
/- 原文节选　第十七条　生态环境主管部门应当落实水功能区水质监测制度，依法对辖区范围内水功能区排污行为实施统一监督管理。 -/
def norm_c2dd07cbd482_17 : Norm := ⟨"生态环境主管部门", "落实水功能区水质监测制度，依法对辖区范围内水功能区排污行为实施统一监督管理", .require⟩
theorem cases_c2dd07cbd482_17 : Cases norm_c2dd07cbd482_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何单位和个人不得向废井排放或者倾倒污水、垃圾、废渣等污染地下水的物质。 -/
def norm_c2dd07cbd482_21 : Norm := ⟨"任何单位和个人", "向废井排放或者倾倒污水、垃圾、废渣等污染地下水的物质", .forbid⟩
theorem cases_c2dd07cbd482_21 : Cases norm_c2dd07cbd482_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　水行政主管部门应当会同有关部门制定并组织实施应对汛情、旱情、水源枯竭或者水源污染等情况的应急预案。 -/
def norm_c2dd07cbd482_24 : Norm := ⟨"水行政主管部门", "会同有关部门制定并组织实施应对汛情、旱情、水源枯竭或者水源污染等情况的应急预案", .require⟩
theorem cases_c2dd07cbd482_24 : Cases norm_c2dd07cbd482_24 .aligned .opposed := obligation _ _

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
-/
/- 原文节选　第十六条　建设单位应当按照批准的工程建设方案确定的位置、界限和建设时序进行施工，并接受项目所在地水行政主管部门的监督检查。 -/
def norm_6699a2a37f4b_16 : Norm := ⟨"建设单位", "按照批准的工程建设方案确定的位置、界限和建设时序进行施工，并接受项目所在地水行政主管部门的监督检查", .require⟩
theorem cases_6699a2a37f4b_16 : Cases norm_6699a2a37f4b_16 .aligned .opposed := obligation _ _

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
-/
/- 原文节选　第七条　燃气主管部门应当会同规划等有关部门，依法组织编制本行政区域的燃气发展规划。 -/
def norm_828f9557fba9_7 : Norm := ⟨"燃气主管部门", "会同规划等有关部门，依法组织编制本行政区域的燃气发展规划", .require⟩
theorem cases_828f9557fba9_7 : Cases norm_828f9557fba9_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　燃气经营企业应当依法经营，诚实守信，规范服务，为用户持续、稳定、安全供应符合国家质量标准的燃气，并优先保证居民用气。 -/
def norm_828f9557fba9_16 : Norm := ⟨"燃气经营企业", "依法经营，诚实守信，规范服务，为用户持续、稳定、安全供应符合国家质量标准的燃气，并优先保证居民用气", .require⟩
theorem cases_828f9557fba9_16 : Cases norm_828f9557fba9_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　燃气主管部门应当规范燃气经营企业服务行为，建立考核评价制度，并向社会公布考核结果。 -/
def norm_828f9557fba9_22 : Norm := ⟨"燃气主管部门", "规范燃气经营企业服务行为，建立考核评价制度，并向社会公布考核结果", .require⟩
theorem cases_828f9557fba9_22 : Cases norm_828f9557fba9_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　燃气经营企业应当根据其运营的燃气管网设施、设备的使用情况和设计使用年限，及时进行维护、更新，确保燃气管网设施、设备的安全运行。 -/
def norm_828f9557fba9_23 : Norm := ⟨"燃气经营企业", "根据其运营的燃气管网设施、设备的使用情况和设计使用年限，及时进行维护、更新，确保燃气管网设施、设备的安全运行", .require⟩
theorem cases_828f9557fba9_23 : Cases norm_828f9557fba9_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　燃气经营企业应当按照国家有关规定设置燃气设施保护装置和安全警示标志，并在敷设地下燃气管道的同时敷设安全警示带。 -/
def norm_828f9557fba9_32 : Norm := ⟨"燃气经营企业", "按照国家有关规定设置燃气设施保护装置和安全警示标志，并在敷设地下燃气管道的同时敷设安全警示带", .require⟩
theorem cases_828f9557fba9_32 : Cases norm_828f9557fba9_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　燃气经营企业应当按照国家安全生产管理的规定，定期对燃气设施进行巡查、检测和维护，确保燃气设施的安全运行。 -/
def norm_828f9557fba9_33 : Norm := ⟨"燃气经营企业", "按照国家安全生产管理的规定，定期对燃气设施进行巡查、检测和维护，确保燃气设施的安全运行", .require⟩
theorem cases_828f9557fba9_33 : Cases norm_828f9557fba9_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　燃气主管部门应当建立燃气事故统计分析制度，定期通报事故处理结果。 -/
def norm_828f9557fba9_40 : Norm := ⟨"燃气主管部门", "建立燃气事故统计分析制度，定期通报事故处理结果", .require⟩
theorem cases_828f9557fba9_40 : Cases norm_828f9557fba9_40 .aligned .opposed := obligation _ _

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
-/
/- 原文节选　第六条　市住房和城乡建设主管部门应当建立完善全市统一的物业管理服务信息系统，提供信息查询、服务质量评价、电子投票、信用监管等服务，提升物业管理质量和服务水平。 -/
def norm_6a0924ef5b6d_6 : Norm := ⟨"市住房和城乡建设主管部门", "建立完善全市统一的物业管理服务信息系统，提供信息查询、服务质量评价、电子投票、信用监管等服务，提升物业管理质量和服务水平", .require⟩
theorem cases_6a0924ef5b6d_6 : Cases norm_6a0924ef5b6d_6 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　业主委员会应当建立与业主的联系沟通机制，提前告知拟定的重大事项决定草案等情况，听取和汇集业主意见。 -/
def norm_6a0924ef5b6d_35 : Norm := ⟨"业主委员会", "建立与业主的联系沟通机制，提前告知拟定的重大事项决定草案等情况，听取和汇集业主意见", .require⟩
theorem cases_6a0924ef5b6d_35 : Cases norm_6a0924ef5b6d_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　临时物业管理委员会应当及时向业主公开物业管理相关信息，接受街道办事处、镇人民政府的指导和监督。 -/
def norm_6a0924ef5b6d_45 : Norm := ⟨"临时物业管理委员会", "及时向业主公开物业管理相关信息，接受街道办事处、镇人民政府的指导和监督", .require⟩
theorem cases_6a0924ef5b6d_45 : Cases norm_6a0924ef5b6d_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　建设单位应当在销售物业前制定临时管理规约。 -/
def norm_6a0924ef5b6d_47 : Norm := ⟨"建设单位", "在销售物业前制定临时管理规约", .require⟩
theorem cases_6a0924ef5b6d_47 : Cases norm_6a0924ef5b6d_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　建设单位应当在建设工程竣工验收后与选聘的前期物业服务人开展物业承接查验工作。 -/
def norm_6a0924ef5b6d_49 : Norm := ⟨"建设单位", "在建设工程竣工验收后与选聘的前期物业服务人开展物业承接查验工作", .require⟩
theorem cases_6a0924ef5b6d_49 : Cases norm_6a0924ef5b6d_49 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　业主应当根据物业服务合同约定的付费方式和标准，按时足额支付物业费。 -/
def norm_6a0924ef5b6d_62 : Norm := ⟨"业主", "根据物业服务合同约定的付费方式和标准，按时足额支付物业费", .require⟩
theorem cases_6a0924ef5b6d_62 : Cases norm_6a0924ef5b6d_62 .aligned .opposed := obligation _ _

end LocalLaw.Duty
