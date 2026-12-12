import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《菏泽市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246cb9ee6b6a
-/
/- 原文节选　第六条　生态环境主管部门应当会同其他有关部门协同推进土壤污染治理和监督管理工作，督促相关企业改进治理工艺和技术，阻断土壤污染源，提高土壤污染治理成效。 -/
def norm_b2a94ee0afa3_6 : Norm := ⟨"生态环境主管部门", "会同其他有关部门协同推进土壤污染治理和监督管理工作，督促相关企业改进治理工艺和技术，阻断土壤污染源，提高土壤污染治理成效", .require⟩
theorem cases_b2a94ee0afa3_6 : Cases norm_b2a94ee0afa3_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　生态环境主管部门应当会同发展和改革、农业农村、自然资源和规划、住房和城乡建设、林业等部门，根据生态环境保护规划要求、土地用途、土壤污染状况普查和监测结果等，编制土壤污染防治规划，报市人民政府批准后公布实施。 -/
def norm_b2a94ee0afa3_8 : Norm := ⟨"生态环境主管部门", "会同发展和改革、农业农村、自然资源和规划、住房和城乡建设、林业等部门，根据生态环境保护规划要求、土地用途、土壤污染状况普查和监测结果等，编制土壤污染防治规划，报市人民政府批准后公布实施", .require⟩
theorem cases_b2a94ee0afa3_8 : Cases norm_b2a94ee0afa3_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　生态环境主管部门应当会同农业农村、水务部门定期监测农田灌溉用水水质，监测报告报同级人民政府并向社会公布。 -/
def norm_b2a94ee0afa3_18 : Norm := ⟨"生态环境主管部门", "会同农业农村、水务部门定期监测农田灌溉用水水质，监测报告报同级人民政府并向社会公布", .require⟩
theorem cases_b2a94ee0afa3_18 : Cases norm_b2a94ee0afa3_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　土壤污染重点监管单位应当建立有毒有害污染物管理制度，严格控制有毒有害物质排放，并按年度向生态环境主管部门提交有毒有害物质排放报告。 -/
def norm_b2a94ee0afa3_20 : Norm := ⟨"土壤污染重点监管单位", "建立有毒有害污染物管理制度，严格控制有毒有害物质排放，并按年度向生态环境主管部门提交有毒有害物质排放报告", .require⟩
theorem cases_b2a94ee0afa3_20 : Cases norm_b2a94ee0afa3_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　土壤污染重点监管单位应当建立土壤、地下水污染隐患排查整治制度，每季度对重点区域、重点设施开展土壤污染隐患排查，保证持续有效防止有毒有害物质渗漏、流失、扬散。 -/
def norm_b2a94ee0afa3_21 : Norm := ⟨"土壤污染重点监管单位", "建立土壤、地下水污染隐患排查整治制度，每季度对重点区域、重点设施开展土壤污染隐患排查，保证持续有效防止有毒有害物质渗漏、流失、扬散", .require⟩
theorem cases_b2a94ee0afa3_21 : Cases norm_b2a94ee0afa3_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　土壤污染重点监管单位应当建立自行监测制度，制定自行监测方案，并按照自行监测方案和监测规范开展监测，监测数据报送生态环境主管部门。 -/
def norm_b2a94ee0afa3_22 : Norm := ⟨"土壤污染重点监管单位", "建立自行监测制度，制定自行监测方案，并按照自行监测方案和监测规范开展监测，监测数据报送生态环境主管部门", .require⟩
theorem cases_b2a94ee0afa3_22 : Cases norm_b2a94ee0afa3_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　土壤污染重点监管单位应当制定突发环境事件应对预案并按照相关法律法规和标准规范的要求备案、演练。 -/
def norm_b2a94ee0afa3_23 : Norm := ⟨"土壤污染重点监管单位", "制定突发环境事件应对预案并按照相关法律法规和标准规范的要求备案、演练", .require⟩
theorem cases_b2a94ee0afa3_23 : Cases norm_b2a94ee0afa3_23 .aligned .opposed := obligation _ _

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
-/
/- 原文节选　第四条　市人民政府应当加强对牡丹产业发展工作的领导，将牡丹产业发展纳入国民经济和社会发展规划，制定和实施产业发展专项规划，建立健全协调发展机制，统筹解决牡丹产业发展中的重大问题。 -/
def norm_9b63ffe859fa_4 : Norm := ⟨"市人民政府", "加强对牡丹产业发展工作的领导，将牡丹产业发展纳入国民经济和社会发展规划，制定和实施产业发展专项规划，建立健全协调发展机制，统筹解决牡丹产业发展中的重大问题", .require⟩
theorem cases_9b63ffe859fa_4 : Cases norm_9b63ffe859fa_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　林业主管部门应当加强牡丹种质资源保护，组织开展种质资源普查、收集、整理、鉴定、登记、保存、交流、利用等工作，保护种质资源遗传多样性，推动牡丹新品种培育、引进、交流和推广。 -/
def norm_9b63ffe859fa_6 : Norm := ⟨"林业主管部门", "加强牡丹种质资源保护，组织开展种质资源普查、收集、整理、鉴定、登记、保存、交流、利用等工作，保护种质资源遗传多样性，推动牡丹新品种培育、引进、交流和推广", .require⟩
theorem cases_9b63ffe859fa_6 : Cases norm_9b63ffe859fa_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　林业主管部门应当建立濒危品种、珍稀品种、特有品种以及100年以上株龄牡丹等档案，制定分类保护措施。 -/
def norm_9b63ffe859fa_7 : Norm := ⟨"林业主管部门", "建立濒危品种、珍稀品种、特有品种以及100年以上株龄牡丹等档案，制定分类保护措施", .require⟩
theorem cases_9b63ffe859fa_7 : Cases norm_9b63ffe859fa_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　林业主管部门应当会同其他部门指导牡丹生产经营主体升级牡丹种植管理模式，推行标准化、特色化种植，探索推广智慧化种植。 -/
def norm_9b63ffe859fa_11 : Norm := ⟨"林业主管部门", "会同其他部门指导牡丹生产经营主体升级牡丹种植管理模式，推行标准化、特色化种植，探索推广智慧化种植", .require⟩
theorem cases_9b63ffe859fa_11 : Cases norm_9b63ffe859fa_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　气象主管机构应当为牡丹产业发展提供气象预报和服务，及时做好灾害性天气监测、预报、预警、干预，指导牡丹生产经营主体开展气象灾害防御和气候资源开发利用等工作。 -/
def norm_9b63ffe859fa_13 : Norm := ⟨"气象主管机构", "为牡丹产业发展提供气象预报和服务，及时做好灾害性天气监测、预报、预警、干预，指导牡丹生产经营主体开展气象灾害防御和气候资源开发利用等工作", .require⟩
theorem cases_9b63ffe859fa_13 : Cases norm_9b63ffe859fa_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　林业主管部门应当会同市场监督管理等有关部门，开展牡丹产业标准化建设，依法完善牡丹种植、加工、销售等全产业链标准体系，指导牡丹生产经营主体按照标准开展生产经营。 -/
def norm_9b63ffe859fa_23 : Norm := ⟨"林业主管部门", "会同市场监督管理等有关部门，开展牡丹产业标准化建设，依法完善牡丹种植、加工、销售等全产业链标准体系，指导牡丹生产经营主体按照标准开展生产经营", .require⟩
theorem cases_9b63ffe859fa_23 : Cases norm_9b63ffe859fa_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市场监督管理部门应当会同有关部门推动菏泽牡丹集体商标、地理标志证明商标、地理标志保护产品的注册、运用和保护。 -/
def norm_9b63ffe859fa_27 : Norm := ⟨"市场监督管理部门", "会同有关部门推动菏泽牡丹集体商标、地理标志证明商标、地理标志保护产品的注册、运用和保护", .require⟩
theorem cases_9b63ffe859fa_27 : Cases norm_9b63ffe859fa_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市场监督管理等有关部门应当加强对牡丹地理标志产品、注册商标、专利等的保护，依法查处侵犯知识产权、制售假冒伪劣产品等违法违规行为，维护市场秩序，保护消费者和牡丹生产经营主体的合法权益。 -/
def norm_9b63ffe859fa_28 : Norm := ⟨"市场监督管理等有关部门", "加强对牡丹地理标志产品、注册商标、专利等的保护，依法查处侵犯知识产权、制售假冒伪劣产品等违法违规行为，维护市场秩序，保护消费者和牡丹生产经营主体的合法权益", .require⟩
theorem cases_9b63ffe859fa_28 : Cases norm_9b63ffe859fa_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　文化和旅游部门应当加强牡丹相关非物质文化遗产的保护、传承和发展，支持指导菏泽牡丹相关项目申报非物质文化遗产。 -/
def norm_9b63ffe859fa_34 : Norm := ⟨"文化和旅游部门", "加强牡丹相关非物质文化遗产的保护、传承和发展，支持指导菏泽牡丹相关项目申报非物质文化遗产", .require⟩
theorem cases_9b63ffe859fa_34 : Cases norm_9b63ffe859fa_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　教育和体育部门应当支持指导中小学校开展与牡丹文化相关的教学、研学等活动，鼓励将牡丹文化列入中小学校本课程。 -/
def norm_9b63ffe859fa_35 : Norm := ⟨"教育和体育部门", "支持指导中小学校开展与牡丹文化相关的教学、研学等活动，鼓励将牡丹文化列入中小学校本课程", .require⟩
theorem cases_9b63ffe859fa_35 : Cases norm_9b63ffe859fa_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市人民政府应当组织建设互联网产业服务平台，整合牡丹种植、科研、加工、销售等数据，为牡丹生产经营主体提供市场信息、产业政策等服务，加快牡丹产业数字化发展。 -/
def norm_9b63ffe859fa_40 : Norm := ⟨"市人民政府", "组织建设互联网产业服务平台，整合牡丹种植、科研、加工、销售等数据，为牡丹生产经营主体提供市场信息、产业政策等服务，加快牡丹产业数字化发展", .require⟩
theorem cases_9b63ffe859fa_40 : Cases norm_9b63ffe859fa_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　科学技术等部门应当支持牡丹产业技术研发，推进牡丹产业创新升级。 -/
def norm_9b63ffe859fa_42 : Norm := ⟨"科学技术等部门", "支持牡丹产业技术研发，推进牡丹产业创新升级", .require⟩
theorem cases_9b63ffe859fa_42 : Cases norm_9b63ffe859fa_42 .aligned .opposed := obligation _ _

