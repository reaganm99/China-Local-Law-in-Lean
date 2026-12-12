import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
-/
/- 原文节选　第九条　市人民代表大会及其常务委员会应当坚持和完善党委领导、人大主导、政府依托、各方参与的立法工作格局，坚持科学立法、民主立法、依法立法，通过制定、修改、废止和解释法规等多种形式，增强立法的系统性、整体性、协同性、时效性。 -/
def norm_0e62c40738f6_9 : Norm := ⟨"市人民代表大会及其常务委员会", "坚持和完善党委领导、人大主导、政府依托、各方参与的立法工作格局，坚持科学立法、民主立法、依法立法，通过制定、修改、废止和解释法规等多种形式，增强立法的系统性、整体性、协同性、时效性", .require⟩
theorem cases_0e62c40738f6_9 : Cases norm_0e62c40738f6_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　常务委员会应当通过委托立法调研、书面征求意见、听取立法建议等形式，推进各区人民代表大会常务委员会参与立法工作。 -/
def norm_0e62c40738f6_11 : Norm := ⟨"常务委员会", "通过委托立法调研、书面征求意见、听取立法建议等形式，推进各区人民代表大会常务委员会参与立法工作", .require⟩
theorem cases_0e62c40738f6_11 : Cases norm_0e62c40738f6_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　常务委员会应当编制年度立法计划，根据需要编制本届任期内的立法规划。 -/
def norm_0e62c40738f6_12 : Norm := ⟨"常务委员会", "编制年度立法计划，根据需要编制本届任期内的立法规划", .require⟩
theorem cases_0e62c40738f6_12 : Cases norm_0e62c40738f6_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　常务委员会应当组织开展立法项目课题研究、论证评估，根据经济社会发展和民主法治建设的需要，科学确定立法项目，合理安排审议项目、调研项目、项目库项目。 -/
def norm_0e62c40738f6_14 : Norm := ⟨"常务委员会", "组织开展立法项目课题研究、论证评估，根据经济社会发展和民主法治建设的需要，科学确定立法项目，合理安排审议项目、调研项目、项目库项目", .require⟩
theorem cases_0e62c40738f6_14 : Cases norm_0e62c40738f6_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　常务委员会应当向市人民代表大会报告实施立法规划和立法计划的情况。 -/
def norm_0e62c40738f6_17 : Norm := ⟨"常务委员会", "向市人民代表大会报告实施立法规划和立法计划的情况", .require⟩
theorem cases_0e62c40738f6_17 : Cases norm_0e62c40738f6_17 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　常务委员会应当加强立法宣传工作，通过召开新闻发布会等形式发布立法信息、介绍情况、回应关切。 -/
def norm_0e62c40738f6_66 : Norm := ⟨"常务委员会", "加强立法宣传工作，通过召开新闻发布会等形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_0e62c40738f6_66 : Cases norm_0e62c40738f6_66 .aligned .opposed := obligation _ _

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
-/
/- 原文节选　第八条　市人民政府应当加强建筑垃圾源头管控，建立健全建筑垃圾减量化工作机制，将建筑垃圾减量化纳入绿色低碳发展和生态文明建设体系。 -/
def norm_e953b6735b21_8 : Norm := ⟨"市人民政府", "加强建筑垃圾源头管控，建立健全建筑垃圾减量化工作机制，将建筑垃圾减量化纳入绿色低碳发展和生态文明建设体系", .require⟩
theorem cases_e953b6735b21_8 : Cases norm_e953b6735b21_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　建设单位应当将建筑垃圾减量化目标和措施纳入招标文件、合同文本，将建筑垃圾减量化措施费用纳入工程概算。 -/
def norm_e953b6735b21_11 : Norm := ⟨"建设单位", "将建筑垃圾减量化目标和措施纳入招标文件、合同文本，将建筑垃圾减量化措施费用纳入工程概算", .require⟩
theorem cases_e953b6735b21_11 : Cases norm_e953b6735b21_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　工程施工单位应当编制建筑垃圾处理方案，并在开工五日前将建筑垃圾处理方案报工程所在地城市管理主管部门备案。 -/
def norm_e953b6735b21_12 : Norm := ⟨"工程施工单位", "编制建筑垃圾处理方案，并在开工五日前将建筑垃圾处理方案报工程所在地城市管理主管部门备案", .require⟩
theorem cases_e953b6735b21_12 : Cases norm_e953b6735b21_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市城市管理主管部门应当会同自然资源和城乡建设、住房和城市更新等主管部门制定装修垃圾收集点的设置以及装修垃圾收集、运输的规范，向社会公布并组织实施。 -/
def norm_e953b6735b21_15 : Norm := ⟨"市城市管理主管部门", "会同自然资源和城乡建设、住房和城市更新等主管部门制定装修垃圾收集点的设置以及装修垃圾收集、运输的规范，向社会公布并组织实施", .require⟩
theorem cases_e953b6735b21_15 : Cases norm_e953b6735b21_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　建筑垃圾运输单位应当建立完善建筑垃圾运输管理制度，保证运输车辆符合建筑垃圾运输管理规范。 -/
def norm_e953b6735b21_18 : Norm := ⟨"建筑垃圾运输单位", "建立完善建筑垃圾运输管理制度，保证运输车辆符合建筑垃圾运输管理规范", .require⟩
theorem cases_e953b6735b21_18 : Cases norm_e953b6735b21_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市城市管理主管部门应当会同发展改革、自然资源和城乡建设、住房和城市更新、生态环境等部门，组织编制建筑垃圾利用和处置场所专项规划报市人民政府批准后实施，并纳入本级国土空间规划。 -/
def norm_e953b6735b21_20 : Norm := ⟨"市城市管理主管部门", "会同发展改革、自然资源和城乡建设、住房和城市更新、生态环境等部门，组织编制建筑垃圾利用和处置场所专项规划报市人民政府批准后实施，并纳入本级国土空间规划", .require⟩
theorem cases_e953b6735b21_20 : Cases norm_e953b6735b21_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　建筑垃圾利用和处置单位不得擅自关闭建筑垃圾利用和处置场所或者无正当理由拒绝接收建筑垃圾。 -/
def norm_e953b6735b21_26 : Norm := ⟨"建筑垃圾利用和处置单位", "擅自关闭建筑垃圾利用和处置场所或者无正当理由拒绝接收建筑垃圾", .forbid⟩
theorem cases_e953b6735b21_26 : Cases norm_e953b6735b21_26 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　市城市管理主管部门应当会同相关部门建立完善全市互联共享的建筑垃圾管理综合信息平台，实现建筑垃圾全过程信息化管理。 -/
def norm_e953b6735b21_27 : Norm := ⟨"市城市管理主管部门", "会同相关部门建立完善全市互联共享的建筑垃圾管理综合信息平台，实现建筑垃圾全过程信息化管理", .require⟩
theorem cases_e953b6735b21_27 : Cases norm_e953b6735b21_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府应当建立建筑垃圾跨区协同处置和生态保护补偿机制，推进处置设施共建共享，提高协同处置能力。 -/
def norm_e953b6735b21_31 : Norm := ⟨"市人民政府", "建立建筑垃圾跨区协同处置和生态保护补偿机制，推进处置设施共建共享，提高协同处置能力", .require⟩
theorem cases_e953b6735b21_31 : Cases norm_e953b6735b21_31 .aligned .opposed := obligation _ _

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
-/
/- 原文节选　第二十六条　城市管理部门应当建立户外广告设置日常监督管理制度，统一建立电子信息系统，设置电子标签，共享相关管理信息，方便社会公众查询和监督。 -/
def norm_4cf09c1a358b_26 : Norm := ⟨"城市管理部门", "建立户外广告设置日常监督管理制度，统一建立电子信息系统，设置电子标签，共享相关管理信息，方便社会公众查询和监督", .require⟩
theorem cases_4cf09c1a358b_26 : Cases norm_4cf09c1a358b_26 .aligned .opposed := obligation _ _

