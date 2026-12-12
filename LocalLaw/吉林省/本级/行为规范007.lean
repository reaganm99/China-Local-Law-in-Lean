import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
-/
/- 原文节选　第六条　省人民政府应当对全省统计信息化建设进行统一规划，推进统计信息搜集、处理、传输、存储和统计数据库体系的现代化，推动统计数据与其他公共数据互联互通、共享开放。 -/
def norm_b0296096f321_6 : Norm := ⟨"省人民政府", "对全省统计信息化建设进行统一规划，推进统计信息搜集、处理、传输、存储和统计数据库体系的现代化，推动统计数据与其他公共数据互联互通、共享开放", .require⟩
theorem cases_b0296096f321_6 : Cases norm_b0296096f321_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府统计机构应当建立健全统计信用制度，依法将统计调查对象履行统计义务情况等统计信用信息纳入公共信用信息公示平台。 -/
def norm_b0296096f321_9 : Norm := ⟨"县级以上人民政府统计机构", "建立健全统计信用制度，依法将统计调查对象履行统计义务情况等统计信用信息纳入公共信用信息公示平台", .require⟩
theorem cases_b0296096f321_9 : Cases norm_b0296096f321_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府和有关部门应当鼓励支持、依法规范民间统计调查组织健康发展，发挥其在服务经济社会发展中的作用。 -/
def norm_b0296096f321_10 : Norm := ⟨"各级人民政府和有关部门", "鼓励支持、依法规范民间统计调查组织健康发展，发挥其在服务经济社会发展中的作用", .require⟩
theorem cases_b0296096f321_10 : Cases norm_b0296096f321_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府统计机构应当结合普法教育和各类普查、调查工作，开展统计法律、法规宣传教育。 -/
def norm_b0296096f321_11 : Norm := ⟨"县级以上人民政府统计机构", "结合普法教育和各类普查、调查工作，开展统计法律、法规宣传教育", .require⟩
theorem cases_b0296096f321_11 : Cases norm_b0296096f321_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　地方统计调查项目的制定机关应当就项目的必要性、可行性、科学性进行论证，征求有关部门、专家和统计调查对象的意见，并按照会议制度集体讨论决定。 -/
def norm_b0296096f321_13 : Norm := ⟨"地方统计调查项目的制定机关", "就项目的必要性、可行性、科学性进行论证，征求有关部门、专家和统计调查对象的意见，并按照会议制度集体讨论决定", .require⟩
theorem cases_b0296096f321_13 : Cases norm_b0296096f321_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　省人民政府统计机构应当建立全省统一的统计基本单位名录库。 -/
def norm_b0296096f321_18 : Norm := ⟨"省人民政府统计机构", "建立全省统一的统计基本单位名录库", .require⟩
theorem cases_b0296096f321_18 : Cases norm_b0296096f321_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　省人民政府统计机构应当建立健全统计数据质量监控和评估制度，加强对全省重要统计数据的监控和评估。 -/
def norm_b0296096f321_19 : Norm := ⟨"省人民政府统计机构", "建立健全统计数据质量监控和评估制度，加强对全省重要统计数据的监控和评估", .require⟩
theorem cases_b0296096f321_19 : Cases norm_b0296096f321_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省人民政府统计机构应当建立统计资料公布制度。 -/
def norm_b0296096f321_21 : Norm := ⟨"省人民政府统计机构", "建立统计资料公布制度", .require⟩
theorem cases_b0296096f321_21 : Cases norm_b0296096f321_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府统计机构应当指导和规范统计调查对象建立统计台账。 -/
def norm_b0296096f321_25 : Norm := ⟨"县级以上人民政府统计机构", "指导和规范统计调查对象建立统计台账", .require⟩
theorem cases_b0296096f321_25 : Cases norm_b0296096f321_25 .aligned .opposed := obligation _ _

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
-/
/- 原文节选　第三条　省人民政府应当将绿色建筑产业纳入本省战略性新兴产业发展规划。 -/
def norm_f4c0d6af6ef0_3 : Norm := ⟨"省人民政府", "将绿色建筑产业纳入本省战略性新兴产业发展规划", .require⟩
theorem cases_f4c0d6af6ef0_3 : Cases norm_f4c0d6af6ef0_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　省人民政府住房和城乡建设主管部门应当加强绿色建筑技术创新和体系研究，构建以企业为主体、市场为导向、产学研用相结合的绿色建筑创新体系，推动建筑相关产业绿色发展。 -/
def norm_f4c0d6af6ef0_5 : Norm := ⟨"省人民政府住房和城乡建设主管部门", "加强绿色建筑技术创新和体系研究，构建以企业为主体、市场为导向、产学研用相结合的绿色建筑创新体系，推动建筑相关产业绿色发展", .require⟩
theorem cases_f4c0d6af6ef0_5 : Cases norm_f4c0d6af6ef0_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当鼓励和支持绿色建筑技术的研究、开发、示范、成果转化和推广应用，促进绿色建筑技术的进步与产业创新发展。 -/
def norm_f4c0d6af6ef0_6 : Norm := ⟨"县级以上人民政府", "鼓励和支持绿色建筑技术的研究、开发、示范、成果转化和推广应用，促进绿色建筑技术的进步与产业创新发展", .require⟩
theorem cases_f4c0d6af6ef0_6 : Cases norm_f4c0d6af6ef0_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府住房和城乡建设主管部门及其他相关部门应当通过绿色建筑项目示范、产品展示、技术交流、设计竞赛等形式，开展绿色建筑宣传，普及绿色建筑知识。 -/
def norm_f4c0d6af6ef0_8 : Norm := ⟨"县级以上人民政府住房和城乡建设主管部门及其他相关部门", "通过绿色建筑项目示范、产品展示、技术交流、设计竞赛等形式，开展绿色建筑宣传，普及绿色建筑知识", .require⟩
theorem cases_f4c0d6af6ef0_8 : Cases norm_f4c0d6af6ef0_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府自然资源主管部门应当将绿色建筑专项规划主要内容纳入国土空间详细规划，并在建设用地规划条件中明确绿色建筑等级要求。 -/
def norm_f4c0d6af6ef0_10 : Norm := ⟨"县级以上人民政府自然资源主管部门", "将绿色建筑专项规划主要内容纳入国土空间详细规划，并在建设用地规划条件中明确绿色建筑等级要求", .require⟩
theorem cases_f4c0d6af6ef0_10 : Cases norm_f4c0d6af6ef0_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府住房和城乡建设主管部门应当会同标准化等有关部门，结合自然环境条件和经济发展水平，建立健全绿色建筑标准体系。 -/
def norm_f4c0d6af6ef0_11 : Norm := ⟨"省人民政府住房和城乡建设主管部门", "会同标准化等有关部门，结合自然环境条件和经济发展水平，建立健全绿色建筑标准体系", .require⟩
theorem cases_f4c0d6af6ef0_11 : Cases norm_f4c0d6af6ef0_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　建设单位应当按照建设工程规划许可证注明的绿色建筑等级要求进行建设。 -/
def norm_f4c0d6af6ef0_15 : Norm := ⟨"建设单位", "按照建设工程规划许可证注明的绿色建筑等级要求进行建设", .require⟩
theorem cases_f4c0d6af6ef0_15 : Cases norm_f4c0d6af6ef0_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　施工单位应当按照审查合格的施工图设计文件编制绿色建筑专项施工方案并组织实施。 -/
def norm_f4c0d6af6ef0_18 : Norm := ⟨"施工单位", "按照审查合格的施工图设计文件编制绿色建筑专项施工方案并组织实施", .require⟩
theorem cases_f4c0d6af6ef0_18 : Cases norm_f4c0d6af6ef0_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　监理单位应当按照审查合格的施工图设计文件编制绿色建筑专项监理实施细则并组织实施。 -/
def norm_f4c0d6af6ef0_19 : Norm := ⟨"监理单位", "按照审查合格的施工图设计文件编制绿色建筑专项监理实施细则并组织实施", .require⟩
theorem cases_f4c0d6af6ef0_19 : Cases norm_f4c0d6af6ef0_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　工程质量检测机构应当按照建设工程质量管理要求和绿色建筑标准，对绿色建筑建设工程质量进行检测，如实出具检测报告，并对其真实性、准确性负责。 -/
def norm_f4c0d6af6ef0_20 : Norm := ⟨"工程质量检测机构", "按照建设工程质量管理要求和绿色建筑标准，对绿色建筑建设工程质量进行检测，如实出具检测报告，并对其真实性、准确性负责", .require⟩
theorem cases_f4c0d6af6ef0_20 : Cases norm_f4c0d6af6ef0_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　房地产开发企业应当在售楼现场明示绿色建筑等级、主要技术措施以及相关设施设备的保修期限、保护要求等内容，并在商品房买卖合同和住宅质量保证书、住宅使用说明书中如实载明。 -/
def norm_f4c0d6af6ef0_22 : Norm := ⟨"房地产开发企业", "在售楼现场明示绿色建筑等级、主要技术措施以及相关设施设备的保修期限、保护要求等内容，并在商品房买卖合同和住宅质量保证书、住宅使用说明书中如实载明", .require⟩
theorem cases_f4c0d6af6ef0_22 : Cases norm_f4c0d6af6ef0_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当建立健全绿色建筑运营的能耗监测、能耗统计、能源审计、能耗限额等节能监督管理制度，建立用水、用电、用气、用热等数据共享机制。 -/
def norm_f4c0d6af6ef0_26 : Norm := ⟨"县级以上人民政府", "建立健全绿色建筑运营的能耗监测、能耗统计、能源审计、能耗限额等节能监督管理制度，建立用水、用电、用气、用热等数据共享机制", .require⟩
theorem cases_f4c0d6af6ef0_26 : Cases norm_f4c0d6af6ef0_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府住房和城乡建设主管部门应当加强绿色建筑新技术、新工艺、新材料、新设备的推广应用。 -/
def norm_f4c0d6af6ef0_33 : Norm := ⟨"县级以上人民政府住房和城乡建设主管部门", "加强绿色建筑新技术、新工艺、新材料、新设备的推广应用", .require⟩
theorem cases_f4c0d6af6ef0_33 : Cases norm_f4c0d6af6ef0_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　省人民政府及其有关部门应当推动建材产业转型升级，支持企业开展绿色建材生产和应用的技术改造，促进绿色建材和绿色建筑产业融合发展。 -/
def norm_f4c0d6af6ef0_34 : Norm := ⟨"省人民政府及其有关部门", "推动建材产业转型升级，支持企业开展绿色建材生产和应用的技术改造，促进绿色建材和绿色建筑产业融合发展", .require⟩
theorem cases_f4c0d6af6ef0_34 : Cases norm_f4c0d6af6ef0_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府应当加强绿色建筑科技研发，积极探索新一代移动通信、物联网、人工智能、建筑机器人等新技术在工程建设领域的应用，推动绿色建造与新技术融合发展。 -/
def norm_f4c0d6af6ef0_38 : Norm := ⟨"县级以上人民政府", "加强绿色建筑科技研发，积极探索新一代移动通信、物联网、人工智能、建筑机器人等新技术在工程建设领域的应用，推动绿色建造与新技术融合发展", .require⟩
theorem cases_f4c0d6af6ef0_38 : Cases norm_f4c0d6af6ef0_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府住房和城乡建设主管部门应当会同有关部门加强对农村建筑节能的指导和服务，编制技术导则或者设计图集，并向社会公布。 -/
def norm_f4c0d6af6ef0_40 : Norm := ⟨"县级以上人民政府住房和城乡建设主管部门", "会同有关部门加强对农村建筑节能的指导和服务，编制技术导则或者设计图集，并向社会公布", .require⟩
theorem cases_f4c0d6af6ef0_40 : Cases norm_f4c0d6af6ef0_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当确定辖区内一定区域创建绿色生态城区，明确试点示范目标，适时推广超低能耗、近零能耗建筑，发展零碳建筑。 -/
def norm_f4c0d6af6ef0_41 : Norm := ⟨"县级以上人民政府", "确定辖区内一定区域创建绿色生态城区，明确试点示范目标，适时推广超低能耗、近零能耗建筑，发展零碳建筑", .require⟩
theorem cases_f4c0d6af6ef0_41 : Cases norm_f4c0d6af6ef0_41 .aligned .opposed := obligation _ _

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
-/
/- 原文节选　第四条　县级以上人民政府应当加强对罚没和扣押财物管理工作的领导。 -/
def norm_f01f6b2c7517_4 : Norm := ⟨"县级以上人民政府", "加强对罚没和扣押财物管理工作的领导", .require⟩
theorem cases_f01f6b2c7517_4 : Cases norm_f01f6b2c7517_4 .aligned .opposed := obligation _ _

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
-/
/- 原文节选　第四条　县级以上人民政府应当将耕地质量保护纳入国民经济和社会发展规划，采取措施保护和提高耕地质量，所需经费在同级财政预算中适当安排。 -/
def norm_aed8d7f8c4bc_4 : Norm := ⟨"县级以上人民政府", "将耕地质量保护纳入国民经济和社会发展规划，采取措施保护和提高耕地质量，所需经费在同级财政预算中适当安排", .require⟩
theorem cases_aed8d7f8c4bc_4 : Cases norm_aed8d7f8c4bc_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当加强耕地质量保护的宣传教育工作，增强全社会的耕地质量保护意识。 -/
def norm_aed8d7f8c4bc_7 : Norm := ⟨"各级人民政府", "加强耕地质量保护的宣传教育工作，增强全社会的耕地质量保护意识", .require⟩
theorem cases_aed8d7f8c4bc_7 : Cases norm_aed8d7f8c4bc_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当加大对新开发、复垦和整理耕地的后续培肥投入，并由农业农村主管部门做好相关的组织指导工作，逐步提高耕地地力并达到质量标准。 -/
def norm_aed8d7f8c4bc_12 : Norm := ⟨"县级以上人民政府", "加大对新开发、复垦和整理耕地的后续培肥投入，并由农业农村主管部门做好相关的组织指导工作，逐步提高耕地地力并达到质量标准", .require⟩
theorem cases_aed8d7f8c4bc_12 : Cases norm_aed8d7f8c4bc_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当组织营造和保护水土保持林、防风固沙林，采取工程、生物和农艺等综合措施治理水土流失、沙碱化的耕地，保护和改善耕地生态环境。 -/
def norm_aed8d7f8c4bc_13 : Norm := ⟨"各级人民政府", "组织营造和保护水土保持林、防风固沙林，采取工程、生物和农艺等综合措施治理水土流失、沙碱化的耕地，保护和改善耕地生态环境", .require⟩
theorem cases_aed8d7f8c4bc_13 : Cases norm_aed8d7f8c4bc_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当制定耕地耕作与养护规划，并组织实施。 -/
def norm_aed8d7f8c4bc_17 : Norm := ⟨"县级以上人民政府", "制定耕地耕作与养护规划，并组织实施", .require⟩
theorem cases_aed8d7f8c4bc_17 : Cases norm_aed8d7f8c4bc_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　省人民政府应当加大对耕地质量保护的科技与教育培训投入，鼓励支持耕地质量保护的基础性、适用性、前沿性科学技术研究。 -/
def norm_aed8d7f8c4bc_23 : Norm := ⟨"省人民政府", "加大对耕地质量保护的科技与教育培训投入，鼓励支持耕地质量保护的基础性、适用性、前沿性科学技术研究", .require⟩
theorem cases_aed8d7f8c4bc_23 : Cases norm_aed8d7f8c4bc_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当支持科研、教育和技术推广单位，组织开展土壤培肥、土壤养分管理、新型农机具和现代耕作制度的研究与示范、推广。 -/
def norm_aed8d7f8c4bc_24 : Norm := ⟨"县级以上人民政府", "支持科研、教育和技术推广单位，组织开展土壤培肥、土壤养分管理、新型农机具和现代耕作制度的研究与示范、推广", .require⟩
theorem cases_aed8d7f8c4bc_24 : Cases norm_aed8d7f8c4bc_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当建立耕地质量保护试验基地和保护示范区，进行耕地质量保护技术的试验、示范和推广。 -/
def norm_aed8d7f8c4bc_25 : Norm := ⟨"县级以上人民政府", "建立耕地质量保护试验基地和保护示范区，进行耕地质量保护技术的试验、示范和推广", .require⟩
theorem cases_aed8d7f8c4bc_25 : Cases norm_aed8d7f8c4bc_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上农业农村主管部门和其他有关部门应当加强对耕地质量保护科学技术的推广和应用，开展先进技术交流，鼓励引进先进的耕地质量保护技术，推进耕地质量科技成果的转化和产业化，加强对农民和其他耕地使用者的教育与技术培训。 -/
def norm_aed8d7f8c4bc_26 : Norm := ⟨"县级以上农业农村主管部门和其他有关部门", "加强对耕地质量保护科学技术的推广和应用，开展先进技术交流，鼓励引进先进的耕地质量保护技术，推进耕地质量科技成果的转化和产业化，加强对农民和其他耕地使用者的教育与技术培训", .require⟩
theorem cases_aed8d7f8c4bc_26 : Cases norm_aed8d7f8c4bc_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　省人民政府应当建立耕地质量监测与评价体系，开展耕地质量监测与评价工作。 -/
def norm_aed8d7f8c4bc_28 : Norm := ⟨"省人民政府", "建立耕地质量监测与评价体系，开展耕地质量监测与评价工作", .require⟩
theorem cases_aed8d7f8c4bc_28 : Cases norm_aed8d7f8c4bc_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府农业农村主管部门应当建立耕地质量长期定位动态监测网络和预警系统，预测预报耕地质量动态变化，并定期向同级人民政府和上级农业农村主管部门提供耕地质量监测和预警报告。 -/
def norm_aed8d7f8c4bc_30 : Norm := ⟨"县级以上人民政府农业农村主管部门", "建立耕地质量长期定位动态监测网络和预警系统，预测预报耕地质量动态变化，并定期向同级人民政府和上级农业农村主管部门提供耕地质量监测和预警报告", .require⟩
theorem cases_aed8d7f8c4bc_30 : Cases norm_aed8d7f8c4bc_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府农业农村主管部门应当建立耕地质量监测点，并设立永久性标志。 -/
def norm_aed8d7f8c4bc_31 : Norm := ⟨"县级以上人民政府农业农村主管部门", "建立耕地质量监测点，并设立永久性标志", .require⟩
theorem cases_aed8d7f8c4bc_31 : Cases norm_aed8d7f8c4bc_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　各级人民政府应当加强耕地质量监督管理，将耕地质量保护工作纳入政府责任目标考核。 -/
def norm_aed8d7f8c4bc_32 : Norm := ⟨"各级人民政府", "加强耕地质量监督管理，将耕地质量保护工作纳入政府责任目标考核", .require⟩
theorem cases_aed8d7f8c4bc_32 : Cases norm_aed8d7f8c4bc_32 .aligned .opposed := obligation _ _

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
-/
/- 原文节选　第八条　学校应当根据各自特点、优势和人才培养需要，主动与具备条件的企业在人才培养、技术创新、就业创业、社会服务、文化传承等方面开展合作。 -/
def norm_0cf2fb8e93ea_8 : Norm := ⟨"学校", "根据各自特点、优势和人才培养需要，主动与具备条件的企业在人才培养、技术创新、就业创业、社会服务、文化传承等方面开展合作", .require⟩
theorem cases_0cf2fb8e93ea_8 : Cases norm_0cf2fb8e93ea_8 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　学校和企业应当按照职业学校学生实习管理规定，为实习学生投保实习责任保险。 -/
def norm_0cf2fb8e93ea_19 : Norm := ⟨"学校和企业", "按照职业学校学生实习管理规定，为实习学生投保实习责任保险", .require⟩
theorem cases_0cf2fb8e93ea_19 : Cases norm_0cf2fb8e93ea_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当采取措施，按照国家法律法规和有关规定落实各项优惠政策，并通过政府和社会资本合作、购买服务等形式扶持和保障校企合作。 -/
def norm_0cf2fb8e93ea_22 : Norm := ⟨"县级以上人民政府", "采取措施，按照国家法律法规和有关规定落实各项优惠政策，并通过政府和社会资本合作、购买服务等形式扶持和保障校企合作", .require⟩
theorem cases_0cf2fb8e93ea_22 : Cases norm_0cf2fb8e93ea_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当加强与学校办学规模和校企合作培养要求相适应的财政投入，动态调整职业教育生均拨款标准和生均公用经费拨款标准。 -/
def norm_0cf2fb8e93ea_23 : Norm := ⟨"县级以上人民政府", "加强与学校办学规模和校企合作培养要求相适应的财政投入，动态调整职业教育生均拨款标准和生均公用经费拨款标准", .require⟩
theorem cases_0cf2fb8e93ea_23 : Cases norm_0cf2fb8e93ea_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府及其有关部门应当主动向社会公开涉及促进校企合作的相关措施、优惠政策、办事指南，并按照简政放权、放管结合、优化服务的要求提高办理相关手续的效率。 -/
def norm_0cf2fb8e93ea_25 : Norm := ⟨"县级以上人民政府及其有关部门", "主动向社会公开涉及促进校企合作的相关措施、优惠政策、办事指南，并按照简政放权、放管结合、优化服务的要求提高办理相关手续的效率", .require⟩
theorem cases_0cf2fb8e93ea_25 : Cases norm_0cf2fb8e93ea_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当建立校企合作项目督导评估制度，对在校企合作中做出突出贡献的集体和个人，按照国家和省有关规定给予表彰和奖励。 -/
def norm_0cf2fb8e93ea_29 : Norm := ⟨"县级以上人民政府", "建立校企合作项目督导评估制度，对在校企合作中做出突出贡献的集体和个人，按照国家和省有关规定给予表彰和奖励", .require⟩
theorem cases_0cf2fb8e93ea_29 : Cases norm_0cf2fb8e93ea_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　行业组织应当积极指导、协助学校和企业建立校企合作通道，与学校合作承担行业培训，参与本行业人才需求预测、人才培养标准制定、专业设置与课程开发、教育教学指导、人才培养质量评价、企业员工培训、校企合作对接与绩效评价、就业状况信息发布等工作。 -/
def norm_0cf2fb8e93ea_33 : Norm := ⟨"行业组织", "积极指导、协助学校和企业建立校企合作通道，与学校合作承担行业培训，参与本行业人才需求预测、人才培养标准制定、专业设置与课程开发、教育教学指导、人才培养质量评价、企业员工培训、校企合作对接与绩效评价、就业状况信息发布等工作", .require⟩
theorem cases_0cf2fb8e93ea_33 : Cases norm_0cf2fb8e93ea_33 .aligned .opposed := obligation _ _

