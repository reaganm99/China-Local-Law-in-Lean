import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
-/
/- 原文节选　第二十三条　信息化主管部门应当建立网络信任体系，在电子政务、电子商务等领域推广应用电子签名。 -/
def norm_a29dac7b1305_23 : Norm := ⟨"信息化主管部门", "建立网络信任体系，在电子政务、电子商务等领域推广应用电子签名", .require⟩
theorem cases_a29dac7b1305_23 : Cases norm_a29dac7b1305_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　信息系统的运营和使用单位应当根据国家有关规定，进行相应的安全系统建设。 -/
def norm_a29dac7b1305_24 : Norm := ⟨"信息系统的运营和使用单位", "根据国家有关规定，进行相应的安全系统建设", .require⟩
theorem cases_a29dac7b1305_24 : Cases norm_a29dac7b1305_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　信息系统运营和使用单位应当建立信息安全保护管理制度，落实安全保护措施，制定信息系统安全事件应急预案，保证信息系统安全运行。 -/
def norm_a29dac7b1305_27 : Norm := ⟨"信息系统运营和使用单位", "建立信息安全保护管理制度，落实安全保护措施，制定信息系统安全事件应急预案，保证信息系统安全运行", .require⟩
theorem cases_a29dac7b1305_27 : Cases norm_a29dac7b1305_27 .aligned .opposed := obligation _ _

/- 《淄博市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1011b30c7
-/
/- 原文节选　第十二条　卫生监督管理人员应当严格遵守法纪，秉公执法。 -/
def norm_42b3b55a88c7_12 : Norm := ⟨"卫生监督管理人员", "严格遵守法纪，秉公执法", .require⟩
theorem cases_42b3b55a88c7_12 : Cases norm_42b3b55a88c7_12 .aligned .opposed := obligation _ _

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
-/
/- 原文节选　第二十一条　林业等有关部门应当建立区域性林木良种基地和实验繁育基地,培育良种壮苗。 -/
def norm_4eb250060ce2_21 : Norm := ⟨"林业等有关部门", "建立区域性林木良种基地和实验繁育基地,培育良种壮苗", .require⟩
theorem cases_4eb250060ce2_21 : Cases norm_4eb250060ce2_21 .aligned .opposed := obligation _ _

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
-/
/- 原文节选　第六条　各级人民政府应当将志愿服务事业纳入社会发展规划，支持和促进志愿服务活动的开展。 -/
def norm_f9c9473f78d8_6 : Norm := ⟨"各级人民政府", "将志愿服务事业纳入社会发展规划，支持和促进志愿服务活动的开展", .require⟩
theorem cases_f9c9473f78d8_6 : Cases norm_f9c9473f78d8_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　志愿服务组织应当为志愿者建立服务情况记录档案。 -/
def norm_f9c9473f78d8_13 : Norm := ⟨"志愿服务组织", "为志愿者建立服务情况记录档案", .require⟩
theorem cases_f9c9473f78d8_13 : Cases norm_f9c9473f78d8_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　志愿服务组织应当根据志愿服务项目需要，对参加志愿服务的志愿者进行必要的专项培训，办理相应的人身保险，并提供必要的物质和安全、卫生保障。 -/
def norm_f9c9473f78d8_21 : Norm := ⟨"志愿服务组织", "根据志愿服务项目需要，对参加志愿服务的志愿者进行必要的专项培训，办理相应的人身保险，并提供必要的物质和安全、卫生保障", .require⟩
theorem cases_f9c9473f78d8_21 : Cases norm_f9c9473f78d8_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　任何组织和个人不得利用或者变相利用志愿服务组织、志愿者或者以志愿服务组织、志愿者、志愿服务活动的名义从事非法活动、违背社会公德活动、营利性活动。 -/
def norm_f9c9473f78d8_23 : Norm := ⟨"任何组织和个人", "利用或者变相利用志愿服务组织、志愿者或者以志愿服务组织、志愿者、志愿服务活动的名义从事非法活动、违背社会公德活动、营利性活动", .forbid⟩
theorem cases_f9c9473f78d8_23 : Cases norm_f9c9473f78d8_23 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　各级人民政府应当加大社会教育的力度，鼓励和支持社会各界参加志愿服务活动。 -/
def norm_f9c9473f78d8_27 : Norm := ⟨"各级人民政府", "加大社会教育的力度，鼓励和支持社会各界参加志愿服务活动", .require⟩
theorem cases_f9c9473f78d8_27 : Cases norm_f9c9473f78d8_27 .aligned .opposed := obligation _ _

/- 《淄博市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163c8d32d5f6c45
-/
/- 原文节选　第十一条　殡葬服务单位应当加强对殡葬服务设施、设备的管理，保持殡葬服务场所和设施、设备的整洁、完好，建立消毒制度，防止环境污染和疾病传播。 -/
def norm_9dcdcd6e169b_11 : Norm := ⟨"殡葬服务单位", "加强对殡葬服务设施、设备的管理，保持殡葬服务场所和设施、设备的整洁、完好，建立消毒制度，防止环境污染和疾病传播", .require⟩
theorem cases_9dcdcd6e169b_11 : Cases norm_9dcdcd6e169b_11 .aligned .opposed := obligation _ _

/- 《淄博市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff
-/
/- 原文节选　第十条　水行政主管部门应当会同相关部门，在水土流失调查结果和水土保持重点区域划定的基础上，依法编制水土保持规划，报本级人民政府批准后实施。 -/
def norm_24f50eb6686a_10 : Norm := ⟨"水行政主管部门", "会同相关部门，在水土流失调查结果和水土保持重点区域划定的基础上，依法编制水土保持规划，报本级人民政府批准后实施", .require⟩
theorem cases_24f50eb6686a_10 : Cases norm_24f50eb6686a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当根据水土保持规划，统筹国土绿化、矿山修复、湿地保护、农田建设、城市更新等生态保护和修复工作，加强水源涵养、土壤保护，落实造林绿化、封育保护、坡面整治、农田林网、灌排配套等治理措施，实行山、水、林、田、路统一规划和综合治理，有效减少水土流失。 -/
def norm_24f50eb6686a_11 : Norm := ⟨"各级人民政府", "根据水土保持规划，统筹国土绿化、矿山修复、湿地保护、农田建设、城市更新等生态保护和修复工作，加强水源涵养、土壤保护，落实造林绿化、封育保护、坡面整治、农田林网、灌排配套等治理措施，实行山、水、林、田、路统一规划和综合治理，有效减少水土流失", .require⟩
theorem cases_24f50eb6686a_11 : Cases norm_24f50eb6686a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　生产建设单位应当按照经批准的水土保持方案，采取水土流失预防和治理措施。 -/
def norm_24f50eb6686a_18 : Norm := ⟨"生产建设单位", "按照经批准的水土保持方案，采取水土流失预防和治理措施", .require⟩
theorem cases_24f50eb6686a_18 : Cases norm_24f50eb6686a_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　水行政主管部门应当建立水土保持监督检查制度。 -/
def norm_24f50eb6686a_26 : Norm := ⟨"水行政主管部门", "建立水土保持监督检查制度", .require⟩
theorem cases_24f50eb6686a_26 : Cases norm_24f50eb6686a_26 .aligned .opposed := obligation _ _

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
-/
/- 原文节选　第六条　专利管理部门应当加强对企业事业单位专利工作的指导，协助企业事业单位建立和完善专利管理制度，提供专利信息服务，组织专利业务培训。 -/
def norm_c70014a067ec_6 : Norm := ⟨"专利管理部门", "加强对企业事业单位专利工作的指导，协助企业事业单位建立和完善专利管理制度，提供专利信息服务，组织专利业务培训", .require⟩
theorem cases_c70014a067ec_6 : Cases norm_c70014a067ec_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　专利管理部门应当加强专利信息化建设，健全专利信息公共服务体系，设立展示与交易转化平台，建立重点行业、支柱产业专利信息数据库，开展专利信息加工和专利预警分析，为专利创造和运用提供政策指导、技术咨询、信息共享、市场开发等公共服务。 -/
def norm_c70014a067ec_28 : Norm := ⟨"专利管理部门", "加强专利信息化建设，健全专利信息公共服务体系，设立展示与交易转化平台，建立重点行业、支柱产业专利信息数据库，开展专利信息加工和专利预警分析，为专利创造和运用提供政策指导、技术咨询、信息共享、市场开发等公共服务", .require⟩
theorem cases_c70014a067ec_28 : Cases norm_c70014a067ec_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　专利管理部门应当将假冒专利、专利侵权等违法行为的记录纳入本市社会信用档案。 -/
def norm_c70014a067ec_29 : Norm := ⟨"专利管理部门", "将假冒专利、专利侵权等违法行为的记录纳入本市社会信用档案", .require⟩
theorem cases_c70014a067ec_29 : Cases norm_c70014a067ec_29 .aligned .opposed := obligation _ _

