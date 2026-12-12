import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
-/
/- 原文节选　第四十五条　市人民代表大会常务委员会工作机构应当加强立法宣传工作，通过多种途径和方式发布信息、介绍情况、回应关切。 -/
def norm_de56739a2c3a_45 : Norm := ⟨"市人民代表大会常务委员会工作机构", "加强立法宣传工作，通过多种途径和方式发布信息、介绍情况、回应关切", .require⟩
theorem cases_de56739a2c3a_45 : Cases norm_de56739a2c3a_45 .aligned .opposed := obligation _ _

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
-/
/- 原文节选　第五条　市人民政府应当加强对本市停车场规划、建设、使用和管理工作的组织领导，将停车场纳入城市综合交通体系，保障市区规划区停车场资金投入，建立停车场管理协调机制，协调解决停车场规划、建设与管理中的重大问题。 -/
def norm_566527715ce2_5 : Norm := ⟨"市人民政府", "加强对本市停车场规划、建设、使用和管理工作的组织领导，将停车场纳入城市综合交通体系，保障市区规划区停车场资金投入，建立停车场管理协调机制，协调解决停车场规划、建设与管理中的重大问题", .require⟩
theorem cases_566527715ce2_5 : Cases norm_566527715ce2_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　城市管理主管部门应当根据道路交通状况和非机动车停车需求，科学合理设置非机动车停放点。 -/
def norm_566527715ce2_20 : Norm := ⟨"城市管理主管部门", "根据道路交通状况和非机动车停车需求，科学合理设置非机动车停放点", .require⟩
theorem cases_566527715ce2_20 : Cases norm_566527715ce2_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　城市管理主管部门应当组织建设统一的停车信息管理服务系统，整合停车数据信息，完善停车数据实时采集、发布、停车引导、泊位共享等智能化功能，向公众提供实时空余车位显示、车位预约、收费信息等服务，实现停车泊位一网统管。 -/
def norm_566527715ce2_23 : Norm := ⟨"城市管理主管部门", "组织建设统一的停车信息管理服务系统，整合停车数据信息，完善停车数据实时采集、发布、停车引导、泊位共享等智能化功能，向公众提供实时空余车位显示、车位预约、收费信息等服务，实现停车泊位一网统管", .require⟩
theorem cases_566527715ce2_23 : Cases norm_566527715ce2_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　城市管理主管部门应当牵头制定推进停车资源共享的具体措施，推行错时共享停车。 -/
def norm_566527715ce2_31 : Norm := ⟨"城市管理主管部门", "牵头制定推进停车资源共享的具体措施，推行错时共享停车", .require⟩
theorem cases_566527715ce2_31 : Cases norm_566527715ce2_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　城市管理主管部门应当加强对自行车、电动自行车和互联网租赁自行车、电动自行车停放的监督管理。 -/
def norm_566527715ce2_35 : Norm := ⟨"城市管理主管部门", "加强对自行车、电动自行车和互联网租赁自行车、电动自行车停放的监督管理", .require⟩
theorem cases_566527715ce2_35 : Cases norm_566527715ce2_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　城市管理主管部门应当加强对停车场的日常监管和监督检查，会同有关部门建立停车场建设管理监督检查联动机制，开展停车场建设管理突出问题整治。 -/
def norm_566527715ce2_36 : Norm := ⟨"城市管理主管部门", "加强对停车场的日常监管和监督检查，会同有关部门建立停车场建设管理监督检查联动机制，开展停车场建设管理突出问题整治", .require⟩
theorem cases_566527715ce2_36 : Cases norm_566527715ce2_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　城市管理主管部门应当建立健全停车场管理投诉举报制度。 -/
def norm_566527715ce2_37 : Norm := ⟨"城市管理主管部门", "建立健全停车场管理投诉举报制度", .require⟩
theorem cases_566527715ce2_37 : Cases norm_566527715ce2_37 .aligned .opposed := obligation _ _

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
-/
/- 原文节选　第十一条　县级人民政府应当建立城乡环卫保洁队伍，开展城乡环卫保洁服务。 -/
def norm_0ed34c737008_11 : Norm := ⟨"县级人民政府", "建立城乡环卫保洁队伍，开展城乡环卫保洁服务", .require⟩
theorem cases_0ed34c737008_11 : Cases norm_0ed34c737008_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　环卫保洁服务单位应当严格执行环卫保洁质量标准，规范、安全、文明作业。 -/
def norm_0ed34c737008_12 : Norm := ⟨"环卫保洁服务单位", "严格执行环卫保洁质量标准，规范、安全、文明作业", .require⟩
theorem cases_0ed34c737008_12 : Cases norm_0ed34c737008_12 .aligned .opposed := obligation _ _

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
-/
/- 原文节选　第八条　公民应当爱国守法、明礼诚信、团结友善、勤俭自强、敬业奉献，维护民族团结，遵守文明公约和行为规范。 -/
def norm_04fb399c6b68_8 : Norm := ⟨"公民", "爱国守法、明礼诚信、团结友善、勤俭自强、敬业奉献，维护民族团结，遵守文明公约和行为规范", .require⟩
theorem cases_04fb399c6b68_8 : Cases norm_04fb399c6b68_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　公民应当遵守公共礼仪，友善包容，礼貌待人，语言文明，着装整洁得体，讲究个人卫生。 -/
def norm_04fb399c6b68_10 : Norm := ⟨"公民", "遵守公共礼仪，友善包容，礼貌待人，语言文明，着装整洁得体，讲究个人卫生", .require⟩
theorem cases_04fb399c6b68_10 : Cases norm_04fb399c6b68_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　公民应当诚实守信，自觉履行法定和约定义务。 -/
def norm_04fb399c6b68_11 : Norm := ⟨"公民", "诚实守信，自觉履行法定和约定义务", .require⟩
theorem cases_04fb399c6b68_11 : Cases norm_04fb399c6b68_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　公安机关应当加强道路监控设施建设，科学设置交通信号、标识，加强道路交通安全法律法规的宣传，依法维护交通秩序，提高公民的道路交通安全意识。 -/
def norm_04fb399c6b68_26 : Norm := ⟨"公安机关", "加强道路监控设施建设，科学设置交通信号、标识，加强道路交通安全法律法规的宣传，依法维护交通秩序，提高公民的道路交通安全意识", .require⟩
theorem cases_04fb399c6b68_26 : Cases norm_04fb399c6b68_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　交通运输管理部门应当加强公交车、出租车等运营单位和从业人员的监督管理，强化职业道德教育，提高从业人员的文明素质和服务水平。 -/
def norm_04fb399c6b68_27 : Norm := ⟨"交通运输管理部门", "加强公交车、出租车等运营单位和从业人员的监督管理，强化职业道德教育，提高从业人员的文明素质和服务水平", .require⟩
theorem cases_04fb399c6b68_27 : Cases norm_04fb399c6b68_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　教育行政管理部门和教育机构应当加强社会主义核心价值观教育，培养学生养成文明行为习惯，推进文明校园建设。 -/
def norm_04fb399c6b68_28 : Norm := ⟨"教育行政管理部门和教育机构", "加强社会主义核心价值观教育，培养学生养成文明行为习惯，推进文明校园建设", .require⟩
theorem cases_04fb399c6b68_28 : Cases norm_04fb399c6b68_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　民政部门应当加强志愿服务指导和支持，鼓励和规范志愿服务活动，依法保障志愿者、志愿服务组织、志愿服务对象的合法权益。 -/
def norm_04fb399c6b68_29 : Norm := ⟨"民政部门", "加强志愿服务指导和支持，鼓励和规范志愿服务活动，依法保障志愿者、志愿服务组织、志愿服务对象的合法权益", .require⟩
theorem cases_04fb399c6b68_29 : Cases norm_04fb399c6b68_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　住房和城乡建设部门应当加强物业服务企业管理，依法规范物业服务企业行为，监督物业服务企业维护服务区域内的环境卫生和秩序，按照物业管理规约履行共用设施、设备的维修、养护、管理等义务。 -/
def norm_04fb399c6b68_31 : Norm := ⟨"住房和城乡建设部门", "加强物业服务企业管理，依法规范物业服务企业行为，监督物业服务企业维护服务区域内的环境卫生和秩序，按照物业管理规约履行共用设施、设备的维修、养护、管理等义务", .require⟩
theorem cases_04fb399c6b68_31 : Cases norm_04fb399c6b68_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　互联网信息管理部门应当加强网络安全保护和监督管理，维护网络安全，净化网络环境。 -/
def norm_04fb399c6b68_32 : Norm := ⟨"互联网信息管理部门", "加强网络安全保护和监督管理，维护网络安全，净化网络环境", .require⟩
theorem cases_04fb399c6b68_32 : Cases norm_04fb399c6b68_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　精神文明建设工作机构应当制定本行政区域公民文明公约，组织开展文明城市、文明行业、文明单位、文明村镇、文明校园、文明家庭创建活动和道德模范等评选活动，推进公民道德建设。 -/
def norm_04fb399c6b68_33 : Norm := ⟨"精神文明建设工作机构", "制定本行政区域公民文明公约，组织开展文明城市、文明行业、文明单位、文明村镇、文明校园、文明家庭创建活动和道德模范等评选活动，推进公民道德建设", .require⟩
theorem cases_04fb399c6b68_33 : Cases norm_04fb399c6b68_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　精神文明建设工作机构应当定期开展文明行为情况调查和评估，并向社会公开。 -/
def norm_04fb399c6b68_38 : Norm := ⟨"精神文明建设工作机构", "定期开展文明行为情况调查和评估，并向社会公开", .require⟩
theorem cases_04fb399c6b68_38 : Cases norm_04fb399c6b68_38 .aligned .opposed := obligation _ _

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
-/
/- 原文节选　第十条　乡镇人民政府应当综合土地利用、产业发展、庄点布局、环境整治、生态保护和文化传承等，组织编制“多规合一”的实用性村庄规划。 -/
def norm_d03d68c0bed9_10 : Norm := ⟨"乡镇人民政府", "综合土地利用、产业发展、庄点布局、环境整治、生态保护和文化传承等，组织编制“多规合一”的实用性村庄规划", .require⟩
theorem cases_d03d68c0bed9_10 : Cases norm_d03d68c0bed9_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　乡镇人民政府应当按照生态、生产、生活空间布局，组织实施村庄规划，推进村庄建设，促进乡村经济高质量发展。 -/
def norm_d03d68c0bed9_29 : Norm := ⟨"乡镇人民政府", "按照生态、生产、生活空间布局，组织实施村庄规划，推进村庄建设，促进乡村经济高质量发展", .require⟩
theorem cases_d03d68c0bed9_29 : Cases norm_d03d68c0bed9_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　各级人民政府应当加大公共财政投入，推进乡村公共设施和公益事业建设，引导偏远地区以及零星分散庄点向公共设施和公益事业建设完善的村庄集中。 -/
def norm_d03d68c0bed9_35 : Norm := ⟨"各级人民政府", "加大公共财政投入，推进乡村公共设施和公益事业建设，引导偏远地区以及零星分散庄点向公共设施和公益事业建设完善的村庄集中", .require⟩
theorem cases_d03d68c0bed9_35 : Cases norm_d03d68c0bed9_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级人民政府应当统筹推进村庄道路、供水供电供气、生活垃圾收集、生活污水处理等设施建设。 -/
def norm_d03d68c0bed9_36 : Norm := ⟨"县级人民政府", "统筹推进村庄道路、供水供电供气、生活垃圾收集、生活污水处理等设施建设", .require⟩
theorem cases_d03d68c0bed9_36 : Cases norm_d03d68c0bed9_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级人民政府住房和城乡建设部门应当无偿提供农村住宅通用设计图集由村民选择使用，指导村民建造住宅。 -/
def norm_d03d68c0bed9_41 : Norm := ⟨"县级人民政府住房和城乡建设部门", "无偿提供农村住宅通用设计图集由村民选择使用，指导村民建造住宅", .require⟩
theorem cases_d03d68c0bed9_41 : Cases norm_d03d68c0bed9_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级人民政府自然资源部门应当将农村建设用地纳入土地利用年度计划，综合平衡、合理安排村庄建设用地，提高土地利用率。 -/
def norm_d03d68c0bed9_45 : Norm := ⟨"县级人民政府自然资源部门", "将农村建设用地纳入土地利用年度计划，综合平衡、合理安排村庄建设用地，提高土地利用率", .require⟩
theorem cases_d03d68c0bed9_45 : Cases norm_d03d68c0bed9_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级人民政府应当为村庄规划实施提供优质、高效、便捷的政务服务，对村庄建设行为进行动态监管。 -/
def norm_d03d68c0bed9_52 : Norm := ⟨"县级人民政府", "为村庄规划实施提供优质、高效、便捷的政务服务，对村庄建设行为进行动态监管", .require⟩
theorem cases_d03d68c0bed9_52 : Cases norm_d03d68c0bed9_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　乡镇人民政府应当定期向本级人民代表大会报告村庄规划工作。 -/
def norm_d03d68c0bed9_53 : Norm := ⟨"乡镇人民政府", "定期向本级人民代表大会报告村庄规划工作", .require⟩
theorem cases_d03d68c0bed9_53 : Cases norm_d03d68c0bed9_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　乡镇人民政府应当建立村庄规划档案和信息平台，公布查询、监督电话，受理利害关系人查询，接受社会监督。 -/
def norm_d03d68c0bed9_54 : Norm := ⟨"乡镇人民政府", "建立村庄规划档案和信息平台，公布查询、监督电话，受理利害关系人查询，接受社会监督", .require⟩
theorem cases_d03d68c0bed9_54 : Cases norm_d03d68c0bed9_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　乡镇人民政府应当指导村民委员会完善村庄规划民主管理制度，引导村民参与村庄规划的编制、评估、修改等活动，并对村庄规划实施情况进行监督。 -/
def norm_d03d68c0bed9_56 : Norm := ⟨"乡镇人民政府", "指导村民委员会完善村庄规划民主管理制度，引导村民参与村庄规划的编制、评估、修改等活动，并对村庄规划实施情况进行监督", .require⟩
theorem cases_d03d68c0bed9_56 : Cases norm_d03d68c0bed9_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　村民委员会应当发挥村民自治组织的作用，将村庄规划管理内容纳入村规民约，协助乡镇人民政府做好村庄规划相关工作。 -/
def norm_d03d68c0bed9_57 : Norm := ⟨"村民委员会", "发挥村民自治组织的作用，将村庄规划管理内容纳入村规民约，协助乡镇人民政府做好村庄规划相关工作", .require⟩
theorem cases_d03d68c0bed9_57 : Cases norm_d03d68c0bed9_57 .aligned .opposed := obligation _ _