/- 《吉林省肉牛种业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975ddc64ae02b1
-/
/- 原文节选　第四条　县级以上人民政府应当根据全省肉牛产业发展规划，坚持科技创新引领，加强肉牛遗传资源保护利用和优良品种培育，完善良种繁育体系，发挥资源、科研优势和种业企业主体作用，建设现代肉牛种业。 -/
def norm_e6a6128832ef_4 : Norm := ⟨"县级以上人民政府", "根据全省肉牛产业发展规划，坚持科技创新引领，加强肉牛遗传资源保护利用和优良品种培育，完善良种繁育体系，发挥资源、科研优势和种业企业主体作用，建设现代肉牛种业", .require⟩
theorem cases_e6a6128832ef_4 : Cases norm_e6a6128832ef_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当采取措施，加强肉牛遗传资源保护，将肉牛遗传资源保护经费列入预算。 -/
def norm_e6a6128832ef_5 : Norm := ⟨"县级以上人民政府", "采取措施，加强肉牛遗传资源保护，将肉牛遗传资源保护经费列入预算", .require⟩
theorem cases_e6a6128832ef_5 : Cases norm_e6a6128832ef_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省畜牧兽医技术推广机构应当组织开展种牛质量监测、优良个体登记，向社会推荐优良种牛。 -/
def norm_e6a6128832ef_7 : Norm := ⟨"省畜牧兽医技术推广机构", "组织开展种牛质量监测、优良个体登记，向社会推荐优良种牛", .require⟩
theorem cases_e6a6128832ef_7 : Cases norm_e6a6128832ef_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上畜牧兽医技术推广机构应当对种牛及其遗传材料质量进行抽样检测，并将检测结果报本级畜牧兽医主管部门和上级畜牧兽医技术推广机构。 -/
def norm_e6a6128832ef_14 : Norm := ⟨"县级以上畜牧兽医技术推广机构", "对种牛及其遗传材料质量进行抽样检测，并将检测结果报本级畜牧兽医主管部门和上级畜牧兽医技术推广机构", .require⟩
theorem cases_e6a6128832ef_14 : Cases norm_e6a6128832ef_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府畜牧兽医主管部门应当充分利用大数据平台，建立信息可追溯体系，保证种牛及其遗传材料全程可追溯。 -/
def norm_e6a6128832ef_15 : Norm := ⟨"县级以上人民政府畜牧兽医主管部门", "充分利用大数据平台，建立信息可追溯体系，保证种牛及其遗传材料全程可追溯", .require⟩
theorem cases_e6a6128832ef_15 : Cases norm_e6a6128832ef_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当建立以政策资金为引导、企业投入为主、金融和社会资本参与的多元化投融资机制，保障肉牛良种繁育体系建设需求。 -/
def norm_e6a6128832ef_17 : Norm := ⟨"县级以上人民政府", "建立以政策资金为引导、企业投入为主、金融和社会资本参与的多元化投融资机制，保障肉牛良种繁育体系建设需求", .require⟩
theorem cases_e6a6128832ef_17 : Cases norm_e6a6128832ef_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当依据本级国土空间规划，保障肉牛种业发展用地。 -/
def norm_e6a6128832ef_18 : Norm := ⟨"各级人民政府", "依据本级国土空间规划，保障肉牛种业发展用地", .require⟩
theorem cases_e6a6128832ef_18 : Cases norm_e6a6128832ef_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府畜牧兽医主管部门应当加强人工授精服务队伍建设，对从事人工授精服务的人员开展培训。 -/
def norm_e6a6128832ef_19 : Norm := ⟨"县级以上人民政府畜牧兽医主管部门", "加强人工授精服务队伍建设，对从事人工授精服务的人员开展培训", .require⟩
theorem cases_e6a6128832ef_19 : Cases norm_e6a6128832ef_19 .aligned .opposed := obligation _ _

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
-/
/- 原文节选　第五条　县级以上人民政府应当加强对自然保护区工作的领导，采取积极措施保证自然保护区的保护和管理工作正常进行。 -/
def norm_28637dc7c46c_5 : Norm := ⟨"县级以上人民政府", "加强对自然保护区工作的领导，采取积极措施保证自然保护区的保护和管理工作正常进行", .require⟩
theorem cases_28637dc7c46c_5 : Cases norm_28637dc7c46c_5 .aligned .opposed := obligation _ _

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
-/
/- 原文节选　第四条　任何单位和个人不得歧视艾滋病病毒感染者、艾滋病病人及其家属。 -/
def norm_5bf8b144e547_4 : Norm := ⟨"任何单位和个人", "歧视艾滋病病毒感染者、艾滋病病人及其家属", .forbid⟩
theorem cases_5bf8b144e547_4 : Cases norm_5bf8b144e547_4 .opposed .aligned := prohibition _ _

/- 原文节选　第六条　各级人民政府及其有关部门应当组织开展艾滋病防治以及关怀和不歧视艾滋病病毒感染者、艾滋病病人及其家属的宣传教育，提倡健康文明的生活方式，营造良好的艾滋病防治社会环境。 -/
def norm_5bf8b144e547_6 : Norm := ⟨"各级人民政府及其有关部门", "组织开展艾滋病防治以及关怀和不歧视艾滋病病毒感染者、艾滋病病人及其家属的宣传教育，提倡健康文明的生活方式，营造良好的艾滋病防治社会环境", .require⟩
theorem cases_5bf8b144e547_6 : Cases norm_5bf8b144e547_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府卫生主管部门应当加强艾滋病防治的宣传教育工作，为有关部门、组织和个人开展艾滋病防治宣传教育提供业务指导和技术支持。 -/
def norm_5bf8b144e547_7 : Norm := ⟨"县级以上人民政府卫生主管部门", "加强艾滋病防治的宣传教育工作，为有关部门、组织和个人开展艾滋病防治宣传教育提供业务指导和技术支持", .require⟩
theorem cases_5bf8b144e547_7 : Cases norm_5bf8b144e547_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府教育主管部门应当指导、督促高等院校、中等职业学校和普通中学将艾滋病防治知识纳入有关课程，组织学生学习艾滋病防治知识，开展有关艾滋病防治课外教育活动。 -/
def norm_5bf8b144e547_10 : Norm := ⟨"县级以上人民政府教育主管部门", "指导、督促高等院校、中等职业学校和普通中学将艾滋病防治知识纳入有关课程，组织学生学习艾滋病防治知识，开展有关艾滋病防治课外教育活动", .require⟩
theorem cases_5bf8b144e547_10 : Cases norm_5bf8b144e547_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府住房和城乡建设等主管部门以及职业介绍服务机构应当将艾滋病防治知识纳入务工人员培训教育内容。 -/
def norm_5bf8b144e547_12 : Norm := ⟨"县级以上人民政府住房和城乡建设等主管部门以及职业介绍服务机构", "将艾滋病防治知识纳入务工人员培训教育内容", .require⟩
theorem cases_5bf8b144e547_12 : Cases norm_5bf8b144e547_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府卫生主管部门应当运用大数据技术建立健全艾滋病监测网络，制定本行政区域的艾滋病监测计划和工作方案，组织开展艾滋病监测和专题调查。 -/
def norm_5bf8b144e547_18 : Norm := ⟨"县级以上人民政府卫生主管部门", "运用大数据技术建立健全艾滋病监测网络，制定本行政区域的艾滋病监测计划和工作方案，组织开展艾滋病监测和专题调查", .require⟩
theorem cases_5bf8b144e547_18 : Cases norm_5bf8b144e547_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当建立艾滋病防治工作与禁毒工作的协调机制，组织有关部门落实针对吸毒人群的艾滋病防治措施。 -/
def norm_5bf8b144e547_22 : Norm := ⟨"县级以上人民政府", "建立艾滋病防治工作与禁毒工作的协调机制，组织有关部门落实针对吸毒人群的艾滋病防治措施", .require⟩
theorem cases_5bf8b144e547_22 : Cases norm_5bf8b144e547_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　医疗卫生机构应当按照属地管理的原则，对艾滋病病毒感染者和艾滋病病人进行医学随访。 -/
def norm_5bf8b144e547_29 : Norm := ⟨"医疗卫生机构", "按照属地管理的原则，对艾滋病病毒感染者和艾滋病病人进行医学随访", .require⟩
theorem cases_5bf8b144e547_29 : Cases norm_5bf8b144e547_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府卫生主管部门应当指定具备条件的医疗卫生机构作为艾滋病抗病毒治疗临床指导和诊治的定点机构。 -/
def norm_5bf8b144e547_34 : Norm := ⟨"县级以上人民政府卫生主管部门", "指定具备条件的医疗卫生机构作为艾滋病抗病毒治疗临床指导和诊治的定点机构", .require⟩
theorem cases_5bf8b144e547_34 : Cases norm_5bf8b144e547_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　任何医疗卫生机构不得因就诊的病人是艾滋病病毒感染者或者艾滋病病人，推诿或者拒绝对其他疾病的治疗。 -/
def norm_5bf8b144e547_35 : Norm := ⟨"任何医疗卫生机构", "因就诊的病人是艾滋病病毒感染者或者艾滋病病人，推诿或者拒绝对其他疾病的治疗", .forbid⟩
theorem cases_5bf8b144e547_35 : Cases norm_5bf8b144e547_35 .opposed .aligned := prohibition _ _