/- 《菏泽市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502
-/
/- 原文节选　第四条　市人民政府应当建立便捷、高效、优质、科学的热线工作体系，健全完善热线工作机制，推进热线工作标准化、信息化、智能化建设，加强热线大数据建设管理和开发应用。 -/
def norm_53de64e33115_4 : Norm := ⟨"市人民政府", "建立便捷、高效、优质、科学的热线工作体系，健全完善热线工作机制，推进热线工作标准化、信息化、智能化建设，加强热线大数据建设管理和开发应用", .require⟩
theorem cases_53de64e33115_4 : Cases norm_53de64e33115_4 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市热线工作机构应当对承办单位反馈的办理情况进行回访。 -/
def norm_53de64e33115_17 : Norm := ⟨"市热线工作机构", "对承办单位反馈的办理情况进行回访", .require⟩
theorem cases_53de64e33115_17 : Cases norm_53de64e33115_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市热线工作机构应当建立和维护热线知识库，为诉求人提供咨询服务。 -/
def norm_53de64e33115_18 : Norm := ⟨"市热线工作机构", "建立和维护热线知识库，为诉求人提供咨询服务", .require⟩
theorem cases_53de64e33115_18 : Cases norm_53de64e33115_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当建立市、县（区）、乡镇（街道）三级协同联动机制，推动持续时间长、解决难度大的共性诉求事项解决。 -/
def norm_53de64e33115_26 : Norm := ⟨"市人民政府", "建立市、县（区）、乡镇（街道）三级协同联动机制，推动持续时间长、解决难度大的共性诉求事项解决", .require⟩
theorem cases_53de64e33115_26 : Cases norm_53de64e33115_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市热线工作机构应当建立热线信息共享机制，向承办单位推送工单记录、回访评价等全量数据，实现数据互联互通、共建共享。 -/
def norm_53de64e33115_30 : Norm := ⟨"市热线工作机构", "建立热线信息共享机制，向承办单位推送工单记录、回访评价等全量数据，实现数据互联互通、共建共享", .require⟩
theorem cases_53de64e33115_30 : Cases norm_53de64e33115_30 .aligned .opposed := obligation _ _

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
-/
/- 原文节选　第八条　各级人民政府应当支持数字产业发展，加强新型基础设施建设，培育和发展数字经济的新产业、新业态、新模式。 -/
def norm_0a599f01b7f1_8 : Norm := ⟨"各级人民政府", "支持数字产业发展，加强新型基础设施建设，培育和发展数字经济的新产业、新业态、新模式", .require⟩
theorem cases_0a599f01b7f1_8 : Cases norm_0a599f01b7f1_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　公用企事业单位应当全面推行在线办理业务并共享营业网点，在一体化在线政务服务平台开设服务专窗，简化报装手续，优化办理流程，降低报装成本。 -/
def norm_0a599f01b7f1_14 : Norm := ⟨"公用企事业单位", "全面推行在线办理业务并共享营业网点，在一体化在线政务服务平台开设服务专窗，简化报装手续，优化办理流程，降低报装成本", .require⟩
theorem cases_0a599f01b7f1_14 : Cases norm_0a599f01b7f1_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当建立健全知识产权公共服务体系，建设知识产权大数据公共服务平台与知识产权服务业集聚区，支持知识产权服务业发展。 -/
def norm_0a599f01b7f1_23 : Norm := ⟨"市人民政府", "建立健全知识产权公共服务体系，建设知识产权大数据公共服务平台与知识产权服务业集聚区，支持知识产权服务业发展", .require⟩
theorem cases_0a599f01b7f1_23 : Cases norm_0a599f01b7f1_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市口岸管理部门应当协调推广国际贸易“单一窗口”功能应用，推进进出口各环节不同主体之间的信息互联互通，逐步实现口岸贸易、通关、物流、金融、税务一体化服务。 -/
def norm_0a599f01b7f1_26 : Norm := ⟨"市口岸管理部门", "协调推广国际贸易“单一窗口”功能应用，推进进出口各环节不同主体之间的信息互联互通，逐步实现口岸贸易、通关、物流、金融、税务一体化服务", .require⟩
theorem cases_0a599f01b7f1_26 : Cases norm_0a599f01b7f1_26 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　各级人民政府应当加强优化营商环境的法律、法规、政策措施和先进典型的宣传，营造开放包容、互利合作、诚实守信的良好社会氛围。 -/
def norm_0a599f01b7f1_47 : Norm := ⟨"各级人民政府", "加强优化营商环境的法律、法规、政策措施和先进典型的宣传，营造开放包容、互利合作、诚实守信的良好社会氛围", .require⟩
theorem cases_0a599f01b7f1_47 : Cases norm_0a599f01b7f1_47 .aligned .opposed := obligation _ _

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
-/
/- 原文节选　第六条　供热主管部门应当会同规划部门和其他相关部门依据城市总体规划组织编制供热专项规划，按照法定程序报同级人民政府批准后组织实施，并向社会公布。 -/
def norm_bc7809cddabc_6 : Norm := ⟨"供热主管部门", "会同规划部门和其他相关部门依据城市总体规划组织编制供热专项规划，按照法定程序报同级人民政府批准后组织实施，并向社会公布", .require⟩
theorem cases_bc7809cddabc_6 : Cases norm_bc7809cddabc_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　供热企业应当于每年11月30日前，向供热主管部门报送下一年度供热发展计划。 -/
def norm_bc7809cddabc_13 : Norm := ⟨"供热企业", "于每年11月30日前，向供热主管部门报送下一年度供热发展计划", .require⟩
theorem cases_bc7809cddabc_13 : Cases norm_bc7809cddabc_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　供热企业应当在每年采暖期开始的十日前对供热设施进行充水试压，并提前五日告知热用户。 -/
def norm_bc7809cddabc_19 : Norm := ⟨"供热企业", "在每年采暖期开始的十日前对供热设施进行充水试压，并提前五日告知热用户", .require⟩
theorem cases_bc7809cddabc_19 : Cases norm_bc7809cddabc_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　供热期间供热企业应当按照规定设置热用户室温监测点,使用符合规定且鉴定合格的计量器具测温，并做好测温记录。 -/
def norm_bc7809cddabc_25 : Norm := ⟨"供热期间供热企业", "按照规定设置热用户室温监测点,使用符合规定且鉴定合格的计量器具测温，并做好测温记录", .require⟩
theorem cases_bc7809cddabc_25 : Cases norm_bc7809cddabc_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　供热企业应当实行热源、管网、换热站经营管理一体化。 -/
def norm_bc7809cddabc_35 : Norm := ⟨"供热企业", "实行热源、管网、换热站经营管理一体化", .require⟩
theorem cases_bc7809cddabc_35 : Cases norm_bc7809cddabc_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　供热企业应当按照规定在其供热经营设施及其安全防护范围内设置明显的安全警示标志。 -/
def norm_bc7809cddabc_36 : Norm := ⟨"供热企业", "按照规定在其供热经营设施及其安全防护范围内设置明显的安全警示标志", .require⟩
theorem cases_bc7809cddabc_36 : Cases norm_bc7809cddabc_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　供热主管部门应当建立健全投诉与争议处理机制，公开投诉电话、信箱等，受理有关供热质量、收费标准和服务质量等方面的投诉，并及时予以处理。 -/
def norm_bc7809cddabc_39 : Norm := ⟨"供热主管部门", "建立健全投诉与争议处理机制，公开投诉电话、信箱等，受理有关供热质量、收费标准和服务质量等方面的投诉，并及时予以处理", .require⟩
theorem cases_bc7809cddabc_39 : Cases norm_bc7809cddabc_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　供热企业应当设立投诉受理机构，公开投诉电话、信箱等。 -/
def norm_bc7809cddabc_40 : Norm := ⟨"供热企业", "设立投诉受理机构，公开投诉电话、信箱等", .require⟩
theorem cases_bc7809cddabc_40 : Cases norm_bc7809cddabc_40 .aligned .opposed := obligation _ _

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
-/
/- 原文节选　第二十五条　学校应当关心爱护学生，为身体或者心理受到伤害的学生提供相应的心理健康辅导、帮扶教育。 -/
def norm_6fca230784dc_25 : Norm := ⟨"学校", "关心爱护学生，为身体或者心理受到伤害的学生提供相应的心理健康辅导、帮扶教育", .require⟩
theorem cases_6fca230784dc_25 : Cases norm_6fca230784dc_25 .aligned .opposed := obligation _ _

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
-/
/- 原文节选　第十四条　有关单位应当按照年度立法工作计划，做好地方性法规草案起草工作。 -/
def norm_fa0e2ee84748_14 : Norm := ⟨"有关单位", "按照年度立法工作计划，做好地方性法规草案起草工作", .require⟩
theorem cases_fa0e2ee84748_14 : Cases norm_fa0e2ee84748_14 .aligned .opposed := obligation _ _

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
-/
/- 原文节选　第七条　地下管线各行业主管部门应当履行各自职责，对地下管线建设、运行维护和安全等工作实施行业监管，并组织地下管线权属单位制定地下管线安全管理制度。 -/
def norm_8097b877f607_7 : Norm := ⟨"地下管线各行业主管部门", "履行各自职责，对地下管线建设、运行维护和安全等工作实施行业监管，并组织地下管线权属单位制定地下管线安全管理制度", .require⟩
theorem cases_8097b877f607_7 : Cases norm_8097b877f607_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　地下管线各行业主管部门应当组织编制地下管线专项规划，经自然资源和规划主管部门审查，报市、县人民政府批准后实施，并纳入国土空间规划“一张图”实施监督信息系统。 -/
def norm_8097b877f607_10 : Norm := ⟨"地下管线各行业主管部门", "组织编制地下管线专项规划，经自然资源和规划主管部门审查，报市、县人民政府批准后实施，并纳入国土空间规划“一张图”实施监督信息系统", .require⟩
theorem cases_8097b877f607_10 : Cases norm_8097b877f607_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　地下管线施工单位应当按照规定公示相关内容。 -/
def norm_8097b877f607_22 : Norm := ⟨"地下管线施工单位", "按照规定公示相关内容", .require⟩
theorem cases_8097b877f607_22 : Cases norm_8097b877f607_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　地下管线建设单位应当组织竣工验收，验收合格后，方可交付使用，并及时将竣工验收报告和规划、公安、消防、生态环境保护等部门出具的认可文件或者准许使用文件报住房城乡建设主管部门或者其他有关部门备案。 -/
def norm_8097b877f607_24 : Norm := ⟨"地下管线建设单位", "组织竣工验收，验收合格后，方可交付使用，并及时将竣工验收报告和规划、公安、消防、生态环境保护等部门出具的认可文件或者准许使用文件报住房城乡建设主管部门或者其他有关部门备案", .require⟩
theorem cases_8097b877f607_24 : Cases norm_8097b877f607_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　地下管线权属单位应当加强对窨井盖的管理、巡查、维护、更新，并在窨井盖上标明权属单位、窨井用途和行业标志。 -/
def norm_8097b877f607_28 : Norm := ⟨"地下管线权属单位", "加强对窨井盖的管理、巡查、维护、更新，并在窨井盖上标明权属单位、窨井用途和行业标志", .require⟩
theorem cases_8097b877f607_28 : Cases norm_8097b877f607_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　地下管线权属单位应当定期清查、登记废弃管线。 -/
def norm_8097b877f607_29 : Norm := ⟨"地下管线权属单位", "定期清查、登记废弃管线", .require⟩
theorem cases_8097b877f607_29 : Cases norm_8097b877f607_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　城建档案管理机构应当及时接收地下管线工程档案、城市地形图、普查、补测补绘成果等信息数据，并录入地下管线综合管理信息系统。 -/
def norm_8097b877f607_34 : Norm := ⟨"城建档案管理机构", "及时接收地下管线工程档案、城市地形图、普查、补测补绘成果等信息数据，并录入地下管线综合管理信息系统", .require⟩
theorem cases_8097b877f607_34 : Cases norm_8097b877f607_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　地下管线权属单位应当将更改、报废、漏测部分的地下管线工程档案，及时修改补充到本单位的地下管线专业图上，并将修改补充的地下管线专业图和有关资料向城建档案管理机构移交。 -/
def norm_8097b877f607_35 : Norm := ⟨"地下管线权属单位", "将更改、报废、漏测部分的地下管线工程档案，及时修改补充到本单位的地下管线专业图上，并将修改补充的地下管线专业图和有关资料向城建档案管理机构移交", .require⟩
theorem cases_8097b877f607_35 : Cases norm_8097b877f607_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　城建档案管理机构应当为公民、法人和其他组织查阅、利用地下管线档案、信息提供便利。 -/
def norm_8097b877f607_37 : Norm := ⟨"城建档案管理机构", "为公民、法人和其他组织查阅、利用地下管线档案、信息提供便利", .require⟩
theorem cases_8097b877f607_37 : Cases norm_8097b877f607_37 .aligned .opposed := obligation _ _

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
-/
/- 原文节选　第二十六条　城乡规划主管部门应当建立城乡规划动态维护制度，定期组织开展规划实施情况评估，并采取论证会、听证会等方式征求公众意见，向城乡规划审批机关提出评估报告。 -/
def norm_9565b474d907_26 : Norm := ⟨"城乡规划主管部门", "建立城乡规划动态维护制度，定期组织开展规划实施情况评估，并采取论证会、听证会等方式征求公众意见，向城乡规划审批机关提出评估报告", .require⟩
theorem cases_9565b474d907_26 : Cases norm_9565b474d907_26 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　建设单位和个人应当依据经市人民政府及其城乡规划主管部门审查批准的建设工程设计方案进行施工图设计。 -/
def norm_9565b474d907_42 : Norm := ⟨"建设单位和个人", "依据经市人民政府及其城乡规划主管部门审查批准的建设工程设计方案进行施工图设计", .require⟩
theorem cases_9565b474d907_42 : Cases norm_9565b474d907_42 .aligned .opposed := obligation _ _

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
-/
/- 原文节选　第二十七条　任何单位和个人不得擅自砍伐城市树木。 -/
def norm_599dd72c644a_27 : Norm := ⟨"任何单位和个人", "擅自砍伐城市树木", .forbid⟩
theorem cases_599dd72c644a_27 : Cases norm_599dd72c644a_27 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　任何单位和个人不得擅自占用城市绿化用地。 -/
def norm_599dd72c644a_28 : Norm := ⟨"任何单位和个人", "擅自占用城市绿化用地", .forbid⟩
theorem cases_599dd72c644a_28 : Cases norm_599dd72c644a_28 .opposed .aligned := prohibition _ _