/- 《淄博市人民防空工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321
-/
/- 原文节选　第二十四条　建设单位和施工单位应当按照审核批准的防空地下室施工图设计文件和国家强制性标准的要求施工。 -/
def norm_be37a6e5850b_24 : Norm := ⟨"建设单位和施工单位", "按照审核批准的防空地下室施工图设计文件和国家强制性标准的要求施工", .require⟩
theorem cases_be37a6e5850b_24 : Cases norm_be37a6e5850b_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　人民防空主管部门和有关单位应当按照国家和省、市人民政府有关规定，对人防工程进行维护管理和监督检查，保证其处于正常状态。 -/
def norm_be37a6e5850b_28 : Norm := ⟨"人民防空主管部门和有关单位", "按照国家和省、市人民政府有关规定，对人防工程进行维护管理和监督检查，保证其处于正常状态", .require⟩
theorem cases_be37a6e5850b_28 : Cases norm_be37a6e5850b_28 .aligned .opposed := obligation _ _

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
-/
/- 原文节选　第八条　企业应当尊重和保障职工依法享有的知情权、参与权、表达权和监督权，为职工参与企业民主管理活动提供必要的条件和经费保障。 -/
def norm_450c1c9ee4cc_8 : Norm := ⟨"企业", "尊重和保障职工依法享有的知情权、参与权、表达权和监督权，为职工参与企业民主管理活动提供必要的条件和经费保障", .require⟩
theorem cases_450c1c9ee4cc_8 : Cases norm_450c1c9ee4cc_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　职工代表应当由企业的一线职工、技术人员、管理人员和其他方面的职工组成。 -/
def norm_450c1c9ee4cc_12 : Norm := ⟨"职工代表", "由企业的一线职工、技术人员、管理人员和其他方面的职工组成", .require⟩
theorem cases_450c1c9ee4cc_12 : Cases norm_450c1c9ee4cc_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　企业以及企业的分公司应当建立和实行厂务公开制度。 -/
def norm_450c1c9ee4cc_29 : Norm := ⟨"企业以及企业的分公司", "建立和实行厂务公开制度", .require⟩
theorem cases_450c1c9ee4cc_29 : Cases norm_450c1c9ee4cc_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　企业应当建立工资集体协商制度，通过工资集体协商，建立合理的工资调整机制。 -/
def norm_450c1c9ee4cc_36 : Norm := ⟨"企业", "建立工资集体协商制度，通过工资集体协商，建立合理的工资调整机制", .require⟩
theorem cases_450c1c9ee4cc_36 : Cases norm_450c1c9ee4cc_36 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　公司制企业应当依法建立职工董事、职工监事制度。 -/
def norm_450c1c9ee4cc_55 : Norm := ⟨"公司制企业", "依法建立职工董事、职工监事制度", .require⟩
theorem cases_450c1c9ee4cc_55 : Cases norm_450c1c9ee4cc_55 .aligned .opposed := obligation _ _

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
-/
/- 原文节选　第九条　市人民政府应当组织编制本市全域公园城市建设规划，对近期、中期、远期建设目标和发展布局、主要建设项目、建设时序作出安排。 -/
def norm_4e77e667146b_9 : Norm := ⟨"市人民政府", "组织编制本市全域公园城市建设规划，对近期、中期、远期建设目标和发展布局、主要建设项目、建设时序作出安排", .require⟩
theorem cases_4e77e667146b_9 : Cases norm_4e77e667146b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当按照全域公园城市建设规划，厚植绿色生态本底，促进城市宜居宜业，重点推进公园绿地、生态廊道、森林植被、生态水系建设，提升街区、社区、乡村品质，构建绿色交通体系，发展绿色低碳产业。 -/
def norm_4e77e667146b_16 : Norm := ⟨"市人民政府", "按照全域公园城市建设规划，厚植绿色生态本底，促进城市宜居宜业，重点推进公园绿地、生态廊道、森林植被、生态水系建设，提升街区、社区、乡村品质，构建绿色交通体系，发展绿色低碳产业", .require⟩
theorem cases_4e77e667146b_16 : Cases norm_4e77e667146b_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　自然资源和规划部门应当划定通风廊道，严格管控通风廊道范围内的开发建设和空间形态，改善城市风环境。 -/
def norm_4e77e667146b_19 : Norm := ⟨"自然资源和规划部门", "划定通风廊道，严格管控通风廊道范围内的开发建设和空间形态，改善城市风环境", .require⟩
theorem cases_4e77e667146b_19 : Cases norm_4e77e667146b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　文化和旅游部门应当促进齐文化、聊斋文化、渔洋文化、陶琉文化、丝绸文化、商埠文化、孝文化、蹴鞠文化、黄河文化、爱情文化以及红色文化等与全域公园城市深度融合，组织建设文化公园或者文化创意主题公园，设置与环境相适应的公共艺术作品，推进地域特色文化传承推广。 -/
def norm_4e77e667146b_23 : Norm := ⟨"文化和旅游部门", "促进齐文化、聊斋文化、渔洋文化、陶琉文化、丝绸文化、商埠文化、孝文化、蹴鞠文化、黄河文化、爱情文化以及红色文化等与全域公园城市深度融合，组织建设文化公园或者文化创意主题公园，设置与环境相适应的公共艺术作品，推进地域特色文化传承推广", .require⟩
theorem cases_4e77e667146b_23 : Cases norm_4e77e667146b_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　养护管理单位应当按照公园绿地养护标准实施管理，提升精细化养护水平，维护园林植物生长良好、公园绿地设施完好。 -/
def norm_4e77e667146b_37 : Norm := ⟨"养护管理单位", "按照公园绿地养护标准实施管理，提升精细化养护水平，维护园林植物生长良好、公园绿地设施完好", .require⟩
theorem cases_4e77e667146b_37 : Cases norm_4e77e667146b_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　生态环境部门应当组织协调生物多样性保护工作，构建生物多样性保护网络，优化生物多样性保护空间格局，实现人与自然和谐共生。 -/
def norm_4e77e667146b_41 : Norm := ⟨"生态环境部门", "组织协调生物多样性保护工作，构建生物多样性保护网络，优化生物多样性保护空间格局，实现人与自然和谐共生", .require⟩
theorem cases_4e77e667146b_41 : Cases norm_4e77e667146b_41 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　全域公园城市建设管理有关部门应当对全域公园城市建设管理活动实施监督检查。 -/
def norm_4e77e667146b_51 : Norm := ⟨"全域公园城市建设管理有关部门", "对全域公园城市建设管理活动实施监督检查", .require⟩
theorem cases_4e77e667146b_51 : Cases norm_4e77e667146b_51 .aligned .opposed := obligation _ _

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
-/
/- 原文节选　第五条　市人民政府应当根据城市总体规划和方便市民出行的实际需要，编制公共汽车客运发展规划，并纳入全市国民经济和社会发展计划。 -/
def norm_84ff438e164a_5 : Norm := ⟨"市人民政府", "根据城市总体规划和方便市民出行的实际需要，编制公共汽车客运发展规划，并纳入全市国民经济和社会发展计划", .require⟩
theorem cases_84ff438e164a_5 : Cases norm_84ff438e164a_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市交通行政主管部门应当根据公共汽车客运发展规划，编制或者调整公共汽车客运线路规划，制定公共汽车线路开辟、调整年度计划，并在实施前予以公布。 -/
def norm_84ff438e164a_8 : Norm := ⟨"市交通行政主管部门", "根据公共汽车客运发展规划，编制或者调整公共汽车客运线路规划，制定公共汽车线路开辟、调整年度计划，并在实施前予以公布", .require⟩
theorem cases_84ff438e164a_8 : Cases norm_84ff438e164a_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市交通行政主管部门应当根据本条例和交通管理行政合同定期对经营者进行考核评估。 -/
def norm_84ff438e164a_16 : Norm := ⟨"市交通行政主管部门", "根据本条例和交通管理行政合同定期对经营者进行考核评估", .require⟩
theorem cases_84ff438e164a_16 : Cases norm_84ff438e164a_16 .aligned .opposed := obligation _ _

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
-/
/- 原文节选　第二十五条　公安机关应当利用信息化技术加强对养犬工作的管理，建立养犬管理服务信息系统和犬只管理电子档案，推行网上办理，实现犬只免疫、登记和监督管理信息共享。 -/
def norm_6b7c0005acd7_25 : Norm := ⟨"公安机关", "利用信息化技术加强对养犬工作的管理，建立养犬管理服务信息系统和犬只管理电子档案，推行网上办理，实现犬只免疫、登记和监督管理信息共享", .require⟩
theorem cases_6b7c0005acd7_25 : Cases norm_6b7c0005acd7_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　区县人民政府应当统筹规划建设犬只收容留检场所，建立政府主导的收容留检机制，做好流浪、没收和养犬人自愿送交犬只的收容留检工作。 -/
def norm_6b7c0005acd7_35 : Norm := ⟨"区县人民政府", "统筹规划建设犬只收容留检场所，建立政府主导的收容留检机制，做好流浪、没收和养犬人自愿送交犬只的收容留检工作", .require⟩
theorem cases_6b7c0005acd7_35 : Cases norm_6b7c0005acd7_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　区县人民政府应当负责或者指定有关部门制定发布犬只收容留检工作规范。 -/
def norm_6b7c0005acd7_36 : Norm := ⟨"区县人民政府", "负责或者指定有关部门制定发布犬只收容留检工作规范", .require⟩
theorem cases_6b7c0005acd7_36 : Cases norm_6b7c0005acd7_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　区县人民政府应当建立由公安、住房城乡建设、农业农村、卫生健康、市场监督管理、城市管理等部门参与的养犬管理联合执法机制，组织开展联合执法、日常巡查等工作，及时发现并查处违法养犬行为。 -/
def norm_6b7c0005acd7_41 : Norm := ⟨"区县人民政府", "建立由公安、住房城乡建设、农业农村、卫生健康、市场监督管理、城市管理等部门参与的养犬管理联合执法机制，组织开展联合执法、日常巡查等工作，及时发现并查处违法养犬行为", .require⟩
theorem cases_6b7c0005acd7_41 : Cases norm_6b7c0005acd7_41 .aligned .opposed := obligation _ _