/- 原文节选　第三十八条　医疗卫生机构应当按照国家卫生主管部门制定的预防艾滋病母婴传播技术指导方案的规定，对孕产妇提供艾滋病防治咨询和检测，对感染艾滋病病毒的孕产妇及其婴儿，提供预防艾滋病母婴传播的咨询、产前指导、阻断、治疗、产后访视、婴儿随访和检测等服务。 -/
def norm_5bf8b144e547_38 : Norm := ⟨"医疗卫生机构", "按照国家卫生主管部门制定的预防艾滋病母婴传播技术指导方案的规定，对孕产妇提供艾滋病防治咨询和检测，对感染艾滋病病毒的孕产妇及其婴儿，提供预防艾滋病母婴传播的咨询、产前指导、阻断、治疗、产后访视、婴儿随访和检测等服务", .require⟩
theorem cases_5bf8b144e547_38 : Cases norm_5bf8b144e547_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当将艾滋病防治经费列入本级财政预算，保障艾滋病预防、控制、监督工作所需经费。 -/
def norm_5bf8b144e547_41 : Norm := ⟨"县级以上人民政府", "将艾滋病防治经费列入本级财政预算，保障艾滋病预防、控制、监督工作所需经费", .require⟩
theorem cases_5bf8b144e547_41 : Cases norm_5bf8b144e547_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府应当根据艾滋病防治工作需要和艾滋病流行趋势，储备抗艾滋病病毒治疗药品、检测试剂和其他相关物资。 -/
def norm_5bf8b144e547_43 : Norm := ⟨"县级以上人民政府", "根据艾滋病防治工作需要和艾滋病流行趋势，储备抗艾滋病病毒治疗药品、检测试剂和其他相关物资", .require⟩
theorem cases_5bf8b144e547_43 : Cases norm_5bf8b144e547_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府应当制定扶持措施，对有关组织和个人开展艾滋病防治活动提供必要的资金支持和便利条件。 -/
def norm_5bf8b144e547_44 : Norm := ⟨"县级以上人民政府", "制定扶持措施，对有关组织和个人开展艾滋病防治活动提供必要的资金支持和便利条件", .require⟩
theorem cases_5bf8b144e547_44 : Cases norm_5bf8b144e547_44 .aligned .opposed := obligation _ _

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
-/
/- 原文节选　第五条　各级人民政府应当将节约用水工作纳入国民经济与社会发展规划和年度计划，采取综合措施，实行目标管理，建立政府推动、市场引导、公众参与的节约用水运行机制，推进节水型社会建设。 -/
def norm_79cf5b887d7a_5 : Norm := ⟨"各级人民政府", "将节约用水工作纳入国民经济与社会发展规划和年度计划，采取综合措施，实行目标管理，建立政府推动、市场引导、公众参与的节约用水运行机制，推进节水型社会建设", .require⟩
theorem cases_79cf5b887d7a_5 : Cases norm_79cf5b887d7a_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当限制高耗水项目建设，发展节水型工业、农业和服务业，创建节水型城市，建设节水型社会。 -/
def norm_79cf5b887d7a_7 : Norm := ⟨"县级以上人民政府", "限制高耗水项目建设，发展节水型工业、农业和服务业，创建节水型城市，建设节水型社会", .require⟩
theorem cases_79cf5b887d7a_7 : Cases norm_79cf5b887d7a_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当加强节约用水科学技术研究和技术推广体系建设，培育和发展节水产业。 -/
def norm_79cf5b887d7a_8 : Norm := ⟨"县级以上人民政府", "加强节约用水科学技术研究和技术推广体系建设，培育和发展节水产业", .require⟩
theorem cases_79cf5b887d7a_8 : Cases norm_79cf5b887d7a_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当加强节约用水宣传教育工作，普及节约用水知识，增强全民节约用水意识。 -/
def norm_79cf5b887d7a_10 : Norm := ⟨"各级人民政府", "加强节约用水宣传教育工作，普及节约用水知识，增强全民节约用水意识", .require⟩
theorem cases_79cf5b887d7a_10 : Cases norm_79cf5b887d7a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当对节约用水工作中成绩显著的单位和个人，给予表彰奖励。 -/
def norm_79cf5b887d7a_11 : Norm := ⟨"县级以上人民政府", "对节约用水工作中成绩显著的单位和个人，给予表彰奖励", .require⟩
theorem cases_79cf5b887d7a_11 : Cases norm_79cf5b887d7a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省人民政府有关行业主管部门应当制定本行政区域内行业用水定额，报同级水主管部门和质量技术监督主管部门审核同意后，由省人民政府公布，并报国务院水主管部门和国务院质量技术监督检验检疫主管部门备案。 -/
def norm_79cf5b887d7a_13 : Norm := ⟨"省人民政府有关行业主管部门", "制定本行政区域内行业用水定额，报同级水主管部门和质量技术监督主管部门审核同意后，由省人民政府公布，并报国务院水主管部门和国务院质量技术监督检验检疫主管部门备案", .require⟩
theorem cases_79cf5b887d7a_13 : Cases norm_79cf5b887d7a_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府节约用水主管部门应当根据当地水资源状况和经济社会发展情况对水的需求，会同有关主管部门组织编制本行政区域节约用水规划，报同级人民政府批准后组织实施。 -/
def norm_79cf5b887d7a_21 : Norm := ⟨"县级以上人民政府节约用水主管部门", "根据当地水资源状况和经济社会发展情况对水的需求，会同有关主管部门组织编制本行政区域节约用水规划，报同级人民政府批准后组织实施", .require⟩
theorem cases_79cf5b887d7a_21 : Cases norm_79cf5b887d7a_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当加强农业节水基础设施建设，对农业蓄水、输水工程采取必要的防渗措施，加快灌区配套工程建设，提高农业用水效率。 -/
def norm_79cf5b887d7a_24 : Norm := ⟨"县级以上人民政府", "加强农业节水基础设施建设，对农业蓄水、输水工程采取必要的防渗措施，加快灌区配套工程建设，提高农业用水效率", .require⟩
theorem cases_79cf5b887d7a_24 : Cases norm_79cf5b887d7a_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当根据水资源状况，调整农业种植结构，合理确定灌溉制度和灌溉规模，限制漫灌等粗放型用水，发展节水型农业。 -/
def norm_79cf5b887d7a_25 : Norm := ⟨"县级以上人民政府", "根据水资源状况，调整农业种植结构，合理确定灌溉制度和灌溉规模，限制漫灌等粗放型用水，发展节水型农业", .require⟩
theorem cases_79cf5b887d7a_25 : Cases norm_79cf5b887d7a_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当鼓励和支持节水灌溉技术、节水灌溉方式的研究，推广先进的节水技术，因地制宜地应用管道输水、喷灌、滴灌、微灌等节水灌溉方式，采取渠道防渗、农艺、农机、生物等措施，促进农业节水。 -/
def norm_79cf5b887d7a_26 : Norm := ⟨"县级以上人民政府", "鼓励和支持节水灌溉技术、节水灌溉方式的研究，推广先进的节水技术，因地制宜地应用管道输水、喷灌、滴灌、微灌等节水灌溉方式，采取渠道防渗、农艺、农机、生物等措施，促进农业节水", .require⟩
theorem cases_79cf5b887d7a_26 : Cases norm_79cf5b887d7a_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　工业企业应当采取分质用水、一水多用、循环利用等措施，减少用水量和废水排放量，提高水的重复利用率，提高废水资源化水平。 -/
def norm_79cf5b887d7a_28 : Norm := ⟨"工业企业", "采取分质用水、一水多用、循环利用等措施，减少用水量和废水排放量，提高水的重复利用率，提高废水资源化水平", .require⟩
theorem cases_79cf5b887d7a_28 : Cases norm_79cf5b887d7a_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当加强城市计划用水、节约用水的管理工作，逐步改造城市供水老旧管网，降低管网漏失率，推广节水器具使用，创建节水型城市。 -/
def norm_79cf5b887d7a_33 : Norm := ⟨"县级以上人民政府", "加强城市计划用水、节约用水的管理工作，逐步改造城市供水老旧管网，降低管网漏失率，推广节水器具使用，创建节水型城市", .require⟩
theorem cases_79cf5b887d7a_33 : Cases norm_79cf5b887d7a_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当加强城市污水处理设施建设并保证其正常运行。 -/
def norm_79cf5b887d7a_35 : Norm := ⟨"县级以上人民政府", "加强城市污水处理设施建设并保证其正常运行", .require⟩
theorem cases_79cf5b887d7a_35 : Cases norm_79cf5b887d7a_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府应当建立健全节约用水投入机制。 -/
def norm_79cf5b887d7a_39 : Norm := ⟨"县级以上人民政府", "建立健全节约用水投入机制", .require⟩
theorem cases_79cf5b887d7a_39 : Cases norm_79cf5b887d7a_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当逐步增加节水资金的投入，支持节水制度、节水科研、节水宣传培训以及节水配套设施的建设。 -/
def norm_79cf5b887d7a_41 : Norm := ⟨"县级以上人民政府", "逐步增加节水资金的投入，支持节水制度、节水科研、节水宣传培训以及节水配套设施的建设", .require⟩
theorem cases_79cf5b887d7a_41 : Cases norm_79cf5b887d7a_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府应当建立健全激励节约用水的水价机制，根据当地水资源状况和经济发展水平，实行分类定价、两部制水价等，推动全社会节约用水。 -/
def norm_79cf5b887d7a_42 : Norm := ⟨"县级以上人民政府", "建立健全激励节约用水的水价机制，根据当地水资源状况和经济发展水平，实行分类定价、两部制水价等，推动全社会节约用水", .require⟩
theorem cases_79cf5b887d7a_42 : Cases norm_79cf5b887d7a_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府应当将农业、工业、城镇生产生活节水及非常规水的利用、节水产品研发、节水新技术推广应用等创新项目纳入本地科技发展规划，建立健全节水科技推广服务体系，促进节水科技成果转化。 -/
def norm_79cf5b887d7a_43 : Norm := ⟨"县级以上人民政府", "将农业、工业、城镇生产生活节水及非常规水的利用、节水产品研发、节水新技术推广应用等创新项目纳入本地科技发展规划，建立健全节水科技推广服务体系，促进节水科技成果转化", .require⟩
theorem cases_79cf5b887d7a_43 : Cases norm_79cf5b887d7a_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　各级人民政府应当加强节约用水监督管理，建立健全节约用水监督检查机制。 -/
def norm_79cf5b887d7a_45 : Norm := ⟨"各级人民政府", "加强节约用水监督管理，建立健全节约用水监督检查机制", .require⟩
theorem cases_79cf5b887d7a_45 : Cases norm_79cf5b887d7a_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府应当加强节约用水管理队伍建设，配备专业技术人员和必要的装备，保障工作经费，健全各项管理制度，落实工作责任制。 -/
def norm_79cf5b887d7a_48 : Norm := ⟨"县级以上人民政府", "加强节约用水管理队伍建设，配备专业技术人员和必要的装备，保障工作经费，健全各项管理制度，落实工作责任制", .require⟩
theorem cases_79cf5b887d7a_48 : Cases norm_79cf5b887d7a_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　各级人民政府应当将节约用水工作纳入政府工作目标责任制，对重要节水指标和重点建设任务，逐级逐部门落实工作责任，实行节水绩效考核制度，建立健全部门联动协调机制。 -/
def norm_79cf5b887d7a_49 : Norm := ⟨"各级人民政府", "将节约用水工作纳入政府工作目标责任制，对重要节水指标和重点建设任务，逐级逐部门落实工作责任，实行节水绩效考核制度，建立健全部门联动协调机制", .require⟩
theorem cases_79cf5b887d7a_49 : Cases norm_79cf5b887d7a_49 .aligned .opposed := obligation _ _

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
-/
/- 原文节选　第五条　县级以上人民政府应当将节能工作纳入国民经济和社会发展规划、年度计划，并组织编制和实施节能中长期专项规划、年度节能计划。 -/
def norm_208942c30fe6_5 : Norm := ⟨"县级以上人民政府", "将节能工作纳入国民经济和社会发展规划、年度计划，并组织编制和实施节能中长期专项规划、年度节能计划", .require⟩
theorem cases_208942c30fe6_5 : Cases norm_208942c30fe6_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当安排节能资金，用以支持节能技术研究开发、节能技术和产品的示范应用与推广、重点节能工程的实施、节能宣传培训和信息服务等活动。 -/
def norm_208942c30fe6_6 : Norm := ⟨"县级以上人民政府", "安排节能资金，用以支持节能技术研究开发、节能技术和产品的示范应用与推广、重点节能工程的实施、节能宣传培训和信息服务等活动", .require⟩
theorem cases_208942c30fe6_6 : Cases norm_208942c30fe6_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当开发和利用风能、太阳能、生物质能等可再生能源。 -/
def norm_208942c30fe6_7 : Norm := ⟨"县级以上人民政府", "开发和利用风能、太阳能、生物质能等可再生能源", .require⟩
theorem cases_208942c30fe6_7 : Cases norm_208942c30fe6_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府发展改革部门应当会同有关部门，开展节能宣传和教育，普及节能科学知识，增强全民的节能意识，提倡节约型的消费方式。 -/
def norm_208942c30fe6_8 : Norm := ⟨"县级以上人民政府发展改革部门", "会同有关部门，开展节能宣传和教育，普及节能科学知识，增强全民的节能意识，提倡节约型的消费方式", .require⟩
theorem cases_208942c30fe6_8 : Cases norm_208942c30fe6_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府负责节能工作的各有关部门应当按照职责加强节能法律、法规和节能标准执行情况的监督检查，依法查处违法用能行为。 -/
def norm_208942c30fe6_11 : Norm := ⟨"县级以上人民政府负责节能工作的各有关部门", "按照职责加强节能法律、法规和节能标准执行情况的监督检查，依法查处违法用能行为", .require⟩
theorem cases_208942c30fe6_11 : Cases norm_208942c30fe6_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府发展改革部门应当按照国家规定对固定资产投资项目进行节能审查。 -/
def norm_208942c30fe6_12 : Norm := ⟨"县级以上人民政府发展改革部门", "按照国家规定对固定资产投资项目进行节能审查", .require⟩
theorem cases_208942c30fe6_12 : Cases norm_208942c30fe6_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省标准化主管部门应当会同有关部门，组织有关行业或者专业机构、专业标准化技术委员会制定尚无国家标准和行业标准的强制性用能产品、设备的能源效率标准和高耗能产品能耗限额标准，建立健全节能标准体系。 -/
def norm_208942c30fe6_13 : Norm := ⟨"省标准化主管部门", "会同有关部门，组织有关行业或者专业机构、专业标准化技术委员会制定尚无国家标准和行业标准的强制性用能产品、设备的能源效率标准和高耗能产品能耗限额标准，建立健全节能标准体系", .require⟩
theorem cases_208942c30fe6_13 : Cases norm_208942c30fe6_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府负责节能工作的部门应当鼓励用能产品的生产者、销售者通过节能认证取得节能产品认证证书，使用节能产品认证标志。 -/
def norm_208942c30fe6_15 : Norm := ⟨"县级以上人民政府负责节能工作的部门", "鼓励用能产品的生产者、销售者通过节能认证取得节能产品认证证书，使用节能产品认证标志", .require⟩
theorem cases_208942c30fe6_15 : Cases norm_208942c30fe6_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府负责节能工作的部门应当支持节能服务机构开展节能咨询、设计、评估、检测、审计、认证等服务。 -/
def norm_208942c30fe6_16 : Norm := ⟨"县级以上人民政府负责节能工作的部门", "支持节能服务机构开展节能咨询、设计、评估、检测、审计、认证等服务", .require⟩
theorem cases_208942c30fe6_16 : Cases norm_208942c30fe6_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府工业和信息化主管部门应当会同同级发展改革部门推动电力、钢铁、有色金属、建材、石化、化工、煤炭等高耗能行业的技术改造。 -/
def norm_208942c30fe6_18 : Norm := ⟨"县级以上人民政府工业和信息化主管部门", "会同同级发展改革部门推动电力、钢铁、有色金属、建材、石化、化工、煤炭等高耗能行业的技术改造", .require⟩
theorem cases_208942c30fe6_18 : Cases norm_208942c30fe6_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府工业和信息化主管部门应当鼓励工业企业采用高效节能电动机、锅炉、泵类等设备，采用热电联产、余热余压利用以及先进的用能监测和控制等技术，促进工业领域节能。 -/
def norm_208942c30fe6_19 : Norm := ⟨"县级以上人民政府工业和信息化主管部门", "鼓励工业企业采用高效节能电动机、锅炉、泵类等设备，采用热电联产、余热余压利用以及先进的用能监测和控制等技术，促进工业领域节能", .require⟩
theorem cases_208942c30fe6_19 : Cases norm_208942c30fe6_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　电网企业应当优先安排清洁、高效和符合规定的热电联产、利用余热余压发电的机组以及其他符合资源综合利用规定的发电机组与电网并网运行。 -/
def norm_208942c30fe6_20 : Norm := ⟨"电网企业", "优先安排清洁、高效和符合规定的热电联产、利用余热余压发电的机组以及其他符合资源综合利用规定的发电机组与电网并网运行", .require⟩
theorem cases_208942c30fe6_20 : Cases norm_208942c30fe6_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府发展改革部门应当会同同级住房和城乡建设主管部门确定本行政区域内公共建筑重点用电单位及其年度用电限额。 -/
def norm_208942c30fe6_27 : Norm := ⟨"县级以上人民政府发展改革部门", "会同同级住房和城乡建设主管部门确定本行政区域内公共建筑重点用电单位及其年度用电限额", .require⟩
theorem cases_208942c30fe6_27 : Cases norm_208942c30fe6_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当优先发展公共交通，推进综合交通运输体系建设。 -/
def norm_208942c30fe6_28 : Norm := ⟨"县级以上人民政府", "优先发展公共交通，推进综合交通运输体系建设", .require⟩
theorem cases_208942c30fe6_28 : Cases norm_208942c30fe6_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府应当鼓励开发、生产、使用节能型汽车、摩托车、铁路机车车辆、船舶和其他交通运输工具，实行老旧交通运输工具的报废、更新制度。 -/
def norm_208942c30fe6_29 : Norm := ⟨"各级人民政府", "鼓励开发、生产、使用节能型汽车、摩托车、铁路机车车辆、船舶和其他交通运输工具，实行老旧交通运输工具的报废、更新制度", .require⟩
theorem cases_208942c30fe6_29 : Cases norm_208942c30fe6_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当鼓励和扶持现代物流业的发展，引导传统道路运输经营者利用现代信息技术向现代物流业转变，降低空驶率，提高能源利用效率。 -/
def norm_208942c30fe6_30 : Norm := ⟨"各级人民政府", "鼓励和扶持现代物流业的发展，引导传统道路运输经营者利用现代信息技术向现代物流业转变，降低空驶率，提高能源利用效率", .require⟩
theorem cases_208942c30fe6_30 : Cases norm_208942c30fe6_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当按照统筹规划、因地制宜、多能互补、综合利用、节约资源、保护环境的原则，加强农业和农村节能工作，增加对农业和农村节能技术和节能产品推广应用的资金投入。 -/
def norm_208942c30fe6_33 : Norm := ⟨"县级以上人民政府", "按照统筹规划、因地制宜、多能互补、综合利用、节约资源、保护环境的原则，加强农业和农村节能工作，增加对农业和农村节能技术和节能产品推广应用的资金投入", .require⟩
theorem cases_208942c30fe6_33 : Cases norm_208942c30fe6_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当推广农村沼气、大中型养殖场沼气等可再生能源利用技术。 -/
def norm_208942c30fe6_34 : Norm := ⟨"县级以上人民政府", "推广农村沼气、大中型养殖场沼气等可再生能源利用技术", .require⟩
theorem cases_208942c30fe6_34 : Cases norm_208942c30fe6_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府农业主管部门应当推广农村省柴节煤灶、节能炕和节能炉等农村节能技术;鼓励、支持发展日光节能温室、太阳能保温畜禽舍等节能技术的推广应用，降低农业生产能耗。 -/
def norm_208942c30fe6_36 : Norm := ⟨"县级以上人民政府农业主管部门", "推广农村省柴节煤灶、节能炕和节能炉等农村节能技术;鼓励、支持发展日光节能温室、太阳能保温畜禽舍等节能技术的推广应用，降低农业生产能耗", .require⟩
theorem cases_208942c30fe6_36 : Cases norm_208942c30fe6_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府农业主管部门应当鼓励和引导农民使用高效节能农业机械产品，加强对农户、农业机械作业服务组织和社会其他组织使用农业机械的优化配置、养护维修、检测等事项的指导和服务。 -/
def norm_208942c30fe6_37 : Norm := ⟨"县级以上人民政府农业主管部门", "鼓励和引导农民使用高效节能农业机械产品，加强对农户、农业机械作业服务组织和社会其他组织使用农业机械的优化配置、养护维修、检测等事项的指导和服务", .require⟩
theorem cases_208942c30fe6_37 : Cases norm_208942c30fe6_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　公共机构应当按照规定委托具备资质的审计机构进行能源审计，对本单位用能系统、设备的运行及使用情况进行技术和经济性评价，根据审计结果采取提高能源利用效率的措施。 -/
def norm_208942c30fe6_41 : Norm := ⟨"公共机构", "按照规定委托具备资质的审计机构进行能源审计，对本单位用能系统、设备的运行及使用情况进行技术和经济性评价，根据审计结果采取提高能源利用效率的措施", .require⟩
theorem cases_208942c30fe6_41 : Cases norm_208942c30fe6_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府管理机关事务的机构应当制定本级公共机构节能绩效考核评价办法，每年定期对公共机构节能任务和节能目标完成情况进行监督检查和绩效考核评价，并通报考核结果。 -/
def norm_208942c30fe6_42 : Norm := ⟨"县级以上人民政府管理机关事务的机构", "制定本级公共机构节能绩效考核评价办法，每年定期对公共机构节能任务和节能目标完成情况进行监督检查和绩效考核评价，并通报考核结果", .require⟩
theorem cases_208942c30fe6_42 : Cases norm_208942c30fe6_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　重点用能单位应当建立能源管理体系，制定本单位的节能计划和实施措施，主动采用先进节能管理方法与技术，实施能源利用全过程优化管理。 -/
def norm_208942c30fe6_44 : Norm := ⟨"重点用能单位", "建立能源管理体系，制定本单位的节能计划和实施措施，主动采用先进节能管理方法与技术，实施能源利用全过程优化管理", .require⟩
theorem cases_208942c30fe6_44 : Cases norm_208942c30fe6_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　重点用能单位应当每年向同级发展改革部门如实报送上一年度的能源利用状况报告。 -/
def norm_208942c30fe6_45 : Norm := ⟨"重点用能单位", "每年向同级发展改革部门如实报送上一年度的能源利用状况报告", .require⟩
theorem cases_208942c30fe6_45 : Cases norm_208942c30fe6_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　发展改革部门应当对重点用能单位报送的能源利用状况报告进行审查。 -/
def norm_208942c30fe6_46 : Norm := ⟨"发展改革部门", "对重点用能单位报送的能源利用状况报告进行审查", .require⟩
theorem cases_208942c30fe6_46 : Cases norm_208942c30fe6_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　重点用能单位应当设立能源管理岗位，负责本单位的能源管理工作。 -/
def norm_208942c30fe6_47 : Norm := ⟨"重点用能单位", "设立能源管理岗位，负责本单位的能源管理工作", .require⟩
theorem cases_208942c30fe6_47 : Cases norm_208942c30fe6_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　重点用能单位应当建立健全本单位节能运行管理制度和用能系统操作规程，加强用能系统设备运行调节、维护保养、巡视检查，保证用能系统的运行符合国家及地方相关标准。 -/
def norm_208942c30fe6_48 : Norm := ⟨"重点用能单位", "建立健全本单位节能运行管理制度和用能系统操作规程，加强用能系统设备运行调节、维护保养、巡视检查，保证用能系统的运行符合国家及地方相关标准", .require⟩
theorem cases_208942c30fe6_48 : Cases norm_208942c30fe6_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　重点用能单位应当加强能源计量管理，按照国家规定分类分级配备和使用经依法检定合格的能源计量器具。 -/
def norm_208942c30fe6_49 : Norm := ⟨"重点用能单位", "加强能源计量管理，按照国家规定分类分级配备和使用经依法检定合格的能源计量器具", .require⟩
theorem cases_208942c30fe6_49 : Cases norm_208942c30fe6_49 .aligned .opposed := obligation _ _

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
-/
/- 原文节选　第七条　各级人民政府应当加强草原生态保护、建设和利用的宣传教育，通过报刊、广播、电视、互联网等多种形式广泛宣传草原法律法规和科技知识，树立山水林田湖草沙整体生态系统治理观念和绿水青山就是金山银山的发展理念，营造全社会关心支持参与草原保护建设的良好氛围。 -/
def norm_85509be71e2d_7 : Norm := ⟨"各级人民政府", "加强草原生态保护、建设和利用的宣传教育，通过报刊、广播、电视、互联网等多种形式广泛宣传草原法律法规和科技知识，树立山水林田湖草沙整体生态系统治理观念和绿水青山就是金山银山的发展理念，营造全社会关心支持参与草原保护建设的良好氛围", .require⟩
theorem cases_85509be71e2d_7 : Cases norm_85509be71e2d_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民政府草原主管部门应当会同有关部门，依据国土空间总体规划、国家草原保护、建设、利用规划，编制全省草原保护、建设、利用规划，报省人民政府批准后实施。 -/
def norm_85509be71e2d_9 : Norm := ⟨"省人民政府草原主管部门", "会同有关部门，依据国土空间总体规划、国家草原保护、建设、利用规划，编制全省草原保护、建设、利用规划，报省人民政府批准后实施", .require⟩
theorem cases_85509be71e2d_9 : Cases norm_85509be71e2d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府应当建立草原保护发展目标责任制，对县级以上人民政府草原保护、建设、利用情况进行考核。 -/
def norm_85509be71e2d_11 : Norm := ⟨"省人民政府", "建立草原保护发展目标责任制，对县级以上人民政府草原保护、建设、利用情况进行考核", .require⟩
theorem cases_85509be71e2d_11 : Cases norm_85509be71e2d_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府草原主管部门应当根据草原调查结果、草原的质量，依据草原等级评定标准，对草原进行评等定级。 -/
def norm_85509be71e2d_14 : Norm := ⟨"县级以上人民政府草原主管部门", "根据草原调查结果、草原的质量，依据草原等级评定标准，对草原进行评等定级", .require⟩
theorem cases_85509be71e2d_14 : Cases norm_85509be71e2d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省人民政府草原主管部门应当会同统计部门制定草原统计办法。 -/
def norm_85509be71e2d_15 : Norm := ⟨"省人民政府草原主管部门", "会同统计部门制定草原统计办法", .require⟩
theorem cases_85509be71e2d_15 : Cases norm_85509be71e2d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府应当加强草原资源保护，发挥草原防风固沙、涵养水源、净化空气、水土保持、固氮储碳、改善生态环境、维护生物多样性和草原文化传承等功能。 -/
def norm_85509be71e2d_16 : Norm := ⟨"各级人民政府", "加强草原资源保护，发挥草原防风固沙、涵养水源、净化空气、水土保持、固氮储碳、改善生态环境、维护生物多样性和草原文化传承等功能", .require⟩
theorem cases_85509be71e2d_16 : Cases norm_85509be71e2d_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当按照草原保护、建设、利用规划，对退化、沙化、盐碱化和水土流失的草原，遵循自然规律，划定治理区，采取围栏封育、补播改良、切割松耙等方式，组织专项治理。 -/
def norm_85509be71e2d_21 : Norm := ⟨"县级以上人民政府", "按照草原保护、建设、利用规划，对退化、沙化、盐碱化和水土流失的草原，遵循自然规律，划定治理区，采取围栏封育、补播改良、切割松耙等方式，组织专项治理", .require⟩
theorem cases_85509be71e2d_21 : Cases norm_85509be71e2d_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府草原主管部门应当加强草种基地建设和保护，依法选育、引进、推广优良草品种。 -/
def norm_85509be71e2d_25 : Norm := ⟨"县级以上人民政府草原主管部门", "加强草种基地建设和保护，依法选育、引进、推广优良草品种", .require⟩
theorem cases_85509be71e2d_25 : Cases norm_85509be71e2d_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府应当做好草原鼠害、病虫害、毒害草和外来入侵物种防治的组织管理工作。 -/
def norm_85509be71e2d_28 : Norm := ⟨"各级人民政府", "做好草原鼠害、病虫害、毒害草和外来入侵物种防治的组织管理工作", .require⟩
theorem cases_85509be71e2d_28 : Cases norm_85509be71e2d_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当增加草原建设修复的投入，支持草原生态建设。 -/
def norm_85509be71e2d_29 : Norm := ⟨"县级以上人民政府", "增加草原建设修复的投入，支持草原生态建设", .require⟩
theorem cases_85509be71e2d_29 : Cases norm_85509be71e2d_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当加强草原科学研究、技术推广，支持科研单位、高等院校开展草原生态建设和保护的研究，推进草原科研成果的转化和推广应用，利用专项资金开展草业推广示范项目。 -/
def norm_85509be71e2d_32 : Norm := ⟨"县级以上人民政府", "加强草原科学研究、技术推广，支持科研单位、高等院校开展草原生态建设和保护的研究，推进草原科研成果的转化和推广应用，利用专项资金开展草业推广示范项目", .require⟩
theorem cases_85509be71e2d_32 : Cases norm_85509be71e2d_32 .aligned .opposed := obligation _ _

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
-/
/- 原文节选　第十一条　省人民政府药品监督管理部门应当依据国家药品监督管理部门制定的相关技术指导原则，组织制定本省的中药饮片炮制规范。 -/
def norm_2ec210b2fe84_11 : Norm := ⟨"省人民政府药品监督管理部门", "依据国家药品监督管理部门制定的相关技术指导原则，组织制定本省的中药饮片炮制规范", .require⟩
theorem cases_2ec210b2fe84_11 : Cases norm_2ec210b2fe84_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　药品经营企业应当按照药品经营许可证载明的许可事项销售药品。 -/
def norm_2ec210b2fe84_13 : Norm := ⟨"药品经营企业", "按照药品经营许可证载明的许可事项销售药品", .require⟩
theorem cases_2ec210b2fe84_13 : Cases norm_2ec210b2fe84_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　药品零售企业应当凭执业医师、执业助理医师或者注册执业乡村医生的处方销售处方药。 -/
def norm_2ec210b2fe84_17 : Norm := ⟨"药品零售企业", "凭执业医师、执业助理医师或者注册执业乡村医生的处方销售处方药", .require⟩
theorem cases_2ec210b2fe84_17 : Cases norm_2ec210b2fe84_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　省人民政府药品监督管理部门应当根据本省执业药师和药学技术人员队伍的实际情况，结合药品零售企业的经营品种、经营规模、地域差异和药品安全风险等因素，制定差异化配备执业药师和其他药学技术人员的规定，与国家药品监督管理部门的相关规定相衔接，稳步提升执业药师配备比例。 -/
def norm_2ec210b2fe84_18 : Norm := ⟨"省人民政府药品监督管理部门", "根据本省执业药师和药学技术人员队伍的实际情况，结合药品零售企业的经营品种、经营规模、地域差异和药品安全风险等因素，制定差异化配备执业药师和其他药学技术人员的规定，与国家药品监督管理部门的相关规定相衔接，稳步提升执业药师配备比例", .require⟩
theorem cases_2ec210b2fe84_18 : Cases norm_2ec210b2fe84_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　药品监督管理部门应当根据本辖区内药品研制、生产、经营和使用环节的药品质量状况和风险控制需要，依法制定年度药品监督管理计划，并组织实施。 -/
def norm_2ec210b2fe84_35 : Norm := ⟨"药品监督管理部门", "根据本辖区内药品研制、生产、经营和使用环节的药品质量状况和风险控制需要，依法制定年度药品监督管理计划，并组织实施", .require⟩
theorem cases_2ec210b2fe84_35 : Cases norm_2ec210b2fe84_35 .aligned .opposed := obligation _ _

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
-/
/- 原文节选　第三条　行政复议机关应当依法严格审查具体行政行为，切实履行行政复议职责。 -/
def norm_f7e7571aa064_3 : Norm := ⟨"行政复议机关", "依法严格审查具体行政行为，切实履行行政复议职责", .require⟩
theorem cases_f7e7571aa064_3 : Cases norm_f7e7571aa064_3 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　行政复议机关必须使用国家或者省统一的行政复议文书。 -/
def norm_f7e7571aa064_31 : Norm := ⟨"行政复议机关", "使用国家或者省统一的行政复议文书", .require⟩
theorem cases_f7e7571aa064_31 : Cases norm_f7e7571aa064_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　行政复议机关应当自收到规范性文件处理结论之日起恢复对具体行政行为的审查。 -/
def norm_f7e7571aa064_37 : Norm := ⟨"行政复议机关", "自收到规范性文件处理结论之日起恢复对具体行政行为的审查", .require⟩
theorem cases_f7e7571aa064_37 : Cases norm_f7e7571aa064_37 .aligned .opposed := obligation _ _

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
-/
/- 原文节选　第六条　县级以上人民政府及其行政执法部门应当建立健全行政执法监督机制，安排与行政执法监督工作相适应的行政执法监督专职人员，并加强培训。 -/
def norm_bf93147cfd79_6 : Norm := ⟨"县级以上人民政府及其行政执法部门", "建立健全行政执法监督机制，安排与行政执法监督工作相适应的行政执法监督专职人员，并加强培训", .require⟩
theorem cases_bf93147cfd79_6 : Cases norm_bf93147cfd79_6 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当每年组织行政执法检查，由本级人民政府作出工作部署，司法行政部门牵头组织实施。 -/
def norm_bf93147cfd79_19 : Norm := ⟨"县级以上人民政府", "每年组织行政执法检查，由本级人民政府作出工作部署，司法行政部门牵头组织实施", .require⟩
theorem cases_bf93147cfd79_19 : Cases norm_bf93147cfd79_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　行政执法监督机关应当定期组织行政执法案卷评查。 -/
def norm_bf93147cfd79_20 : Norm := ⟨"行政执法监督机关", "定期组织行政执法案卷评查", .require⟩
theorem cases_bf93147cfd79_20 : Cases norm_bf93147cfd79_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　行政执法监督机关应当建立违法案例通报机制，对典型违法案例进行研究、分析，并在一定范围内通报。 -/
def norm_bf93147cfd79_21 : Norm := ⟨"行政执法监督机关", "建立违法案例通报机制，对典型违法案例进行研究、分析，并在一定范围内通报", .require⟩
theorem cases_bf93147cfd79_21 : Cases norm_bf93147cfd79_21 .aligned .opposed := obligation _ _

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
-/
/- 原文节选　第四条　县级以上人民政府应当加强对财会监督工作的组织领导，建立健全财政部门主责监督、有关部门依责监督、各单位内部监督、中介机构执业监督、行业协会自律监督的财会监督体系，完善横向协同、上下联动、财会监督与其他各类监督贯通协调的工作机制。 -/
def norm_1dc403572e10_4 : Norm := ⟨"县级以上人民政府", "加强对财会监督工作的组织领导，建立健全财政部门主责监督、有关部门依责监督、各单位内部监督、中介机构执业监督、行业协会自律监督的财会监督体系，完善横向协同、上下联动、财会监督与其他各类监督贯通协调的工作机制", .require⟩
theorem cases_1dc403572e10_4 : Cases norm_1dc403572e10_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各单位应当落实主体责任，结合实际对本单位的财政、财务、会计活动实施内部监督。 -/
def norm_1dc403572e10_7 : Norm := ⟨"各单位", "落实主体责任，结合实际对本单位的财政、财务、会计活动实施内部监督", .require⟩
theorem cases_1dc403572e10_7 : Cases norm_1dc403572e10_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府财政部门应当明确承担财会监督职责的机构，加强财会监督队伍建设，提升监督人员专业能力和综合素质。 -/
def norm_1dc403572e10_24 : Norm := ⟨"县级以上人民政府财政部门", "明确承担财会监督职责的机构，加强财会监督队伍建设，提升监督人员专业能力和综合素质", .require⟩
theorem cases_1dc403572e10_24 : Cases norm_1dc403572e10_24 .aligned .opposed := obligation _ _

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
-/
/- 原文节选　第五条　县级以上人民政府应当将辐射污染防治工作纳入所辖区域的环境保护规划，建立并落实辐射环境安全责任制，开展辐射防护知识的宣传，使公众了解放射性污染防治的有关情况和科学知识。 -/
def norm_480a04fad682_5 : Norm := ⟨"县级以上人民政府", "将辐射污染防治工作纳入所辖区域的环境保护规划，建立并落实辐射环境安全责任制，开展辐射防护知识的宣传，使公众了解放射性污染防治的有关情况和科学知识", .require⟩
theorem cases_480a04fad682_5 : Cases norm_480a04fad682_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　辐射项目建设单位必须按照国家环境保护的有关规定，分别向国家或者省环境保护行政主管部门申报登记。 -/
def norm_480a04fad682_9 : Norm := ⟨"辐射项目建设单位", "按照国家环境保护的有关规定，分别向国家或者省环境保护行政主管部门申报登记", .require⟩
theorem cases_480a04fad682_9 : Cases norm_480a04fad682_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　辐射项目实施单位应当定期检查辐射装置及其防护设施的性能，建立健全辐射安全保卫和管理制度及辐射环境污染源的档案资料，设置专（兼）职人员负责辐射环境安全防护工作，落实安全防护责任。 -/
def norm_480a04fad682_28 : Norm := ⟨"辐射项目实施单位", "定期检查辐射装置及其防护设施的性能，建立健全辐射安全保卫和管理制度及辐射环境污染源的档案资料，设置专（兼）职人员负责辐射环境安全防护工作，落实安全防护责任", .require⟩
theorem cases_480a04fad682_28 : Cases norm_480a04fad682_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　省环境保护行政主管部门应当会同公安、卫生等有关部门制定全省放射性污染事故应急处理工作预案，并报省人民政府批准。 -/
def norm_480a04fad682_31 : Norm := ⟨"省环境保护行政主管部门", "会同公安、卫生等有关部门制定全省放射性污染事故应急处理工作预案，并报省人民政府批准", .require⟩
theorem cases_480a04fad682_31 : Cases norm_480a04fad682_31 .aligned .opposed := obligation _ _

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
-/
/- 原文节选　第四条　省人民政府和边境地区县级以上人民政府应当将边境管理相关工作纳入本级国民经济和社会发展规划，加强人防、物防、技防相结合的边境立体化、数字化、智能化管控体系建设，完善基础设施和公共服务设施建设，健全边境管理制度，依法管理边境事务。 -/
def norm_002ece5ef011_4 : Norm := ⟨"省人民政府和边境地区县级以上人民政府", "将边境管理相关工作纳入本级国民经济和社会发展规划，加强人防、物防、技防相结合的边境立体化、数字化、智能化管控体系建设，完善基础设施和公共服务设施建设，健全边境管理制度，依法管理边境事务", .require⟩
theorem cases_002ece5ef011_4 : Cases norm_002ece5ef011_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省人民政府和边境地区县级以上人民政府和相关部门应当加强边境管理宣传教育，铸牢中华民族共同体意识，弘扬扎根边疆、爱国戍边精神，构筑守边护边人民防线。 -/
def norm_002ece5ef011_6 : Norm := ⟨"省人民政府和边境地区县级以上人民政府和相关部门", "加强边境管理宣传教育，铸牢中华民族共同体意识，弘扬扎根边疆、爱国戍边精神，构筑守边护边人民防线", .require⟩
theorem cases_002ece5ef011_6 : Cases norm_002ece5ef011_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省人民政府和边境地区县级以上人民政府应当加强护边员队伍建设，落实护边员补助、奖惩等政策，保障必要生活设施，配备装备装具，改善执勤条件。 -/
def norm_002ece5ef011_8 : Norm := ⟨"省人民政府和边境地区县级以上人民政府", "加强护边员队伍建设，落实护边员补助、奖惩等政策，保障必要生活设施，配备装备装具，改善执勤条件", .require⟩
theorem cases_002ece5ef011_8 : Cases norm_002ece5ef011_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民政府边境管理有关部门应当加强与相邻边境省、自治区人民政府边境管理有关部门的协作，开展边境管理普法宣传、执法交流、信息共享等工作。 -/
def norm_002ece5ef011_9 : Norm := ⟨"省人民政府边境管理有关部门", "加强与相邻边境省、自治区人民政府边境管理有关部门的协作，开展边境管理普法宣传、执法交流、信息共享等工作", .require⟩
theorem cases_002ece5ef011_9 : Cases norm_002ece5ef011_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省人民政府和边境地区县级以上人民政府应当采取措施维护界江（湖）走向稳定，并依照有关条约保护和合理利用界江（湖）水。 -/
def norm_002ece5ef011_12 : Norm := ⟨"省人民政府和边境地区县级以上人民政府", "采取措施维护界江（湖）走向稳定，并依照有关条约保护和合理利用界江（湖）水", .require⟩
theorem cases_002ece5ef011_12 : Cases norm_002ece5ef011_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　省人民政府应当维护民族团结、边疆稳固，推动边境地区振兴发展、加强边境乡村“空心化”治理、促进革命老区建设，统筹推进边境地区、革命老区产业兴旺、生活宜居，强化边民生育养育保障，促进边境地区人口数量稳定和增长。 -/
def norm_002ece5ef011_16 : Norm := ⟨"省人民政府", "维护民族团结、边疆稳固，推动边境地区振兴发展、加强边境乡村“空心化”治理、促进革命老区建设，统筹推进边境地区、革命老区产业兴旺、生活宜居，强化边民生育养育保障，促进边境地区人口数量稳定和增长", .require⟩
theorem cases_002ece5ef011_16 : Cases norm_002ece5ef011_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　省人民政府和边境地区县级以上人民政府应当落实守边固边、兴边富民政策，加强规划布局、强化合作分工，统筹发展边境地区特色农业、边境贸易、旅游、资源开发与加工等产业，促进边境地区经济社会高质量发展。 -/
def norm_002ece5ef011_17 : Norm := ⟨"省人民政府和边境地区县级以上人民政府", "落实守边固边、兴边富民政策，加强规划布局、强化合作分工，统筹发展边境地区特色农业、边境贸易、旅游、资源开发与加工等产业，促进边境地区经济社会高质量发展", .require⟩
theorem cases_002ece5ef011_17 : Cases norm_002ece5ef011_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　省人民政府和边境地区县级以上人民政府应当统筹推进边境村建设，完善边境村屯交通通信、医疗卫生、饮水照明等基础设施，保障边境村屯的生活安全与出行便利。 -/
def norm_002ece5ef011_18 : Norm := ⟨"省人民政府和边境地区县级以上人民政府", "统筹推进边境村建设，完善边境村屯交通通信、医疗卫生、饮水照明等基础设施，保障边境村屯的生活安全与出行便利", .require⟩
theorem cases_002ece5ef011_18 : Cases norm_002ece5ef011_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省人民政府和边境地区县级以上人民政府及有关主管部门应当加强边境防火通道、防火隔离带、瞭望台建设，健全瞭望监测和巡护预警机制，采取措施预防火灾从陆地国界传入或者在边境蔓延。 -/
def norm_002ece5ef011_21 : Norm := ⟨"省人民政府和边境地区县级以上人民政府及有关主管部门", "加强边境防火通道、防火隔离带、瞭望台建设，健全瞭望监测和巡护预警机制，采取措施预防火灾从陆地国界传入或者在边境蔓延", .require⟩
theorem cases_002ece5ef011_21 : Cases norm_002ece5ef011_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　省人民政府和边境地区县级以上人民政府及有关主管部门应当依照相关法律规定，采取措施预防传染病、动植物疫情等从陆地国界传入或者在边境传播、蔓延，预防外来物种入侵。 -/
def norm_002ece5ef011_22 : Norm := ⟨"省人民政府和边境地区县级以上人民政府及有关主管部门", "依照相关法律规定，采取措施预防传染病、动植物疫情等从陆地国界传入或者在边境传播、蔓延，预防外来物种入侵", .require⟩
theorem cases_002ece5ef011_22 : Cases norm_002ece5ef011_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　边境地区居民应当加强牲畜家禽的看护管理，防止牲畜家禽越界。 -/
def norm_002ece5ef011_23 : Norm := ⟨"边境地区居民", "加强牲畜家禽的看护管理，防止牲畜家禽越界", .require⟩
theorem cases_002ece5ef011_23 : Cases norm_002ece5ef011_23 .aligned .opposed := obligation _ _

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
-/
/- 原文节选　第六条　县级以上人民政府应当将流域水环境保护资金纳入本级财政预算，建立多元化投融资机制，引导社会资本参与水生态环境治理。 -/
def norm_219ff7648ca9_6 : Norm := ⟨"县级以上人民政府", "将流域水环境保护资金纳入本级财政预算，建立多元化投融资机制，引导社会资本参与水生态环境治理", .require⟩
theorem cases_219ff7648ca9_6 : Cases norm_219ff7648ca9_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当鼓励和支持流域水环境保护科学技术研究、开发和应用，提高环境保护科学技术水平。 -/
def norm_219ff7648ca9_7 : Norm := ⟨"县级以上人民政府", "鼓励和支持流域水环境保护科学技术研究、开发和应用，提高环境保护科学技术水平", .require⟩
theorem cases_219ff7648ca9_7 : Cases norm_219ff7648ca9_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府及其有关部门应当加强流域水环境保护宣传和普及工作，倡导绿色生产生活方式，鼓励基层群众性自治组织、社会组织、环境保护志愿者开展流域水环境保护法律法规和环境保护知识的宣传，营造保护流域水环境的良好风气。 -/
def norm_219ff7648ca9_8 : Norm := ⟨"各级人民政府及其有关部门", "加强流域水环境保护宣传和普及工作，倡导绿色生产生活方式，鼓励基层群众性自治组织、社会组织、环境保护志愿者开展流域水环境保护法律法规和环境保护知识的宣传，营造保护流域水环境的良好风气", .require⟩
theorem cases_219ff7648ca9_8 : Cases norm_219ff7648ca9_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当建立奖励制度，对在流域水环境保护工作中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰和奖励。 -/
def norm_219ff7648ca9_10 : Norm := ⟨"县级以上人民政府", "建立奖励制度，对在流域水环境保护工作中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰和奖励", .require⟩
theorem cases_219ff7648ca9_10 : Cases norm_219ff7648ca9_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府应当编制辽河流域国土空间规划，科学合理布局流域生产空间、生活空间、生态空间。 -/
def norm_219ff7648ca9_11 : Norm := ⟨"省人民政府", "编制辽河流域国土空间规划，科学合理布局流域生产空间、生活空间、生态空间", .require⟩
theorem cases_219ff7648ca9_11 : Cases norm_219ff7648ca9_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当按照属地管理、分级负责，谁主管、谁负责的原则，依法规范和明确流域水环境保护工作的职责。 -/
def norm_219ff7648ca9_12 : Norm := ⟨"县级以上人民政府", "按照属地管理、分级负责，谁主管、谁负责的原则，依法规范和明确流域水环境保护工作的职责", .require⟩
theorem cases_219ff7648ca9_12 : Cases norm_219ff7648ca9_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省人民政府应当组织四平市、辽源市、公主岭市人民政府建立流域水环境保护联动和协商机制，加强区域合作和协调配合，研究解决流域水环境保护有关问题。 -/
def norm_219ff7648ca9_13 : Norm := ⟨"省人民政府", "组织四平市、辽源市、公主岭市人民政府建立流域水环境保护联动和协商机制，加强区域合作和协调配合，研究解决流域水环境保护有关问题", .require⟩
theorem cases_219ff7648ca9_13 : Cases norm_219ff7648ca9_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级人民政府应当严格遵守流域生态保护红线和生态空间的主体功能定位，确保流域水生态功能不降低。 -/
def norm_219ff7648ca9_15 : Norm := ⟨"各级人民政府", "严格遵守流域生态保护红线和生态空间的主体功能定位，确保流域水生态功能不降低", .require⟩
theorem cases_219ff7648ca9_15 : Cases norm_219ff7648ca9_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府应当严格遵守水环境质量底线。 -/
def norm_219ff7648ca9_16 : Norm := ⟨"各级人民政府", "严格遵守水环境质量底线", .require⟩
theorem cases_219ff7648ca9_16 : Cases norm_219ff7648ca9_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当严格遵守流域水资源利用上线。 -/
def norm_219ff7648ca9_17 : Norm := ⟨"各级人民政府", "严格遵守流域水资源利用上线", .require⟩
theorem cases_219ff7648ca9_17 : Cases norm_219ff7648ca9_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府生态环境主管部门应当依法核发排污许可证，严格落实排污许可制度，强化事中事后监管。 -/
def norm_219ff7648ca9_21 : Norm := ⟨"县级以上人民政府生态环境主管部门", "依法核发排污许可证，严格落实排污许可制度，强化事中事后监管", .require⟩
theorem cases_219ff7648ca9_21 : Cases norm_219ff7648ca9_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府生态环境主管部门应当加强排污口监督管理，严格入河排污口设置审批，建立本行政区域内入河排污口档案，定期开展流域内入河排污口检查，取缔非法排污口。 -/
def norm_219ff7648ca9_22 : Norm := ⟨"县级以上人民政府生态环境主管部门", "加强排污口监督管理，严格入河排污口设置审批，建立本行政区域内入河排污口档案，定期开展流域内入河排污口检查，取缔非法排污口", .require⟩
theorem cases_219ff7648ca9_22 : Cases norm_219ff7648ca9_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　省人民政府生态环境主管部门应当组织建立流域水质监测监控及预警系统。 -/
def norm_219ff7648ca9_23 : Norm := ⟨"省人民政府生态环境主管部门", "组织建立流域水质监测监控及预警系统", .require⟩
theorem cases_219ff7648ca9_23 : Cases norm_219ff7648ca9_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　省人民政府应当组织建立流域水环境资源承载力监测预警机制，开展流域水环境质量和水资源量调查，进行水环境资源承载力评估。 -/
def norm_219ff7648ca9_24 : Norm := ⟨"省人民政府", "组织建立流域水环境资源承载力监测预警机制，开展流域水环境质量和水资源量调查，进行水环境资源承载力评估", .require⟩
theorem cases_219ff7648ca9_24 : Cases norm_219ff7648ca9_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　省人民政府及其有关部门应当加强对流域水生态环境保护的督察，督促下级人民政府及其有关部门履行水环境保护职责，依照法律法规和有关规定追究责任。 -/
def norm_219ff7648ca9_25 : Norm := ⟨"省人民政府及其有关部门", "加强对流域水生态环境保护的督察，督促下级人民政府及其有关部门履行水环境保护职责，依照法律法规和有关规定追究责任", .require⟩
theorem cases_219ff7648ca9_25 : Cases norm_219ff7648ca9_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府应当加强流域水环境保护综合执法体系、机制和能力建设，严格落实行政执法公示、执法全过程记录、重大执法决定法制审核制度。 -/
def norm_219ff7648ca9_26 : Norm := ⟨"各级人民政府", "加强流域水环境保护综合执法体系、机制和能力建设，严格落实行政执法公示、执法全过程记录、重大执法决定法制审核制度", .require⟩
theorem cases_219ff7648ca9_26 : Cases norm_219ff7648ca9_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当对流域水环境保护资金使用情况实施绩效考核。 -/
def norm_219ff7648ca9_28 : Norm := ⟨"县级以上人民政府", "对流域水环境保护资金使用情况实施绩效考核", .require⟩
theorem cases_219ff7648ca9_28 : Cases norm_219ff7648ca9_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当将流域水环境保护情况纳入环境状况和环境保护目标完成情况年度报告，向本级人民代表大会或者人民代表大会常务委员会报告。 -/
def norm_219ff7648ca9_29 : Norm := ⟨"县级以上人民政府", "将流域水环境保护情况纳入环境状况和环境保护目标完成情况年度报告，向本级人民代表大会或者人民代表大会常务委员会报告", .require⟩
theorem cases_219ff7648ca9_29 : Cases norm_219ff7648ca9_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　企业事业单位和其他生产经营者应当严格遵守有关水环境保护法律法规规定，明确保护和管理责任。 -/
def norm_219ff7648ca9_30 : Norm := ⟨"企业事业单位和其他生产经营者", "严格遵守有关水环境保护法律法规规定，明确保护和管理责任", .require⟩
theorem cases_219ff7648ca9_30 : Cases norm_219ff7648ca9_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当合理调整产业布局和产业结构，推行清洁生产和资源循环利用。 -/
def norm_219ff7648ca9_33 : Norm := ⟨"县级以上人民政府", "合理调整产业布局和产业结构，推行清洁生产和资源循环利用", .require⟩
theorem cases_219ff7648ca9_33 : Cases norm_219ff7648ca9_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　企业事业单位和其他生产经营者应当采用水资源利用效率高、水污染物排放量少的高效清洁工艺设备，以及废弃物综合利用和污染物无害化处理技术，减少水污染物产生。 -/
def norm_219ff7648ca9_34 : Norm := ⟨"企业事业单位和其他生产经营者", "采用水资源利用效率高、水污染物排放量少的高效清洁工艺设备，以及废弃物综合利用和污染物无害化处理技术，减少水污染物产生", .require⟩
theorem cases_219ff7648ca9_34 : Cases norm_219ff7648ca9_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　实行排污许可管理的企业事业单位和其他生产经营者应当按照国家有关规定和监测规范，对所排放的水污染物自行监测，并保存原始监测记录。 -/
def norm_219ff7648ca9_36 : Norm := ⟨"实行排污许可管理的企业事业单位和其他生产经营者", "按照国家有关规定和监测规范，对所排放的水污染物自行监测，并保存原始监测记录", .require⟩
theorem cases_219ff7648ca9_36 : Cases norm_219ff7648ca9_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府生态环境主管部门应当建立主要水污染物排放总量分解、下达、削减、变化统一台账，动态管理主要水污染物排放总量数据。 -/
def norm_219ff7648ca9_37 : Norm := ⟨"县级以上人民政府生态环境主管部门", "建立主要水污染物排放总量分解、下达、削减、变化统一台账，动态管理主要水污染物排放总量数据", .require⟩
theorem cases_219ff7648ca9_37 : Cases norm_219ff7648ca9_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　省人民政府生态环境主管部门应当定期发布水环境状况公报。 -/
def norm_219ff7648ca9_39 : Norm := ⟨"省人民政府生态环境主管部门", "定期发布水环境状况公报", .require⟩
theorem cases_219ff7648ca9_39 : Cases norm_219ff7648ca9_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　重点排污单位应当如实向社会公开其主要水污染物的名称、排放方式、排放浓度和总量、超标排放情况，以及水污染防治设施的建设和运行情况，接受社会监督。 -/
def norm_219ff7648ca9_40 : Norm := ⟨"重点排污单位", "如实向社会公开其主要水污染物的名称、排放方式、排放浓度和总量、超标排放情况，以及水污染防治设施的建设和运行情况，接受社会监督", .require⟩
theorem cases_219ff7648ca9_40 : Cases norm_219ff7648ca9_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府生态环境主管部门应当加强流域内水环境风险防控，建立应急专家库，组织制定流域水污染突发事件应急预案。 -/
def norm_219ff7648ca9_41 : Norm := ⟨"县级以上人民政府生态环境主管部门", "加强流域内水环境风险防控，建立应急专家库，组织制定流域水污染突发事件应急预案", .require⟩
theorem cases_219ff7648ca9_41 : Cases norm_219ff7648ca9_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府农业农村主管部门应当采取措施，指导农业生产者科学、合理施用化肥和农药，推广测土配方施肥和高效、低毒、低残留农药等减量控害技术和统防统治，控制化肥和农药使用量。 -/
def norm_219ff7648ca9_43 : Norm := ⟨"县级以上人民政府农业农村主管部门", "采取措施，指导农业生产者科学、合理施用化肥和农药，推广测土配方施肥和高效、低毒、低残留农药等减量控害技术和统防统治，控制化肥和农药使用量", .require⟩
theorem cases_219ff7648ca9_43 : Cases norm_219ff7648ca9_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府应当按照规定划定畜禽养殖禁养区，并依法实施管理。 -/
def norm_219ff7648ca9_45 : Norm := ⟨"县级以上人民政府", "按照规定划定畜禽养殖禁养区，并依法实施管理", .require⟩
theorem cases_219ff7648ca9_45 : Cases norm_219ff7648ca9_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　非规模化畜禽养殖经营者应当通过综合利用、委托处置等方式，对畜禽养殖废弃物进行处理。 -/
def norm_219ff7648ca9_47 : Norm := ⟨"非规模化畜禽养殖经营者", "通过综合利用、委托处置等方式，对畜禽养殖废弃物进行处理", .require⟩
theorem cases_219ff7648ca9_47 : Cases norm_219ff7648ca9_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　各级人民政府应当根据经济社会发展需求，统筹规划建设城镇污水集中处理设施及配套设施，满足污水处理需要，加强对城镇污水集中处理设施运营的监督管理，保障城镇污水集中处理设施正常运行，逐步实现城镇污水管网全覆盖和污水全收集、全处理。 -/
def norm_219ff7648ca9_48 : Norm := ⟨"各级人民政府", "根据经济社会发展需求，统筹规划建设城镇污水集中处理设施及配套设施，满足污水处理需要，加强对城镇污水集中处理设施运营的监督管理，保障城镇污水集中处理设施正常运行，逐步实现城镇污水管网全覆盖和污水全收集、全处理", .require⟩
theorem cases_219ff7648ca9_48 : Cases norm_219ff7648ca9_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府应当加强雨污分流管网建设和改造。 -/
def norm_219ff7648ca9_50 : Norm := ⟨"县级以上人民政府", "加强雨污分流管网建设和改造", .require⟩
theorem cases_219ff7648ca9_50 : Cases norm_219ff7648ca9_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　县级以上人民政府应当组织有关部门制定黑臭水体整治计划和实施方案，采取控源截污、垃圾清理、清淤疏浚、生态修复等措施加强黑臭水体治理，建立黑臭水体治理长效机制。 -/
def norm_219ff7648ca9_57 : Norm := ⟨"县级以上人民政府", "组织有关部门制定黑臭水体整治计划和实施方案，采取控源截污、垃圾清理、清淤疏浚、生态修复等措施加强黑臭水体治理，建立黑臭水体治理长效机制", .require⟩
theorem cases_219ff7648ca9_57 : Cases norm_219ff7648ca9_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　县级以上人民政府应当依法划定饮用水水源保护区，完成划界立标、隔离防护等规范化建设，拆除、关闭保护区内排污口和违法建设项目。 -/
def norm_219ff7648ca9_58 : Norm := ⟨"县级以上人民政府", "依法划定饮用水水源保护区，完成划界立标、隔离防护等规范化建设，拆除、关闭保护区内排污口和违法建设项目", .require⟩
theorem cases_219ff7648ca9_58 : Cases norm_219ff7648ca9_58 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　县级以上人民政府应当严格执行用水总量、用水效率、水功能区限制纳污等水资源管理制度，统筹规划，坚持节约用水，合理分配、调度和利用水资源，优先保障生活用水，保证基本生态用水。 -/
def norm_219ff7648ca9_59 : Norm := ⟨"县级以上人民政府", "严格执行用水总量、用水效率、水功能区限制纳污等水资源管理制度，统筹规划，坚持节约用水，合理分配、调度和利用水资源，优先保障生活用水，保证基本生态用水", .require⟩
theorem cases_219ff7648ca9_59 : Cases norm_219ff7648ca9_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　省人民政府应当依法制定流域水量分配方案和调度计划，合理确定生产生活用水量，保障流域生态基流。 -/
def norm_219ff7648ca9_60 : Norm := ⟨"省人民政府", "依法制定流域水量分配方案和调度计划，合理确定生产生活用水量，保障流域生态基流", .require⟩
theorem cases_219ff7648ca9_60 : Cases norm_219ff7648ca9_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　县级以上人民政府及其有关部门应当依法制定生产节水规划，调整产业结构，淘汰耗水量大的落后工艺、设备，去产能，推广节约用水新技术、新工艺，发展节水型工业、农业和服务业，建立节水型社会。 -/
def norm_219ff7648ca9_64 : Norm := ⟨"县级以上人民政府及其有关部门", "依法制定生产节水规划，调整产业结构，淘汰耗水量大的落后工艺、设备，去产能，推广节约用水新技术、新工艺，发展节水型工业、农业和服务业，建立节水型社会", .require⟩
theorem cases_219ff7648ca9_64 : Cases norm_219ff7648ca9_64 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　高耗水的企业事业单位和其他生产经营者应当采用节约用水新技术、新工艺，进行技术升级改造。 -/
def norm_219ff7648ca9_65 : Norm := ⟨"高耗水的企业事业单位和其他生产经营者", "采用节约用水新技术、新工艺，进行技术升级改造", .require⟩
theorem cases_219ff7648ca9_65 : Cases norm_219ff7648ca9_65 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　各级人民政府应当推行节水灌溉方式和节水技术，调控耗水量大的农作物种植面积，对农业蓄水、输水工程采取必要的防渗漏措施，提高农业用水效率。 -/
def norm_219ff7648ca9_66 : Norm := ⟨"各级人民政府", "推行节水灌溉方式和节水技术，调控耗水量大的农作物种植面积，对农业蓄水、输水工程采取必要的防渗漏措施，提高农业用水效率", .require⟩
theorem cases_219ff7648ca9_66 : Cases norm_219ff7648ca9_66 .aligned .opposed := obligation _ _