/- 原文节选　第三十三条　城市绿化行政主管部门应当加强对城市绿化建设和养护管理情况的监督检查，完善巡查工作机制，定期组织开展城市绿地普查，利用智慧城市运行管理系统提升城市绿化监督管理水平。 -/
def norm_599dd72c644a_33 : Norm := ⟨"城市绿化行政主管部门", "加强对城市绿化建设和养护管理情况的监督检查，完善巡查工作机制，定期组织开展城市绿地普查，利用智慧城市运行管理系统提升城市绿化监督管理水平", .require⟩
theorem cases_599dd72c644a_33 : Cases norm_599dd72c644a_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　城市绿化行政主管部门应当加强与公安、自然资源和规划、生态环境、住房城乡建设、交通运输、水务、行政审批服务等部门的工作协调，完善信息共享、案情通报、案件移送等制度，依法查处城市绿化违法行为。 -/
def norm_599dd72c644a_34 : Norm := ⟨"城市绿化行政主管部门", "加强与公安、自然资源和规划、生态环境、住房城乡建设、交通运输、水务、行政审批服务等部门的工作协调，完善信息共享、案情通报、案件移送等制度，依法查处城市绿化违法行为", .require⟩
theorem cases_599dd72c644a_34 : Cases norm_599dd72c644a_34 .aligned .opposed := obligation _ _

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
-/
/- 原文节选　第十四条　任何单位和个人不得依附于建筑物、构筑物擅自搭建其他建筑物、构筑物，设置影响城镇容貌的设施。 -/
def norm_8a8b041c14cb_14 : Norm := ⟨"任何单位和个人", "依附于建筑物、构筑物擅自搭建其他建筑物、构筑物，设置影响城镇容貌的设施", .forbid⟩
theorem cases_8a8b041c14cb_14 : Cases norm_8a8b041c14cb_14 .opposed .aligned := prohibition _ _