/- 《淄博市农业综合开发项目管护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d18195111f
-/
/- 原文节选　第十二条　任何单位和个人不得擅自改变土地治理项目土地的用途。 -/
def norm_214e34e24580_12 : Norm := ⟨"任何单位和个人", "擅自改变土地治理项目土地的用途", .forbid⟩
theorem cases_214e34e24580_12 : Cases norm_214e34e24580_12 .opposed .aligned := prohibition _ _

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
-/
/- 原文节选　第八条　地下管线权属单位应当对所属管线的建设、运行维护、质量和安全等承担主体责任。 -/
def norm_c7fd25d443ef_8 : Norm := ⟨"地下管线权属单位", "对所属管线的建设、运行维护、质量和安全等承担主体责任", .require⟩
theorem cases_c7fd25d443ef_8 : Cases norm_c7fd25d443ef_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　地下管线行业管理部门应当依据城市总体规划组织编制地下管线专项规划，经规划行政管理部门审查同意，报市、县人民政府批准后实施。 -/
def norm_c7fd25d443ef_11 : Norm := ⟨"地下管线行业管理部门", "依据城市总体规划组织编制地下管线专项规划，经规划行政管理部门审查同意，报市、县人民政府批准后实施", .require⟩
theorem cases_c7fd25d443ef_11 : Cases norm_c7fd25d443ef_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　地下管线权属单位应当于每年年底前制定本单位下一年度地下管线工程建设计划，报住房城乡建设行政主管部门以及行业管理部门，由住房城乡建设行政主管部门编制综合地下管线工程年度建设计划。 -/
def norm_c7fd25d443ef_16 : Norm := ⟨"地下管线权属单位", "于每年年底前制定本单位下一年度地下管线工程建设计划，报住房城乡建设行政主管部门以及行业管理部门，由住房城乡建设行政主管部门编制综合地下管线工程年度建设计划", .require⟩
theorem cases_c7fd25d443ef_16 : Cases norm_c7fd25d443ef_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　城建档案和地下管线管理机构应当制定地下管线探测及信息化技术规程，组织基础信息普查和补测补绘，建立地下管线信息综合管理系统，并及时将普查资料、补测补绘资料录入系统，实行动态管理。 -/
def norm_c7fd25d443ef_33 : Norm := ⟨"城建档案和地下管线管理机构", "制定地下管线探测及信息化技术规程，组织基础信息普查和补测补绘，建立地下管线信息综合管理系统，并及时将普查资料、补测补绘资料录入系统，实行动态管理", .require⟩
theorem cases_c7fd25d443ef_33 : Cases norm_c7fd25d443ef_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　城建档案和地下管线管理机构应当利用地下管线信息综合管理系统为经济社会发展提供地下管线信息服务。 -/
def norm_c7fd25d443ef_35 : Norm := ⟨"城建档案和地下管线管理机构", "利用地下管线信息综合管理系统为经济社会发展提供地下管线信息服务", .require⟩
theorem cases_c7fd25d443ef_35 : Cases norm_c7fd25d443ef_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　入廊管线的权属单位应当向地下综合管廊运营单位交纳入廊费和日常维护费，收费标准由供需双方参照国家和省有关规定协商确定。 -/
def norm_c7fd25d443ef_42 : Norm := ⟨"入廊管线的权属单位", "向地下综合管廊运营单位交纳入廊费和日常维护费，收费标准由供需双方参照国家和省有关规定协商确定", .require⟩
theorem cases_c7fd25d443ef_42 : Cases norm_c7fd25d443ef_42 .aligned .opposed := obligation _ _

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
-/
/- 原文节选　第七条　市城乡建设档案管理机构应当加强对区县城乡建设档案管理机构的业务指导和协调。 -/
def norm_acc2d22a4989_7 : Norm := ⟨"市城乡建设档案管理机构", "加强对区县城乡建设档案管理机构的业务指导和协调", .require⟩
theorem cases_acc2d22a4989_7 : Cases norm_acc2d22a4989_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　建设单位应当归集、管理建设工程开工前、施工中、竣工后形成的纸质、电子、声像等文件材料，并于建设工程竣工验收前组织勘察、设计、施工和监理等单位进行工程档案验收。 -/
def norm_acc2d22a4989_25 : Norm := ⟨"建设单位", "归集、管理建设工程开工前、施工中、竣工后形成的纸质、电子、声像等文件材料，并于建设工程竣工验收前组织勘察、设计、施工和监理等单位进行工程档案验收", .require⟩
theorem cases_acc2d22a4989_25 : Cases norm_acc2d22a4989_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　城乡建设档案管理机构应当定期公布开放的档案目录，编制必要的参考资料，无偿为社会利用提供服务。 -/
def norm_acc2d22a4989_33 : Norm := ⟨"城乡建设档案管理机构", "定期公布开放的档案目录，编制必要的参考资料，无偿为社会利用提供服务", .require⟩
theorem cases_acc2d22a4989_33 : Cases norm_acc2d22a4989_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　城乡建设档案管理机构应当建立符合国家标准格式的电子档案利用系统，实现与政务服务网络系统链接。 -/
def norm_acc2d22a4989_36 : Norm := ⟨"城乡建设档案管理机构", "建立符合国家标准格式的电子档案利用系统，实现与政务服务网络系统链接", .require⟩
theorem cases_acc2d22a4989_36 : Cases norm_acc2d22a4989_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　城乡建设档案管理机构应当提供高效、便捷的档案查询服务，建立开放型查询利用渠道，开发专用检索查询系统，实现专用设备定点查询和远程查询。 -/
def norm_acc2d22a4989_38 : Norm := ⟨"城乡建设档案管理机构", "提供高效、便捷的档案查询服务，建立开放型查询利用渠道，开发专用检索查询系统，实现专用设备定点查询和远程查询", .require⟩
theorem cases_acc2d22a4989_38 : Cases norm_acc2d22a4989_38 .aligned .opposed := obligation _ _

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
-/
/- 原文节选　第三十一条　镇人民政府应当对村庄规划区内的建设行为进行监督检查，并依照城乡规划法律、法规的有关规定查处违法建设行为。 -/
def norm_06f1855bafa6_31 : Norm := ⟨"镇人民政府", "对村庄规划区内的建设行为进行监督检查，并依照城乡规划法律、法规的有关规定查处违法建设行为", .require⟩
theorem cases_06f1855bafa6_31 : Cases norm_06f1855bafa6_31 .aligned .opposed := obligation _ _

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
-/
/- 原文节选　第十一条　市人民政府应当组织规划行政主管部门和城市绿化行政主管部门编制城市绿地系统规划，并纳入城市总体规划。 -/
def norm_367c357a3d58_11 : Norm := ⟨"市人民政府", "组织规划行政主管部门和城市绿化行政主管部门编制城市绿地系统规划，并纳入城市总体规划", .require⟩
theorem cases_367c357a3d58_11 : Cases norm_367c357a3d58_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市城市绿化行政主管部门应当会同市规划行政主管部门对已建成绿地和规划确定的绿地，划定城市绿线，经市人民政府批准后向社会公布。 -/
def norm_367c357a3d58_12 : Norm := ⟨"市城市绿化行政主管部门", "会同市规划行政主管部门对已建成绿地和规划确定的绿地，划定城市绿线，经市人民政府批准后向社会公布", .require⟩
theorem cases_367c357a3d58_12 : Cases norm_367c357a3d58_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　规划行政主管部门应当按照本条例规定的绿化用地面积标准，审批建设用地规划。 -/
def norm_367c357a3d58_14 : Norm := ⟨"规划行政主管部门", "按照本条例规定的绿化用地面积标准，审批建设用地规划", .require⟩
theorem cases_367c357a3d58_14 : Cases norm_367c357a3d58_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　区人民政府应当优化城市绿化资源，实行道路绿化与单位庭院绿化统一规划设计和建设，逐步拆除主次干道两侧的围墙，扩展绿化空间，实现绿化资源共享。 -/
def norm_367c357a3d58_19 : Norm := ⟨"区人民政府", "优化城市绿化资源，实行道路绿化与单位庭院绿化统一规划设计和建设，逐步拆除主次干道两侧的围墙，扩展绿化空间，实现绿化资源共享", .require⟩
theorem cases_367c357a3d58_19 : Cases norm_367c357a3d58_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　绿地管理单位应当建立健全绿化管理制度，按照城市绿地养护规范，做好责任范围内绿地养护工作，保证园林植物生长良好及绿化设施完好。 -/
def norm_367c357a3d58_24 : Norm := ⟨"绿地管理单位", "建立健全绿化管理制度，按照城市绿地养护规范，做好责任范围内绿地养护工作，保证园林植物生长良好及绿化设施完好", .require⟩
theorem cases_367c357a3d58_24 : Cases norm_367c357a3d58_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何单位和个人不得擅自占用已建成的城市绿地。 -/
def norm_367c357a3d58_26 : Norm := ⟨"任何单位和个人", "擅自占用已建成的城市绿地", .forbid⟩
theorem cases_367c357a3d58_26 : Cases norm_367c357a3d58_26 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　任何单位和个人不得擅自砍伐城区树木。 -/
def norm_367c357a3d58_28 : Norm := ⟨"任何单位和个人", "擅自砍伐城区树木", .forbid⟩
theorem cases_367c357a3d58_28 : Cases norm_367c357a3d58_28 .opposed .aligned := prohibition _ _

/- 原文节选　第三十三条　城市园林绿化管理机构应当对城市古树名木进行调查鉴定，建立档案和标志，划定保护范围，确定养护管理技术规范。 -/
def norm_367c357a3d58_33 : Norm := ⟨"城市园林绿化管理机构", "对城市古树名木进行调查鉴定，建立档案和标志，划定保护范围，确定养护管理技术规范", .require⟩
theorem cases_367c357a3d58_33 : Cases norm_367c357a3d58_33 .aligned .opposed := obligation _ _

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
-/
/- 原文节选　第二十条　区（县）人民政府应当根据当地实际情况制定基本农田保护区内耕地地力分等定级办法，由农业行政主管部门会同土地行政主管部门组织实施，对基本农田保护区内耕地地力分等定级，并建立档案。 -/
def norm_ec16154cc421_20 : Norm := ⟨"区（县）人民政府", "根据当地实际情况制定基本农田保护区内耕地地力分等定级办法，由农业行政主管部门会同土地行政主管部门组织实施，对基本农田保护区内耕地地力分等定级，并建立档案", .require⟩
theorem cases_ec16154cc421_20 : Cases norm_ec16154cc421_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　利用基本农田从事农业生产的单位和个人应当保持和培肥地力。 -/
def norm_ec16154cc421_21 : Norm := ⟨"利用基本农田从事农业生产的单位和个人", "保持和培肥地力", .require⟩
theorem cases_ec16154cc421_21 : Cases norm_ec16154cc421_21 .aligned .opposed := obligation _ _

/- 《淄博市太河水库饮用水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2
-/
/- 原文节选　第八条　各级人民政府和有关部门应当组织开展水源地保护的宣传教育，普及水源地保护法律、法规知识和科学知识，提高公众的水源地生态保护意识。 -/
def norm_9e3a5f471a41_8 : Norm := ⟨"各级人民政府和有关部门", "组织开展水源地保护的宣传教育，普及水源地保护法律、法规知识和科学知识，提高公众的水源地生态保护意识", .require⟩
theorem cases_9e3a5f471a41_8 : Cases norm_9e3a5f471a41_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当制定水源地保护专项规划，加强水源地保护和水污染防治工作，引导水源地调整产业结构，有计划地调整水源地居民点布局，推进水生态系统保护与修复。 -/
def norm_9e3a5f471a41_12 : Norm := ⟨"市人民政府", "制定水源地保护专项规划，加强水源地保护和水污染防治工作，引导水源地调整产业结构，有计划地调整水源地居民点布局，推进水生态系统保护与修复", .require⟩
theorem cases_9e3a5f471a41_12 : Cases norm_9e3a5f471a41_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当建立并实施水源地生态补偿机制，合理确定生态补偿范围，统筹安排生态补偿资金，完善机制保障措施，实现生态补偿的制度化、规范化。 -/
def norm_9e3a5f471a41_13 : Norm := ⟨"市人民政府", "建立并实施水源地生态补偿机制，合理确定生态补偿范围，统筹安排生态补偿资金，完善机制保障措施，实现生态补偿的制度化、规范化", .require⟩
theorem cases_9e3a5f471a41_13 : Cases norm_9e3a5f471a41_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　水源地所在地的人民政府和农业农村部门应当采取有效措施，指导农业生产者科学使用化肥和农药，推广使用高效、低毒、低残留农药，降低农业面源污染。 -/
def norm_9e3a5f471a41_20 : Norm := ⟨"水源地所在地的人民政府和农业农村部门", "采取有效措施，指导农业生产者科学使用化肥和农药，推广使用高效、低毒、低残留农药，降低农业面源污染", .require⟩
theorem cases_9e3a5f471a41_20 : Cases norm_9e3a5f471a41_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府及其生态环境主管部门应当根据水源地保护的实际情况，制定水源地突发水污染事故应急预案，完善预警、预防机制、调查评估和保障措施，提高对突发水污染事故的防范和处理能力。 -/
def norm_9e3a5f471a41_21 : Norm := ⟨"市人民政府及其生态环境主管部门", "根据水源地保护的实际情况，制定水源地突发水污染事故应急预案，完善预警、预防机制、调查评估和保障措施，提高对突发水污染事故的防范和处理能力", .require⟩
theorem cases_9e3a5f471a41_21 : Cases norm_9e3a5f471a41_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当加强对水源地保护的监督管理，完善水资源管理体制，健全社会监督机制，督导有关区人民政府和市有关部门依法履行水源地保护管理职责。 -/
def norm_9e3a5f471a41_23 : Norm := ⟨"市人民政府", "加强对水源地保护的监督管理，完善水资源管理体制，健全社会监督机制，督导有关区人民政府和市有关部门依法履行水源地保护管理职责", .require⟩
theorem cases_9e3a5f471a41_23 : Cases norm_9e3a5f471a41_23 .aligned .opposed := obligation _ _

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
-/
/- 原文节选　第十四条　各级人民政府应当结合农村老年人实际需求，支持农村集体经济组织、村民委员会、社会力量建设农村幸福院等农村养老服务设施，因地制宜为农村老年人提供互助养老、日间照料、助餐助医等多样化居家养老服务。 -/
def norm_027ede070cb1_14 : Norm := ⟨"各级人民政府", "结合农村老年人实际需求，支持农村集体经济组织、村民委员会、社会力量建设农村幸福院等农村养老服务设施，因地制宜为农村老年人提供互助养老、日间照料、助餐助医等多样化居家养老服务", .require⟩
theorem cases_027ede070cb1_14 : Cases norm_027ede070cb1_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　任何单位和个人不得擅自改变养老服务设施建设用地用途、拆除依法规划建设配置的养老服务设施或者改变其使用性质。 -/
def norm_027ede070cb1_17 : Norm := ⟨"任何单位和个人", "擅自改变养老服务设施建设用地用途、拆除依法规划建设配置的养老服务设施或者改变其使用性质", .forbid⟩
theorem cases_027ede070cb1_17 : Cases norm_027ede070cb1_17 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　医疗保障部门应当按照国家和省有关规定推进长期护理保险制度实施，为符合条件的失能老年人提供基本生活和医疗护理服务。 -/
def norm_027ede070cb1_28 : Norm := ⟨"医疗保障部门", "按照国家和省有关规定推进长期护理保险制度实施，为符合条件的失能老年人提供基本生活和医疗护理服务", .require⟩
theorem cases_027ede070cb1_28 : Cases norm_027ede070cb1_28 .aligned .opposed := obligation _ _

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
-/
/- 原文节选　第二十八条　城市管理部门应当提高废弃物管理水平，逐步实现垃圾、粪便的无害化处理和综合利用。 -/
def norm_a8d377d02356_28 : Norm := ⟨"城市管理部门", "提高废弃物管理水平，逐步实现垃圾、粪便的无害化处理和综合利用", .require⟩
theorem cases_a8d377d02356_28 : Cases norm_a8d377d02356_28 .aligned .opposed := obligation _ _

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
-/
/- 原文节选　第七条　城市管理部门和其他相关部门应当建立公众参与制度，引导公众参与市政基础设施的规划、建设和管理工作，充分听取公众意见，接受公众监督。 -/
def norm_a706f4520460_7 : Norm := ⟨"城市管理部门和其他相关部门", "建立公众参与制度，引导公众参与市政基础设施的规划、建设和管理工作，充分听取公众意见，接受公众监督", .require⟩
theorem cases_a706f4520460_7 : Cases norm_a706f4520460_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　城市生活污水处理设施运营单位不得擅自停运污水处理设施。 -/
def norm_a706f4520460_28 : Norm := ⟨"城市生活污水处理设施运营单位", "擅自停运污水处理设施", .forbid⟩
theorem cases_a706f4520460_28 : Cases norm_a706f4520460_28 .opposed .aligned := prohibition _ _