/- 《吴忠市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
-/
/- 原文节选　第十四条　建设单位应当及时将海绵城市建设工程档案资料随建设项目主体资料同步移交所在地住房和城乡建设部门或者行业主管部门。 -/
def norm_437c84a13893_14 : Norm := ⟨"建设单位", "及时将海绵城市建设工程档案资料随建设项目主体资料同步移交所在地住房和城乡建设部门或者行业主管部门", .require⟩
theorem cases_437c84a13893_14 : Cases norm_437c84a13893_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　任何单位和个人不得擅自占用、改动、拆除或者损坏海绵城市设施。 -/
def norm_437c84a13893_18 : Norm := ⟨"任何单位和个人", "擅自占用、改动、拆除或者损坏海绵城市设施", .forbid⟩
theorem cases_437c84a13893_18 : Cases norm_437c84a13893_18 .opposed .aligned := prohibition _ _

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
-/
/- 原文节选　第十二条　县级人民政府文化行政主管部门应当定期开展红色文化遗址普查，建立红色文化遗址档案和信息管理数据库。 -/
def norm_7dbe70dc532a_12 : Norm := ⟨"县级人民政府文化行政主管部门", "定期开展红色文化遗址普查，建立红色文化遗址档案和信息管理数据库", .require⟩
theorem cases_7dbe70dc532a_12 : Cases norm_7dbe70dc532a_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级人民政府应当根据红色文化遗址历史和现实状况，合理划定红色文化遗址保护范围和建设控制地带，确定保护内容和保护措施。 -/
def norm_7dbe70dc532a_13 : Norm := ⟨"县级人民政府", "根据红色文化遗址历史和现实状况，合理划定红色文化遗址保护范围和建设控制地带，确定保护内容和保护措施", .require⟩
theorem cases_7dbe70dc532a_13 : Cases norm_7dbe70dc532a_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级人民政府应当设立红色文化遗址保护标志。 -/
def norm_7dbe70dc532a_14 : Norm := ⟨"县级人民政府", "设立红色文化遗址保护标志", .require⟩
theorem cases_7dbe70dc532a_14 : Cases norm_7dbe70dc532a_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级人民政府文化行政主管部门应当与保护责任人签订保护协议，定期对红色文化遗址保护责任人进行专业培训，落实保护责任。 -/
def norm_7dbe70dc532a_21 : Norm := ⟨"县级人民政府文化行政主管部门", "与保护责任人签订保护协议，定期对红色文化遗址保护责任人进行专业培训，落实保护责任", .require⟩
theorem cases_7dbe70dc532a_21 : Cases norm_7dbe70dc532a_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级人民政府文化行政主管部门应当建立红色文化遗址保护登记报告、定期巡查、安全管理等工作制度。 -/
def norm_7dbe70dc532a_22 : Norm := ⟨"县级人民政府文化行政主管部门", "建立红色文化遗址保护登记报告、定期巡查、安全管理等工作制度", .require⟩
theorem cases_7dbe70dc532a_22 : Cases norm_7dbe70dc532a_22 .aligned .opposed := obligation _ _

end LocalLaw.Duty