/- 原文节选　第十七条　城市管理行政主管部门应当会同公安机关交通管理等部门编制城镇道路便民摊点设置导则，按照合理布局、方便居民、整洁有序、规范管理的原则，在广泛听取居民意见的基础上，对允许设置摊点的道路路段、摊点种类、经营时间、保洁要求等作出规定，报当地人民政府批准后，向社会公布施行。 -/
def norm_8a8b041c14cb_17 : Norm := ⟨"城市管理行政主管部门", "会同公安机关交通管理等部门编制城镇道路便民摊点设置导则，按照合理布局、方便居民、整洁有序、规范管理的原则，在广泛听取居民意见的基础上，对允许设置摊点的道路路段、摊点种类、经营时间、保洁要求等作出规定，报当地人民政府批准后，向社会公布施行", .require⟩
theorem cases_8a8b041c14cb_17 : Cases norm_8a8b041c14cb_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　任何单位和个人不得擅自占用城镇道路和公共场地，搭建建筑物、构筑物或者设置其他设施。 -/
def norm_8a8b041c14cb_22 : Norm := ⟨"任何单位和个人", "擅自占用城镇道路和公共场地，搭建建筑物、构筑物或者设置其他设施", .forbid⟩
theorem cases_8a8b041c14cb_22 : Cases norm_8a8b041c14cb_22 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　任何单位和个人不得擅自挖掘城镇道路。 -/
def norm_8a8b041c14cb_23 : Norm := ⟨"任何单位和个人", "擅自挖掘城镇道路", .forbid⟩
theorem cases_8a8b041c14cb_23 : Cases norm_8a8b041c14cb_23 .opposed .aligned := prohibition _ _

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
-/
/- 原文节选　第九条　市人民政府应当依照省人民政府确定的重点大气污染物排放总量控制指标，逐级分解落实到县（区）人民政府以及排污单位，并组织实施。 -/
def norm_27cc98f88101_9 : Norm := ⟨"市人民政府", "依照省人民政府确定的重点大气污染物排放总量控制指标，逐级分解落实到县（区）人民政府以及排污单位，并组织实施", .require⟩
theorem cases_27cc98f88101_9 : Cases norm_27cc98f88101_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　生态环境主管部门应当建立大气环境调查、监测制度，完善大气环境质量和污染源监测体系、网络，实施大气环境质量和重点污染源监测。 -/
def norm_27cc98f88101_14 : Norm := ⟨"生态环境主管部门", "建立大气环境调查、监测制度，完善大气环境质量和污染源监测体系、网络，实施大气环境质量和重点污染源监测", .require⟩
theorem cases_27cc98f88101_14 : Cases norm_27cc98f88101_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当加强与周边市的大气污染联防联控工作，推动节能减排、产业准入、落后产能淘汰、环境监测和污染治理的协调工作，定期研究解决大气污染防治重大事项，建立大气污染预警联动应对响应机制，开展市际大气污染联合防治。 -/
def norm_27cc98f88101_16 : Norm := ⟨"市人民政府", "加强与周边市的大气污染联防联控工作，推动节能减排、产业准入、落后产能淘汰、环境监测和污染治理的协调工作，定期研究解决大气污染防治重大事项，建立大气污染预警联动应对响应机制，开展市际大气污染联合防治", .require⟩
theorem cases_27cc98f88101_16 : Cases norm_27cc98f88101_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　负有生态环境保护监督管理职责的部门应当公布举报电话、电子邮箱等，方便公众举报。 -/
def norm_27cc98f88101_18 : Norm := ⟨"负有生态环境保护监督管理职责的部门", "公布举报电话、电子邮箱等，方便公众举报", .require⟩
theorem cases_27cc98f88101_18 : Cases norm_27cc98f88101_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　审判机关应当发挥审判和执行职能作用，依法审理大气环境违法案件，惩处环境违法犯罪行为。 -/
def norm_27cc98f88101_20 : Norm := ⟨"审判机关", "发挥审判和执行职能作用，依法审理大气环境违法案件，惩处环境违法犯罪行为", .require⟩
theorem cases_27cc98f88101_20 : Cases norm_27cc98f88101_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当在行政区域内划定高污染燃料禁燃区，并根据大气环境改善要求，逐步扩大禁燃区范围。 -/
def norm_27cc98f88101_22 : Norm := ⟨"市人民政府", "在行政区域内划定高污染燃料禁燃区，并根据大气环境改善要求，逐步扩大禁燃区范围", .require⟩
theorem cases_27cc98f88101_22 : Cases norm_27cc98f88101_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当建立散煤管理制度，加强散煤质量监督。 -/
def norm_27cc98f88101_23 : Norm := ⟨"市人民政府", "建立散煤管理制度，加强散煤质量监督", .require⟩
theorem cases_27cc98f88101_23 : Cases norm_27cc98f88101_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　实行排污许可管理的企业事业单位和其他生产经营者应当按照排污许可证的要求和有关标准规范，依法开展自行监测，建立管理台账，并保存原始监测记录和管理台账。 -/
def norm_27cc98f88101_28 : Norm := ⟨"实行排污许可管理的企业事业单位和其他生产经营者", "按照排污许可证的要求和有关标准规范，依法开展自行监测，建立管理台账，并保存原始监测记录和管理台账", .require⟩
theorem cases_27cc98f88101_28 : Cases norm_27cc98f88101_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市场监督管理部门应当定期对机动车船和非道路移动机械用燃料质量进行监督检查，及时查处生产、销售不符合国家和省质量标准的燃料等违法行为，并将查处结果向社会公开。 -/
def norm_27cc98f88101_37 : Norm := ⟨"市场监督管理部门", "定期对机动车船和非道路移动机械用燃料质量进行监督检查，及时查处生产、销售不符合国家和省质量标准的燃料等违法行为，并将查处结果向社会公开", .require⟩
theorem cases_27cc98f88101_37 : Cases norm_27cc98f88101_37 .aligned .opposed := obligation _ _