/- 《鄂州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5
-/
/- 原文节选　第六条　企业事业单位和其他生产经营者应当遵守法律法规的规定，采取有效措施以及使用新技术、新工艺，防止和减少扬尘污染，对其污染造成的损害依法承担责任。 -/
def norm_07c1cb5ad336_6 : Norm := ⟨"企业事业单位和其他生产经营者", "遵守法律法规的规定，采取有效措施以及使用新技术、新工艺，防止和减少扬尘污染，对其污染造成的损害依法承担责任", .require⟩
theorem cases_07c1cb5ad336_6 : Cases norm_07c1cb5ad336_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　建设单位应当将扬尘污染防治费用作为不可竞争费用列入工程造价，专项用于扬尘污染防治，在施工合同中明确施工单位扬尘污染防治责任并督促落实。 -/
def norm_07c1cb5ad336_7 : Norm := ⟨"建设单位", "将扬尘污染防治费用作为不可竞争费用列入工程造价，专项用于扬尘污染防治，在施工合同中明确施工单位扬尘污染防治责任并督促落实", .require⟩
theorem cases_07c1cb5ad336_7 : Cases norm_07c1cb5ad336_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　施工单位应当制定并落实施工现场扬尘污染防治方案，保障扬尘污染防治费用专款专用，在施工工地出入口等显著位置公示扬尘污染防治措施、责任主体以及负责人、扬尘污染监督管理主管部门、举报方式等信息，接受社会监督。 -/
def norm_07c1cb5ad336_8 : Norm := ⟨"施工单位", "制定并落实施工现场扬尘污染防治方案，保障扬尘污染防治费用专款专用，在施工工地出入口等显著位置公示扬尘污染防治措施、责任主体以及负责人、扬尘污染监督管理主管部门、举报方式等信息，接受社会监督", .require⟩
theorem cases_07c1cb5ad336_8 : Cases norm_07c1cb5ad336_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　生态环境主管部门应当会同有关部门确定重点扬尘污染源并向社会公布。 -/
def norm_07c1cb5ad336_21 : Norm := ⟨"生态环境主管部门", "会同有关部门确定重点扬尘污染源并向社会公布", .require⟩
theorem cases_07c1cb5ad336_21 : Cases norm_07c1cb5ad336_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　任何单位和个人应当自觉履行扬尘污染防治义务，有权对扬尘污染违法行为进行劝阻、投诉或者举报。 -/
def norm_07c1cb5ad336_23 : Norm := ⟨"任何单位和个人", "自觉履行扬尘污染防治义务，有权对扬尘污染违法行为进行劝阻、投诉或者举报", .require⟩
theorem cases_07c1cb5ad336_23 : Cases norm_07c1cb5ad336_23 .aligned .opposed := obligation _ _

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
-/
/- 原文节选　第二十条　教育行政主管部门和教育机构应当推进文明校园建设，建立校园文明行为规范，加强青少年文明行为教育。 -/
def norm_abfb1bdaf2ed_20 : Norm := ⟨"教育行政主管部门和教育机构", "推进文明校园建设，建立校园文明行为规范，加强青少年文明行为教育", .require⟩
theorem cases_abfb1bdaf2ed_20 : Cases norm_abfb1bdaf2ed_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　卫生计生行政主管部门应当加强公共场所卫生监督管理工作，进一步改善医疗服务，维护公平就医环境。 -/
def norm_abfb1bdaf2ed_22 : Norm := ⟨"卫生计生行政主管部门", "加强公共场所卫生监督管理工作，进一步改善医疗服务，维护公平就医环境", .require⟩
theorem cases_abfb1bdaf2ed_22 : Cases norm_abfb1bdaf2ed_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　互联网信息管理部门应当完善互联网信息内容管理和监督机制，及时制止网络不文明行为。 -/
def norm_abfb1bdaf2ed_25 : Norm := ⟨"互联网信息管理部门", "完善互联网信息内容管理和监督机制，及时制止网络不文明行为", .require⟩
theorem cases_abfb1bdaf2ed_25 : Cases norm_abfb1bdaf2ed_25 .aligned .opposed := obligation _ _

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
-/
/- 原文节选　第八条　区级以上人民政府水行政主管部门应当根据湖泊保护总体规划，按照管理权限，组织对列入湖泊保护名录的湖泊分别拟定湖泊保护详细规划，征求生态环境、自然资源和城乡建设、城市管理等相关部门和公众意见，报本级人民政府批准后公布实施，并报本级人民代表大会常务委员会和上级水行政主管部门备案。 -/
def norm_2def3514f422_8 : Norm := ⟨"区级以上人民政府水行政主管部门", "根据湖泊保护总体规划，按照管理权限，组织对列入湖泊保护名录的湖泊分别拟定湖泊保护详细规划，征求生态环境、自然资源和城乡建设、城市管理等相关部门和公众意见，报本级人民政府批准后公布实施，并报本级人民代表大会常务委员会和上级水行政主管部门备案", .require⟩
theorem cases_2def3514f422_8 : Cases norm_2def3514f422_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市生态环境主管部门应当加强湖泊水生态环境质量监测能力建设，提高监测频率，每月至少监测一次，并向社会公布监测信息。 -/
def norm_2def3514f422_23 : Norm := ⟨"市生态环境主管部门", "加强湖泊水生态环境质量监测能力建设，提高监测频率，每月至少监测一次，并向社会公布监测信息", .require⟩
theorem cases_2def3514f422_23 : Cases norm_2def3514f422_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当根据湖泊保护总体规划和详细规划，制定湖泊生态修复规划，明确湖泊生态修复目标，建立湖泊生态修复投入、补偿机制。 -/
def norm_2def3514f422_25 : Norm := ⟨"市人民政府", "根据湖泊保护总体规划和详细规划，制定湖泊生态修复规划，明确湖泊生态修复目标，建立湖泊生态修复投入、补偿机制", .require⟩
theorem cases_2def3514f422_25 : Cases norm_2def3514f422_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当科学实施梁子湖水系、花马湖水系、洋澜湖水系等连通工程，构建流域生态水网，增大湖泊水体流动性，增强湖泊水体自净能力，促进湖泊生态环境改善和生态功能恢复。 -/
def norm_2def3514f422_26 : Norm := ⟨"市人民政府", "科学实施梁子湖水系、花马湖水系、洋澜湖水系等连通工程，构建流域生态水网，增大湖泊水体流动性，增强湖泊水体自净能力，促进湖泊生态环境改善和生态功能恢复", .require⟩
theorem cases_2def3514f422_26 : Cases norm_2def3514f422_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府应当会同相邻地区人民政府建立跨市湖泊联合管理和信息共享机制，协调湖泊保护工作。 -/
def norm_2def3514f422_33 : Norm := ⟨"市人民政府", "会同相邻地区人民政府建立跨市湖泊联合管理和信息共享机制，协调湖泊保护工作", .require⟩
theorem cases_2def3514f422_33 : Cases norm_2def3514f422_33 .aligned .opposed := obligation _ _

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
-/
/- 原文节选　第七条　市人民政府应当制定现代物流业发展规划，并与国土空间规划、综合交通规划等相互衔接，统筹现代物流业发展与安全。 -/
def norm_f56d63836b01_7 : Norm := ⟨"市人民政府", "制定现代物流业发展规划，并与国土空间规划、综合交通规划等相互衔接，统筹现代物流业发展与安全", .require⟩
theorem cases_f56d63836b01_7 : Cases norm_f56d63836b01_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市发展改革部门应当负责推动实施全市现代物流业发展规划，并会同有关部门组织编制包括物流枢纽、物流通道、配送网络等内容的现代物流基础设施建设专项规划。 -/
def norm_f56d63836b01_8 : Norm := ⟨"市发展改革部门", "负责推动实施全市现代物流业发展规划，并会同有关部门组织编制包括物流枢纽、物流通道、配送网络等内容的现代物流基础设施建设专项规划", .require⟩
theorem cases_f56d63836b01_8 : Cases norm_f56d63836b01_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市交通运输部门应当制定物流多式联运体系建设计划并组织实施，完善花湖国际机场和三江港多式联运相关基础设施，构建铁路、水运、公路、航空一体化多式联运体系。 -/
def norm_f56d63836b01_9 : Norm := ⟨"市交通运输部门", "制定物流多式联运体系建设计划并组织实施，完善花湖国际机场和三江港多式联运相关基础设施，构建铁路、水运、公路、航空一体化多式联运体系", .require⟩
theorem cases_f56d63836b01_9 : Cases norm_f56d63836b01_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　物流发展主管部门和数据等部门应当加强智慧物流体系建设，推进物流领域跨部门信息互联互通、数据开放共享，加强数据监管，保障数据安全。 -/
def norm_f56d63836b01_12 : Norm := ⟨"物流发展主管部门和数据等部门", "加强智慧物流体系建设，推进物流领域跨部门信息互联互通、数据开放共享，加强数据监管，保障数据安全", .require⟩
theorem cases_f56d63836b01_12 : Cases norm_f56d63836b01_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市场监督管理部门应当会同有关部门指导并推广物流企业的标准化建设，监督物流企业实施国家标准、行业标准。 -/
def norm_f56d63836b01_21 : Norm := ⟨"市场监督管理部门", "会同有关部门指导并推广物流企业的标准化建设，监督物流企业实施国家标准、行业标准", .require⟩
theorem cases_f56d63836b01_21 : Cases norm_f56d63836b01_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当设立现代物流业发展专项资金，支持物流业发展。 -/
def norm_f56d63836b01_24 : Norm := ⟨"市人民政府", "设立现代物流业发展专项资金，支持物流业发展", .require⟩
theorem cases_f56d63836b01_24 : Cases norm_f56d63836b01_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当在国土空间规划中，统筹安排物流仓储用地。 -/
def norm_f56d63836b01_26 : Norm := ⟨"市人民政府", "在国土空间规划中，统筹安排物流仓储用地", .require⟩
theorem cases_f56d63836b01_26 : Cases norm_f56d63836b01_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　交通运输部门应当会同应急管理等部门建立健全应急物流机制，完善应急物流设施布局，充分发挥社会物流作用，提升应急物流保障能力。 -/
def norm_f56d63836b01_28 : Norm := ⟨"交通运输部门", "会同应急管理等部门建立健全应急物流机制，完善应急物流设施布局，充分发挥社会物流作用，提升应急物流保障能力", .require⟩
theorem cases_f56d63836b01_28 : Cases norm_f56d63836b01_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当推进现代物流业区域协同发展，重点推进鄂州与周边城市航空物流、港口航运一体化发展。 -/
def norm_f56d63836b01_29 : Norm := ⟨"市人民政府", "推进现代物流业区域协同发展，重点推进鄂州与周边城市航空物流、港口航运一体化发展", .require⟩
theorem cases_f56d63836b01_29 : Cases norm_f56d63836b01_29 .aligned .opposed := obligation _ _

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
-/
/- 原文节选　第四条　市人民政府应当加强对长港河保护工作的组织领导和统筹协调，将长港河保护工作纳入国民经济和社会发展规划。 -/
def norm_749cfb72197b_4 : Norm := ⟨"市人民政府", "加强对长港河保护工作的组织领导和统筹协调，将长港河保护工作纳入国民经济和社会发展规划", .require⟩
theorem cases_749cfb72197b_4 : Cases norm_749cfb72197b_4 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　水行政主管部门应当加强闸站安全监管，依法查处在闸站管理区域垂钓、游泳、装机抽水以及停泊与闸站管理无关的船只等行为。 -/
def norm_749cfb72197b_15 : Norm := ⟨"水行政主管部门", "加强闸站安全监管，依法查处在闸站管理区域垂钓、游泳、装机抽水以及停泊与闸站管理无关的船只等行为", .require⟩
theorem cases_749cfb72197b_15 : Cases norm_749cfb72197b_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市水行政主管部门应当定期监测河道淤积情况，根据清淤疏浚规划和监测情况，制定河道清淤疏浚年度计划，经市人民政府批准后组织实施。 -/
def norm_749cfb72197b_23 : Norm := ⟨"市水行政主管部门", "定期监测河道淤积情况，根据清淤疏浚规划和监测情况，制定河道清淤疏浚年度计划，经市人民政府批准后组织实施", .require⟩
theorem cases_749cfb72197b_23 : Cases norm_749cfb72197b_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　生态环境主管部门应当在长港河各区跨界断面设置水质监测点，对河道水质状况进行实时监测和预警。 -/
def norm_749cfb72197b_24 : Norm := ⟨"生态环境主管部门", "在长港河各区跨界断面设置水质监测点，对河道水质状况进行实时监测和预警", .require⟩
theorem cases_749cfb72197b_24 : Cases norm_749cfb72197b_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　水行政主管部门应当根据生态调水制度，科学确定和监测长港河的生态流量。 -/
def norm_749cfb72197b_26 : Norm := ⟨"水行政主管部门", "根据生态调水制度，科学确定和监测长港河的生态流量", .require⟩
theorem cases_749cfb72197b_26 : Cases norm_749cfb72197b_26 .aligned .opposed := obligation _ _