/- 原文节选　第七十一条　县级以上人民政府应当对流域水生态修复进行统筹规划，健全完善政策制度，加强水生态工程建设，合理确定流域水源涵养工程布局，实施退耕还河、还林、还草、还湿，严格控制水土流失，拓展水生态空间，恢复水生态系统服务功能。 -/
def norm_219ff7648ca9_71 : Norm := ⟨"县级以上人民政府", "对流域水生态修复进行统筹规划，健全完善政策制度，加强水生态工程建设，合理确定流域水源涵养工程布局，实施退耕还河、还林、还草、还湿，严格控制水土流失，拓展水生态空间，恢复水生态系统服务功能", .require⟩
theorem cases_219ff7648ca9_71 : Cases norm_219ff7648ca9_71 .aligned .opposed := obligation _ _

/- 原文节选　第七十二条　县级以上人民政府应当组织有关部门开展河流、湖泊、湿地保护与修复，在确保防洪安全前提下采取生态护岸、保护河道洲滩和河流生态系统修复等措施，实施人工湿地、水源涵养林、沿河沿湖植被缓冲带和隔离带等生态环境修复工程建设，提高水体自然净化和修复能力。 -/
def norm_219ff7648ca9_72 : Norm := ⟨"县级以上人民政府", "组织有关部门开展河流、湖泊、湿地保护与修复，在确保防洪安全前提下采取生态护岸、保护河道洲滩和河流生态系统修复等措施，实施人工湿地、水源涵养林、沿河沿湖植被缓冲带和隔离带等生态环境修复工程建设，提高水体自然净化和修复能力", .require⟩
theorem cases_219ff7648ca9_72 : Cases norm_219ff7648ca9_72 .aligned .opposed := obligation _ _