/- 原文节选　第四十一条　行业主管部门应当按照各自职责，加强对依附市政基础设施设置的城市供水、燃气、热力、供电、通信、消防、交通安全、视频监控、有线电视、公交站点等设施的检查、监督，发现问题及时组织整改。 -/
def norm_a706f4520460_41 : Norm := ⟨"行业主管部门", "按照各自职责，加强对依附市政基础设施设置的城市供水、燃气、热力、供电、通信、消防、交通安全、视频监控、有线电视、公交站点等设施的检查、监督，发现问题及时组织整改", .require⟩
theorem cases_a706f4520460_41 : Cases norm_a706f4520460_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　城市管理部门应当建立市政基础设施安全运行监测和风险隐患排查制度，组织开展市政基础设施检测、评估工作。 -/
def norm_a706f4520460_42 : Norm := ⟨"城市管理部门", "建立市政基础设施安全运行监测和风险隐患排查制度，组织开展市政基础设施检测、评估工作", .require⟩
theorem cases_a706f4520460_42 : Cases norm_a706f4520460_42 .aligned .opposed := obligation _ _

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
-/
/- 原文节选　第五条　城市管理主管部门应当与户外广告设置和建筑物外立面保持整洁管理的相关部门建立协作联动机制，实行信息资源共享。 -/
def norm_1c37f3c31ecf_5 : Norm := ⟨"城市管理主管部门", "与户外广告设置和建筑物外立面保持整洁管理的相关部门建立协作联动机制，实行信息资源共享", .require⟩
theorem cases_1c37f3c31ecf_5 : Cases norm_1c37f3c31ecf_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市城市管理主管部门应当会同市自然资源部门组织编制户外广告设置专项规划，报市人民政府批准后实施。 -/
def norm_1c37f3c31ecf_7 : Norm := ⟨"市城市管理主管部门", "会同市自然资源部门组织编制户外广告设置专项规划，报市人民政府批准后实施", .require⟩
theorem cases_1c37f3c31ecf_7 : Cases norm_1c37f3c31ecf_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市城市管理主管部门应当会同相关部门根据户外广告设置专项规划和城市容貌标准，制定户外广告、牌匾设置规范，报市人民政府批准后公布执行。 -/
def norm_1c37f3c31ecf_11 : Norm := ⟨"市城市管理主管部门", "会同相关部门根据户外广告设置专项规划和城市容貌标准，制定户外广告、牌匾设置规范，报市人民政府批准后公布执行", .require⟩
theorem cases_1c37f3c31ecf_11 : Cases norm_1c37f3c31ecf_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城市公共设施经营管理单位应当保持公共设施的整洁。 -/
def norm_1c37f3c31ecf_30 : Norm := ⟨"城市公共设施经营管理单位", "保持公共设施的整洁", .require⟩
theorem cases_1c37f3c31ecf_30 : Cases norm_1c37f3c31ecf_30 .aligned .opposed := obligation _ _

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
-/
/- 原文节选　第八条　房地产开发企业应当按照资质管理规定申请核定资质等级。 -/
def norm_a18af50f8859_8 : Norm := ⟨"房地产开发企业", "按照资质管理规定申请核定资质等级", .require⟩
theorem cases_a18af50f8859_8 : Cases norm_a18af50f8859_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　房地产开发企业应当建立健全售后服务制度，设立商品房售后服务机构，办理咨询、投诉、协调等服务事项，并建立售后服务档案。 -/
def norm_a18af50f8859_9 : Norm := ⟨"房地产开发企业", "建立健全售后服务制度，设立商品房售后服务机构，办理咨询、投诉、协调等服务事项，并建立售后服务档案", .require⟩
theorem cases_a18af50f8859_9 : Cases norm_a18af50f8859_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　房地产开发企业应当依法向统计部门报送统计资料。 -/
def norm_a18af50f8859_10 : Norm := ⟨"房地产开发企业", "依法向统计部门报送统计资料", .require⟩
theorem cases_a18af50f8859_10 : Cases norm_a18af50f8859_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市住房城乡建设主管部门应当建立健全房地产开发企业信用分级分类管理制度，推进房地产市场信用体系建设。 -/
def norm_a18af50f8859_11 : Norm := ⟨"市住房城乡建设主管部门", "建立健全房地产开发企业信用分级分类管理制度，推进房地产市场信用体系建设", .require⟩
theorem cases_a18af50f8859_11 : Cases norm_a18af50f8859_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　自然资源和规划部门应当根据国土空间规划、城市基础设施和公共服务设施配套建设情况以及市场供求状况，编制年度国有建设用地供应计划，合理确定房地产开发用地年度供应规模、布局和时序，对房地产用地供应总量、结构等作出统筹安排。 -/
def norm_a18af50f8859_12 : Norm := ⟨"自然资源和规划部门", "根据国土空间规划、城市基础设施和公共服务设施配套建设情况以及市场供求状况，编制年度国有建设用地供应计划，合理确定房地产开发用地年度供应规模、布局和时序，对房地产用地供应总量、结构等作出统筹安排", .require⟩
theorem cases_a18af50f8859_12 : Cases norm_a18af50f8859_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　房地产开发企业应当按照房地产开发项目建设条件进行房地产开发经营活动。 -/
def norm_a18af50f8859_16 : Norm := ⟨"房地产开发企业", "按照房地产开发项目建设条件进行房地产开发经营活动", .require⟩
theorem cases_a18af50f8859_16 : Cases norm_a18af50f8859_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　房地产开发企业应当将项目开发建设方案实施、住宅产业化技术使用、商品房销售等开发经营过程中的主要事项如实记载于房地产开发项目管理手册，并定期报送住房城乡建设主管部门备案。 -/
def norm_a18af50f8859_24 : Norm := ⟨"房地产开发企业", "将项目开发建设方案实施、住宅产业化技术使用、商品房销售等开发经营过程中的主要事项如实记载于房地产开发项目管理手册，并定期报送住房城乡建设主管部门备案", .require⟩
theorem cases_a18af50f8859_24 : Cases norm_a18af50f8859_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　房地产开发企业应当对其开发的房地产项目承担质量责任。 -/
def norm_a18af50f8859_30 : Norm := ⟨"房地产开发企业", "对其开发的房地产项目承担质量责任", .require⟩
theorem cases_a18af50f8859_30 : Cases norm_a18af50f8859_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　房地产开发企业应当协助买受人办理不动产登记，提供必要的证明文件。 -/
def norm_a18af50f8859_42 : Norm := ⟨"房地产开发企业", "协助买受人办理不动产登记，提供必要的证明文件", .require⟩
theorem cases_a18af50f8859_42 : Cases norm_a18af50f8859_42 .aligned .opposed := obligation _ _

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
-/
/- 原文节选　第六条　市人民政府应当建立统一、规范的电子招标投标公共服务平台，推进电子招标投标。 -/
def norm_c4f65ec0abb4_6 : Norm := ⟨"市人民政府", "建立统一、规范的电子招标投标公共服务平台，推进电子招标投标", .require⟩
theorem cases_c4f65ec0abb4_6 : Cases norm_c4f65ec0abb4_6 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市公共资源交易机构应当与评标专家库联网，并设立网络终端，便于招标人抽取评标专家。 -/
def norm_c4f65ec0abb4_32 : Norm := ⟨"市公共资源交易机构", "与评标专家库联网，并设立网络终端，便于招标人抽取评标专家", .require⟩
theorem cases_c4f65ec0abb4_32 : Cases norm_c4f65ec0abb4_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　评标委员会应当按照招标文件规定的评标标准和评标方法，对投标文件进行评审和比较。 -/
def norm_c4f65ec0abb4_34 : Norm := ⟨"评标委员会", "按照招标文件规定的评标标准和评标方法，对投标文件进行评审和比较", .require⟩
theorem cases_c4f65ec0abb4_34 : Cases norm_c4f65ec0abb4_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市公共资源交易机构应当设立封闭、隔离的评标室和答疑室。 -/
def norm_c4f65ec0abb4_41 : Norm := ⟨"市公共资源交易机构", "设立封闭、隔离的评标室和答疑室", .require⟩
theorem cases_c4f65ec0abb4_41 : Cases norm_c4f65ec0abb4_41 .aligned .opposed := obligation _ _

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
-/
/- 原文节选　第八条　市住房城乡建设行政主管部门应当制定全市新型墙体材料和建筑节能技术与产品开发利用总体规划和年度计划，组织编制应用技术规范、标准、图集和定额，指导新型墙体材料和建筑节能技术与产品的生产、推广和应用。 -/
def norm_9dc7230bb69a_8 : Norm := ⟨"市住房城乡建设行政主管部门", "制定全市新型墙体材料和建筑节能技术与产品开发利用总体规划和年度计划，组织编制应用技术规范、标准、图集和定额，指导新型墙体材料和建筑节能技术与产品的生产、推广和应用", .require⟩
theorem cases_9dc7230bb69a_8 : Cases norm_9dc7230bb69a_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　新型墙体材料和建筑节能产品生产企业应当按照国家标准、行业标准或者地方标准组织科研和生产。 -/
def norm_9dc7230bb69a_11 : Norm := ⟨"新型墙体材料和建筑节能产品生产企业", "按照国家标准、行业标准或者地方标准组织科研和生产", .require⟩
theorem cases_9dc7230bb69a_11 : Cases norm_9dc7230bb69a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　设计单位应当按照民用建筑节能法律、法规和强制性标准进行设计。 -/
def norm_9dc7230bb69a_16 : Norm := ⟨"设计单位", "按照民用建筑节能法律、法规和强制性标准进行设计", .require⟩
theorem cases_9dc7230bb69a_16 : Cases norm_9dc7230bb69a_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　工程监理单位应当按照建设工程监理规范及民用建筑节能技术标准、施工图设计文件对建设工程实施监理。 -/
def norm_9dc7230bb69a_18 : Norm := ⟨"工程监理单位", "按照建设工程监理规范及民用建筑节能技术标准、施工图设计文件对建设工程实施监理", .require⟩
theorem cases_9dc7230bb69a_18 : Cases norm_9dc7230bb69a_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　供热单位应当改进技术装备，实施集中供热系统热源、热力站供热量以及建筑物热力入口、用户用热量的计量管理，并对供热系统进行监测、维护，提高供热系统的效率，保证供热系统的运行符合民用建筑节能强制性标准。 -/
def norm_9dc7230bb69a_32 : Norm := ⟨"供热单位", "改进技术装备，实施集中供热系统热源、热力站供热量以及建筑物热力入口、用户用热量的计量管理，并对供热系统进行监测、维护，提高供热系统的效率，保证供热系统的运行符合民用建筑节能强制性标准", .require⟩
theorem cases_9dc7230bb69a_32 : Cases norm_9dc7230bb69a_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　住房城乡建设行政主管部门应当加强对新型墙体材料和建筑节能产品使用环节的监督管理。 -/
def norm_9dc7230bb69a_34 : Norm := ⟨"住房城乡建设行政主管部门", "加强对新型墙体材料和建筑节能产品使用环节的监督管理", .require⟩
theorem cases_9dc7230bb69a_34 : Cases norm_9dc7230bb69a_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　住房城乡建设行政主管部门应当对民用建筑工程规划设计、施工过程、工程验收、能效测评及商品房销售等环节中执行民用建筑节能强制性标准和有关规定进行监督检查。 -/
def norm_9dc7230bb69a_35 : Norm := ⟨"住房城乡建设行政主管部门", "对民用建筑工程规划设计、施工过程、工程验收、能效测评及商品房销售等环节中执行民用建筑节能强制性标准和有关规定进行监督检查", .require⟩
theorem cases_9dc7230bb69a_35 : Cases norm_9dc7230bb69a_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　住房城乡建设行政主管部门应当逐步建立民用建筑能耗监测系统，对民用建筑的能耗情况进行调查统计和评价分析，并定期公布，接受社会监督。 -/
def norm_9dc7230bb69a_36 : Norm := ⟨"住房城乡建设行政主管部门", "逐步建立民用建筑能耗监测系统，对民用建筑的能耗情况进行调查统计和评价分析，并定期公布，接受社会监督", .require⟩
theorem cases_9dc7230bb69a_36 : Cases norm_9dc7230bb69a_36 .aligned .opposed := obligation _ _

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
-/
/- 原文节选　第九条　村民委员会应当把林木保护列入村规民约。 -/
def norm_bba5986f57b5_9 : Norm := ⟨"村民委员会", "把林木保护列入村规民约", .require⟩
theorem cases_bba5986f57b5_9 : Cases norm_bba5986f57b5_9 .aligned .opposed := obligation _ _

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
-/
/- 原文节选　第十一条　市水行政主管部门应当根据水资源保护与开发利用规划，按照优先利用区域外调入水、合理利用地表水、控制开采地下水、积极利用雨洪水、推广使用再生水、大力开展节约用水的原则，制定水资源调度配置方案和调度计划，对区域外调入水、地表水和地下水实行统一调度，合理配置。 -/
def norm_dc53312064fc_11 : Norm := ⟨"市水行政主管部门", "根据水资源保护与开发利用规划，按照优先利用区域外调入水、合理利用地表水、控制开采地下水、积极利用雨洪水、推广使用再生水、大力开展节约用水的原则，制定水资源调度配置方案和调度计划，对区域外调入水、地表水和地下水实行统一调度，合理配置", .require⟩
theorem cases_dc53312064fc_11 : Cases norm_dc53312064fc_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府应当建立水资源保护区。 -/
def norm_dc53312064fc_20 : Norm := ⟨"市人民政府", "建立水资源保护区", .require⟩
theorem cases_dc53312064fc_20 : Cases norm_dc53312064fc_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府应当建立水资源保护补偿机制，制定优惠政策，鼓励和扶持水资源保护区内的单位和个人因地制宜发展经济。 -/
def norm_dc53312064fc_31 : Norm := ⟨"市人民政府", "建立水资源保护补偿机制，制定优惠政策，鼓励和扶持水资源保护区内的单位和个人因地制宜发展经济", .require⟩
theorem cases_dc53312064fc_31 : Cases norm_dc53312064fc_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市水行政主管部门应当根据年度用水控制指标、用水定额及用水单位的需求，核定下达用水单位的年度用水指标。 -/
def norm_dc53312064fc_35 : Norm := ⟨"市水行政主管部门", "根据年度用水控制指标、用水定额及用水单位的需求，核定下达用水单位的年度用水指标", .require⟩
theorem cases_dc53312064fc_35 : Cases norm_dc53312064fc_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市水行政主管部门应当划定重要水源地开采控制水位，并根据地下水位水质变化情况，及时调整用水单位的水源种类及水量。 -/
def norm_dc53312064fc_36 : Norm := ⟨"市水行政主管部门", "划定重要水源地开采控制水位，并根据地下水位水质变化情况，及时调整用水单位的水源种类及水量", .require⟩
theorem cases_dc53312064fc_36 : Cases norm_dc53312064fc_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　用水单位应当按照批准的用水指标用水。 -/
def norm_dc53312064fc_37 : Norm := ⟨"用水单位", "按照批准的用水指标用水", .require⟩
theorem cases_dc53312064fc_37 : Cases norm_dc53312064fc_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　用水单位和城市公共供水企业应当按照规定向市、区县水行政主管部门报送取水资料和用水资料。 -/
def norm_dc53312064fc_39 : Norm := ⟨"用水单位和城市公共供水企业", "按照规定向市、区县水行政主管部门报送取水资料和用水资料", .require⟩
theorem cases_dc53312064fc_39 : Cases norm_dc53312064fc_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　用水单位应当采取循环用水、一水多用、综合利用及废水处理回用等措施，降低水耗，提高水的重复利用率。 -/
def norm_dc53312064fc_41 : Norm := ⟨"用水单位", "采取循环用水、一水多用、综合利用及废水处理回用等措施，降低水耗，提高水的重复利用率", .require⟩
theorem cases_dc53312064fc_41 : Cases norm_dc53312064fc_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　用水单位应当根据实际用水情况开展水量平衡测试。 -/
def norm_dc53312064fc_42 : Norm := ⟨"用水单位", "根据实际用水情况开展水量平衡测试", .require⟩
theorem cases_dc53312064fc_42 : Cases norm_dc53312064fc_42 .aligned .opposed := obligation _ _

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
-/
/- 原文节选　第三条　各级人民政府应当加强对消防工作的领导，将消防工作纳入国民经济和社会发展计划，保障消防工作与经济社会发展相适应。 -/
def norm_7e20130375a1_3 : Norm := ⟨"各级人民政府", "加强对消防工作的领导，将消防工作纳入国民经济和社会发展计划，保障消防工作与经济社会发展相适应", .require⟩
theorem cases_7e20130375a1_3 : Cases norm_7e20130375a1_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当经常组织消防宣传教育活动，提高公民的消防安全意识。 -/
def norm_7e20130375a1_6 : Norm := ⟨"各级人民政府", "经常组织消防宣传教育活动，提高公民的消防安全意识", .require⟩
theorem cases_7e20130375a1_6 : Cases norm_7e20130375a1_6 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　公民应当学习必要的消防知识，掌握安全用火用电用气和防火、灭火常识及逃生技能，增强自防自救能力。 -/
def norm_7e20130375a1_18 : Norm := ⟨"公民", "学习必要的消防知识，掌握安全用火用电用气和防火、灭火常识及逃生技能，增强自防自救能力", .require⟩
theorem cases_7e20130375a1_18 : Cases norm_7e20130375a1_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当按照国家和省规定的标准，建设、配置和维护消防队（站）、消防供水、消防车通道、消防装备、消防通信等公共消防设施。 -/
def norm_7e20130375a1_19 : Norm := ⟨"各级人民政府", "按照国家和省规定的标准，建设、配置和维护消防队（站）、消防供水、消防车通道、消防装备、消防通信等公共消防设施", .require⟩
theorem cases_7e20130375a1_19 : Cases norm_7e20130375a1_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　物业服务企业应当在委托管理的区域内履行消防安全管理职责，确保消防安全。 -/
def norm_7e20130375a1_29 : Norm := ⟨"物业服务企业", "在委托管理的区域内履行消防安全管理职责，确保消防安全", .require⟩
theorem cases_7e20130375a1_29 : Cases norm_7e20130375a1_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　多产权公共建筑的各产权人应当按其使用、管理范围，对各自专有部分消防安全负责。 -/
def norm_7e20130375a1_31 : Norm := ⟨"多产权公共建筑的各产权人", "按其使用、管理范围，对各自专有部分消防安全负责", .require⟩
theorem cases_7e20130375a1_31 : Cases norm_7e20130375a1_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　设有建筑消防设施的单位应当明确建筑消防设施的维护管理人员及其工作职责，建立实施建筑消防设施值班、巡查、检测、维护、保养、建档等制度，确保建筑消防设施正常运行。 -/
def norm_7e20130375a1_32 : Norm := ⟨"设有建筑消防设施的单位", "明确建筑消防设施的维护管理人员及其工作职责，建立实施建筑消防设施值班、巡查、检测、维护、保养、建档等制度，确保建筑消防设施正常运行", .require⟩
theorem cases_7e20130375a1_32 : Cases norm_7e20130375a1_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　建筑消防设施维修保养单位应当取得省公安机关消防机构颁发的资质证书，对提供的维修保养质量负责。 -/
def norm_7e20130375a1_33 : Norm := ⟨"建筑消防设施维修保养单位", "取得省公安机关消防机构颁发的资质证书，对提供的维修保养质量负责", .require⟩
theorem cases_7e20130375a1_33 : Cases norm_7e20130375a1_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　消防技术服务机构应当依照法律、法规、消防技术标准和执业规范从事消防安全技术服务，并对所提供的服务承担相应的法律责任。 -/
def norm_7e20130375a1_39 : Norm := ⟨"消防技术服务机构", "依照法律、法规、消防技术标准和执业规范从事消防安全技术服务，并对所提供的服务承担相应的法律责任", .require⟩
theorem cases_7e20130375a1_39 : Cases norm_7e20130375a1_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　各级人民政府应当加强消防组织建设，根据经济社会发展的需要，建立多种形式的消防组织，增强火灾预防、扑救和应急救援的能力。 -/
def norm_7e20130375a1_40 : Norm := ⟨"各级人民政府", "加强消防组织建设，根据经济社会发展的需要，建立多种形式的消防组织，增强火灾预防、扑救和应急救援的能力", .require⟩
theorem cases_7e20130375a1_40 : Cases norm_7e20130375a1_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　各级人民政府应当在农业收获季节、火灾多发季节、重大节日、重大活动前或者期间，组织开展消防安全检查，督促单位、村（居）民委员会落实消防安全职责，整改火灾隐患，开展消防宣传教育。 -/
def norm_7e20130375a1_47 : Norm := ⟨"各级人民政府", "在农业收获季节、火灾多发季节、重大节日、重大活动前或者期间，组织开展消防安全检查，督促单位、村（居）民委员会落实消防安全职责，整改火灾隐患，开展消防宣传教育", .require⟩
theorem cases_7e20130375a1_47 : Cases norm_7e20130375a1_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　公安机关消防机构应当公布举报电话、电子邮箱。 -/
def norm_7e20130375a1_51 : Norm := ⟨"公安机关消防机构", "公布举报电话、电子邮箱", .require⟩
theorem cases_7e20130375a1_51 : Cases norm_7e20130375a1_51 .aligned .opposed := obligation _ _