/- 《鄂州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0
-/
/- 原文节选　第六条　餐饮服务业行业协会应当充分发挥行业自律、引导、服务作用，积极宣传和推广餐饮服务业油烟污染防治先进技术和方法，规范餐饮服务业油烟排放行为。 -/
def norm_641d34ee6e63_6 : Norm := ⟨"餐饮服务业行业协会", "充分发挥行业自律、引导、服务作用，积极宣传和推广餐饮服务业油烟污染防治先进技术和方法，规范餐饮服务业油烟排放行为", .require⟩
theorem cases_641d34ee6e63_6 : Cases norm_641d34ee6e63_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当建立由生态环境、城市管理、市场监督管理、自然资源和城乡建设、住房和城市更新、公安等主管部门参加的联席会议制度，及时协调解决餐饮服务业油烟污染防治工作中的重大事项。 -/
def norm_641d34ee6e63_8 : Norm := ⟨"市人民政府", "建立由生态环境、城市管理、市场监督管理、自然资源和城乡建设、住房和城市更新、公安等主管部门参加的联席会议制度，及时协调解决餐饮服务业油烟污染防治工作中的重大事项", .require⟩
theorem cases_641d34ee6e63_8 : Cases norm_641d34ee6e63_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　生态环境主管部门应当与城市管理等部门建立信息互通和协调联动机制，及时移送案件线索，对案件进行认定和技术核准。 -/
def norm_641d34ee6e63_10 : Norm := ⟨"生态环境主管部门", "与城市管理等部门建立信息互通和协调联动机制，及时移送案件线索，对案件进行认定和技术核准", .require⟩
theorem cases_641d34ee6e63_10 : Cases norm_641d34ee6e63_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　餐饮服务业经营者应当对油烟净化等污染防治设施进行维护保养，保持正常使用，并建立清洗、维护台账。 -/
def norm_641d34ee6e63_16 : Norm := ⟨"餐饮服务业经营者", "对油烟净化等污染防治设施进行维护保养，保持正常使用，并建立清洗、维护台账", .require⟩
theorem cases_641d34ee6e63_16 : Cases norm_641d34ee6e63_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　高污染燃料禁燃区内的餐饮服务业经营者应当按照规定使用天然气、页岩气、液化石油气、电等清洁能源。 -/
def norm_641d34ee6e63_18 : Norm := ⟨"高污染燃料禁燃区内的餐饮服务业经营者", "按照规定使用天然气、页岩气、液化石油气、电等清洁能源", .require⟩
theorem cases_641d34ee6e63_18 : Cases norm_641d34ee6e63_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　生态环境主管部门应当对餐饮服务业经营者油烟达标排放进行现场检测，检测结果向社会公布。 -/
def norm_641d34ee6e63_21 : Norm := ⟨"生态环境主管部门", "对餐饮服务业经营者油烟达标排放进行现场检测，检测结果向社会公布", .require⟩
theorem cases_641d34ee6e63_21 : Cases norm_641d34ee6e63_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当建立餐饮服务业油烟排放智能监控平台，对餐饮服务业经营者油烟净化设施运行、油烟排放情况进行实时监督管理。 -/
def norm_641d34ee6e63_22 : Norm := ⟨"市人民政府", "建立餐饮服务业油烟排放智能监控平台，对餐饮服务业经营者油烟净化设施运行、油烟排放情况进行实时监督管理", .require⟩
theorem cases_641d34ee6e63_22 : Cases norm_641d34ee6e63_22 .aligned .opposed := obligation _ _

end LocalLaw.Duty
