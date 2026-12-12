import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
-/
/- 原文节选　第八条　单位和个人应当遵守国家、省、市生活垃圾分类管理规定，承担生活垃圾分类投放义务，依法履行生活垃圾产生者责任。 -/
def norm_c24cfc0948b1_8 : Norm := ⟨"单位和个人", "遵守国家、省、市生活垃圾分类管理规定，承担生活垃圾分类投放义务，依法履行生活垃圾产生者责任", .require⟩
theorem cases_c24cfc0948b1_8 : Cases norm_c24cfc0948b1_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市市容环卫部门应当根据城乡固体废物分类治理专项规划制定厨余垃圾和其他垃圾处理设施建设计划，并报市人民政府批准后组织实施。 -/
def norm_c24cfc0948b1_12 : Norm := ⟨"市市容环卫部门", "根据城乡固体废物分类治理专项规划制定厨余垃圾和其他垃圾处理设施建设计划，并报市人民政府批准后组织实施", .require⟩
theorem cases_c24cfc0948b1_12 : Cases norm_c24cfc0948b1_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　商务部门应当会同发展和改革、公安、市场监督管理、生态环境、城市管理等行政管理部门，按照统筹规划、合理布局的原则，根据本地经济发展水平、人口密度、环境和资源等具体情况，制定再生资源回收网点规划。 -/
def norm_c24cfc0948b1_13 : Norm := ⟨"商务部门", "会同发展和改革、公安、市场监督管理、生态环境、城市管理等行政管理部门，按照统筹规划、合理布局的原则，根据本地经济发展水平、人口密度、环境和资源等具体情况，制定再生资源回收网点规划", .require⟩
theorem cases_c24cfc0948b1_13 : Cases norm_c24cfc0948b1_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市市容环卫部门应当会同市生态环境和商务部门制定生活垃圾分类指导目录，明确分类标识和投放规则等内容，并向社会公布。 -/
def norm_c24cfc0948b1_15 : Norm := ⟨"市市容环卫部门", "会同市生态环境和商务部门制定生活垃圾分类指导目录，明确分类标识和投放规则等内容，并向社会公布", .require⟩
theorem cases_c24cfc0948b1_15 : Cases norm_c24cfc0948b1_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市容环卫部门应当会同有关部门建立生活垃圾分类监督管理和行政处罚工作的协调配合机制，定期通报情况，实现生活垃圾分类监督管理信息及时互通和共享。 -/
def norm_c24cfc0948b1_24 : Norm := ⟨"市容环卫部门", "会同有关部门建立生活垃圾分类监督管理和行政处罚工作的协调配合机制，定期通报情况，实现生活垃圾分类监督管理信息及时互通和共享", .require⟩
theorem cases_c24cfc0948b1_24 : Cases norm_c24cfc0948b1_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市容环卫等有关部门应当将生活垃圾分类管理中实施行政处罚的信息，依法归集至市信用信息共享平台。 -/
def norm_c24cfc0948b1_25 : Norm := ⟨"市容环卫等有关部门", "将生活垃圾分类管理中实施行政处罚的信息，依法归集至市信用信息共享平台", .require⟩
theorem cases_c24cfc0948b1_25 : Cases norm_c24cfc0948b1_25 .aligned .opposed := obligation _ _

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
-/
/- 原文节选　第十八条　电梯使用管理单位应当制定电梯应急措施和救援预案，并按照安全技术规范要求定期组织应急演练。 -/
def norm_7772e4cc1411_18 : Norm := ⟨"电梯使用管理单位", "制定电梯应急措施和救援预案，并按照安全技术规范要求定期组织应急演练", .require⟩
theorem cases_7772e4cc1411_18 : Cases norm_7772e4cc1411_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　电梯维护保养单位应当持续保持获得相应许可时的资质条件，严格执行安全技术规范和使用维护保养说明，对维护保养的电梯的安全性能负责。 -/
def norm_7772e4cc1411_31 : Norm := ⟨"电梯维护保养单位", "持续保持获得相应许可时的资质条件，严格执行安全技术规范和使用维护保养说明，对维护保养的电梯的安全性能负责", .require⟩
theorem cases_7772e4cc1411_31 : Cases norm_7772e4cc1411_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　电梯使用管理单位应当与电梯维护保养单位签订维护保养合同。 -/
def norm_7772e4cc1411_32 : Norm := ⟨"电梯使用管理单位", "与电梯维护保养单位签订维护保养合同", .require⟩
theorem cases_7772e4cc1411_32 : Cases norm_7772e4cc1411_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　电梯使用管理单位应当按照安全技术规范的要求，在检验合格有效期届满前一个月向电梯检验机构提出定期检验要求。 -/
def norm_7772e4cc1411_36 : Norm := ⟨"电梯使用管理单位", "按照安全技术规范的要求，在检验合格有效期届满前一个月向电梯检验机构提出定期检验要求", .require⟩
theorem cases_7772e4cc1411_36 : Cases norm_7772e4cc1411_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　特种设备安全监督管理部门应当依法对电梯安装、改造、修理、运行使用、维护保养、检验检测活动实施监督检查。 -/
def norm_7772e4cc1411_44 : Norm := ⟨"特种设备安全监督管理部门", "依法对电梯安装、改造、修理、运行使用、维护保养、检验检测活动实施监督检查", .require⟩
theorem cases_7772e4cc1411_44 : Cases norm_7772e4cc1411_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市特种设备安全监督管理部门应当建立电梯应急处置服务平台，运用信息化手段加强电梯安全监管。 -/
def norm_7772e4cc1411_45 : Norm := ⟨"市特种设备安全监督管理部门", "建立电梯应急处置服务平台，运用信息化手段加强电梯安全监管", .require⟩
theorem cases_7772e4cc1411_45 : Cases norm_7772e4cc1411_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市特种设备安全监督管理部门应当建立电梯维护保养单位监督管理与信用评价制度，将有关信息纳入企业信用监管平台，并向社会公布。 -/
def norm_7772e4cc1411_46 : Norm := ⟨"市特种设备安全监督管理部门", "建立电梯维护保养单位监督管理与信用评价制度，将有关信息纳入企业信用监管平台，并向社会公布", .require⟩
theorem cases_7772e4cc1411_46 : Cases norm_7772e4cc1411_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　城乡建设主管部门应当加强对电梯井道、底坑和机房等部位的监管。 -/
def norm_7772e4cc1411_49 : Norm := ⟨"城乡建设主管部门", "加强对电梯井道、底坑和机房等部位的监管", .require⟩
theorem cases_7772e4cc1411_49 : Cases norm_7772e4cc1411_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　房产管理部门应当对居民住宅小区电梯更新、改造、修理所需住宅专项维修资金使用情况进行监督管理，配合特种设备安全监督管理部门监督物业服务企业依法履行电梯安全管理职责。 -/
def norm_7772e4cc1411_50 : Norm := ⟨"房产管理部门", "对居民住宅小区电梯更新、改造、修理所需住宅专项维修资金使用情况进行监督管理，配合特种设备安全监督管理部门监督物业服务企业依法履行电梯安全管理职责", .require⟩
theorem cases_7772e4cc1411_50 : Cases norm_7772e4cc1411_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　电梯行业自律组织和物业管理自律组织应当加强行业自律，推进行业诚信体系建设。 -/
def norm_7772e4cc1411_52 : Norm := ⟨"电梯行业自律组织和物业管理自律组织", "加强行业自律，推进行业诚信体系建设", .require⟩
theorem cases_7772e4cc1411_52 : Cases norm_7772e4cc1411_52 .aligned .opposed := obligation _ _

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
-/
/- 原文节选　第五条　市人民政府应当将水源保护工作纳入国民经济和社会发展计划，组织协调有关行政主管部门和所在地人民政府按照各自职责,做好水源保护工作。 -/
def norm_11efe21df3fe_5 : Norm := ⟨"市人民政府", "将水源保护工作纳入国民经济和社会发展计划，组织协调有关行政主管部门和所在地人民政府按照各自职责,做好水源保护工作", .require⟩
theorem cases_11efe21df3fe_5 : Cases norm_11efe21df3fe_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市环境保护行政主管部门应当按照有关规定对水源保护区和准保护区内的水质进行监测，发现问题及时处理。 -/
def norm_11efe21df3fe_10 : Norm := ⟨"市环境保护行政主管部门", "按照有关规定对水源保护区和准保护区内的水质进行监测，发现问题及时处理", .require⟩
theorem cases_11efe21df3fe_10 : Cases norm_11efe21df3fe_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市环境保护行政主管部门应当根据国家有关规定，会同有关部门制定水源保护应急预案，报经市人民政府批准后发布。 -/
def norm_11efe21df3fe_17 : Norm := ⟨"市环境保护行政主管部门", "根据国家有关规定，会同有关部门制定水源保护应急预案，报经市人民政府批准后发布", .require⟩
theorem cases_11efe21df3fe_17 : Cases norm_11efe21df3fe_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府应当有计划地组织一级保护区内现有居民实施搬迁。 -/
def norm_11efe21df3fe_20 : Norm := ⟨"市人民政府", "有计划地组织一级保护区内现有居民实施搬迁", .require⟩
theorem cases_11efe21df3fe_20 : Cases norm_11efe21df3fe_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　水库管理机构应当采取措施，保证汛期水库安全运行。 -/
def norm_11efe21df3fe_27 : Norm := ⟨"水库管理机构", "采取措施，保证汛期水库安全运行", .require⟩
theorem cases_11efe21df3fe_27 : Cases norm_11efe21df3fe_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　水库管理机构和城市供水企业应当按照有关规定和标准，对水源枢纽工程、输水管线设施进行定期检查、检测、养护，发现安全隐患，及时采取有效措施予以消除。 -/
def norm_11efe21df3fe_28 : Norm := ⟨"水库管理机构和城市供水企业", "按照有关规定和标准，对水源枢纽工程、输水管线设施进行定期检查、检测、养护，发现安全隐患，及时采取有效措施予以消除", .require⟩
theorem cases_11efe21df3fe_28 : Cases norm_11efe21df3fe_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各有关单位和个人应当对水库工程设施维修、养护、加固、更新等活动给予支持和配合。 -/
def norm_11efe21df3fe_29 : Norm := ⟨"各有关单位和个人", "对水库工程设施维修、养护、加固、更新等活动给予支持和配合", .require⟩
theorem cases_11efe21df3fe_29 : Cases norm_11efe21df3fe_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市环境保护行政主管部门应当在水源保护区和准保护区范围的边界，设立明确的地理界标和明显的警示标志及保护水源宣传牌。 -/
def norm_11efe21df3fe_31 : Norm := ⟨"市环境保护行政主管部门", "在水源保护区和准保护区范围的边界，设立明确的地理界标和明显的警示标志及保护水源宣传牌", .require⟩
theorem cases_11efe21df3fe_31 : Cases norm_11efe21df3fe_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　水库管理机构应当根据实际制定水源供应计划，科学合理调配水源下泄流量，优先保证城市供水，兼顾水库下游农业灌溉等其他用水需求。 -/
def norm_11efe21df3fe_34 : Norm := ⟨"水库管理机构", "根据实际制定水源供应计划，科学合理调配水源下泄流量，优先保证城市供水，兼顾水库下游农业灌溉等其他用水需求", .require⟩
theorem cases_11efe21df3fe_34 : Cases norm_11efe21df3fe_34 .aligned .opposed := obligation _ _

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
-/
/- 原文节选　第七条　市人民政府应当按照国家建设标准完善市信用信息共享平台，作为本市社会信用体系建设的基础平台，由市社会信用主管部门负责运行和维护。 -/
def norm_94544702489d_7 : Norm := ⟨"市人民政府", "按照国家建设标准完善市信用信息共享平台，作为本市社会信用体系建设的基础平台，由市社会信用主管部门负责运行和维护", .require⟩
theorem cases_94544702489d_7 : Cases norm_94544702489d_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　司法机关应当公正司法，依法及时履职，提升司法公信力。 -/
def norm_94544702489d_14 : Norm := ⟨"司法机关", "公正司法，依法及时履职，提升司法公信力", .require⟩
theorem cases_94544702489d_14 : Cases norm_94544702489d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当按照国家规定编制适用信用承诺制度的行政许可事项清单，向社会公布，推进实施信用承诺制度。 -/
def norm_94544702489d_17 : Norm := ⟨"市人民政府", "按照国家规定编制适用信用承诺制度的行政许可事项清单，向社会公布，推进实施信用承诺制度", .require⟩
theorem cases_94544702489d_17 : Cases norm_94544702489d_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　信用服务行业协会应当加强行业自律，组织制定行业标准、技术规范和管理规范，编制行业统计报告，开展宣传培训及行业信息发布等活动，提升行业服务能力和公信力。 -/
def norm_94544702489d_21 : Norm := ⟨"信用服务行业协会", "加强行业自律，组织制定行业标准、技术规范和管理规范，编制行业统计报告，开展宣传培训及行业信息发布等活动，提升行业服务能力和公信力", .require⟩
theorem cases_94544702489d_21 : Cases norm_94544702489d_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　国家机关等公共信用信息提供单位应当将履行职责过程中生成或者获取的信息，按照公共信用信息目录及时、准确、完整地向市社会信用主管部门提供。 -/
def norm_94544702489d_23 : Norm := ⟨"国家机关等公共信用信息提供单位", "将履行职责过程中生成或者获取的信息，按照公共信用信息目录及时、准确、完整地向市社会信用主管部门提供", .require⟩
theorem cases_94544702489d_23 : Cases norm_94544702489d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　有关部门应当建立本行业信用评价制度，依法依规开展行业信用评价，推进实施信用分级分类监管。 -/
def norm_94544702489d_29 : Norm := ⟨"有关部门", "建立本行业信用评价制度，依法依规开展行业信用评价，推进实施信用分级分类监管", .require⟩
theorem cases_94544702489d_29 : Cases norm_94544702489d_29 .aligned .opposed := obligation _ _

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
-/
/- 原文节选　第十二条　听证会组织机构应当制定听证会工作方案，明确当次听证会的具体规则、会场纪律和注意事项等。 -/
def norm_38db80434386_12 : Norm := ⟨"听证会组织机构", "制定听证会工作方案，明确当次听证会的具体规则、会场纪律和注意事项等", .require⟩
theorem cases_38db80434386_12 : Cases norm_38db80434386_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　听证会组织机构应当在举行听证会的三十日前，通过新闻媒体向社会发布听证会公告。 -/
def norm_38db80434386_15 : Norm := ⟨"听证会组织机构", "在举行听证会的三十日前，通过新闻媒体向社会发布听证会公告", .require⟩
theorem cases_38db80434386_15 : Cases norm_38db80434386_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　听证会组织机构应当在举行听证会的七日前，向听证陈述人发出书面通知，并提供听证的地方性法规草案。 -/
def norm_38db80434386_18 : Norm := ⟨"听证会组织机构", "在举行听证会的七日前，向听证陈述人发出书面通知，并提供听证的地方性法规草案", .require⟩
theorem cases_38db80434386_18 : Cases norm_38db80434386_18 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　听证会组织机构应当按照本规定确定的权限、程序，认真履行职责。 -/
def norm_38db80434386_45 : Norm := ⟨"听证会组织机构", "按照本规定确定的权限、程序，认真履行职责", .require⟩
theorem cases_38db80434386_45 : Cases norm_38db80434386_45 .aligned .opposed := obligation _ _

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
-/
/- 原文节选　第十条　市人民政府应当组织有关部门建立违法建设信息共享机制，利用卫星遥感监测、航拍监测和城市视频监控系统等技术手段发现、确认违法建设，通过城市管理监督平台实现信息共享。 -/
def norm_348b32b5451e_10 : Norm := ⟨"市人民政府", "组织有关部门建立违法建设信息共享机制，利用卫星遥感监测、航拍监测和城市视频监控系统等技术手段发现、确认违法建设，通过城市管理监督平台实现信息共享", .require⟩
theorem cases_348b32b5451e_10 : Cases norm_348b32b5451e_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　防控查处机关应当依法将违法建设当事人受到行政处罚或者行政强制的情况记入当事人的信用记录，并报送本市信用信息共享平台。 -/
def norm_348b32b5451e_23 : Norm := ⟨"防控查处机关", "依法将违法建设当事人受到行政处罚或者行政强制的情况记入当事人的信用记录，并报送本市信用信息共享平台", .require⟩
theorem cases_348b32b5451e_23 : Cases norm_348b32b5451e_23 .aligned .opposed := obligation _ _