/- 《菏泽市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702df653e54a12
-/
/- 原文节选　第五条　公民应当爱国、敬业、诚信、友善，遵纪守法、崇文尚德，践行社会公德、职业道德、家庭美德，提升个人品德，遵守市民文明公约、村规民约等文明行为基本规范。 -/
def norm_a34fb5399ec2_5 : Norm := ⟨"公民", "爱国、敬业、诚信、友善，遵纪守法、崇文尚德，践行社会公德、职业道德、家庭美德，提升个人品德，遵守市民文明公约、村规民约等文明行为基本规范", .require⟩
theorem cases_a34fb5399ec2_5 : Cases norm_a34fb5399ec2_5 .aligned .opposed := obligation _ _

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
-/
/- 原文节选　第十二条　市人民政府应当统筹全市红色文化保护、传承、利用，完善革命文物保护管理体系，丰富红色文化旅游内容。 -/
def norm_309a301c4f9c_12 : Norm := ⟨"市人民政府", "统筹全市红色文化保护、传承、利用，完善革命文物保护管理体系，丰富红色文化旅游内容", .require⟩
theorem cases_309a301c4f9c_12 : Cases norm_309a301c4f9c_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府旅游主管部门应当整合全市旅游资源和产品，开发红色旅游、研学旅游、乡村旅游、生态旅游、自驾旅游、摄影主题旅游、美食主题旅游等系列精品旅游线路。 -/
def norm_309a301c4f9c_21 : Norm := ⟨"市人民政府旅游主管部门", "整合全市旅游资源和产品，开发红色旅游、研学旅游、乡村旅游、生态旅游、自驾旅游、摄影主题旅游、美食主题旅游等系列精品旅游线路", .require⟩
theorem cases_309a301c4f9c_21 : Cases norm_309a301c4f9c_21 .aligned .opposed := obligation _ _

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
-/
/- 原文节选　第十三条　生态环境主管部门应当会同水务、自然资源、渔业等有关主管部门按照职责分工建立健全水环境质量和污染源监测预警体系，建立数据共享机制，加强对重点污染源、重点河流断面、饮用水水源地、地下水、水环境功能区等的监测、预警和监督管理。 -/
def norm_0556c9396557_13 : Norm := ⟨"生态环境主管部门", "会同水务、自然资源、渔业等有关主管部门按照职责分工建立健全水环境质量和污染源监测预警体系，建立数据共享机制，加强对重点污染源、重点河流断面、饮用水水源地、地下水、水环境功能区等的监测、预警和监督管理", .require⟩
theorem cases_0556c9396557_13 : Cases norm_0556c9396557_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　实行排污许可管理的企业事业单位和其他生产经营者应当按照有关规定和监测规范对本单位排污情况自行监测，建立管理台账，并保存原始监测记录和管理台账。 -/
def norm_0556c9396557_15 : Norm := ⟨"实行排污许可管理的企业事业单位和其他生产经营者", "按照有关规定和监测规范对本单位排污情况自行监测，建立管理台账，并保存原始监测记录和管理台账", .require⟩
theorem cases_0556c9396557_15 : Cases norm_0556c9396557_15 .aligned .opposed := obligation _ _

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
-/
/- 原文节选　第五条　业主应当按照法律、法规、管理规约和业主大会议事规则等，实名参加业主自治活动，行使权利、履行义务。 -/
def norm_1eda1e2d04f7_5 : Norm := ⟨"业主", "按照法律、法规、管理规约和业主大会议事规则等，实名参加业主自治活动，行使权利、履行义务", .require⟩
theorem cases_1eda1e2d04f7_5 : Cases norm_1eda1e2d04f7_5 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　业主委员会成员应当由热心公益事业、责任心强、具有一定组织能力的业主担任。 -/
def norm_1eda1e2d04f7_12 : Norm := ⟨"业主委员会成员", "由热心公益事业、责任心强、具有一定组织能力的业主担任", .require⟩
theorem cases_1eda1e2d04f7_12 : Cases norm_1eda1e2d04f7_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　建设单位应当依法通过招标投标的方式选聘前期物业服务人。 -/
def norm_1eda1e2d04f7_14 : Norm := ⟨"建设单位", "依法通过招标投标的方式选聘前期物业服务人", .require⟩
theorem cases_1eda1e2d04f7_14 : Cases norm_1eda1e2d04f7_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　建设单位应当按照建设工程项目总建筑面积的千分之三至千分之五无偿配置物业服务用房，最少不低于一百平方米。 -/
def norm_1eda1e2d04f7_17 : Norm := ⟨"建设单位", "按照建设工程项目总建筑面积的千分之三至千分之五无偿配置物业服务用房，最少不低于一百平方米", .require⟩
theorem cases_1eda1e2d04f7_17 : Cases norm_1eda1e2d04f7_17 .aligned .opposed := obligation _ _