/- 原文节选　第七十四条　县级以上人民政府应当加强流域堤防工程护堤地管理，恢复当地水生野生植物，实施河道生态清淤，提高流域环境资源承载能力。 -/
def norm_219ff7648ca9_74 : Norm := ⟨"县级以上人民政府", "加强流域堤防工程护堤地管理，恢复当地水生野生植物，实施河道生态清淤，提高流域环境资源承载能力", .require⟩
theorem cases_219ff7648ca9_74 : Cases norm_219ff7648ca9_74 .aligned .opposed := obligation _ _

/- 原文节选　第七十五条　县级以上人民政府应当根据水土保持规划，加强水土保持工程建设与建后管护，对坡耕地、风蚀沙化土地、侵蚀沟进行水土流失综合治理，完善防护林体系建设，系统维护和提高土壤保育能力，减少入河泥沙，预防流域内水土流失。 -/
def norm_219ff7648ca9_75 : Norm := ⟨"县级以上人民政府", "根据水土保持规划，加强水土保持工程建设与建后管护，对坡耕地、风蚀沙化土地、侵蚀沟进行水土流失综合治理，完善防护林体系建设，系统维护和提高土壤保育能力，减少入河泥沙，预防流域内水土流失", .require⟩
theorem cases_219ff7648ca9_75 : Cases norm_219ff7648ca9_75 .aligned .opposed := obligation _ _