/- 《哈尔滨市金上京遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531
-/
/- 原文节选　第五条　市人民政府应当加强对遗址保护工作的领导，将遗址保护纳入市级国民经济和社会发展规划、国土空间规划，建立协调保障机制，定期听取遗址保护工作情况报告，协调处理遗址保护中涉及市管权限等重大事项，督促区人民政府和市人民政府相关部门落实遗址保护责任，并在遗址保护资金方面给予支持。 -/
def norm_0413cc6581f6_5 : Norm := ⟨"市人民政府", "加强对遗址保护工作的领导，将遗址保护纳入市级国民经济和社会发展规划、国土空间规划，建立协调保障机制，定期听取遗址保护工作情况报告，协调处理遗址保护中涉及市管权限等重大事项，督促区人民政府和市人民政府相关部门落实遗址保护责任，并在遗址保护资金方面给予支持", .require⟩
theorem cases_0413cc6581f6_5 : Cases norm_0413cc6581f6_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　区人民政府应当将遗址保护纳入本级国民经济和社会发展规划，建立遗址保护协调机制，并将遗址保护资金纳入本级财政预算，保障遗址保护工作顺利实施。 -/
def norm_0413cc6581f6_6 : Norm := ⟨"区人民政府", "将遗址保护纳入本级国民经济和社会发展规划，建立遗址保护协调机制，并将遗址保护资金纳入本级财政预算，保障遗址保护工作顺利实施", .require⟩
theorem cases_0413cc6581f6_6 : Cases norm_0413cc6581f6_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　区文物行政部门应当组织对有损毁危险的遗址本体实施抢救和修复，防止损毁的发生和扩大，保持文物遗存的延续性。 -/
def norm_0413cc6581f6_21 : Norm := ⟨"区文物行政部门", "组织对有损毁危险的遗址本体实施抢救和修复，防止损毁的发生和扩大，保持文物遗存的延续性", .require⟩
theorem cases_0413cc6581f6_21 : Cases norm_0413cc6581f6_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　区人民政府应当组织建设考古遗址公园、博物馆，展示遗址文化。 -/
def norm_0413cc6581f6_22 : Norm := ⟨"区人民政府", "组织建设考古遗址公园、博物馆，展示遗址文化", .require⟩
theorem cases_0413cc6581f6_22 : Cases norm_0413cc6581f6_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　区人民政府应当组织有关部门制定遗址保护应急预案，定期组织演练，出现可能危及遗址安全情况时，及时启动预案，保障遗址安全。 -/
def norm_0413cc6581f6_24 : Norm := ⟨"区人民政府", "组织有关部门制定遗址保护应急预案，定期组织演练，出现可能危及遗址安全情况时，及时启动预案，保障遗址安全", .require⟩
theorem cases_0413cc6581f6_24 : Cases norm_0413cc6581f6_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　区文物行政部门应当建立遗址保护监测体系，开展定期监测，并向本级人民政府和上级文物行政部门报送监测报告。 -/
def norm_0413cc6581f6_25 : Norm := ⟨"区文物行政部门", "建立遗址保护监测体系，开展定期监测，并向本级人民政府和上级文物行政部门报送监测报告", .require⟩
theorem cases_0413cc6581f6_25 : Cases norm_0413cc6581f6_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　区文物行政部门应当落实防火、防盗、防自然灾害等安全防范措施，在古城墙等遗址保护重点区域、重点部位根据保护需要设置电子监控、护栏等安全防范设施，安排人员二十四小时值守，做好记录，发现情况按照规定及时报告。 -/
def norm_0413cc6581f6_26 : Norm := ⟨"区文物行政部门", "落实防火、防盗、防自然灾害等安全防范措施，在古城墙等遗址保护重点区域、重点部位根据保护需要设置电子监控、护栏等安全防范设施，安排人员二十四小时值守，做好记录，发现情况按照规定及时报告", .require⟩
theorem cases_0413cc6581f6_26 : Cases norm_0413cc6581f6_26 .aligned .opposed := obligation _ _