/- 《淄博市烟草专卖管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9
-/
/- 原文节选　第十条　区县烟草专卖行政主管部门应当根据人口、交通等实际情况，合理布局烟草制品零售点。 -/
def norm_15b5ac0d291c_10 : Norm := ⟨"区县烟草专卖行政主管部门", "根据人口、交通等实际情况，合理布局烟草制品零售点", .require⟩
theorem cases_15b5ac0d291c_10 : Cases norm_15b5ac0d291c_10 .aligned .opposed := obligation _ _

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
-/
/- 原文节选　第十六条　燃气经营企业应当与燃气用户签订供用气合同，明确双方的权利和义务。 -/
def norm_01e3bef050d1_16 : Norm := ⟨"燃气经营企业", "与燃气用户签订供用气合同，明确双方的权利和义务", .require⟩
theorem cases_01e3bef050d1_16 : Cases norm_01e3bef050d1_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　燃气经营企业应当每月至少对单位燃气用户燃气设施和用气情况进行一次入户安全检查，每年至少对居民燃气用户燃气设施和用气情况进行一次入户安全检查，并将检查结果书面告知燃气用户。 -/
def norm_01e3bef050d1_17 : Norm := ⟨"燃气经营企业", "每月至少对单位燃气用户燃气设施和用气情况进行一次入户安全检查，每年至少对居民燃气用户燃气设施和用气情况进行一次入户安全检查，并将检查结果书面告知燃气用户", .require⟩
theorem cases_01e3bef050d1_17 : Cases norm_01e3bef050d1_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　住房城乡建设主管部门应当建立监督管理制度，对燃气经营企业的经营活动、服务情况进行监督检查，并将监督检查结果向社会公布，督促燃气经营企业对存在的问题进行限期整改。 -/
def norm_01e3bef050d1_21 : Norm := ⟨"住房城乡建设主管部门", "建立监督管理制度，对燃气经营企业的经营活动、服务情况进行监督检查，并将监督检查结果向社会公布，督促燃气经营企业对存在的问题进行限期整改", .require⟩
theorem cases_01e3bef050d1_21 : Cases norm_01e3bef050d1_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　任何单位和个人不得侵占、毁损、擅自拆除或者改动燃气设施。 -/
def norm_01e3bef050d1_30 : Norm := ⟨"任何单位和个人", "侵占、毁损、擅自拆除或者改动燃气设施", .forbid⟩
theorem cases_01e3bef050d1_30 : Cases norm_01e3bef050d1_30 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　燃气经营企业应当按照技术规范，设置燃气设施保护装置和安全警示标志。 -/
def norm_01e3bef050d1_31 : Norm := ⟨"燃气经营企业", "按照技术规范，设置燃气设施保护装置和安全警示标志", .require⟩
theorem cases_01e3bef050d1_31 : Cases norm_01e3bef050d1_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　燃气经营企业应当配备专业人员对燃气设施进行日常巡查，发现安全隐患的及时排除。 -/
def norm_01e3bef050d1_32 : Norm := ⟨"燃气经营企业", "配备专业人员对燃气设施进行日常巡查，发现安全隐患的及时排除", .require⟩
theorem cases_01e3bef050d1_32 : Cases norm_01e3bef050d1_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市住房城乡建设主管部门应当会同自然资源和规划等有关部门按照国家和省有关规定划定燃气设施保护范围，并向社会公布。 -/
def norm_01e3bef050d1_34 : Norm := ⟨"市住房城乡建设主管部门", "会同自然资源和规划等有关部门按照国家和省有关规定划定燃气设施保护范围，并向社会公布", .require⟩
theorem cases_01e3bef050d1_34 : Cases norm_01e3bef050d1_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　燃气经营企业应当建立燃气安全评估和风险管理体系、安全管理及责任追究制度，配备安全管理人员，明确安全管理责任，落实安全管理措施，消除安全隐患，避免事故发生。 -/
def norm_01e3bef050d1_38 : Norm := ⟨"燃气经营企业", "建立燃气安全评估和风险管理体系、安全管理及责任追究制度，配备安全管理人员，明确安全管理责任，落实安全管理措施，消除安全隐患，避免事故发生", .require⟩
theorem cases_01e3bef050d1_38 : Cases norm_01e3bef050d1_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　住房城乡建设主管部门应当会同有关部门制定燃气安全事故应急预案，报本级人民政府批准实施，并报上一级住房城乡建设主管部门备案。 -/
def norm_01e3bef050d1_42 : Norm := ⟨"住房城乡建设主管部门", "会同有关部门制定燃气安全事故应急预案，报本级人民政府批准实施，并报上一级住房城乡建设主管部门备案", .require⟩
theorem cases_01e3bef050d1_42 : Cases norm_01e3bef050d1_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　燃气经营企业应当制定燃气安全事故应急预案，报区县住房城乡建设主管部门备案。 -/
def norm_01e3bef050d1_43 : Norm := ⟨"燃气经营企业", "制定燃气安全事故应急预案，报区县住房城乡建设主管部门备案", .require⟩
theorem cases_01e3bef050d1_43 : Cases norm_01e3bef050d1_43 .aligned .opposed := obligation _ _

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
-/
/- 原文节选　第五十七条　业主应当根据物业服务合同约定的付费方式和标准，按时足额支付物业服务费。 -/
def norm_a19fcb1ab656_57 : Norm := ⟨"业主", "根据物业服务合同约定的付费方式和标准，按时足额支付物业服务费", .require⟩
theorem cases_a19fcb1ab656_57 : Cases norm_a19fcb1ab656_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　专业经营单位应当按照与业主签订的服务合同，向最终用户收取费用。 -/
def norm_a19fcb1ab656_59 : Norm := ⟨"专业经营单位", "按照与业主签订的服务合同，向最终用户收取费用", .require⟩
theorem cases_a19fcb1ab656_59 : Cases norm_a19fcb1ab656_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　业主应当按照国家和省专项维修资金制度足额交纳专项维修资金。 -/
def norm_a19fcb1ab656_64 : Norm := ⟨"业主", "按照国家和省专项维修资金制度足额交纳专项维修资金", .require⟩
theorem cases_a19fcb1ab656_64 : Cases norm_a19fcb1ab656_64 .aligned .opposed := obligation _ _

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
-/
/- 原文节选　第十五条　涉水产品生产企业应当依法取得营业执照和涉水产品卫生许可批准文件，方可生产和销售。 -/
def norm_7b057df54041_15 : Norm := ⟨"涉水产品生产企业", "依法取得营业执照和涉水产品卫生许可批准文件，方可生产和销售", .require⟩
theorem cases_7b057df54041_15 : Cases norm_7b057df54041_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　涉水产品经营者应当建立进货检查制度，查验涉水产品卫生许可批准文件，建立进货和销售台账，并保存相关凭证。 -/
def norm_7b057df54041_16 : Norm := ⟨"涉水产品经营者", "建立进货检查制度，查验涉水产品卫生许可批准文件，建立进货和销售台账，并保存相关凭证", .require⟩
theorem cases_7b057df54041_16 : Cases norm_7b057df54041_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　卫生健康主管部门应当建立生活饮用水卫生监管对象名录，制定监督监测年度计划，对集中式供水单位、二次供水单位、现制现售饮用水经营者和涉水产品生产、经营者进行卫生监督检查，定期对生活饮用水、涉水产品进行抽检，并公布抽检结果。 -/
def norm_7b057df54041_26 : Norm := ⟨"卫生健康主管部门", "建立生活饮用水卫生监管对象名录，制定监督监测年度计划，对集中式供水单位、二次供水单位、现制现售饮用水经营者和涉水产品生产、经营者进行卫生监督检查，定期对生活饮用水、涉水产品进行抽检，并公布抽检结果", .require⟩
theorem cases_7b057df54041_26 : Cases norm_7b057df54041_26 .aligned .opposed := obligation _ _

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
-/
/- 原文节选　第十条　定点屠宰厂（场）及经营户应当依法缴纳税费。 -/
def norm_6c90f1998add_10 : Norm := ⟨"定点屠宰厂（场）及经营户", "依法缴纳税费", .require⟩
theorem cases_6c90f1998add_10 : Cases norm_6c90f1998add_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　定点屠宰厂（场）的检验人员应当具有中专以上学历或者同等学历水平，并经考核合格。 -/
def norm_6c90f1998add_15 : Norm := ⟨"定点屠宰厂（场）的检验人员", "具有中专以上学历或者同等学历水平，并经考核合格", .require⟩
theorem cases_6c90f1998add_15 : Cases norm_6c90f1998add_15 .aligned .opposed := obligation _ _