/- 《菏泽市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c7bcc9600c00
-/
/- 原文节选　第十九条　文化主管部门应当会同人才主管部门等，制定非物质文化遗产专业人才评价标准，培养和引进非物质文化遗产研究、传承、保护、管理等专业人才，加强非物质文化遗产专业队伍建设。 -/
def norm_051a3892848a_19 : Norm := ⟨"文化主管部门", "会同人才主管部门等，制定非物质文化遗产专业人才评价标准，培养和引进非物质文化遗产研究、传承、保护、管理等专业人才，加强非物质文化遗产专业队伍建设", .require⟩
theorem cases_051a3892848a_19 : Cases norm_051a3892848a_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　文化主管部门应当每二年对本级非物质文化遗产代表性项目的保护情况进行一次评估。 -/
def norm_051a3892848a_20 : Norm := ⟨"文化主管部门", "每二年对本级非物质文化遗产代表性项目的保护情况进行一次评估", .require⟩
theorem cases_051a3892848a_20 : Cases norm_051a3892848a_20 .aligned .opposed := obligation _ _

/- 《菏泽市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757887f5734a6f
-/
/- 原文节选　第八条　餐饮行业协会应当发挥行业自治作用，规范行业行为，推广减少餐厨废弃物产生的技术和方法，引导餐饮企业遵守餐厨废弃物管理规定。 -/
def norm_e7f621587c86_8 : Norm := ⟨"餐饮行业协会", "发挥行业自治作用，规范行业行为，推广减少餐厨废弃物产生的技术和方法，引导餐饮企业遵守餐厨废弃物管理规定", .require⟩
theorem cases_e7f621587c86_8 : Cases norm_e7f621587c86_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　城市管理行政主管部门应当通过招标、委托等方式确定餐厨废弃物收集运输、处置单位，与其签订经营协议，并向社会公布。 -/
def norm_e7f621587c86_10 : Norm := ⟨"城市管理行政主管部门", "通过招标、委托等方式确定餐厨废弃物收集运输、处置单位，与其签订经营协议，并向社会公布", .require⟩
theorem cases_e7f621587c86_10 : Cases norm_e7f621587c86_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　城市管理行政主管部门应当制定餐厨废弃物产生、收集运输、处置联单制度，建立全市统一的餐厨废弃物信息化管理平台，对餐厨废弃物产生、收集运输、处置活动进行有效监督。 -/
def norm_e7f621587c86_11 : Norm := ⟨"城市管理行政主管部门", "制定餐厨废弃物产生、收集运输、处置联单制度，建立全市统一的餐厨废弃物信息化管理平台，对餐厨废弃物产生、收集运输、处置活动进行有效监督", .require⟩
theorem cases_e7f621587c86_11 : Cases norm_e7f621587c86_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　餐厨废弃物产生单位应当与餐厨废弃物收集运输单位依法签订收集运输协议，约定餐厨废弃物的数量和收集地点、时间、频次等内容。 -/
def norm_e7f621587c86_12 : Norm := ⟨"餐厨废弃物产生单位", "与餐厨废弃物收集运输单位依法签订收集运输协议，约定餐厨废弃物的数量和收集地点、时间、频次等内容", .require⟩
theorem cases_e7f621587c86_12 : Cases norm_e7f621587c86_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　餐厨废弃物产生单位应当按照相关规定缴纳餐厨废弃物处理费。 -/
def norm_e7f621587c86_13 : Norm := ⟨"餐厨废弃物产生单位", "按照相关规定缴纳餐厨废弃物处理费", .require⟩
theorem cases_e7f621587c86_13 : Cases norm_e7f621587c86_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　城市管理行政主管部门应当建立健全餐厨废弃物监督管理制度，对餐厨废弃物产生、收集运输、处置单位进行监督检查。 -/
def norm_e7f621587c86_19 : Norm := ⟨"城市管理行政主管部门", "建立健全餐厨废弃物监督管理制度，对餐厨废弃物产生、收集运输、处置单位进行监督检查", .require⟩
theorem cases_e7f621587c86_19 : Cases norm_e7f621587c86_19 .aligned .opposed := obligation _ _

/- 《菏泽市黄河水资源节约集约利用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11904934fd5
-/
/- 原文节选　第七条　各县（区）人民政府应当对本行政区域内开发利用黄河水资源总量控制工作负总责。 -/
def norm_dcde4a77fc55_7 : Norm := ⟨"各县（区）人民政府", "对本行政区域内开发利用黄河水资源总量控制工作负总责", .require⟩
theorem cases_dcde4a77fc55_7 : Cases norm_dcde4a77fc55_7 .aligned .opposed := obligation _ _

end LocalLaw.Duty