/- 《哈尔滨市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb
-/
/- 原文节选　第九条　市卫生健康主管部门应当根据本市医疗机构设置规划，综合考虑城乡布局、区域人口数量、服务半径、交通状况、医疗急救需求等因素，编制本市急救站布点规划，报市人民政府批准后公布实施。 -/
def norm_f83d7fcb1036_9 : Norm := ⟨"市卫生健康主管部门", "根据本市医疗机构设置规划，综合考虑城乡布局、区域人口数量、服务半径、交通状况、医疗急救需求等因素，编制本市急救站布点规划，报市人民政府批准后公布实施", .require⟩
theorem cases_f83d7fcb1036_9 : Cases norm_f83d7fcb1036_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市卫生健康主管部门应当制定院前医疗急救工作规范，对工作职责、操作规程、质量要求、医德医风等作出规定，并向社会公布。 -/
def norm_f83d7fcb1036_11 : Norm := ⟨"市卫生健康主管部门", "制定院前医疗急救工作规范，对工作职责、操作规程、质量要求、医德医风等作出规定，并向社会公布", .require⟩
theorem cases_f83d7fcb1036_11 : Cases norm_f83d7fcb1036_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　院前医疗急救机构不得擅自中断或者停止院前医疗急救服务。 -/
def norm_f83d7fcb1036_12 : Norm := ⟨"院前医疗急救机构", "擅自中断或者停止院前医疗急救服务", .forbid⟩
theorem cases_f83d7fcb1036_12 : Cases norm_f83d7fcb1036_12 .opposed .aligned := prohibition _ _