/- 《淄博市田庄水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236e7fce59c7
-/
/- 原文节选　第三条　田庄水库所在地沂源县人民政府应当将水库保护工作纳入国民经济和社会发展规划，建立保护投入机制和生态补偿机制，保护植被、保持水土、涵养水源、保护水质。 -/
def norm_4acb9d271eeb_3 : Norm := ⟨"田庄水库所在地沂源县人民政府", "将水库保护工作纳入国民经济和社会发展规划，建立保护投入机制和生态补偿机制，保护植被、保持水土、涵养水源、保护水质", .require⟩
theorem cases_4acb9d271eeb_3 : Cases norm_4acb9d271eeb_3 .aligned .opposed := obligation _ _

/- 原文节选　第十条　水库管理机构应当组织埋设水库管理范围界桩，标注保护管理规定。 -/
def norm_4acb9d271eeb_10 : Norm := ⟨"水库管理机构", "组织埋设水库管理范围界桩，标注保护管理规定", .require⟩
theorem cases_4acb9d271eeb_10 : Cases norm_4acb9d271eeb_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　水库管理机构应当建立水质预警制度，制定应急预案。 -/
def norm_4acb9d271eeb_14 : Norm := ⟨"水库管理机构", "建立水质预警制度，制定应急预案", .require⟩
theorem cases_4acb9d271eeb_14 : Cases norm_4acb9d271eeb_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　源头水保护区内的企业应当按照国家有关规定制定突发性水污染事故应急预案，报生态环境部门和有关部门备案。 -/
def norm_4acb9d271eeb_15 : Norm := ⟨"源头水保护区内的企业", "按照国家有关规定制定突发性水污染事故应急预案，报生态环境部门和有关部门备案", .require⟩
theorem cases_4acb9d271eeb_15 : Cases norm_4acb9d271eeb_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　水库管理机构应当加强对水库及源头水保护区的巡查，落实保护管理措施。 -/
def norm_4acb9d271eeb_16 : Norm := ⟨"水库管理机构", "加强对水库及源头水保护区的巡查，落实保护管理措施", .require⟩
theorem cases_4acb9d271eeb_16 : Cases norm_4acb9d271eeb_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　生态环境部门应当定期对水库及水源水质进行监测。 -/
def norm_4acb9d271eeb_17 : Norm := ⟨"生态环境部门", "定期对水库及水源水质进行监测", .require⟩
theorem cases_4acb9d271eeb_17 : Cases norm_4acb9d271eeb_17 .aligned .opposed := obligation _ _

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
-/
/- 原文节选　第五条　负有电梯安全监督管理职责的部门应当采取多种形式，加强电梯安全知识宣传教育，增强公众安全意识和自我保护能力。 -/
def norm_67190466cbb5_5 : Norm := ⟨"负有电梯安全监督管理职责的部门", "采取多种形式，加强电梯安全知识宣传教育，增强公众安全意识和自我保护能力", .require⟩
theorem cases_67190466cbb5_5 : Cases norm_67190466cbb5_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　使用管理单位应当保持电梯应急救援通道畅通。 -/
def norm_67190466cbb5_20 : Norm := ⟨"使用管理单位", "保持电梯应急救援通道畅通", .require⟩
theorem cases_67190466cbb5_20 : Cases norm_67190466cbb5_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　使用管理单位应当保证电梯视频监控设施正常运行、视频监控资料真实完整。 -/
def norm_67190466cbb5_23 : Norm := ⟨"使用管理单位", "保证电梯视频监控设施正常运行、视频监控资料真实完整", .require⟩
theorem cases_67190466cbb5_23 : Cases norm_67190466cbb5_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　电梯安全评估机构应当按照安全技术规范和标准进行评估，出具评估报告，并对评估结论的真实性、准确性负责;对安全评估过程进行影像记录，影像记录保存期限不少于五年。 -/
def norm_67190466cbb5_37 : Norm := ⟨"电梯安全评估机构", "按照安全技术规范和标准进行评估，出具评估报告，并对评估结论的真实性、准确性负责;对安全评估过程进行影像记录，影像记录保存期限不少于五年", .require⟩
theorem cases_67190466cbb5_37 : Cases norm_67190466cbb5_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　特种设备安全监督管理部门应当对电梯生产、维护保养的质量和检验、检测结论进行监督抽查。 -/
def norm_67190466cbb5_39 : Norm := ⟨"特种设备安全监督管理部门", "对电梯生产、维护保养的质量和检验、检测结论进行监督抽查", .require⟩
theorem cases_67190466cbb5_39 : Cases norm_67190466cbb5_39 .aligned .opposed := obligation _ _

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
-/
/- 原文节选　第五条　司法行政部门应当推进人民调解、行政调解、商事调解、公证、行政裁决、行政复议等非诉讼矛盾纠纷预防化解工作，指导法律服务机构和法律工作者参与矛盾纠纷预防化解工作。 -/
def norm_20d9fd2edc59_5 : Norm := ⟨"司法行政部门", "推进人民调解、行政调解、商事调解、公证、行政裁决、行政复议等非诉讼矛盾纠纷预防化解工作，指导法律服务机构和法律工作者参与矛盾纠纷预防化解工作", .require⟩
theorem cases_20d9fd2edc59_5 : Cases norm_20d9fd2edc59_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　有关部门和单位应当按照各自职责开展矛盾纠纷源头治理工作，将预防矛盾纠纷贯穿于重大决策、行政执法、司法诉讼等全过程，从源头上防范和减少矛盾纠纷的产生。 -/
def norm_20d9fd2edc59_10 : Norm := ⟨"有关部门和单位", "按照各自职责开展矛盾纠纷源头治理工作，将预防矛盾纠纷贯穿于重大决策、行政执法、司法诉讼等全过程，从源头上防范和减少矛盾纠纷的产生", .require⟩
theorem cases_20d9fd2edc59_10 : Cases norm_20d9fd2edc59_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府及其部门应当依法公开政府信息，对重大政策、突发事件、重大舆情信息等进行权威解读和宣传引导，发现引发或者可能引发矛盾纠纷的虚假信息或者不完整信息的，在职责范围内及时发布准确完整的政府信息予以澄清。 -/
def norm_20d9fd2edc59_12 : Norm := ⟨"各级人民政府及其部门", "依法公开政府信息，对重大政策、突发事件、重大舆情信息等进行权威解读和宣传引导，发现引发或者可能引发矛盾纠纷的虚假信息或者不完整信息的，在职责范围内及时发布准确完整的政府信息予以澄清", .require⟩
theorem cases_20d9fd2edc59_12 : Cases norm_20d9fd2edc59_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　行政执法机关应当建立健全行政裁量权基准制度，规范行政执法程序，执行行政执法公示制度、执法全过程记录制度、重大执法决定法制审核制度，促进严格规范公正文明执法，维护行政相对人合法权益。 -/
def norm_20d9fd2edc59_13 : Norm := ⟨"行政执法机关", "建立健全行政裁量权基准制度，规范行政执法程序，执行行政执法公示制度、执法全过程记录制度、重大执法决定法制审核制度，促进严格规范公正文明执法，维护行政相对人合法权益", .require⟩
theorem cases_20d9fd2edc59_13 : Cases norm_20d9fd2edc59_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　公证机构应当根据自然人、法人或者其他组织的申请，依法办理公证事项以及提存、出具法律文书等公证事务，预防和减少矛盾纠纷。 -/
def norm_20d9fd2edc59_16 : Norm := ⟨"公证机构", "根据自然人、法人或者其他组织的申请，依法办理公证事项以及提存、出具法律文书等公证事务，预防和减少矛盾纠纷", .require⟩
theorem cases_20d9fd2edc59_16 : Cases norm_20d9fd2edc59_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府以及有关部门应当按照国家有关规定实施信用管理，加强诚信教育和诚信文化建设，增强公民诚信意识，营造诚信社会环境，预防和减少因不诚信行为引发的矛盾纠纷。 -/
def norm_20d9fd2edc59_17 : Norm := ⟨"各级人民政府以及有关部门", "按照国家有关规定实施信用管理，加强诚信教育和诚信文化建设，增强公民诚信意识，营造诚信社会环境，预防和减少因不诚信行为引发的矛盾纠纷", .require⟩
theorem cases_20d9fd2edc59_17 : Cases norm_20d9fd2edc59_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　卫生健康部门应当会同相关部门加强社会心理服务体系建设，健全社会心理疏导和危机干预机制，建立健全社会心理服务网络，为青少年、农村留守人员、失业、重病、受灾、残疾孤寡等重点人群开展心理健康服务。 -/
def norm_20d9fd2edc59_18 : Norm := ⟨"卫生健康部门", "会同相关部门加强社会心理服务体系建设，健全社会心理疏导和危机干预机制，建立健全社会心理服务网络，为青少年、农村留守人员、失业、重病、受灾、残疾孤寡等重点人群开展心理健康服务", .require⟩
theorem cases_20d9fd2edc59_18 : Cases norm_20d9fd2edc59_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　具有行政调解职责的行政机关应当在司法行政部门指导下制定并公开行政调解事项清单，规范行政调解程序，明确负责本部门行政调解工作的机构，或者根据工作需要成立行政调解委员会，依法开展行政调解活动。 -/
def norm_20d9fd2edc59_29 : Norm := ⟨"具有行政调解职责的行政机关", "在司法行政部门指导下制定并公开行政调解事项清单，规范行政调解程序，明确负责本部门行政调解工作的机构，或者根据工作需要成立行政调解委员会，依法开展行政调解活动", .require⟩
theorem cases_20d9fd2edc59_29 : Cases norm_20d9fd2edc59_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　具有行政裁决职责的行政机关应当根据当事人申请，对与行政管理活动密切相关的民事纠纷依法作出行政裁决。 -/
def norm_20d9fd2edc59_32 : Norm := ⟨"具有行政裁决职责的行政机关", "根据当事人申请，对与行政管理活动密切相关的民事纠纷依法作出行政裁决", .require⟩
theorem cases_20d9fd2edc59_32 : Cases norm_20d9fd2edc59_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　各级人民政府应当为矛盾纠纷预防化解工作提供经费保障，将所需经费纳入财政预算。 -/
def norm_20d9fd2edc59_37 : Norm := ⟨"各级人民政府", "为矛盾纠纷预防化解工作提供经费保障，将所需经费纳入财政预算", .require⟩
theorem cases_20d9fd2edc59_37 : Cases norm_20d9fd2edc59_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　司法行政部门应当指导各级人民调解委员会建设，加强对调解组织的指导、管理和监督，完善调解员队伍管理机制，依法对调解员定期开展业务培训。 -/
def norm_20d9fd2edc59_41 : Norm := ⟨"司法行政部门", "指导各级人民调解委员会建设，加强对调解组织的指导、管理和监督，完善调解员队伍管理机制，依法对调解员定期开展业务培训", .require⟩
theorem cases_20d9fd2edc59_41 : Cases norm_20d9fd2edc59_41 .aligned .opposed := obligation _ _

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
-/
/- 原文节选　第十一条　市标准化部门应当会同市发展改革部门和其他有关部门，根据本市实际制定单位产品综合能耗定额，作为对产品能耗指标分析评价、行业准入、新上项目节能审查、企业考核的依据。 -/
def norm_95c5e029e881_11 : Norm := ⟨"市标准化部门", "会同市发展改革部门和其他有关部门，根据本市实际制定单位产品综合能耗定额，作为对产品能耗指标分析评价、行业准入、新上项目节能审查、企业考核的依据", .require⟩
theorem cases_95c5e029e881_11 : Cases norm_95c5e029e881_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　用能单位应当执行国家、省限期淘汰的用能设备和生产工艺目录。 -/
def norm_95c5e029e881_15 : Norm := ⟨"用能单位", "执行国家、省限期淘汰的用能设备和生产工艺目录", .require⟩
theorem cases_95c5e029e881_15 : Cases norm_95c5e029e881_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　生产单位应当执行单位产品能耗限额标准。 -/
def norm_95c5e029e881_16 : Norm := ⟨"生产单位", "执行单位产品能耗限额标准", .require⟩
theorem cases_95c5e029e881_16 : Cases norm_95c5e029e881_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　发展改革部门应当根据本行政区域节能指标完成情况，会同有关部门制定节能预警调控方案，确定区域能源消费总量控制指标、单位地区生产总值能耗、重点用能企业单位产品能耗等指标的节能预警控制线。 -/
def norm_95c5e029e881_17 : Norm := ⟨"发展改革部门", "根据本行政区域节能指标完成情况，会同有关部门制定节能预警调控方案，确定区域能源消费总量控制指标、单位地区生产总值能耗、重点用能企业单位产品能耗等指标的节能预警控制线", .require⟩
theorem cases_95c5e029e881_17 : Cases norm_95c5e029e881_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市发展改革部门应当组织对用能单位的能源利用状况以及重点用能设备、生产的用能产品的能效指标进行监测。 -/
def norm_95c5e029e881_18 : Norm := ⟨"市发展改革部门", "组织对用能单位的能源利用状况以及重点用能设备、生产的用能产品的能效指标进行监测", .require⟩
theorem cases_95c5e029e881_18 : Cases norm_95c5e029e881_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市统计行政主管部门应当会同市发展改革部门和其他有关部门，按照国家、省统计信息发布制度和规定，定期向社会公布区县以及主要耗能行业的能源消费、节能情况等信息。 -/
def norm_95c5e029e881_19 : Norm := ⟨"市统计行政主管部门", "会同市发展改革部门和其他有关部门，按照国家、省统计信息发布制度和规定，定期向社会公布区县以及主要耗能行业的能源消费、节能情况等信息", .require⟩
theorem cases_95c5e029e881_19 : Cases norm_95c5e029e881_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　发展改革部门和其他有关部门应当按照各自职责，对节能工作实施监督检查。 -/
def norm_95c5e029e881_21 : Norm := ⟨"发展改革部门和其他有关部门", "按照各自职责，对节能工作实施监督检查", .require⟩
theorem cases_95c5e029e881_21 : Cases norm_95c5e029e881_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　用能单位应当建立能源管理体系，制定考核奖惩制度，实行节能目标责任制，按照规定配备、使用能源计量器具，加强能源统计、能源利用状况分析等基础工作，开展能效对标、能源审计、清洁生产，推行先进的节能技术和信息化管理模式，有效合理使用能源。 -/
def norm_95c5e029e881_22 : Norm := ⟨"用能单位", "建立能源管理体系，制定考核奖惩制度，实行节能目标责任制，按照规定配备、使用能源计量器具，加强能源统计、能源利用状况分析等基础工作，开展能效对标、能源审计、清洁生产，推行先进的节能技术和信息化管理模式，有效合理使用能源", .require⟩
theorem cases_95c5e029e881_22 : Cases norm_95c5e029e881_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　电网企业应当优化资源配置，降低网损，提高输供电效率。 -/
def norm_95c5e029e881_23 : Norm := ⟨"电网企业", "优化资源配置，降低网损，提高输供电效率", .require⟩
theorem cases_95c5e029e881_23 : Cases norm_95c5e029e881_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　交通运输行政主管部门应当推进交通信息化建设，建设智能交通运输管理系统和智能交通控制系统，逐步提高交通运行效率。 -/
def norm_95c5e029e881_25 : Norm := ⟨"交通运输行政主管部门", "推进交通信息化建设，建设智能交通运输管理系统和智能交通控制系统，逐步提高交通运行效率", .require⟩
theorem cases_95c5e029e881_25 : Cases norm_95c5e029e881_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　农业农村行政主管部门应当推广应用新型高效生物质能、风能、太阳能、水能，以及其他可再生能源利用技术，推广使用高效节能的农用机具。 -/
def norm_95c5e029e881_27 : Norm := ⟨"农业农村行政主管部门", "推广应用新型高效生物质能、风能、太阳能、水能，以及其他可再生能源利用技术，推广使用高效节能的农用机具", .require⟩
theorem cases_95c5e029e881_27 : Cases norm_95c5e029e881_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　重点用能单位应当编制节能规划，制定年度节能计划，采取节能措施，提高能源利用效率，控制能源消耗总量，完成节能目标。 -/
def norm_95c5e029e881_29 : Norm := ⟨"重点用能单位", "编制节能规划，制定年度节能计划，采取节能措施，提高能源利用效率，控制能源消耗总量，完成节能目标", .require⟩
theorem cases_95c5e029e881_29 : Cases norm_95c5e029e881_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　重点用能单位应当每三年至少进行一次能源审计。 -/
def norm_95c5e029e881_30 : Norm := ⟨"重点用能单位", "每三年至少进行一次能源审计", .require⟩
theorem cases_95c5e029e881_30 : Cases norm_95c5e029e881_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　重点用能单位应当依法设立能源管理岗位，聘任符合规定条件的能源管理负责人，并报发展改革部门备案。 -/
def norm_95c5e029e881_31 : Norm := ⟨"重点用能单位", "依法设立能源管理岗位，聘任符合规定条件的能源管理负责人，并报发展改革部门备案", .require⟩
theorem cases_95c5e029e881_31 : Cases norm_95c5e029e881_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　重点用能单位应当在规定的时限内向发展改革部门报送年度能源利用状况报告和能源月度信息。 -/
def norm_95c5e029e881_32 : Norm := ⟨"重点用能单位", "在规定的时限内向发展改革部门报送年度能源利用状况报告和能源月度信息", .require⟩
theorem cases_95c5e029e881_32 : Cases norm_95c5e029e881_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市发展改革部门应当会同科技等有关部门制定并公布节能技术、节能产品、节能设备的推广目录，引导用能单位和个人使用先进的节能技术、节能产品和节能设备。 -/
def norm_95c5e029e881_37 : Norm := ⟨"市发展改革部门", "会同科技等有关部门制定并公布节能技术、节能产品、节能设备的推广目录，引导用能单位和个人使用先进的节能技术、节能产品和节能设备", .require⟩
theorem cases_95c5e029e881_37 : Cases norm_95c5e029e881_37 .aligned .opposed := obligation _ _