/- 原文节选　第七十六条　县级以上人民政府应当系统推进流域内矿山生态环境修复工程，采取回填复垦、植树造林、基岩裸露地覆土以及修筑排水沟、引流渠、防渗漏处理等措施，实施采露矿山废弃地、闭坑矿山、采煤塌陷区等生态环境修复。 -/
def norm_219ff7648ca9_76 : Norm := ⟨"县级以上人民政府", "系统推进流域内矿山生态环境修复工程，采取回填复垦、植树造林、基岩裸露地覆土以及修筑排水沟、引流渠、防渗漏处理等措施，实施采露矿山废弃地、闭坑矿山、采煤塌陷区等生态环境修复", .require⟩
theorem cases_219ff7648ca9_76 : Cases norm_219ff7648ca9_76 .aligned .opposed := obligation _ _

/- 原文节选　第七十七条　各级人民政府及其有关部门应当采取植树造林、退耕还林还草等措施增强流域水源涵养能力，开展杨木水库、二龙山水库、山门水库、下三台水库等流域内主要城市水源地及东辽河、招苏台河、条子河等河流源头区的水源涵养林建设，构建重点湖库以及源头区绿色生态屏障。 -/
def norm_219ff7648ca9_77 : Norm := ⟨"各级人民政府及其有关部门", "采取植树造林、退耕还林还草等措施增强流域水源涵养能力，开展杨木水库、二龙山水库、山门水库、下三台水库等流域内主要城市水源地及东辽河、招苏台河、条子河等河流源头区的水源涵养林建设，构建重点湖库以及源头区绿色生态屏障", .require⟩
theorem cases_219ff7648ca9_77 : Cases norm_219ff7648ca9_77 .aligned .opposed := obligation _ _