/- 原文节选　第十六条　急救指挥调度人员应当及时接听急救呼叫电话，询问并记录患者信息，根据有关标准进行分类登记处理。 -/
def norm_f83d7fcb1036_16 : Norm := ⟨"急救指挥调度人员", "及时接听急救呼叫电话，询问并记录患者信息，根据有关标准进行分类登记处理", .require⟩
theorem cases_f83d7fcb1036_16 : Cases norm_f83d7fcb1036_16 .aligned .opposed := obligation _ _

/- 《哈尔滨市高水平开放促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e6930f33e60
-/
/- 原文节选　第六条　市人民政府及有关部门应当对现有展会、行业论坛等经贸交流活动进行分析和甄别，有效利用优质对接平台，帮助企业进行国际经贸合作洽谈、开展海外业务，吸引全球优质资源落地合作。 -/
def norm_d11c90ac11e8_6 : Norm := ⟨"市人民政府及有关部门", "对现有展会、行业论坛等经贸交流活动进行分析和甄别，有效利用优质对接平台，帮助企业进行国际经贸合作洽谈、开展海外业务，吸引全球优质资源落地合作", .require⟩
theorem cases_d11c90ac11e8_6 : Cases norm_d11c90ac11e8_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府及有关部门应当支持各功能区用足用好功能性政策，推动产业提档升级，围绕特色产业培育现有企业并精准吸引龙头企业和领军企业等在功能区集聚，统筹产业链上下游资源要素，培育优势产业链，打造市场竞争力强的产业集群。 -/
def norm_d11c90ac11e8_8 : Norm := ⟨"市人民政府及有关部门", "支持各功能区用足用好功能性政策，推动产业提档升级，围绕特色产业培育现有企业并精准吸引龙头企业和领军企业等在功能区集聚，统筹产业链上下游资源要素，培育优势产业链，打造市场竞争力强的产业集群", .require⟩
theorem cases_d11c90ac11e8_8 : Cases norm_d11c90ac11e8_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府及有关部门应当统筹侨务资源，依托“东亚文化之都”等国际文化交流平台，通过青少年研学互访、非遗技艺互鉴、民俗文化体验等活动推动语言文化、文艺创作等多元互动，促进民间国际人文交流。 -/
def norm_d11c90ac11e8_10 : Norm := ⟨"市人民政府及有关部门", "统筹侨务资源，依托“东亚文化之都”等国际文化交流平台，通过青少年研学互访、非遗技艺互鉴、民俗文化体验等活动推动语言文化、文艺创作等多元互动，促进民间国际人文交流", .require⟩
theorem cases_d11c90ac11e8_10 : Cases norm_d11c90ac11e8_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府及有关部门应当统筹进口出口协调发展，货物贸易与服务贸易并重推进。 -/
def norm_d11c90ac11e8_12 : Norm := ⟨"市人民政府及有关部门", "统筹进口出口协调发展，货物贸易与服务贸易并重推进", .require⟩
theorem cases_d11c90ac11e8_12 : Cases norm_d11c90ac11e8_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当加强航空、铁路、公路等通道建设和升级，推动与省内外通道联通衔接，提升国际国内通达水平。 -/
def norm_d11c90ac11e8_14 : Norm := ⟨"市人民政府", "加强航空、铁路、公路等通道建设和升级，推动与省内外通道联通衔接，提升国际国内通达水平", .require⟩
theorem cases_d11c90ac11e8_14 : Cases norm_d11c90ac11e8_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府及有关部门应当支持仲裁机构加强与境外仲裁机构和有关国际组织的交流合作，在境外设立业务机构，拓展国际仲裁业务，提高涉外法律服务能力。 -/
def norm_d11c90ac11e8_16 : Norm := ⟨"市人民政府及有关部门", "支持仲裁机构加强与境外仲裁机构和有关国际组织的交流合作，在境外设立业务机构，拓展国际仲裁业务，提高涉外法律服务能力", .require⟩
theorem cases_d11c90ac11e8_16 : Cases norm_d11c90ac11e8_16 .aligned .opposed := obligation _ _

end LocalLaw.Duty