/- 《淄博市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bf7ef2354c1
-/
/- 原文节选　第八条　市人民政府及有关部门应当做好荣誉市民事迹的宣传工作，加强与荣誉市民的联系，定期为其提供本市经济社会发展的有关信息。 -/
def norm_e51f296a882d_8 : Norm := ⟨"市人民政府及有关部门", "做好荣誉市民事迹的宣传工作，加强与荣誉市民的联系，定期为其提供本市经济社会发展的有关信息", .require⟩
theorem cases_e51f296a882d_8 : Cases norm_e51f296a882d_8 .aligned .opposed := obligation _ _

/- 《淄博市萌山水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d
-/
/- 原文节选　第六条　市及相关区人民政府应当将水库保护工作纳入国民经济和社会发展规划，培育植被、涵养水源、保护水质，并实施有效管理。 -/
def norm_8036a5a74981_6 : Norm := ⟨"市及相关区人民政府", "将水库保护工作纳入国民经济和社会发展规划，培育植被、涵养水源、保护水质，并实施有效管理", .require⟩
theorem cases_8036a5a74981_6 : Cases norm_8036a5a74981_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　周村区人民政府和相关区人民政府应当加强水库保护区域环境保护基础设施建设，配备污水、垃圾收集设施，并进行集中处理。 -/
def norm_8036a5a74981_11 : Norm := ⟨"周村区人民政府和相关区人民政府", "加强水库保护区域环境保护基础设施建设，配备污水、垃圾收集设施，并进行集中处理", .require⟩
theorem cases_8036a5a74981_11 : Cases norm_8036a5a74981_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　萌山水库管理机构应当对水库水量进行日常监测，并会同生态环境部门对水库水质进行评价。 -/
def norm_8036a5a74981_12 : Norm := ⟨"萌山水库管理机构", "对水库水量进行日常监测，并会同生态环境部门对水库水质进行评价", .require⟩
theorem cases_8036a5a74981_12 : Cases norm_8036a5a74981_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　萌山水库管理机构应当按照有关技术标准，对水库工程设施进行安全监测。 -/
def norm_8036a5a74981_15 : Norm := ⟨"萌山水库管理机构", "按照有关技术标准，对水库工程设施进行安全监测", .require⟩
theorem cases_8036a5a74981_15 : Cases norm_8036a5a74981_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　萌山水库管理机构应当依据本条例做好水库的日常保护管理和组织实施水库防汛、抗旱、供水等工作。 -/
def norm_8036a5a74981_22 : Norm := ⟨"萌山水库管理机构", "依据本条例做好水库的日常保护管理和组织实施水库防汛、抗旱、供水等工作", .require⟩
theorem cases_8036a5a74981_22 : Cases norm_8036a5a74981_22 .aligned .opposed := obligation _ _

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
-/
/- 原文节选　第十条　市人民政府应当按照国家相关标准建设市医疗急救指挥机构，并按照医疗机构有关规定进行管理。 -/
def norm_a3808cc90842_10 : Norm := ⟨"市人民政府", "按照国家相关标准建设市医疗急救指挥机构，并按照医疗机构有关规定进行管理", .require⟩
theorem cases_a3808cc90842_10 : Cases norm_a3808cc90842_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市医疗急救指挥机构应当按照突发事件医疗救援工作的实际需要配备急救指挥车、应急保障车。 -/
def norm_a3808cc90842_17 : Norm := ⟨"市医疗急救指挥机构", "按照突发事件医疗救援工作的实际需要配备急救指挥车、应急保障车", .require⟩
theorem cases_a3808cc90842_17 : Cases norm_a3808cc90842_17 .aligned .opposed := obligation _ _

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
-/
/- 原文节选　第七条　陶瓷琉璃相关行业协会应当制定行业自律规范，加强行业自律管理，规范行业生产经营行为，维护行业秩序，促进陶瓷琉璃行业健康发展。 -/
def norm_d51f1da6bd51_7 : Norm := ⟨"陶瓷琉璃相关行业协会", "制定行业自律规范，加强行业自律管理，规范行业生产经营行为，维护行业秩序，促进陶瓷琉璃行业健康发展", .require⟩
theorem cases_d51f1da6bd51_7 : Cases norm_d51f1da6bd51_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　自然资源和规划部门应当对符合条件的陶瓷琉璃产业链项目，做好自然资源和规划要素支撑工作，依法保障陶瓷琉璃产业发展合理用地需求。 -/
def norm_d51f1da6bd51_23 : Norm := ⟨"自然资源和规划部门", "对符合条件的陶瓷琉璃产业链项目，做好自然资源和规划要素支撑工作，依法保障陶瓷琉璃产业发展合理用地需求", .require⟩
theorem cases_d51f1da6bd51_23 : Cases norm_d51f1da6bd51_23 .aligned .opposed := obligation _ _

/- 《淄博市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1263921759f
-/
/- 原文节选　第十条　市和黄河供水区区县人民政府应当建立引取黄河水资源应急抗旱、河道外生态用水调度保障机制。 -/
def norm_1dbdd09f77f2_10 : Norm := ⟨"市和黄河供水区区县人民政府", "建立引取黄河水资源应急抗旱、河道外生态用水调度保障机制", .require⟩
theorem cases_1dbdd09f77f2_10 : Cases norm_1dbdd09f77f2_10 .aligned .opposed := obligation _ _

end LocalLaw.Duty