/- 原文节选　第七十八条　县级以上人民政府应当组织开展水生态健康评估，制定实施水生生物多样性保护方案，采取合理配置水生动植物、微生物等综合措施，保护流域水生生物多样性，维护水生态平衡，改善水生态环境。 -/
def norm_219ff7648ca9_78 : Norm := ⟨"县级以上人民政府", "组织开展水生态健康评估，制定实施水生生物多样性保护方案，采取合理配置水生动植物、微生物等综合措施，保护流域水生生物多样性，维护水生态平衡，改善水生态环境", .require⟩
theorem cases_219ff7648ca9_78 : Cases norm_219ff7648ca9_78 .aligned .opposed := obligation _ _

/- 原文节选　第九十二条　上级人民政府及其生态环境主管部门应当加强对下级人民政府及其有关部门生态环境保护工作的监督。 -/
def norm_219ff7648ca9_92 : Norm := ⟨"上级人民政府及其生态环境主管部门", "加强对下级人民政府及其有关部门生态环境保护工作的监督", .require⟩
theorem cases_219ff7648ca9_92 : Cases norm_219ff7648ca9_92 .aligned .opposed := obligation _ _

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
-/
/- 原文节选　第四条　县级以上人民政府应当加强对通信设施建设与保护的组织领导，建立组织协调机制，支持通信设施建设与保护工作，协调解决通信设施建设与保护中的相关问题。 -/
def norm_f9868d94c22d_4 : Norm := ⟨"县级以上人民政府", "加强对通信设施建设与保护的组织领导，建立组织协调机制，支持通信设施建设与保护工作，协调解决通信设施建设与保护中的相关问题", .require⟩
theorem cases_f9868d94c22d_4 : Cases norm_f9868d94c22d_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　电信业务经营者应当按照国家规定的标准和范围履行相应的电信普遍服务义务，根据经济建设和群众生活需要，逐步建设完善农村地区、边境及偏远地区等区域的通信设施，持续扩大光纤网络、无线网络的覆盖范围，推进宽带网络优化提速，提升网络服务质量。 -/
def norm_f9868d94c22d_6 : Norm := ⟨"电信业务经营者", "按照国家规定的标准和范围履行相应的电信普遍服务义务，根据经济建设和群众生活需要，逐步建设完善农村地区、边境及偏远地区等区域的通信设施，持续扩大光纤网络、无线网络的覆盖范围，推进宽带网络优化提速，提升网络服务质量", .require⟩
theorem cases_f9868d94c22d_6 : Cases norm_f9868d94c22d_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当将通信设施建设纳入本级国民经济和社会发展规划与国土空间规划。 -/
def norm_f9868d94c22d_10 : Norm := ⟨"县级以上人民政府", "将通信设施建设纳入本级国民经济和社会发展规划与国土空间规划", .require⟩
theorem cases_f9868d94c22d_10 : Cases norm_f9868d94c22d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府有关部门应当规范通信设施建设审批流程，及时受理审批申请，优化审批程序，提高审批效率。 -/
def norm_f9868d94c22d_13 : Norm := ⟨"县级以上人民政府有关部门", "规范通信设施建设审批流程，及时受理审批申请，优化审批程序，提高审批效率", .require⟩
theorem cases_f9868d94c22d_13 : Cases norm_f9868d94c22d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　电信业务经营者应当在大型公共场所和建（构）筑物内的移动通信信号盲区、弱区，设置无线室内覆盖系统。 -/
def norm_f9868d94c22d_19 : Norm := ⟨"电信业务经营者", "在大型公共场所和建（构）筑物内的移动通信信号盲区、弱区，设置无线室内覆盖系统", .require⟩
theorem cases_f9868d94c22d_19 : Cases norm_f9868d94c22d_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　电信业务经营者应当加强所属设施的保护，落实安全保护措施，并与有关单位共同做好联防工作，防范、制止危害通信设施的行为。 -/
def norm_f9868d94c22d_34 : Norm := ⟨"电信业务经营者", "加强所属设施的保护，落实安全保护措施，并与有关单位共同做好联防工作，防范、制止危害通信设施的行为", .require⟩
theorem cases_f9868d94c22d_34 : Cases norm_f9868d94c22d_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　通信主管部门应当建立通信设施安全保护监督检查制度，依法加强对电信业务经营者的监督管理。 -/
def norm_f9868d94c22d_36 : Norm := ⟨"通信主管部门", "建立通信设施安全保护监督检查制度，依法加强对电信业务经营者的监督管理", .require⟩
theorem cases_f9868d94c22d_36 : Cases norm_f9868d94c22d_36 .aligned .opposed := obligation _ _

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
-/
/- 原文节选　第四条　县级以上人民政府应当加强对道路运输工作的领导，根据国民经济和社会发展的需要，制定本行政区域道路运输发展规划。 -/
def norm_116a26f32e0c_4 : Norm := ⟨"县级以上人民政府", "加强对道路运输工作的领导，根据国民经济和社会发展的需要，制定本行政区域道路运输发展规划", .require⟩
theorem cases_116a26f32e0c_4 : Cases norm_116a26f32e0c_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府应当鼓励、引导国内外经济组织依法投资、经营道路运输，积极扶持、促进道路运输业发展。 -/
def norm_116a26f32e0c_5 : Norm := ⟨"各级人民政府", "鼓励、引导国内外经济组织依法投资、经营道路运输，积极扶持、促进道路运输业发展", .require⟩
theorem cases_116a26f32e0c_5 : Cases norm_116a26f32e0c_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　交通运输主管部门应当根据道路运输市场的需求及时调整运力结构，引导运输经营者合理投放运输车辆，加强对运输市场的宏观调控，推行现代信息技术，发展安全、环保运输。 -/
def norm_116a26f32e0c_6 : Norm := ⟨"交通运输主管部门", "根据道路运输市场的需求及时调整运力结构，引导运输经营者合理投放运输车辆，加强对运输市场的宏观调控，推行现代信息技术，发展安全、环保运输", .require⟩
theorem cases_116a26f32e0c_6 : Cases norm_116a26f32e0c_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　交通运输主管部门应当做好道路客运市场信息采集工作，定期公布客运市场供求状况。 -/
def norm_116a26f32e0c_9 : Norm := ⟨"交通运输主管部门", "做好道路客运市场信息采集工作，定期公布客运市场供求状况", .require⟩
theorem cases_116a26f32e0c_9 : Cases norm_116a26f32e0c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　交通运输主管部门应当根据情况需要，采取招标的形式实施道路客运班线经营许可。 -/
def norm_116a26f32e0c_10 : Norm := ⟨"交通运输主管部门", "根据情况需要，采取招标的形式实施道路客运班线经营许可", .require⟩
theorem cases_116a26f32e0c_10 : Cases norm_116a26f32e0c_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　客运经营者应当给付旅客与其所付价款相符的客票，并按客票标明的车次、时间、地点运送旅客。 -/
def norm_116a26f32e0c_12 : Norm := ⟨"客运经营者", "给付旅客与其所付价款相符的客票，并按客票标明的车次、时间、地点运送旅客", .require⟩
theorem cases_116a26f32e0c_12 : Cases norm_116a26f32e0c_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　客运经营者应当为旅客提供良好的乘车环境和服务，保持车内设施齐备、安全有效和车辆清洁、卫生，并采取必要的措施，防止在运输过程中发生侵害旅客人身、财产安全的违法行为。 -/
def norm_116a26f32e0c_13 : Norm := ⟨"客运经营者", "为旅客提供良好的乘车环境和服务，保持车内设施齐备、安全有效和车辆清洁、卫生，并采取必要的措施，防止在运输过程中发生侵害旅客人身、财产安全的违法行为", .require⟩
theorem cases_116a26f32e0c_13 : Cases norm_116a26f32e0c_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　客运站经营者应当根据道路运输许可确定的线路、班次、车辆、站点，组织车辆进站、售票、发车，并及时公布进站客车的运输线路、车辆等级、停靠站点、班次、发车时间、票价、承运人等信息，疏导旅客，维持秩序。 -/
def norm_116a26f32e0c_29 : Norm := ⟨"客运站经营者", "根据道路运输许可确定的线路、班次、车辆、站点，组织车辆进站、售票、发车，并及时公布进站客车的运输线路、车辆等级、停靠站点、班次、发车时间、票价、承运人等信息，疏导旅客，维持秩序", .require⟩
theorem cases_116a26f32e0c_29 : Cases norm_116a26f32e0c_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　客运站经营者应当完善服务设施，向旅客提供安全、便捷、优质的服务，保持客运站清洁卫生。 -/
def norm_116a26f32e0c_30 : Norm := ⟨"客运站经营者", "完善服务设施，向旅客提供安全、便捷、优质的服务，保持客运站清洁卫生", .require⟩
theorem cases_116a26f32e0c_30 : Cases norm_116a26f32e0c_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　机动车驾驶员培训机构应当执行国家规定的教学大纲，如实填写《教学日志》和《培训记录》，建立学员档案。 -/
def norm_116a26f32e0c_33 : Norm := ⟨"机动车驾驶员培训机构", "执行国家规定的教学大纲，如实填写《教学日志》和《培训记录》，建立学员档案", .require⟩
theorem cases_116a26f32e0c_33 : Cases norm_116a26f32e0c_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　机动车维修经营者应当建立机动车维修档案，并实行档案电子化管理，机动车托修方有权查阅机动车维修档案。 -/
def norm_116a26f32e0c_35 : Norm := ⟨"机动车维修经营者", "建立机动车维修档案，并实行档案电子化管理，机动车托修方有权查阅机动车维修档案", .require⟩
theorem cases_116a26f32e0c_35 : Cases norm_116a26f32e0c_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　机动车综合性能检测机构应当符合国家规定的技术规范和标准，保证检测结果的真实性和准确性，并承担相应的法律责任。 -/
def norm_116a26f32e0c_36 : Norm := ⟨"机动车综合性能检测机构", "符合国家规定的技术规范和标准，保证检测结果的真实性和准确性，并承担相应的法律责任", .require⟩
theorem cases_116a26f32e0c_36 : Cases norm_116a26f32e0c_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　货运信息服务经营者应当保证所提供信息的准确性。 -/
def norm_116a26f32e0c_39 : Norm := ⟨"货运信息服务经营者", "保证所提供信息的准确性", .require⟩
theorem cases_116a26f32e0c_39 : Cases norm_116a26f32e0c_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　道路运输经营者和道路运输相关业务经营者应当接受交通运输主管部门依法进行的监督检查，如实说明情况并提供所需资料。 -/
def norm_116a26f32e0c_41 : Norm := ⟨"道路运输经营者和道路运输相关业务经营者", "接受交通运输主管部门依法进行的监督检查，如实说明情况并提供所需资料", .require⟩
theorem cases_116a26f32e0c_41 : Cases norm_116a26f32e0c_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　交通运输主管部门工作人员应当重点在道路运输和道路运输相关业务经营场所、客货集散地和依法设立的检查站，依法对道路运输和道路运输相关业务经营活动实施监督检查。 -/
def norm_116a26f32e0c_43 : Norm := ⟨"交通运输主管部门工作人员", "重点在道路运输和道路运输相关业务经营场所、客货集散地和依法设立的检查站，依法对道路运输和道路运输相关业务经营活动实施监督检查", .require⟩
theorem cases_116a26f32e0c_43 : Cases norm_116a26f32e0c_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　口岸国际道路运输管理机构应当加强口岸国际道路运输基础设施及信息化管理，提升便利化运输水平。 -/
def norm_116a26f32e0c_44 : Norm := ⟨"口岸国际道路运输管理机构", "加强口岸国际道路运输基础设施及信息化管理，提升便利化运输水平", .require⟩
theorem cases_116a26f32e0c_44 : Cases norm_116a26f32e0c_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　上级交通运输主管部门应当定期对下级交通运输主管部门的执法活动进行监督检查，及时纠正下级交通运输主管部门违法、不适当和不作为的行为，并依法报请有关部门追究有关人员的责任。 -/
def norm_116a26f32e0c_48 : Norm := ⟨"上级交通运输主管部门", "定期对下级交通运输主管部门的执法活动进行监督检查，及时纠正下级交通运输主管部门违法、不适当和不作为的行为，并依法报请有关部门追究有关人员的责任", .require⟩
theorem cases_116a26f32e0c_48 : Cases norm_116a26f32e0c_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　交通运输主管部门应当公开办事制度，建立举报制度，接受社会监督。 -/
def norm_116a26f32e0c_49 : Norm := ⟨"交通运输主管部门", "公开办事制度，建立举报制度，接受社会监督", .require⟩
theorem cases_116a26f32e0c_49 : Cases norm_116a26f32e0c_49 .aligned .opposed := obligation _ _

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
-/
/- 原文节选　第三条　县级以上人民政府应当将邮政业发展纳入国民经济和社会发展规划，按照国家和省有关规定承担相应的财政事权和支出责任。 -/
def norm_efd5e265efff_3 : Norm := ⟨"县级以上人民政府", "将邮政业发展纳入国民经济和社会发展规划，按照国家和省有关规定承担相应的财政事权和支出责任", .require⟩
theorem cases_efd5e265efff_3 : Cases norm_efd5e265efff_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府及其有关部门应当对邮政企业提供邮政普遍服务给予支持。 -/
def norm_efd5e265efff_6 : Norm := ⟨"各级人民政府及其有关部门", "对邮政企业提供邮政普遍服务给予支持", .require⟩
theorem cases_efd5e265efff_6 : Cases norm_efd5e265efff_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当将邮政和快递园区、邮件和快件处理中心等基础设施的布局和建设纳入国土空间规划。 -/
def norm_efd5e265efff_9 : Norm := ⟨"县级以上人民政府", "将邮政和快递园区、邮件和快件处理中心等基础设施的布局和建设纳入国土空间规划", .require⟩
theorem cases_efd5e265efff_9 : Cases norm_efd5e265efff_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当加强乡镇邮政设施和村邮站的投入和建设。 -/
def norm_efd5e265efff_12 : Norm := ⟨"县级以上人民政府", "加强乡镇邮政设施和村邮站的投入和建设", .require⟩
theorem cases_efd5e265efff_12 : Cases norm_efd5e265efff_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　邮政企业应当承担提供邮政普遍服务的义务，按照邮政普遍服务标准提供普遍服务，完善安全保障措施。 -/
def norm_efd5e265efff_15 : Norm := ⟨"邮政企业", "承担提供邮政普遍服务的义务，按照邮政普遍服务标准提供普遍服务，完善安全保障措施", .require⟩
theorem cases_efd5e265efff_15 : Cases norm_efd5e265efff_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府及邮政管理部门应当建立快递业与先进制造业、商贸业、现代农业、电子商务等关联产业和业态的协同发展机制，加强信息沟通，共享设施和网络资源，支持经营快递业务的企业入驻各类园区，引导经营快递业务的企业建立多场景灵活适用的供应链服务平台，推动融合发展。 -/
def norm_efd5e265efff_33 : Norm := ⟨"县级以上人民政府及邮政管理部门", "建立快递业与先进制造业、商贸业、现代农业、电子商务等关联产业和业态的协同发展机制，加强信息沟通，共享设施和网络资源，支持经营快递业务的企业入驻各类园区，引导经营快递业务的企业建立多场景灵活适用的供应链服务平台，推动融合发展", .require⟩
theorem cases_efd5e265efff_33 : Cases norm_efd5e265efff_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当推进县乡村三级交通运输、邮政基础设施一体化建设，促进资源和信息整合、优势互补、融合发展，鼓励运输、仓储、分拨、配送等资源和信息共享。 -/
def norm_efd5e265efff_34 : Norm := ⟨"县级以上人民政府", "推进县乡村三级交通运输、邮政基础设施一体化建设，促进资源和信息整合、优势互补、融合发展，鼓励运输、仓储、分拨、配送等资源和信息共享", .require⟩
theorem cases_efd5e265efff_34 : Cases norm_efd5e265efff_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府及邮政管理部门应当加强邮政业绿色发展工作的组织实施，支持邮政业包装、中转、运输、仓储等环节的绿色建设，鼓励、支持建设绿色分拨中心和绿色网点，促进邮政业绿色发展。 -/
def norm_efd5e265efff_35 : Norm := ⟨"县级以上人民政府及邮政管理部门", "加强邮政业绿色发展工作的组织实施，支持邮政业包装、中转、运输、仓储等环节的绿色建设，鼓励、支持建设绿色分拨中心和绿色网点，促进邮政业绿色发展", .require⟩
theorem cases_efd5e265efff_35 : Cases norm_efd5e265efff_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　邮政管理部门应当与有关部门建立协作机制，推动实现进出境邮件、快件便捷通关。 -/
def norm_efd5e265efff_38 : Norm := ⟨"邮政管理部门", "与有关部门建立协作机制，推动实现进出境邮件、快件便捷通关", .require⟩
theorem cases_efd5e265efff_38 : Cases norm_efd5e265efff_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　邮政管理部门应当建立健全监督检查制度，依法对邮政普遍服务和邮政市场进行监督检查。 -/
def norm_efd5e265efff_49 : Norm := ⟨"邮政管理部门", "建立健全监督检查制度，依法对邮政普遍服务和邮政市场进行监督检查", .require⟩
theorem cases_efd5e265efff_49 : Cases norm_efd5e265efff_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　邮政管理部门应当组织或者委托评价机构开展邮政企业、快递企业服务质量评价，并将评价结果向社会公布。 -/
def norm_efd5e265efff_50 : Norm := ⟨"邮政管理部门", "组织或者委托评价机构开展邮政企业、快递企业服务质量评价，并将评价结果向社会公布", .require⟩
theorem cases_efd5e265efff_50 : Cases norm_efd5e265efff_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　邮政企业应当建立和完善邮政普遍服务质量自查机制，定期将邮政普遍服务质量自查结果报送邮政管理部门。 -/
def norm_efd5e265efff_51 : Norm := ⟨"邮政企业", "建立和完善邮政普遍服务质量自查机制，定期将邮政普遍服务质量自查结果报送邮政管理部门", .require⟩
theorem cases_efd5e265efff_51 : Cases norm_efd5e265efff_51 .aligned .opposed := obligation _ _

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
-/
/- 原文节选　第八条　铁路运输企业应当建立健全安全生产管理制度和安全保障资金投入机制，落实企业安全生产主体责任，负责铁路用地范围内的铁路安全管理工作，接受铁路监督管理机构的监督管理，协助所在地人民政府及其有关部门的铁路安全管理工作。 -/
def norm_72b5d14dd88c_8 : Norm := ⟨"铁路运输企业", "建立健全安全生产管理制度和安全保障资金投入机制，落实企业安全生产主体责任，负责铁路用地范围内的铁路安全管理工作，接受铁路监督管理机构的监督管理，协助所在地人民政府及其有关部门的铁路安全管理工作", .require⟩
theorem cases_72b5d14dd88c_8 : Cases norm_72b5d14dd88c_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　铁路沿线各级人民政府有关部门应当落实普法责任制，加强保障铁路安全有关法律、法规和安全生产知识的宣传教育，增强安全防护意识，防范危害铁路安全的行为。 -/
def norm_72b5d14dd88c_10 : Norm := ⟨"铁路沿线各级人民政府有关部门", "落实普法责任制，加强保障铁路安全有关法律、法规和安全生产知识的宣传教育，增强安全防护意识，防范危害铁路安全的行为", .require⟩
theorem cases_72b5d14dd88c_10 : Cases norm_72b5d14dd88c_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府及其有关部门应当将铁路用地范围外两侧的山坡地划定为水土流失重点预防区，采取水土保持措施，防治水土流失。 -/
def norm_72b5d14dd88c_24 : Norm := ⟨"县级以上人民政府及其有关部门", "将铁路用地范围外两侧的山坡地划定为水土流失重点预防区，采取水土保持措施，防治水土流失", .require⟩
theorem cases_72b5d14dd88c_24 : Cases norm_72b5d14dd88c_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　铁路运输企业应当建立健全铁路旅客信用信息管理制度，记录扰乱铁路车站和列车运输秩序并危及铁路安全或者造成严重社会不良影响的失信行为，按照有关规定推送全国和地方信用信息共享平台。 -/
def norm_72b5d14dd88c_34 : Norm := ⟨"铁路运输企业", "建立健全铁路旅客信用信息管理制度，记录扰乱铁路车站和列车运输秩序并危及铁路安全或者造成严重社会不良影响的失信行为，按照有关规定推送全国和地方信用信息共享平台", .require⟩
theorem cases_72b5d14dd88c_34 : Cases norm_72b5d14dd88c_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　铁路运输企业应当遵守国家有关食品安全管理的法律、法规，加强铁路运营食品安全管理，确保食品安全。 -/
def norm_72b5d14dd88c_35 : Norm := ⟨"铁路运输企业", "遵守国家有关食品安全管理的法律、法规，加强铁路运营食品安全管理，确保食品安全", .require⟩
theorem cases_72b5d14dd88c_35 : Cases norm_72b5d14dd88c_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　铁路运输企业应当加强视频监控系统建设和维护，在车站、铁路沿线重点保护区域安装公共安全视频图像信息系统，与公安机关及地方综治部门视频图像共享平台实现联网对接。 -/
def norm_72b5d14dd88c_36 : Norm := ⟨"铁路运输企业", "加强视频监控系统建设和维护，在车站、铁路沿线重点保护区域安装公共安全视频图像信息系统，与公安机关及地方综治部门视频图像共享平台实现联网对接", .require⟩
theorem cases_72b5d14dd88c_36 : Cases norm_72b5d14dd88c_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　铁路沿线县级以上人民政府应当将铁路突发事件应急预案纳入本地区突发事件应急预案体系。 -/
def norm_72b5d14dd88c_37 : Norm := ⟨"铁路沿线县级以上人民政府", "将铁路突发事件应急预案纳入本地区突发事件应急预案体系", .require⟩
theorem cases_72b5d14dd88c_37 : Cases norm_72b5d14dd88c_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　铁路沿线县级以上人民政府应当将铁路沿线线路、车站治安防范工作纳入本地区社会治安防控体系建设，建立涉及铁路安全的矛盾纠纷排查化解机制，组织公安机关、铁路运输企业、护路联防组织等部门和单位，做好治安防范工作。 -/
def norm_72b5d14dd88c_38 : Norm := ⟨"铁路沿线县级以上人民政府", "将铁路沿线线路、车站治安防范工作纳入本地区社会治安防控体系建设，建立涉及铁路安全的矛盾纠纷排查化解机制，组织公安机关、铁路运输企业、护路联防组织等部门和单位，做好治安防范工作", .require⟩
theorem cases_72b5d14dd88c_38 : Cases norm_72b5d14dd88c_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　铁路运输企业应当按照国家有关规定配备安保力量和设施设备，制定防范和处置恐怖活动的应急预案，定期开展应急培训演练，会同公安机关重点落实好防范和处置铁路沿线恐怖活动措施。 -/
def norm_72b5d14dd88c_39 : Norm := ⟨"铁路运输企业", "按照国家有关规定配备安保力量和设施设备，制定防范和处置恐怖活动的应急预案，定期开展应急培训演练，会同公安机关重点落实好防范和处置铁路沿线恐怖活动措施", .require⟩
theorem cases_72b5d14dd88c_39 : Cases norm_72b5d14dd88c_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　铁路运输企业应当根据铁路沿线自然灾害、地质条件、线路环境等情况，建立必要的灾害监测系统。 -/
def norm_72b5d14dd88c_40 : Norm := ⟨"铁路运输企业", "根据铁路沿线自然灾害、地质条件、线路环境等情况，建立必要的灾害监测系统", .require⟩
theorem cases_72b5d14dd88c_40 : Cases norm_72b5d14dd88c_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　铁路运输企业应当遵守国家有关消防法律、法规、规章和消防技术标准，落实消防安全主体责任，制定消防安全制度、消防安全操作规程，配置符合要求的消防设施、器材，设置消防安全标志、组织防火检查，及时消除火灾隐患，制定灭火和应急疏散预案，并定期演练。 -/
def norm_72b5d14dd88c_43 : Norm := ⟨"铁路运输企业", "遵守国家有关消防法律、法规、规章和消防技术标准，落实消防安全主体责任，制定消防安全制度、消防安全操作规程，配置符合要求的消防设施、器材，设置消防安全标志、组织防火检查，及时消除火灾隐患，制定灭火和应急疏散预案，并定期演练", .require⟩
theorem cases_72b5d14dd88c_43 : Cases norm_72b5d14dd88c_43 .aligned .opposed := obligation _ _

end LocalLaw.Duty
