import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《大连区域性金融中心建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11
-/
/- 原文节选　第五条　市人民政府应当加强对大连区域性金融中心建设的组织领导工作。 -/
def norm_69e62f032dd4_5 : Norm := ⟨"市人民政府", "加强对大连区域性金融中心建设的组织领导工作", .require⟩
theorem cases_69e62f032dd4_5 : Cases norm_69e62f032dd4_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当健全发展金融业和金融市场的激励、引导、保障机制，制定促进、鼓励大连区域性金融中心建设和金融业发展的政策、措施。 -/
def norm_69e62f032dd4_8 : Norm := ⟨"市人民政府", "健全发展金融业和金融市场的激励、引导、保障机制，制定促进、鼓励大连区域性金融中心建设和金融业发展的政策、措施", .require⟩
theorem cases_69e62f032dd4_8 : Cases norm_69e62f032dd4_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当组织金融工作部门及其他有关部门，编制大连区域性金融中心建设规划，并将其纳入国民经济和社会发展规划。 -/
def norm_69e62f032dd4_9 : Norm := ⟨"市人民政府", "组织金融工作部门及其他有关部门，编制大连区域性金融中心建设规划，并将其纳入国民经济和社会发展规划", .require⟩
theorem cases_69e62f032dd4_9 : Cases norm_69e62f032dd4_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市及区（市）县人民政府有关部门应当完善金融功能区的市政公用基础设施，改善金融机构办公和商务活动的服务环境。 -/
def norm_69e62f032dd4_12 : Norm := ⟨"市及区（市）县人民政府有关部门", "完善金融功能区的市政公用基础设施，改善金融机构办公和商务活动的服务环境", .require⟩
theorem cases_69e62f032dd4_12 : Cases norm_69e62f032dd4_12 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当建立巨灾风险补偿、保费补贴等机制，支持发展农业保险、责任保险、小额贷款保证保险、商业健康保险、商业养老保险等。 -/
def norm_69e62f032dd4_19 : Norm := ⟨"市人民政府", "建立巨灾风险补偿、保费补贴等机制，支持发展农业保险、责任保险、小额贷款保证保险、商业健康保险、商业养老保险等", .require⟩
theorem cases_69e62f032dd4_19 : Cases norm_69e62f032dd4_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府应当配合国家金融管理部门优化金融市场参与者结构，发展各类投资基金、保险基金、企业年金、信托资金等机构投资者。 -/
def norm_69e62f032dd4_21 : Norm := ⟨"市人民政府", "配合国家金融管理部门优化金融市场参与者结构，发展各类投资基金、保险基金、企业年金、信托资金等机构投资者", .require⟩
theorem cases_69e62f032dd4_21 : Cases norm_69e62f032dd4_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府应当加强政策扶持，支持发展小额贷款、融资担保、股权投资、融资租赁、商业保理、地方金融资产管理公司以及典当行等机构。 -/
def norm_69e62f032dd4_28 : Norm := ⟨"市人民政府", "加强政策扶持，支持发展小额贷款、融资担保、股权投资、融资租赁、商业保理、地方金融资产管理公司以及典当行等机构", .require⟩
theorem cases_69e62f032dd4_28 : Cases norm_69e62f032dd4_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当根据经济社会发展和产业结构调整升级需要，引导金融资源向科技创新、航运物流、绿色环保、战略性新兴产业、民生服务等领域以及中小微企业配置。 -/
def norm_69e62f032dd4_29 : Norm := ⟨"市人民政府", "根据经济社会发展和产业结构调整升级需要，引导金融资源向科技创新、航运物流、绿色环保、战略性新兴产业、民生服务等领域以及中小微企业配置", .require⟩
theorem cases_69e62f032dd4_29 : Cases norm_69e62f032dd4_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当完善金融人才政策，制定金融人才培养、引进计划，鼓励金融人才的培养和引进。 -/
def norm_69e62f032dd4_32 : Norm := ⟨"市人民政府", "完善金融人才政策，制定金融人才培养、引进计划，鼓励金融人才的培养和引进", .require⟩
theorem cases_69e62f032dd4_32 : Cases norm_69e62f032dd4_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市人民政府应当依据本市经济、社会发展实际，确定金融创新发展重点领域，建立金融创新的体制机制，支持和鼓励金融机构产品创新、业务创新和服务创新。 -/
def norm_69e62f032dd4_34 : Norm := ⟨"市人民政府", "依据本市经济、社会发展实际，确定金融创新发展重点领域，建立金融创新的体制机制，支持和鼓励金融机构产品创新、业务创新和服务创新", .require⟩
theorem cases_69e62f032dd4_34 : Cases norm_69e62f032dd4_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府有关部门应当优化行政审批流程，为金融机构、交易场所、相关中介服务机构等提供公开透明、便捷高效的行政服务。 -/
def norm_69e62f032dd4_35 : Norm := ⟨"市人民政府有关部门", "优化行政审批流程，为金融机构、交易场所、相关中介服务机构等提供公开透明、便捷高效的行政服务", .require⟩
theorem cases_69e62f032dd4_35 : Cases norm_69e62f032dd4_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府应当完善社会信用体系和信用管理制度，逐步建立企业、社会组织和个人信用征信、评信体系和奖惩机制，维护公平有序的金融市场环境。 -/
def norm_69e62f032dd4_36 : Norm := ⟨"市人民政府", "完善社会信用体系和信用管理制度，逐步建立企业、社会组织和个人信用征信、评信体系和奖惩机制，维护公平有序的金融市场环境", .require⟩
theorem cases_69e62f032dd4_36 : Cases norm_69e62f032dd4_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民政府有关部门应当完善金融创新成果保护机制，加强对金融创新成果的商标权、专利权、著作权和商业秘密等知识产权的保护。 -/
def norm_69e62f032dd4_37 : Norm := ⟨"市人民政府有关部门", "完善金融创新成果保护机制，加强对金融创新成果的商标权、专利权、著作权和商业秘密等知识产权的保护", .require⟩
theorem cases_69e62f032dd4_37 : Cases norm_69e62f032dd4_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市及区（市）县人民政府应当通过媒体等多种形式，宣传普及金融知识，开展金融风险防范意识教育。 -/
def norm_69e62f032dd4_38 : Norm := ⟨"市及区（市）县人民政府", "通过媒体等多种形式，宣传普及金融知识，开展金融风险防范意识教育", .require⟩
theorem cases_69e62f032dd4_38 : Cases norm_69e62f032dd4_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府金融工作部门应当配合国家金融管理部门建立健全金融综合监管、金融风险评估、预警和应急处置机制，防控金融风险。 -/
def norm_69e62f032dd4_39 : Norm := ⟨"市人民政府金融工作部门", "配合国家金融管理部门建立健全金融综合监管、金融风险评估、预警和应急处置机制，防控金融风险", .require⟩
theorem cases_69e62f032dd4_39 : Cases norm_69e62f032dd4_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市及区（市）县人民政府有关部门应当依法加强对非法金融活动的预防和打击，配合国家金融管理部门做好反洗钱、反假币等工作。 -/
def norm_69e62f032dd4_40 : Norm := ⟨"市及区（市）县人民政府有关部门", "依法加强对非法金融活动的预防和打击，配合国家金融管理部门做好反洗钱、反假币等工作", .require⟩
theorem cases_69e62f032dd4_40 : Cases norm_69e62f032dd4_40 .aligned .opposed := obligation _ _

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
-/
/- 原文节选　第二十二条　代表应当按时出席市人民代表大会会议。 -/
def norm_212099df0f53_22 : Norm := ⟨"代表", "按时出席市人民代表大会会议", .require⟩
theorem cases_212099df0f53_22 : Cases norm_212099df0f53_22 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　调查委员会应当就调查情况向市人民代表大会提出报告。 -/
def norm_212099df0f53_60 : Norm := ⟨"调查委员会", "就调查情况向市人民代表大会提出报告", .require⟩
theorem cases_212099df0f53_60 : Cases norm_212099df0f53_60 .aligned .opposed := obligation _ _

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
-/
/- 原文节选　第六条　市及区（市）县人民政府应当开展循环经济宣传、教育和科学知识普及工作，推广发展循环经济的经验。 -/
def norm_97356cbeecd9_6 : Norm := ⟨"市及区（市）县人民政府", "开展循环经济宣传、教育和科学知识普及工作，推广发展循环经济的经验", .require⟩
theorem cases_97356cbeecd9_6 : Cases norm_97356cbeecd9_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府循环经济发展综合管理部门应当依据国家循环经济评价指标体系，会同有关主管部门拟定本市的循环经济评价指标体系和统计、核算制度，报市人民政府批准后公布实施。 -/
def norm_97356cbeecd9_8 : Norm := ⟨"市人民政府循环经济发展综合管理部门", "依据国家循环经济评价指标体系，会同有关主管部门拟定本市的循环经济评价指标体系和统计、核算制度，报市人民政府批准后公布实施", .require⟩
theorem cases_97356cbeecd9_8 : Cases norm_97356cbeecd9_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府循环经济发展综合管理部门应当会同有关主管部门建立发展循环经济的信息系统和技术服务体系。 -/
def norm_97356cbeecd9_9 : Norm := ⟨"市人民政府循环经济发展综合管理部门", "会同有关主管部门建立发展循环经济的信息系统和技术服务体系", .require⟩
theorem cases_97356cbeecd9_9 : Cases norm_97356cbeecd9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　企业应当依照国家、省和本市有关资源节约、综合利用及减少污染物排放的规定组织生产、经营活动。 -/
def norm_97356cbeecd9_12 : Norm := ⟨"企业", "依照国家、省和本市有关资源节约、综合利用及减少污染物排放的规定组织生产、经营活动", .require⟩
theorem cases_97356cbeecd9_12 : Cases norm_97356cbeecd9_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　建筑废物回收及建筑废物综合利用主管部门应当建立建筑废物的回收、利用体系。 -/
def norm_97356cbeecd9_25 : Norm := ⟨"建筑废物回收及建筑废物综合利用主管部门", "建立建筑废物的回收、利用体系", .require⟩
theorem cases_97356cbeecd9_25 : Cases norm_97356cbeecd9_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市及区（市）县人民政府应当建立城乡生活垃圾分类收集和资源化、减量化设施，完善垃圾分类回收体系建设。 -/
def norm_97356cbeecd9_29 : Norm := ⟨"市及区（市）县人民政府", "建立城乡生活垃圾分类收集和资源化、减量化设施，完善垃圾分类回收体系建设", .require⟩
theorem cases_97356cbeecd9_29 : Cases norm_97356cbeecd9_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市及区（市）县人民政府应当设立专项资金，支持循环经济的科技研究开发、循环经济技术和产品的示范与推广、重大循环经济项目的实施、发展循环经济的信息服务等。 -/
def norm_97356cbeecd9_32 : Norm := ⟨"市及区（市）县人民政府", "设立专项资金，支持循环经济的科技研究开发、循环经济技术和产品的示范与推广、重大循环经济项目的实施、发展循环经济的信息服务等", .require⟩
theorem cases_97356cbeecd9_32 : Cases norm_97356cbeecd9_32 .aligned .opposed := obligation _ _

/- 《大连市推进东北亚国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54
-/
/- 原文节选　第四条　市人民政府应当加强对推进大连东北亚国际航运中心建设工作的领导。 -/
def norm_701ef0267459_4 : Norm := ⟨"市人民政府", "加强对推进大连东北亚国际航运中心建设工作的领导", .require⟩
theorem cases_701ef0267459_4 : Cases norm_701ef0267459_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　航运相关行业协会应当加强行业自律和行业诚信建设，规范行业秩序，维护行业和会员的合法权益，增进与国内外相关协会之间的交流合作，促进航运市场公平竞争和有序发展。 -/
def norm_701ef0267459_6 : Norm := ⟨"航运相关行业协会", "加强行业自律和行业诚信建设，规范行业秩序，维护行业和会员的合法权益，增进与国内外相关协会之间的交流合作，促进航运市场公平竞争和有序发展", .require⟩
theorem cases_701ef0267459_6 : Cases norm_701ef0267459_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当根据国家部署和大连东北亚国际航运中心建设总体目标，编制大连东北亚国际航运中心建设规划，并组织实施。 -/
def norm_701ef0267459_7 : Norm := ⟨"市人民政府", "根据国家部署和大连东北亚国际航运中心建设总体目标，编制大连东北亚国际航运中心建设规划，并组织实施", .require⟩
theorem cases_701ef0267459_7 : Cases norm_701ef0267459_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当规划构建布局合理、功能互补的航运服务产业集聚区，制定政策措施，吸引相关行业主体和功能性机构向本市集聚。 -/
def norm_701ef0267459_9 : Norm := ⟨"市人民政府", "规划构建布局合理、功能互补的航运服务产业集聚区，制定政策措施，吸引相关行业主体和功能性机构向本市集聚", .require⟩
theorem cases_701ef0267459_9 : Cases norm_701ef0267459_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市交通运输主管部门应当会同相关部门，科学统筹岸线、码头、航道和锚地等各项资源,调整优化港口布局，完善航道、锚地等公共基础设施建设。 -/
def norm_701ef0267459_10 : Norm := ⟨"市交通运输主管部门", "会同相关部门，科学统筹岸线、码头、航道和锚地等各项资源,调整优化港口布局，完善航道、锚地等公共基础设施建设", .require⟩
theorem cases_701ef0267459_10 : Cases norm_701ef0267459_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　港口经营人应当采取措施，统筹协调港口资源，为航运相关企业提供港口服务，拓展贸易、金融和咨询等现代港口服务功能。 -/
def norm_701ef0267459_12 : Norm := ⟨"港口经营人", "采取措施，统筹协调港口资源，为航运相关企业提供港口服务，拓展贸易、金融和咨询等现代港口服务功能", .require⟩
theorem cases_701ef0267459_12 : Cases norm_701ef0267459_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当编制大连市邮轮产业发展规划，推进大连中国邮轮旅游发展试验区建设。 -/
def norm_701ef0267459_14 : Norm := ⟨"市人民政府", "编制大连市邮轮产业发展规划，推进大连中国邮轮旅游发展试验区建设", .require⟩
theorem cases_701ef0267459_14 : Cases norm_701ef0267459_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市邮政管理部门应当会同相关部门采取措施，促进邮政和快递集疏中心建设，建设在东北亚有影响力的空港国际邮件互换局。 -/
def norm_701ef0267459_16 : Norm := ⟨"市邮政管理部门", "会同相关部门采取措施，促进邮政和快递集疏中心建设，建设在东北亚有影响力的空港国际邮件互换局", .require⟩
theorem cases_701ef0267459_16 : Cases norm_701ef0267459_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当构建以海铁联运、空铁联运为核心，海地、空地等为补充，覆盖东北、连接亚欧市场的多式联运网络体系。 -/
def norm_701ef0267459_17 : Norm := ⟨"市人民政府", "构建以海铁联运、空铁联运为核心，海地、空地等为补充，覆盖东北、连接亚欧市场的多式联运网络体系", .require⟩
theorem cases_701ef0267459_17 : Cases norm_701ef0267459_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府金融工作部门应当会同国家金融监管部门驻连机构采取措施，鼓励商业银行在本市设立船舶融资中心，鼓励保险机构在本市设立航运物流保险运营中心。 -/
def norm_701ef0267459_23 : Norm := ⟨"市人民政府金融工作部门", "会同国家金融监管部门驻连机构采取措施，鼓励商业银行在本市设立船舶融资中心，鼓励保险机构在本市设立航运物流保险运营中心", .require⟩
theorem cases_701ef0267459_23 : Cases norm_701ef0267459_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市科学技术行政部门应当会同发展改革等部门制定引导政策，鼓励航运装备制造企业、高等院校及科研机构加强安全、高效、节能、环保等航运新技术、新材料和新工艺研发。 -/
def norm_701ef0267459_27 : Norm := ⟨"市科学技术行政部门", "会同发展改革等部门制定引导政策，鼓励航运装备制造企业、高等院校及科研机构加强安全、高效、节能、环保等航运新技术、新材料和新工艺研发", .require⟩
theorem cases_701ef0267459_27 : Cases norm_701ef0267459_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府及相关部门应当落实环渤海水域船舶排放控制区要求，定期开展船舶污染基础信息调查，开展码头污染综合治理，强化船舶污染监管和海上溢油风险防范能力。 -/
def norm_701ef0267459_29 : Norm := ⟨"市人民政府及相关部门", "落实环渤海水域船舶排放控制区要求，定期开展船舶污染基础信息调查，开展码头污染综合治理，强化船舶污染监管和海上溢油风险防范能力", .require⟩
theorem cases_701ef0267459_29 : Cases norm_701ef0267459_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市口岸部门应当协调驻连海关、海事、边检等口岸查验单位建立并公布航运管理权力清单和责任清单，建设稳定、公平、透明、可预期的航运、口岸及物流业发展营商环境。 -/
def norm_701ef0267459_30 : Norm := ⟨"市口岸部门", "协调驻连海关、海事、边检等口岸查验单位建立并公布航运管理权力清单和责任清单，建设稳定、公平、透明、可预期的航运、口岸及物流业发展营商环境", .require⟩
theorem cases_701ef0267459_30 : Cases norm_701ef0267459_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市口岸部门应当协调驻连海关采取措施，推进全国通关一体化，完善口岸监管设施建设，改革调整物流监管模式，加快海关监管信息化建设，为口岸进出境货物提供高效、便捷的通关服务。 -/
def norm_701ef0267459_31 : Norm := ⟨"市口岸部门", "协调驻连海关采取措施，推进全国通关一体化，完善口岸监管设施建设，改革调整物流监管模式，加快海关监管信息化建设，为口岸进出境货物提供高效、便捷的通关服务", .require⟩
theorem cases_701ef0267459_31 : Cases norm_701ef0267459_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市口岸部门应当协调驻连海事部门采取措施，依法简化船舶登记手续，完善船舶登记内容，优化船舶登记及相关业务流程，为船舶营运、融资、保险、修造、交易等提供便捷高效的船舶登记服务。 -/
def norm_701ef0267459_32 : Norm := ⟨"市口岸部门", "协调驻连海事部门采取措施，依法简化船舶登记手续，完善船舶登记内容，优化船舶登记及相关业务流程，为船舶营运、融资、保险、修造、交易等提供便捷高效的船舶登记服务", .require⟩
theorem cases_701ef0267459_32 : Cases norm_701ef0267459_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市口岸部门应当协调驻连边检部门采取措施，在口岸实施无纸化申报和人脸识别等技术运用，为航运企业提供便捷高效的边检查验服务。 -/
def norm_701ef0267459_33 : Norm := ⟨"市口岸部门", "协调驻连边检部门采取措施，在口岸实施无纸化申报和人脸识别等技术运用，为航运企业提供便捷高效的边检查验服务", .require⟩
theorem cases_701ef0267459_33 : Cases norm_701ef0267459_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市交通运输主管部门应当协调驻连船舶检验机构采取措施，提高船舶检验服务能力，为航运相关企业、修造船企业等提供便捷高效的船舶检验综合服务。 -/
def norm_701ef0267459_34 : Norm := ⟨"市交通运输主管部门", "协调驻连船舶检验机构采取措施，提高船舶检验服务能力，为航运相关企业、修造船企业等提供便捷高效的船舶检验综合服务", .require⟩
theorem cases_701ef0267459_34 : Cases norm_701ef0267459_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市交通运输主管部门应当会同驻连海事等部门采取措施，健全和完善引航服务规范，公开收费标准，为进出大连口岸的船舶提供高效、安全、便捷的引航服务。 -/
def norm_701ef0267459_35 : Norm := ⟨"市交通运输主管部门", "会同驻连海事等部门采取措施，健全和完善引航服务规范，公开收费标准，为进出大连口岸的船舶提供高效、安全、便捷的引航服务", .require⟩
theorem cases_701ef0267459_35 : Cases norm_701ef0267459_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市交通运输主管部门应当会同市人力资源和社会保障等部门完善航运高层次人才政策，制定航运高层次人才培养、引进计划。 -/
def norm_701ef0267459_36 : Norm := ⟨"市交通运输主管部门", "会同市人力资源和社会保障等部门完善航运高层次人才政策，制定航运高层次人才培养、引进计划", .require⟩
theorem cases_701ef0267459_36 : Cases norm_701ef0267459_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　本市登记设立的仲裁机构应当根据专业需要，吸收具有专业知识的人员为仲裁员，提高航运仲裁专业化水平和国际化程度，扩大仲裁业务范围。 -/
def norm_701ef0267459_37 : Norm := ⟨"本市登记设立的仲裁机构", "根据专业需要，吸收具有专业知识的人员为仲裁员，提高航运仲裁专业化水平和国际化程度，扩大仲裁业务范围", .require⟩
theorem cases_701ef0267459_37 : Cases norm_701ef0267459_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市人民政府应当建立大连东北亚国际航运中心建设工作考核制度，对承担航运中心建设职责的相关部门进行考核，推动航运中心建设各项工作开展。 -/
def norm_701ef0267459_42 : Norm := ⟨"市人民政府", "建立大连东北亚国际航运中心建设工作考核制度，对承担航运中心建设职责的相关部门进行考核，推动航运中心建设各项工作开展", .require⟩
theorem cases_701ef0267459_42 : Cases norm_701ef0267459_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市人民政府应当向市人民代表大会常务委员会报告大连东北亚国际航运中心建设分阶段目标完成情况。 -/
def norm_701ef0267459_43 : Norm := ⟨"市人民政府", "向市人民代表大会常务委员会报告大连东北亚国际航运中心建设分阶段目标完成情况", .require⟩
theorem cases_701ef0267459_43 : Cases norm_701ef0267459_43 .aligned .opposed := obligation _ _

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
-/
/- 原文节选　第六条　市及区（市）县精神文明建设工作机构应当建立文明行为促进工作联席会议制度，统筹协调文明行为促进工作。 -/
def norm_32261f92ae51_6 : Norm := ⟨"市及区（市）县精神文明建设工作机构", "建立文明行为促进工作联席会议制度，统筹协调文明行为促进工作", .require⟩
theorem cases_32261f92ae51_6 : Cases norm_32261f92ae51_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市及区（市）县人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，推动文明行为促进工作与经济社会协调发展。 -/
def norm_32261f92ae51_7 : Norm := ⟨"市及区（市）县人民政府", "将文明行为促进工作纳入国民经济和社会发展规划，推动文明行为促进工作与经济社会协调发展", .require⟩
theorem cases_32261f92ae51_7 : Cases norm_32261f92ae51_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市及区（市）县人民政府有关部门应当按照各自职责做好与文明行为促进有关的工作。 -/
def norm_32261f92ae51_8 : Norm := ⟨"市及区（市）县人民政府有关部门", "按照各自职责做好与文明行为促进有关的工作", .require⟩
theorem cases_32261f92ae51_8 : Cases norm_32261f92ae51_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　单位和个人应当积极参与文明行为促进工作。 -/
def norm_32261f92ae51_9 : Norm := ⟨"单位和个人", "积极参与文明行为促进工作", .require⟩
theorem cases_32261f92ae51_9 : Cases norm_32261f92ae51_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　公民应当遵守法律法规，尊重公序良俗，践行市民公约、村规民约、学生守则、行业规范等文明行为规范，积极参与社会公德、职业道德、家庭美德、个人品德建设，自觉抵制不文明行为。 -/
def norm_32261f92ae51_10 : Norm := ⟨"公民", "遵守法律法规，尊重公序良俗，践行市民公约、村规民约、学生守则、行业规范等文明行为规范，积极参与社会公德、职业道德、家庭美德、个人品德建设，自觉抵制不文明行为", .require⟩
theorem cases_32261f92ae51_10 : Cases norm_32261f92ae51_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公民应当遵守网络信息管理的法律法规，自觉维护网络安全和秩序。 -/
def norm_32261f92ae51_15 : Norm := ⟨"公民", "遵守网络信息管理的法律法规，自觉维护网络安全和秩序", .require⟩
theorem cases_32261f92ae51_15 : Cases norm_32261f92ae51_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公民应当尊重志愿者，珍惜志愿者的奉献成果，积极参与志愿服务活动。 -/
def norm_32261f92ae51_21 : Norm := ⟨"公民", "尊重志愿者，珍惜志愿者的奉献成果，积极参与志愿服务活动", .require⟩
theorem cases_32261f92ae51_21 : Cases norm_32261f92ae51_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市及区（市）县人民政府及精神文明建设工作机构应当建立、健全文明行为促进目标责任制和考评制度，将相关责任单位开展文明行为促进工作的情况，纳入年度考核体系并进行检查、考核。 -/
def norm_32261f92ae51_25 : Norm := ⟨"市及区（市）县人民政府及精神文明建设工作机构", "建立、健全文明行为促进目标责任制和考评制度，将相关责任单位开展文明行为促进工作的情况，纳入年度考核体系并进行检查、考核", .require⟩
theorem cases_32261f92ae51_25 : Cases norm_32261f92ae51_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府应当建立文明行为信用激励机制，建立文明行为信用积分制度，将公民的文明行为信用积分纳入统一的社会信用体系，对公民文明行为给予激励。 -/
def norm_32261f92ae51_27 : Norm := ⟨"市人民政府", "建立文明行为信用激励机制，建立文明行为信用积分制度，将公民的文明行为信用积分纳入统一的社会信用体系，对公民文明行为给予激励", .require⟩
theorem cases_32261f92ae51_27 : Cases norm_32261f92ae51_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市及区（市）县人民政府应当在人员密集的公共场所设立展示和纪念设施，宣传道德模范、身边好人、见义勇为人员等模范人物和先进事迹。 -/
def norm_32261f92ae51_28 : Norm := ⟨"市及区（市）县人民政府", "在人员密集的公共场所设立展示和纪念设施，宣传道德模范、身边好人、见义勇为人员等模范人物和先进事迹", .require⟩
theorem cases_32261f92ae51_28 : Cases norm_32261f92ae51_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市精神文明建设工作机构应当定期对全市文明促进工作进行评估，必要时提出需要重点治理的不文明行为清单，并向社会公布。 -/
def norm_32261f92ae51_35 : Norm := ⟨"市精神文明建设工作机构", "定期对全市文明促进工作进行评估，必要时提出需要重点治理的不文明行为清单，并向社会公布", .require⟩
theorem cases_32261f92ae51_35 : Cases norm_32261f92ae51_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市精神文明建设工作机构应当会同新闻媒体及有关部门设立不文明行为曝光平台，对社会反响强烈、群众反映集中、造成恶劣社会影响的不文明行为依法予以曝光。 -/
def norm_32261f92ae51_36 : Norm := ⟨"市精神文明建设工作机构", "会同新闻媒体及有关部门设立不文明行为曝光平台，对社会反响强烈、群众反映集中、造成恶劣社会影响的不文明行为依法予以曝光", .require⟩
theorem cases_32261f92ae51_36 : Cases norm_32261f92ae51_36 .aligned .opposed := obligation _ _

/- 《大连市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec
-/
/- 原文节选　第四条　市及区（市）县人民政府应当将残疾人事业经费列入财政预算，残疾人事业经费随着国民经济发展和财政收入增长逐步增加。 -/
def norm_074fdcd7c4ad_4 : Norm := ⟨"市及区（市）县人民政府", "将残疾人事业经费列入财政预算，残疾人事业经费随着国民经济发展和财政收入增长逐步增加", .require⟩
theorem cases_074fdcd7c4ad_4 : Cases norm_074fdcd7c4ad_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　市及区（市）县人民政府应当按照彩票公益金的使用宗旨，逐步加大彩票公益金支持残疾人事业的力度。 -/
def norm_074fdcd7c4ad_5 : Norm := ⟨"市及区（市）县人民政府", "按照彩票公益金的使用宗旨，逐步加大彩票公益金支持残疾人事业的力度", .require⟩
theorem cases_074fdcd7c4ad_5 : Cases norm_074fdcd7c4ad_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市及区（市）县人民政府应当将残疾人服务体系纳入政府公共服务体系，保证残疾人服务设施建设与需求相适应，并将残疾人服务设施建设纳入城乡公益性建设项目，给予重点扶持。 -/
def norm_074fdcd7c4ad_6 : Norm := ⟨"市及区（市）县人民政府", "将残疾人服务体系纳入政府公共服务体系，保证残疾人服务设施建设与需求相适应，并将残疾人服务设施建设纳入城乡公益性建设项目，给予重点扶持", .require⟩
theorem cases_074fdcd7c4ad_6 : Cases norm_074fdcd7c4ad_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市及区（市）县人民政府应当有计划地开展残疾预防工作，建立健全出生缺陷预防和早期发现、早期治疗机制。 -/
def norm_074fdcd7c4ad_8 : Norm := ⟨"市及区（市）县人民政府", "有计划地开展残疾预防工作，建立健全出生缺陷预防和早期发现、早期治疗机制", .require⟩
theorem cases_074fdcd7c4ad_8 : Cases norm_074fdcd7c4ad_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　教育主管部门应当与同级残疾人联合会建立残疾人教育工作联系制度，指定专门机构或者人员负责残疾人教育工作。 -/
def norm_074fdcd7c4ad_11 : Norm := ⟨"教育主管部门", "与同级残疾人联合会建立残疾人教育工作联系制度，指定专门机构或者人员负责残疾人教育工作", .require⟩
theorem cases_074fdcd7c4ad_11 : Cases norm_074fdcd7c4ad_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　普通高等学校应当优先帮助全日制本、专科在读残疾学生和残疾人家庭子女申请国家助学贷款。 -/
def norm_074fdcd7c4ad_13 : Norm := ⟨"普通高等学校", "优先帮助全日制本、专科在读残疾学生和残疾人家庭子女申请国家助学贷款", .require⟩
theorem cases_074fdcd7c4ad_13 : Cases norm_074fdcd7c4ad_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市及区（市）县人民政府应当开发适合残疾人就业的公益性岗位。 -/
def norm_074fdcd7c4ad_15 : Norm := ⟨"市及区（市）县人民政府", "开发适合残疾人就业的公益性岗位", .require⟩
theorem cases_074fdcd7c4ad_15 : Cases norm_074fdcd7c4ad_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　建设部门应当会同规划主管部门、残疾人联合会等编制无障碍设施建设规划，报同级人民政府批准后实施。 -/
def norm_074fdcd7c4ad_26 : Norm := ⟨"建设部门", "会同规划主管部门、残疾人联合会等编制无障碍设施建设规划，报同级人民政府批准后实施", .require⟩
theorem cases_074fdcd7c4ad_26 : Cases norm_074fdcd7c4ad_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　有关部门应当按照国家有关规定，为符合条件的残疾人驾驶汽车创造条件。 -/
def norm_074fdcd7c4ad_29 : Norm := ⟨"有关部门", "按照国家有关规定，为符合条件的残疾人驾驶汽车创造条件", .require⟩
theorem cases_074fdcd7c4ad_29 : Cases norm_074fdcd7c4ad_29 .aligned .opposed := obligation _ _

/- 《大连市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f6a1e60dd
-/
/- 原文节选　第三条　市及区（市）县人民政府应当坚持预防为主、防御与救助相结合的工作方针，加强对防震减灾工作的领导，建立和完善考核机制，将防震减灾工作纳入本级国民经济和社会发展规划，所需经费列入财政预算。 -/
def norm_ed5be2a05b62_3 : Norm := ⟨"市及区（市）县人民政府", "坚持预防为主、防御与救助相结合的工作方针，加强对防震减灾工作的领导，建立和完善考核机制，将防震减灾工作纳入本级国民经济和社会发展规划，所需经费列入财政预算", .require⟩
theorem cases_ed5be2a05b62_3 : Cases norm_ed5be2a05b62_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　市及区（市）县地震工作主管部门应当会同同级有关部门，组织编制本行政区域的防震减灾规划，并做好防震减灾规划与其他各相关规划之间的衔接。 -/
def norm_ed5be2a05b62_5 : Norm := ⟨"市及区（市）县地震工作主管部门", "会同同级有关部门，组织编制本行政区域的防震减灾规划，并做好防震减灾规划与其他各相关规划之间的衔接", .require⟩
theorem cases_ed5be2a05b62_5 : Cases norm_ed5be2a05b62_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市及区（市）县人民政府应当组织开展防震减灾知识的宣传教育，增强公民的防震减灾意识，提高全社会的防震减灾能力。 -/
def norm_ed5be2a05b62_6 : Norm := ⟨"市及区（市）县人民政府", "组织开展防震减灾知识的宣传教育，增强公民的防震减灾意识，提高全社会的防震减灾能力", .require⟩
theorem cases_ed5be2a05b62_6 : Cases norm_ed5be2a05b62_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市及区（市）县人民政府应当鼓励、支持防震减灾的科学技术研究，推广防震减灾新技术、新工艺、新材料的应用，加强交流与合作，提高防震减灾工作水平。 -/
def norm_ed5be2a05b62_7 : Norm := ⟨"市及区（市）县人民政府", "鼓励、支持防震减灾的科学技术研究，推广防震减灾新技术、新工艺、新材料的应用，加强交流与合作，提高防震减灾工作水平", .require⟩
theorem cases_ed5be2a05b62_7 : Cases norm_ed5be2a05b62_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市及区（市）县地震工作主管部门应当加强海域地震活动的监测预测工作，推进海岛地震监测台站建设，提高海域地震活动监测预测能力。 -/
def norm_ed5be2a05b62_9 : Norm := ⟨"市及区（市）县地震工作主管部门", "加强海域地震活动的监测预测工作，推进海岛地震监测台站建设，提高海域地震活动监测预测能力", .require⟩
theorem cases_ed5be2a05b62_9 : Cases norm_ed5be2a05b62_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市及区（市）县人民政府应当加强对地震监测设施和地震观测环境的保护工作。 -/
def norm_ed5be2a05b62_10 : Norm := ⟨"市及区（市）县人民政府", "加强对地震监测设施和地震观测环境的保护工作", .require⟩
theorem cases_ed5be2a05b62_10 : Cases norm_ed5be2a05b62_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市及区（市）县人民政府应当加强地震群测群防工作，加大对群测群防所需设备和人员培训的投入，提高群测群防水平。 -/
def norm_ed5be2a05b62_12 : Norm := ⟨"市及区（市）县人民政府", "加强地震群测群防工作，加大对群测群防所需设备和人员培训的投入，提高群测群防水平", .require⟩
theorem cases_ed5be2a05b62_12 : Cases norm_ed5be2a05b62_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市及区（市）县人民政府负责项目审批的部门应当将抗震设防要求纳入建设项目管理内容。 -/
def norm_ed5be2a05b62_15 : Norm := ⟨"市及区（市）县人民政府负责项目审批的部门", "将抗震设防要求纳入建设项目管理内容", .require⟩
theorem cases_ed5be2a05b62_15 : Cases norm_ed5be2a05b62_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市及区（市）县人民政府有关部门应当加强对农村公共设施和村民住宅建设的抗震设防管理和技术指导工作，推广符合当地实际的抗震设计方案，引导和扶持农村建造符合抗震设防要求的公共设施和村民住宅。 -/
def norm_ed5be2a05b62_18 : Norm := ⟨"市及区（市）县人民政府有关部门", "加强对农村公共设施和村民住宅建设的抗震设防管理和技术指导工作，推广符合当地实际的抗震设计方案，引导和扶持农村建造符合抗震设防要求的公共设施和村民住宅", .require⟩
theorem cases_ed5be2a05b62_18 : Cases norm_ed5be2a05b62_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市及区（市）县人民政府应当组织有关部门，利用城市广场、体育场馆、绿地、公园、学校操场等室内外公共设施，因地制宜建设地震应急避难场所，统筹安排所需的交通、供水、供电、排污、物资储备等设备设施。 -/
def norm_ed5be2a05b62_19 : Norm := ⟨"市及区（市）县人民政府", "组织有关部门，利用城市广场、体育场馆、绿地、公园、学校操场等室内外公共设施，因地制宜建设地震应急避难场所，统筹安排所需的交通、供水、供电、排污、物资储备等设备设施", .require⟩
theorem cases_ed5be2a05b62_19 : Cases norm_ed5be2a05b62_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市及区（市）县人民政府及其有关部门应当按照相关标准开展安全示范社区、防震减灾科普宣传示范学校和科普教育基地建设。 -/
def norm_ed5be2a05b62_21 : Norm := ⟨"市及区（市）县人民政府及其有关部门", "按照相关标准开展安全示范社区、防震减灾科普宣传示范学校和科普教育基地建设", .require⟩
theorem cases_ed5be2a05b62_21 : Cases norm_ed5be2a05b62_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市及区（市）县人民政府及其有关部门和乡镇人民政府应当依法制定本行政区域的地震应急预案和本部门的地震应急预案。 -/
def norm_ed5be2a05b62_23 : Norm := ⟨"市及区（市）县人民政府及其有关部门和乡镇人民政府", "依法制定本行政区域的地震应急预案和本部门的地震应急预案", .require⟩
theorem cases_ed5be2a05b62_23 : Cases norm_ed5be2a05b62_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市及区（市）县人民政府应当建立健全地震应急物资储备、调拨、配送、征用和监督管理机制，保障地震应急物资供应。 -/
def norm_ed5be2a05b62_27 : Norm := ⟨"市及区（市）县人民政府", "建立健全地震应急物资储备、调拨、配送、征用和监督管理机制，保障地震应急物资供应", .require⟩
theorem cases_ed5be2a05b62_27 : Cases norm_ed5be2a05b62_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市及区（市）县人民政府应当依法加强对防震减灾规划和地震应急预案的编制与实施、地震应急避难场所的设置与管理、防震减灾知识宣传教育、地震应急救援演练和地震灾害应急救援队伍培训等工作的监督检查。 -/
def norm_ed5be2a05b62_28 : Norm := ⟨"市及区（市）县人民政府", "依法加强对防震减灾规划和地震应急预案的编制与实施、地震应急避难场所的设置与管理、防震减灾知识宣传教育、地震应急救援演练和地震灾害应急救援队伍培训等工作的监督检查", .require⟩
theorem cases_ed5be2a05b62_28 : Cases norm_ed5be2a05b62_28 .aligned .opposed := obligation _ _

/- 《大连东北亚国际物流中心建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61d82e672869
-/
/- 原文节选　第四条　市及有关区（市）县人民政府应当加强对大连东北亚国际物流中心建设工作的组织领导，将大连东北亚国际物流中心建设纳入本行政区国民经济和社会发展规划。 -/
def norm_a847682e649c_4 : Norm := ⟨"市及有关区（市）县人民政府", "加强对大连东北亚国际物流中心建设工作的组织领导，将大连东北亚国际物流中心建设纳入本行政区国民经济和社会发展规划", .require⟩
theorem cases_a847682e649c_4 : Cases norm_a847682e649c_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　物流相关行业协会应当加强行业自律，引导公平竞争和诚信经营，维护行业和会员的合法权益，提供技术交流、人才培训、信息咨询等服务，促进行业健康发展。 -/
def norm_a847682e649c_5 : Norm := ⟨"物流相关行业协会", "加强行业自律，引导公平竞争和诚信经营，维护行业和会员的合法权益，提供技术交流、人才培训、信息咨询等服务，促进行业健康发展", .require⟩
theorem cases_a847682e649c_5 : Cases norm_a847682e649c_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当依据国家部署、本市国民经济和社会发展规划以及国土空间总体规划编制大连东北亚国际物流中心发展规划（以下简称发展规划），并组织实施。 -/
def norm_a847682e649c_6 : Norm := ⟨"市人民政府", "依据国家部署、本市国民经济和社会发展规划以及国土空间总体规划编制大连东北亚国际物流中心发展规划（以下简称发展规划），并组织实施", .require⟩
theorem cases_a847682e649c_6 : Cases norm_a847682e649c_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当围绕共建“一带一路”、建设交通强国，立足建设东北海陆大通道，加强本市与环渤海、东北、东南沿海等国内地区，与东北亚、东南亚、欧洲等境外地区之间的物流通道建设，提升大连东北亚国际物流中心的辐射能力。 -/
def norm_a847682e649c_9 : Norm := ⟨"市人民政府", "围绕共建“一带一路”、建设交通强国，立足建设东北海陆大通道，加强本市与环渤海、东北、东南沿海等国内地区，与东北亚、东南亚、欧洲等境外地区之间的物流通道建设，提升大连东北亚国际物流中心的辐射能力", .require⟩
theorem cases_a847682e649c_9 : Cases norm_a847682e649c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当加快推进新一代信息基础设施建设，建立物流公共信息服务平台，推动交通运输、公安交管、商务、市场监督管理、口岸等主管部门和铁路、港口、航空等单位逐步向社会依法开放与物流相关的公共数据，实现公共数据共享。 -/
def norm_a847682e649c_13 : Norm := ⟨"市人民政府", "加快推进新一代信息基础设施建设，建立物流公共信息服务平台，推动交通运输、公安交管、商务、市场监督管理、口岸等主管部门和铁路、港口、航空等单位逐步向社会依法开放与物流相关的公共数据，实现公共数据共享", .require⟩
theorem cases_a847682e649c_13 : Cases norm_a847682e649c_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府及其有关部门应当推动物流业与制造业、商贸业、农林牧渔业以及金融业的融合发展。 -/
def norm_a847682e649c_18 : Norm := ⟨"市人民政府及其有关部门", "推动物流业与制造业、商贸业、农林牧渔业以及金融业的融合发展", .require⟩
theorem cases_a847682e649c_18 : Cases norm_a847682e649c_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当研究制定相关政策，加大资金扶持力度，支持大连东北亚国际物流中心建设。 -/
def norm_a847682e649c_25 : Norm := ⟨"市人民政府", "研究制定相关政策，加大资金扶持力度，支持大连东北亚国际物流中心建设", .require⟩
theorem cases_a847682e649c_25 : Cases norm_a847682e649c_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府应当统筹安排大连东北亚国际物流中心建设及其配套公共服务设施用地，对物流园区、配送中心等物流业发展用地优先纳入年度土地利用计划和供应计划予以保障。 -/
def norm_a847682e649c_27 : Norm := ⟨"市人民政府", "统筹安排大连东北亚国际物流中心建设及其配套公共服务设施用地，对物流园区、配送中心等物流业发展用地优先纳入年度土地利用计划和供应计划予以保障", .require⟩
theorem cases_a847682e649c_27 : Cases norm_a847682e649c_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府及其有关部门应当按照各自职责，建立健全物流领域安全生产监督管理体制机制，强化重大物流基础设施安全和信息安全保护，提升物流安全建设能力。 -/
def norm_a847682e649c_28 : Norm := ⟨"市人民政府及其有关部门", "按照各自职责，建立健全物流领域安全生产监督管理体制机制，强化重大物流基础设施安全和信息安全保护，提升物流安全建设能力", .require⟩
theorem cases_a847682e649c_28 : Cases norm_a847682e649c_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府口岸主管部门应当推动海关、出入境边防检查等口岸查验机构采取措施，提高口岸数字化、智慧化服务水平，为物流企业通关便利化提供优质服务。 -/
def norm_a847682e649c_29 : Norm := ⟨"市人民政府口岸主管部门", "推动海关、出入境边防检查等口岸查验机构采取措施，提高口岸数字化、智慧化服务水平，为物流企业通关便利化提供优质服务", .require⟩
theorem cases_a847682e649c_29 : Cases norm_a847682e649c_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府应当健全大连东北亚国际物流中心建设工作考核制度，对承担物流中心建设职责的有关部门进行考核，推动物流中心建设各项工作开展。 -/
def norm_a847682e649c_31 : Norm := ⟨"市人民政府", "健全大连东北亚国际物流中心建设工作考核制度，对承担物流中心建设职责的有关部门进行考核，推动物流中心建设各项工作开展", .require⟩
theorem cases_a847682e649c_31 : Cases norm_a847682e649c_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当向市人民代表大会常务委员会报告大连东北亚国际物流中心建设分阶段目标完成情况。 -/
def norm_a847682e649c_32 : Norm := ⟨"市人民政府", "向市人民代表大会常务委员会报告大连东北亚国际物流中心建设分阶段目标完成情况", .require⟩
theorem cases_a847682e649c_32 : Cases norm_a847682e649c_32 .aligned .opposed := obligation _ _

/- 《大连太平湾合作创新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
-/
/- 原文节选　第十八条　市人民政府有关部门应当完善人才服务的具体措施，为合作创新区所需人才在户口迁入、子女入学、医疗服务等方面提供便利条件。 -/
def norm_45c98f39f27d_18 : Norm := ⟨"市人民政府有关部门", "完善人才服务的具体措施，为合作创新区所需人才在户口迁入、子女入学、医疗服务等方面提供便利条件", .require⟩
theorem cases_45c98f39f27d_18 : Cases norm_45c98f39f27d_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府应当向市人民代表大会常务委员会报告合作创新区分阶段目标完成情况。 -/
def norm_45c98f39f27d_28 : Norm := ⟨"市人民政府", "向市人民代表大会常务委员会报告合作创新区分阶段目标完成情况", .require⟩
theorem cases_45c98f39f27d_28 : Cases norm_45c98f39f27d_28 .aligned .opposed := obligation _ _

/- 《大连市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8afb83951
-/
/- 原文节选　第五条　市及区（市）县人民政府应当将不可移动文物保护事业纳入本级国民经济和社会发展规划，所需经费列入本级财政预算，并随着财政收入增长而增加。 -/
def norm_6d93b3acc809_5 : Norm := ⟨"市及区（市）县人民政府", "将不可移动文物保护事业纳入本级国民经济和社会发展规划，所需经费列入本级财政预算，并随着财政收入增长而增加", .require⟩
theorem cases_6d93b3acc809_5 : Cases norm_6d93b3acc809_5 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　文物主管部门应当依据政府审定的不可移动文物名录，及时向规划、房屋征收等主管部门和土地储备机构通报本行政区域内不可移动文物的名称、位置、保护级别、保护措施和期限等情况。 -/
def norm_6d93b3acc809_17 : Norm := ⟨"文物主管部门", "依据政府审定的不可移动文物名录，及时向规划、房屋征收等主管部门和土地储备机构通报本行政区域内不可移动文物的名称、位置、保护级别、保护措施和期限等情况", .require⟩
theorem cases_6d93b3acc809_17 : Cases norm_6d93b3acc809_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　文物主管部门应当与不可移动文物的保护管理责任人签订保护管理责任书。 -/
def norm_6d93b3acc809_18 : Norm := ⟨"文物主管部门", "与不可移动文物的保护管理责任人签订保护管理责任书", .require⟩
theorem cases_6d93b3acc809_18 : Cases norm_6d93b3acc809_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　文物主管部门应当履行职责，建立不可移动文物保护的监督管理制度，对不可移动文物保护情况进行日常检查和定期巡查，发现安全隐患及时提出整改意见，依法查处危害不可移动文物安全和损害不可移动文物的行为。 -/
def norm_6d93b3acc809_21 : Norm := ⟨"文物主管部门", "履行职责，建立不可移动文物保护的监督管理制度，对不可移动文物保护情况进行日常检查和定期巡查，发现安全隐患及时提出整改意见，依法查处危害不可移动文物安全和损害不可移动文物的行为", .require⟩
theorem cases_6d93b3acc809_21 : Cases norm_6d93b3acc809_21 .aligned .opposed := obligation _ _

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
-/
/- 原文节选　第九条　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，健全立法工作机制，发挥在地方立法工作中的主导作用。 -/
def norm_36c6976a8d08_9 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调，健全立法工作机制，发挥在地方立法工作中的主导作用", .require⟩
theorem cases_36c6976a8d08_9 : Cases norm_36c6976a8d08_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　常务委员会应当根据全市经济社会发展和民主法治建设的需要，通过编制五年立法规划、专项立法规划、年度立法计划和专项立法计划等形式，加强对立法工作的统筹安排。 -/
def norm_36c6976a8d08_17 : Norm := ⟨"常务委员会", "根据全市经济社会发展和民主法治建设的需要，通过编制五年立法规划、专项立法规划、年度立法计划和专项立法计划等形式，加强对立法工作的统筹安排", .require⟩
theorem cases_36c6976a8d08_17 : Cases norm_36c6976a8d08_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　有关部门和单位应当根据年度立法计划的安排，按照保证立法质量的要求，做好地方性法规草案起草、调研论证等工作，按时提交地方性法规草案等相关文件。 -/
def norm_36c6976a8d08_23 : Norm := ⟨"有关部门和单位", "根据年度立法计划的安排，按照保证立法质量的要求，做好地方性法规草案起草、调研论证等工作，按时提交地方性法规草案等相关文件", .require⟩
theorem cases_36c6976a8d08_23 : Cases norm_36c6976a8d08_23 .aligned .opposed := obligation _ _

/- 原文节选　第八十二条　常务委员会应当根据维护法制统一的原则和改革发展的需要，以及全国人民代表大会常务委员会、省人民代表大会常务委员会的要求，及时对地方性法规进行清理。 -/
def norm_36c6976a8d08_82 : Norm := ⟨"常务委员会", "根据维护法制统一的原则和改革发展的需要，以及全国人民代表大会常务委员会、省人民代表大会常务委员会的要求，及时对地方性法规进行清理", .require⟩
theorem cases_36c6976a8d08_82 : Cases norm_36c6976a8d08_82 .aligned .opposed := obligation _ _

/- 原文节选　第九十一条　常务委员会应当加强备案审查制度和能力建设，完善备案审查工作程序，健全主动审查、联合审查等工作机制，推动法律法规的有效实施。 -/
def norm_36c6976a8d08_91 : Norm := ⟨"常务委员会", "加强备案审查制度和能力建设，完善备案审查工作程序，健全主动审查、联合审查等工作机制，推动法律法规的有效实施", .require⟩
theorem cases_36c6976a8d08_91 : Cases norm_36c6976a8d08_91 .aligned .opposed := obligation _ _

/- 《大连市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d
-/
/- 原文节选　第二十三条　市人民政府应当根据本规定，制定市人民政府向市人大常委会报告重大事项的具体办法。 -/
def norm_99d4e1d7223e_23 : Norm := ⟨"市人民政府", "根据本规定，制定市人民政府向市人大常委会报告重大事项的具体办法", .require⟩
theorem cases_99d4e1d7223e_23 : Cases norm_99d4e1d7223e_23 .aligned .opposed := obligation _ _

/- 《大连市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197
-/
/- 原文节选　第二十一条　消费者应当遵守体育场所的管理制度和公共秩序，服从工作人员管理，爱护体育场所的设施、设备和器材。 -/
def norm_94c101192deb_21 : Norm := ⟨"消费者", "遵守体育场所的管理制度和公共秩序，服从工作人员管理，爱护体育场所的设施、设备和器材", .require⟩
theorem cases_94c101192deb_21 : Cases norm_94c101192deb_21 .aligned .opposed := obligation _ _

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
-/
/- 原文节选　第六条　市及有关区（市）县人民政府应当制定突发公共供水污染应急预案，建立公共供水安全保障体系和紧急状态管制机制，确保供水用水安全。 -/
def norm_eebe28fada6e_6 : Norm := ⟨"市及有关区（市）县人民政府", "制定突发公共供水污染应急预案，建立公共供水安全保障体系和紧急状态管制机制，确保供水用水安全", .require⟩
theorem cases_eebe28fada6e_6 : Cases norm_eebe28fada6e_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市及有关区（市）县人民政府应当保证公共供水水源水质达到国家规定的水质标准。 -/
def norm_eebe28fada6e_8 : Norm := ⟨"市及有关区（市）县人民政府", "保证公共供水水源水质达到国家规定的水质标准", .require⟩
theorem cases_eebe28fada6e_8 : Cases norm_eebe28fada6e_8 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　供水企业应当对公共供水管道及其附属设施进行定期巡查和经常性维护，保证其正常、安全运行，防止漏水、爆裂等事故发生。 -/
def norm_eebe28fada6e_17 : Norm := ⟨"供水企业", "对公共供水管道及其附属设施进行定期巡查和经常性维护，保证其正常、安全运行，防止漏水、爆裂等事故发生", .require⟩
theorem cases_eebe28fada6e_17 : Cases norm_eebe28fada6e_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　供水企业应当保持不间断供水。 -/
def norm_eebe28fada6e_18 : Norm := ⟨"供水企业", "保持不间断供水", .require⟩
theorem cases_eebe28fada6e_18 : Cases norm_eebe28fada6e_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　供水企业应当按照国家有关规定设置管网测压点，做好水压监测工作，确保公共供水管网压力符合国家规定的标准。 -/
def norm_eebe28fada6e_20 : Norm := ⟨"供水企业", "按照国家有关规定设置管网测压点，做好水压监测工作，确保公共供水管网压力符合国家规定的标准", .require⟩
theorem cases_eebe28fada6e_20 : Cases norm_eebe28fada6e_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　二次供水设施的管理人应当建立蓄水池（箱）等供水设施清洗消毒制度，保证供水水质符合国家规定的标准。 -/
def norm_eebe28fada6e_23 : Norm := ⟨"二次供水设施的管理人", "建立蓄水池（箱）等供水设施清洗消毒制度，保证供水水质符合国家规定的标准", .require⟩
theorem cases_eebe28fada6e_23 : Cases norm_eebe28fada6e_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　发展改革主管部门应当会同供水用水主管部门对新增用水实行总量控制，严格控制耗水量大的建设项目。 -/
def norm_eebe28fada6e_26 : Norm := ⟨"发展改革主管部门", "会同供水用水主管部门对新增用水实行总量控制，严格控制耗水量大的建设项目", .require⟩
theorem cases_eebe28fada6e_26 : Cases norm_eebe28fada6e_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　单位和个人应当保证消防用水设施完好。 -/
def norm_eebe28fada6e_29 : Norm := ⟨"单位和个人", "保证消防用水设施完好", .require⟩
theorem cases_eebe28fada6e_29 : Cases norm_eebe28fada6e_29 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　供水企业应当与非居民用户签订供水用水合同，明确双方权利、义务及违约责任等。 -/
def norm_eebe28fada6e_41 : Norm := ⟨"供水企业", "与非居民用户签订供水用水合同，明确双方权利、义务及违约责任等", .require⟩
theorem cases_eebe28fada6e_41 : Cases norm_eebe28fada6e_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　供水用水主管部门应当加强对供水企业的监督检查，建立、健全公共供水运营日常检查与定期考核制度，并定期将考核情况向社会公布。 -/
def norm_eebe28fada6e_42 : Norm := ⟨"供水用水主管部门", "加强对供水企业的监督检查，建立、健全公共供水运营日常检查与定期考核制度，并定期将考核情况向社会公布", .require⟩
theorem cases_eebe28fada6e_42 : Cases norm_eebe28fada6e_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　供水用水主管部门应当建立、健全供水用水投诉、举报处理制度，公开投诉、举报电话以及通讯地址、电子邮件信箱等。 -/
def norm_eebe28fada6e_43 : Norm := ⟨"供水用水主管部门", "建立、健全供水用水投诉、举报处理制度，公开投诉、举报电话以及通讯地址、电子邮件信箱等", .require⟩
theorem cases_eebe28fada6e_43 : Cases norm_eebe28fada6e_43 .aligned .opposed := obligation _ _

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
-/
/- 原文节选　第六条　市供热用热主管部门应当会同同级自然资源、生态环境、发展改革等主管部门，遵循统筹兼顾、合理布局、节能减排、长远与近期相结合的原则，依据国土空间总体规划，编制供热专项规划，并报市人民政府批准后实施。 -/
def norm_374104cb7bb5_6 : Norm := ⟨"市供热用热主管部门", "会同同级自然资源、生态环境、发展改革等主管部门，遵循统筹兼顾、合理布局、节能减排、长远与近期相结合的原则，依据国土空间总体规划，编制供热专项规划，并报市人民政府批准后实施", .require⟩
theorem cases_374104cb7bb5_6 : Cases norm_374104cb7bb5_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　供热单位不得擅自推迟、中断或者提前停止供热。 -/
def norm_374104cb7bb5_25 : Norm := ⟨"供热单位", "擅自推迟、中断或者提前停止供热", .forbid⟩
theorem cases_374104cb7bb5_25 : Cases norm_374104cb7bb5_25 .opposed .aligned := prohibition _ _

/- 《大连市医疗卫生设施规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1e4e2194732
-/
/- 原文节选　第六条　市卫生计生主管部门应当会同同级城乡规划等有关主管部门，根据本地国民经济和社会发展规划、城市总体规划和区域卫生规划，组织编制本行政区域医疗卫生设施规划。 -/
def norm_4aac768808f1_6 : Norm := ⟨"市卫生计生主管部门", "会同同级城乡规划等有关主管部门，根据本地国民经济和社会发展规划、城市总体规划和区域卫生规划，组织编制本行政区域医疗卫生设施规划", .require⟩
theorem cases_4aac768808f1_6 : Cases norm_4aac768808f1_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　相关部门和单位应当配合医疗卫生设施规划的编制工作，根据规划编制工作需要，及时提交相关基础材料。 -/
def norm_4aac768808f1_12 : Norm := ⟨"相关部门和单位", "配合医疗卫生设施规划的编制工作，根据规划编制工作需要，及时提交相关基础材料", .require⟩
theorem cases_4aac768808f1_12 : Cases norm_4aac768808f1_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当将医疗卫生设施规划的编制经费纳入本级财政预算。 -/
def norm_4aac768808f1_13 : Norm := ⟨"市人民政府", "将医疗卫生设施规划的编制经费纳入本级财政预算", .require⟩
theorem cases_4aac768808f1_13 : Cases norm_4aac768808f1_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市卫生计生主管部门应当将组织编制的医疗卫生设施规划提交市人民政府批准。 -/
def norm_4aac768808f1_15 : Norm := ⟨"市卫生计生主管部门", "将组织编制的医疗卫生设施规划提交市人民政府批准", .require⟩
theorem cases_4aac768808f1_15 : Cases norm_4aac768808f1_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当逐步加大医疗卫生设施建设的投入，完善政府对公立医院、基层医疗卫生机构和专业公共卫生机构的投入机制。 -/
def norm_4aac768808f1_19 : Norm := ⟨"各级人民政府", "逐步加大医疗卫生设施建设的投入，完善政府对公立医院、基层医疗卫生机构和专业公共卫生机构的投入机制", .require⟩
theorem cases_4aac768808f1_19 : Cases norm_4aac768808f1_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府应当采取多种方式引导、鼓励、支持社会资本投入医疗卫生设施建设。 -/
def norm_4aac768808f1_20 : Norm := ⟨"各级人民政府", "采取多种方式引导、鼓励、支持社会资本投入医疗卫生设施建设", .require⟩
theorem cases_4aac768808f1_20 : Cases norm_4aac768808f1_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当建立医疗卫生设施规划落实评价机制，加强对医疗卫生设施规划和建设情况的监督检查。 -/
def norm_4aac768808f1_23 : Norm := ⟨"市人民政府", "建立医疗卫生设施规划落实评价机制，加强对医疗卫生设施规划和建设情况的监督检查", .require⟩
theorem cases_4aac768808f1_23 : Cases norm_4aac768808f1_23 .aligned .opposed := obligation _ _

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
-/
/- 原文节选　第四条　市及区（市）县人民政府应当加强对医疗纠纷预防和处理工作的领导，将其纳入社会治安综合治理体系，建立部门分工协作机制，协调解决医疗纠纷预防和处理工作中的重大问题。 -/
def norm_f52d7f10f5c5_4 : Norm := ⟨"市及区（市）县人民政府", "加强对医疗纠纷预防和处理工作的领导，将其纳入社会治安综合治理体系，建立部门分工协作机制，协调解决医疗纠纷预防和处理工作中的重大问题", .require⟩
theorem cases_f52d7f10f5c5_4 : Cases norm_f52d7f10f5c5_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　医疗责任保险承保机构应当合理设计保险条款，科学厘定保险费率，加强医疗责任保险业务管理和风险管控，发挥医疗责任保险防范和化解医疗机构医疗风险的积极作用。 -/
def norm_f52d7f10f5c5_7 : Norm := ⟨"医疗责任保险承保机构", "合理设计保险条款，科学厘定保险费率，加强医疗责任保险业务管理和风险管控，发挥医疗责任保险防范和化解医疗机构医疗风险的积极作用", .require⟩
theorem cases_f52d7f10f5c5_7 : Cases norm_f52d7f10f5c5_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市及区（市）县人民政府卫生健康主管部门应当建立医疗机构不良执业行为记分制度，对医疗机构在执业活动中的违法违规行为按照省有关规定实行记分管理。 -/
def norm_f52d7f10f5c5_29 : Norm := ⟨"市及区（市）县人民政府卫生健康主管部门", "建立医疗机构不良执业行为记分制度，对医疗机构在执业活动中的违法违规行为按照省有关规定实行记分管理", .require⟩
theorem cases_f52d7f10f5c5_29 : Cases norm_f52d7f10f5c5_29 .aligned .opposed := obligation _ _

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
-/
/- 原文节选　第八条　市及区（市）县人民政府及其有关部门应当组织开展历史文化名城保护的宣传教育活动，增强全社会保护意识，对保护和利用工作中做出突出贡献的单位和个人按照国家有关规定予以表彰和奖励。 -/
def norm_2028b2c6187d_8 : Norm := ⟨"市及区（市）县人民政府及其有关部门", "组织开展历史文化名城保护的宣传教育活动，增强全社会保护意识，对保护和利用工作中做出突出贡献的单位和个人按照国家有关规定予以表彰和奖励", .require⟩
theorem cases_2028b2c6187d_8 : Cases norm_2028b2c6187d_8 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　任何单位和个人不得损坏、拆除预先保护对象。 -/
def norm_2028b2c6187d_31 : Norm := ⟨"任何单位和个人", "损坏、拆除预先保护对象", .forbid⟩
theorem cases_2028b2c6187d_31 : Cases norm_2028b2c6187d_31 .opposed .aligned := prohibition _ _

/- 原文节选　第三十三条　市及区（市）县人民政府应当根据历史文化名城保护规划，保持传统格局、历史风貌和空间尺度，严格控制历史城区、历史片区的开发总量、人口规模、建筑物的高度、体量、色彩和风格，保护历史广场、历史公园、历史街巷、历史码头等要素。 -/
def norm_2028b2c6187d_33 : Norm := ⟨"市及区（市）县人民政府", "根据历史文化名城保护规划，保持传统格局、历史风貌和空间尺度，严格控制历史城区、历史片区的开发总量、人口规模、建筑物的高度、体量、色彩和风格，保护历史广场、历史公园、历史街巷、历史码头等要素", .require⟩
theorem cases_2028b2c6187d_33 : Cases norm_2028b2c6187d_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　区（市）县人民政府应当制定历史建筑年度修缮计划，督促相关部门或者个人按照年度修缮计划开展修缮工作。 -/
def norm_2028b2c6187d_39 : Norm := ⟨"区（市）县人民政府", "制定历史建筑年度修缮计划，督促相关部门或者个人按照年度修缮计划开展修缮工作", .require⟩
theorem cases_2028b2c6187d_39 : Cases norm_2028b2c6187d_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　任何单位和个人不得损坏或者擅自迁移、拆除历史建筑。 -/
def norm_2028b2c6187d_43 : Norm := ⟨"任何单位和个人", "损坏或者擅自迁移、拆除历史建筑", .forbid⟩
theorem cases_2028b2c6187d_43 : Cases norm_2028b2c6187d_43 .opposed .aligned := prohibition _ _

/- 原文节选　第四十四条　区（市）县人民政府应当建立并管理历史建筑档案。 -/
def norm_2028b2c6187d_44 : Norm := ⟨"区（市）县人民政府", "建立并管理历史建筑档案", .require⟩
theorem cases_2028b2c6187d_44 : Cases norm_2028b2c6187d_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市及区（市）县人民政府应当通过政策引导、资金资助、简化手续等方式，促进对历史建筑的合理利用。 -/
def norm_2028b2c6187d_47 : Norm := ⟨"市及区（市）县人民政府", "通过政策引导、资金资助、简化手续等方式，促进对历史建筑的合理利用", .require⟩
theorem cases_2028b2c6187d_47 : Cases norm_2028b2c6187d_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　区（市）县人民政府应当依据保护规划，优先安排并组织有关部门建设和完善历史文化名镇、历史文化名村、历史文化街区、历史文化风貌区和历史建筑的消防、道路、供水、排水、供电、环卫等基础设施。 -/
def norm_2028b2c6187d_49 : Norm := ⟨"区（市）县人民政府", "依据保护规划，优先安排并组织有关部门建设和完善历史文化名镇、历史文化名村、历史文化街区、历史文化风貌区和历史建筑的消防、道路、供水、排水、供电、环卫等基础设施", .require⟩
theorem cases_2028b2c6187d_49 : Cases norm_2028b2c6187d_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　市人民政府应当加强对区（市）县人民政府历史文化名城保护具体工作的监督检查，定期对历史文化名城保护工作进行评估，并将评估结果向社会公开，对工作中存在的问题及时纠正、处理。 -/
def norm_2028b2c6187d_51 : Norm := ⟨"市人民政府", "加强对区（市）县人民政府历史文化名城保护具体工作的监督检查，定期对历史文化名城保护工作进行评估，并将评估结果向社会公开，对工作中存在的问题及时纠正、处理", .require⟩
theorem cases_2028b2c6187d_51 : Cases norm_2028b2c6187d_51 .aligned .opposed := obligation _ _

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
-/
/- 原文节选　第四条　各级人民政府应当加强对市场建设发展的统筹规划，组织、协调、督促有关部门做好市场监督管理工作，并予以相应的经费支持，确保市场服务消费安全。 -/
def norm_ba7d9dd75abb_4 : Norm := ⟨"各级人民政府", "加强对市场建设发展的统筹规划，组织、协调、督促有关部门做好市场监督管理工作，并予以相应的经费支持，确保市场服务消费安全", .require⟩
theorem cases_ba7d9dd75abb_4 : Cases norm_ba7d9dd75abb_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　场内经营者应当依法经营，并在其经营场所的显著位置悬挂营业执照、税务登记证及其他许可证件。 -/
def norm_ba7d9dd75abb_22 : Norm := ⟨"场内经营者", "依法经营，并在其经营场所的显著位置悬挂营业执照、税务登记证及其他许可证件", .require⟩
theorem cases_ba7d9dd75abb_22 : Cases norm_ba7d9dd75abb_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　工商行政管理部门应当依法履行市场监管职责，建立健全流通领域食品质量监测、联络、巡查制度及市场开办者、场内经营者监管档案。 -/
def norm_ba7d9dd75abb_29 : Norm := ⟨"工商行政管理部门", "依法履行市场监管职责，建立健全流通领域食品质量监测、联络、巡查制度及市场开办者、场内经营者监管档案", .require⟩
theorem cases_ba7d9dd75abb_29 : Cases norm_ba7d9dd75abb_29 .aligned .opposed := obligation _ _

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
-/
/- 原文节选　第二十条　任何单位和个人不得擅自修改经依法批准的国土空间规划。 -/
def norm_a10de80f26eb_20 : Norm := ⟨"任何单位和个人", "擅自修改经依法批准的国土空间规划", .forbid⟩
theorem cases_a10de80f26eb_20 : Cases norm_a10de80f26eb_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　本市各级人民政府应当以国土空间规划为依据，按照生态、农业、城镇等功能空间的管制要求，分区分类实施用途管制，有效保护、合理开发利用国土空间。 -/
def norm_a10de80f26eb_24 : Norm := ⟨"本市各级人民政府", "以国土空间规划为依据，按照生态、农业、城镇等功能空间的管制要求，分区分类实施用途管制，有效保护、合理开发利用国土空间", .require⟩
theorem cases_a10de80f26eb_24 : Cases norm_a10de80f26eb_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　本市沿海各级人民政府应当依据国土空间规划确定的海域功能分类，加强对海域的管理和保护。 -/
def norm_a10de80f26eb_30 : Norm := ⟨"本市沿海各级人民政府", "依据国土空间规划确定的海域功能分类，加强对海域的管理和保护", .require⟩
theorem cases_a10de80f26eb_30 : Cases norm_a10de80f26eb_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　本市沿海各级人民政府应当采取措施，保护海岛的自然资源、自然景观以及历史、人文遗迹。 -/
def norm_a10de80f26eb_31 : Norm := ⟨"本市沿海各级人民政府", "采取措施，保护海岛的自然资源、自然景观以及历史、人文遗迹", .require⟩
theorem cases_a10de80f26eb_31 : Cases norm_a10de80f26eb_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市及区（市）县人民政府应当依据国土空间规划以及国家和省有关规定确定本行政区域内的湿地保护范围，严格湿地用途管控。 -/
def norm_a10de80f26eb_33 : Norm := ⟨"市及区（市）县人民政府", "依据国土空间规划以及国家和省有关规定确定本行政区域内的湿地保护范围，严格湿地用途管控", .require⟩
theorem cases_a10de80f26eb_33 : Cases norm_a10de80f26eb_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市及区（市）县人民政府应当根据国土空间规划加强造林绿化，落实造林绿化指标，提高森林覆盖率和森林蓄积量。 -/
def norm_a10de80f26eb_34 : Norm := ⟨"市及区（市）县人民政府", "根据国土空间规划加强造林绿化，落实造林绿化指标，提高森林覆盖率和森林蓄积量", .require⟩
theorem cases_a10de80f26eb_34 : Cases norm_a10de80f26eb_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市及区（市）县人民政府应当根据文物保护的需要，依法确定文物保护利用红线和底线，并纳入国土空间规划，结合地域特色提出文物保护利用格局。 -/
def norm_a10de80f26eb_35 : Norm := ⟨"市及区（市）县人民政府", "根据文物保护的需要，依法确定文物保护利用红线和底线，并纳入国土空间规划，结合地域特色提出文物保护利用格局", .require⟩
theorem cases_a10de80f26eb_35 : Cases norm_a10de80f26eb_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府应当在依法划定的饮用水水源保护区内设立明确的地理界标和明显的警示标志，对饮用水水源保护区实行分级管理。 -/
def norm_a10de80f26eb_36 : Norm := ⟨"市人民政府", "在依法划定的饮用水水源保护区内设立明确的地理界标和明显的警示标志，对饮用水水源保护区实行分级管理", .require⟩
theorem cases_a10de80f26eb_36 : Cases norm_a10de80f26eb_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市及区（市）县人民政府应当根据国土空间规划中的战略留白控制，划定战略性储备空间。 -/
def norm_a10de80f26eb_38 : Norm := ⟨"市及区（市）县人民政府", "根据国土空间规划中的战略留白控制，划定战略性储备空间", .require⟩
theorem cases_a10de80f26eb_38 : Cases norm_a10de80f26eb_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市及区（市）县人民政府应当建立健全多元化生态补偿机制，实现补偿水平与经济社会发展相适应。 -/
def norm_a10de80f26eb_40 : Norm := ⟨"市及区（市）县人民政府", "建立健全多元化生态补偿机制，实现补偿水平与经济社会发展相适应", .require⟩
theorem cases_a10de80f26eb_40 : Cases norm_a10de80f26eb_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　本市各级人民政府应当根据经济社会发展水平和国土空间总体规划，制定近期实施规划，有计划、分步骤地实施国土空间规划。 -/
def norm_a10de80f26eb_41 : Norm := ⟨"本市各级人民政府", "根据经济社会发展水平和国土空间总体规划，制定近期实施规划，有计划、分步骤地实施国土空间规划", .require⟩
theorem cases_a10de80f26eb_41 : Cases norm_a10de80f26eb_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　区（市）县人民政府应当根据近期实施规划，组织编制规划年度实施计划。 -/
def norm_a10de80f26eb_42 : Norm := ⟨"区（市）县人民政府", "根据近期实施规划，组织编制规划年度实施计划", .require⟩
theorem cases_a10de80f26eb_42 : Cases norm_a10de80f26eb_42 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　本市各级人民政府应当向本级人民代表大会常务委员会或者乡（镇）人民代表大会报告本级国土空间规划实施情况。 -/
def norm_a10de80f26eb_64 : Norm := ⟨"本市各级人民政府", "向本级人民代表大会常务委员会或者乡（镇）人民代表大会报告本级国土空间规划实施情况", .require⟩
theorem cases_a10de80f26eb_64 : Cases norm_a10de80f26eb_64 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　市及区（市）县人民政府应当加强对国土空间规划行政执法工作的统筹协调，按照分类管理、相对集中、协同管控、各尽其责的原则，强化属地管理模式，落实管理责任。 -/
def norm_a10de80f26eb_66 : Norm := ⟨"市及区（市）县人民政府", "加强对国土空间规划行政执法工作的统筹协调，按照分类管理、相对集中、协同管控、各尽其责的原则，强化属地管理模式，落实管理责任", .require⟩
theorem cases_a10de80f26eb_66 : Cases norm_a10de80f26eb_66 .aligned .opposed := obligation _ _

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
-/
/- 原文节选　第五条　市及区（市）县人民政府应当将城市市容规划、建设和管理纳入国民经济和社会发展规划。 -/
def norm_9298c057eda6_5 : Norm := ⟨"市及区（市）县人民政府", "将城市市容规划、建设和管理纳入国民经济和社会发展规划", .require⟩
theorem cases_9298c057eda6_5 : Cases norm_9298c057eda6_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市及区（市）县人民政府应当支持城市市容管理科学技术研究，鼓励采用先进技术，提高城市市容管理水平。 -/
def norm_9298c057eda6_7 : Norm := ⟨"市及区（市）县人民政府", "支持城市市容管理科学技术研究，鼓励采用先进技术，提高城市市容管理水平", .require⟩
theorem cases_9298c057eda6_7 : Cases norm_9298c057eda6_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　单位和个人应当按照市及区（市）县人民政府有关除雪的规定，及时完成除雪任务，并保持环境整洁。 -/
def norm_9298c057eda6_16 : Norm := ⟨"单位和个人", "按照市及区（市）县人民政府有关除雪的规定，及时完成除雪任务，并保持环境整洁", .require⟩
theorem cases_9298c057eda6_16 : Cases norm_9298c057eda6_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当组织城乡规划、城市市容等主管部门研究编制城市色彩和建筑风格规划，经征求市民意见和组织专家评审后公布施行。 -/
def norm_9298c057eda6_18 : Norm := ⟨"市人民政府", "组织城乡规划、城市市容等主管部门研究编制城市色彩和建筑风格规划，经征求市民意见和组织专家评审后公布施行", .require⟩
theorem cases_9298c057eda6_18 : Cases norm_9298c057eda6_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市及区（市）县人民政府应当组织有关部门编制城市户外广告设置规划，制定广告设施、标识设置规范，保证城市容貌整洁、美观。 -/
def norm_9298c057eda6_31 : Norm := ⟨"市及区（市）县人民政府", "组织有关部门编制城市户外广告设置规划，制定广告设施、标识设置规范，保证城市容貌整洁、美观", .require⟩
theorem cases_9298c057eda6_31 : Cases norm_9298c057eda6_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市及区（市）县人民政府应当组织有关部门根据需要设置公共信息栏，方便公众发布信息，并负责日常管理和保洁。 -/
def norm_9298c057eda6_39 : Norm := ⟨"市及区（市）县人民政府", "组织有关部门根据需要设置公共信息栏，方便公众发布信息，并负责日常管理和保洁", .require⟩
theorem cases_9298c057eda6_39 : Cases norm_9298c057eda6_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市及区（市）县人民政府应当依据城市总体规划和城市市容规划，编制城市停车设施建设专项规划，有序推进城市停车设施建设。 -/
def norm_9298c057eda6_41 : Norm := ⟨"市及区（市）县人民政府", "依据城市总体规划和城市市容规划，编制城市停车设施建设专项规划，有序推进城市停车设施建设", .require⟩
theorem cases_9298c057eda6_41 : Cases norm_9298c057eda6_41 .aligned .opposed := obligation _ _

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
-/
/- 原文节选　第十三条　规划和建设等主管部门应当根据城市区域变化情况调整城市市政界。 -/
def norm_ab2ca66d99b5_13 : Norm := ⟨"规划和建设等主管部门", "根据城市区域变化情况调整城市市政界", .require⟩
theorem cases_ab2ca66d99b5_13 : Cases norm_ab2ca66d99b5_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　城市市政设施管理机构应当根据城市市政设施状况制定养护维修计划，经城市市政设施行政主管部门和有关行政管理部门批准后组织实施。 -/
def norm_ab2ca66d99b5_14 : Norm := ⟨"城市市政设施管理机构", "根据城市市政设施状况制定养护维修计划，经城市市政设施行政主管部门和有关行政管理部门批准后组织实施", .require⟩
theorem cases_ab2ca66d99b5_14 : Cases norm_ab2ca66d99b5_14 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　各级人民政府应当定期组织对本辖区内的城市沟（河）渠进行清淤疏浚，保证排水设施的畅通和安全。 -/
def norm_ab2ca66d99b5_35 : Norm := ⟨"各级人民政府", "定期组织对本辖区内的城市沟（河）渠进行清淤疏浚，保证排水设施的畅通和安全", .require⟩
theorem cases_ab2ca66d99b5_35 : Cases norm_ab2ca66d99b5_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　城市市政设施管理机构应当加强对城市污水处理厂污水集中处理设施运营的监督管理。 -/
def norm_ab2ca66d99b5_36 : Norm := ⟨"城市市政设施管理机构", "加强对城市污水处理厂污水集中处理设施运营的监督管理", .require⟩
theorem cases_ab2ca66d99b5_36 : Cases norm_ab2ca66d99b5_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　任何单位和个人不得擅自占（压）用排水设施，或把明沟改为暗渠。 -/
def norm_ab2ca66d99b5_41 : Norm := ⟨"任何单位和个人", "擅自占（压）用排水设施，或把明沟改为暗渠", .forbid⟩
theorem cases_ab2ca66d99b5_41 : Cases norm_ab2ca66d99b5_41 .opposed .aligned := prohibition _ _

/- 原文节选　第四十四条　城市市政设施管理机构应当加强对排入排水设施的污水水质、水量的监测和检查，并逐步建立健全城市排水监测档案。 -/
def norm_ab2ca66d99b5_44 : Norm := ⟨"城市市政设施管理机构", "加强对排入排水设施的污水水质、水量的监测和检查，并逐步建立健全城市排水监测档案", .require⟩
theorem cases_ab2ca66d99b5_44 : Cases norm_ab2ca66d99b5_44 .aligned .opposed := obligation _ _

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
-/
/- 原文节选　第五条　市及区（市）县人民政府应当将环境卫生事业纳入国民经济和社会发展计划，并保障环境卫生事业发展所需必要经费。 -/
def norm_48e1b85af5a7_5 : Norm := ⟨"市及区（市）县人民政府", "将环境卫生事业纳入国民经济和社会发展计划，并保障环境卫生事业发展所需必要经费", .require⟩
theorem cases_48e1b85af5a7_5 : Cases norm_48e1b85af5a7_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市及区（市）县人民政府环境卫生主管部门应当根据环境卫生事业发展需要，组织编制环境卫生专项规划，按规定纳入城市规划。 -/
def norm_48e1b85af5a7_6 : Norm := ⟨"市及区（市）县人民政府环境卫生主管部门", "根据环境卫生事业发展需要，组织编制环境卫生专项规划，按规定纳入城市规划", .require⟩
theorem cases_48e1b85af5a7_6 : Cases norm_48e1b85af5a7_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市及区（市）县人民政府应当普及环境卫生知识，提高公众的环境卫生意识。 -/
def norm_48e1b85af5a7_8 : Norm := ⟨"市及区（市）县人民政府", "普及环境卫生知识，提高公众的环境卫生意识", .require⟩
theorem cases_48e1b85af5a7_8 : Cases norm_48e1b85af5a7_8 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　环境卫生主管部门应当根据环境卫生专项规划和环境卫生设施设置标准，编制年度环境卫生设施建设计划，经发展改革、财政和建设主管部门论证后纳入年度投资计划。 -/
def norm_48e1b85af5a7_34 : Norm := ⟨"环境卫生主管部门", "根据环境卫生专项规划和环境卫生设施设置标准，编制年度环境卫生设施建设计划，经发展改革、财政和建设主管部门论证后纳入年度投资计划", .require⟩
theorem cases_48e1b85af5a7_34 : Cases norm_48e1b85af5a7_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　环境卫生主管部门应当会同有关部门制定城市生活垃圾清扫、收集、运输和处置应急预案，建立城市生活垃圾应急处理系统，确保紧急或者特殊情况下城市生活垃圾的清扫、收集、运输和处置。 -/
def norm_48e1b85af5a7_44 : Norm := ⟨"环境卫生主管部门", "会同有关部门制定城市生活垃圾清扫、收集、运输和处置应急预案，建立城市生活垃圾应急处理系统，确保紧急或者特殊情况下城市生活垃圾的清扫、收集、运输和处置", .require⟩
theorem cases_48e1b85af5a7_44 : Cases norm_48e1b85af5a7_44 .aligned .opposed := obligation _ _

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
-/
/- 原文节选　第十八条　城市管理主管部门应当配合应急管理主管部门，加强城市护林防火工作，落实安全防范措施。 -/
def norm_a3e1d093d421_18 : Norm := ⟨"城市管理主管部门", "配合应急管理主管部门，加强城市护林防火工作，落实安全防范措施", .require⟩
theorem cases_a3e1d093d421_18 : Cases norm_a3e1d093d421_18 .aligned .opposed := obligation _ _

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
-/
/- 原文节选　第四条　市及区（市）县人民政府应当加强对城镇燃气工作的领导，将燃气工作纳入国民经济和社会发展规划，建立健全燃气安全综合监管制度，推进燃气管理数字化、智慧化建设，提高燃气管理水平。 -/
def norm_5f04f24adbbb_4 : Norm := ⟨"市及区（市）县人民政府", "加强对城镇燃气工作的领导，将燃气工作纳入国民经济和社会发展规划，建立健全燃气安全综合监管制度，推进燃气管理数字化、智慧化建设，提高燃气管理水平", .require⟩
theorem cases_5f04f24adbbb_4 : Cases norm_5f04f24adbbb_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　燃气经营者应当对燃气供应安全负责，并加强对燃气使用安全的服务指导和技术保障。 -/
def norm_5f04f24adbbb_6 : Norm := ⟨"燃气经营者", "对燃气供应安全负责，并加强对燃气使用安全的服务指导和技术保障", .require⟩
theorem cases_5f04f24adbbb_6 : Cases norm_5f04f24adbbb_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　燃气行业协会应当建立行业自律机制，依法制定行业行为准则和服务规范，开展燃气从业人员职业道德教育和专业培训，加强业务指导，促进燃气经营者提高服务质量和技术水平。 -/
def norm_5f04f24adbbb_8 : Norm := ⟨"燃气行业协会", "建立行业自律机制，依法制定行业行为准则和服务规范，开展燃气从业人员职业道德教育和专业培训，加强业务指导，促进燃气经营者提高服务质量和技术水平", .require⟩
theorem cases_5f04f24adbbb_8 : Cases norm_5f04f24adbbb_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市及区（市）县燃气管理部门应当会同同级有关部门，依据国民经济和社会发展规划、国土空间规划、能源规划以及上一级燃气发展规划，结合本地实际，组织编制、实施本行政区域的燃气发展规划。 -/
def norm_5f04f24adbbb_9 : Norm := ⟨"市及区（市）县燃气管理部门", "会同同级有关部门，依据国民经济和社会发展规划、国土空间规划、能源规划以及上一级燃气发展规划，结合本地实际，组织编制、实施本行政区域的燃气发展规划", .require⟩
theorem cases_5f04f24adbbb_9 : Cases norm_5f04f24adbbb_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市及区（市）县人民政府应当建立健全燃气应急储备制度，按照规划预留城镇燃气应急气源储备设施建设用地，组织建设燃气应急储备设施，编制燃气储备应急预案，提高燃气应急保障能力。 -/
def norm_5f04f24adbbb_10 : Norm := ⟨"市及区（市）县人民政府", "建立健全燃气应急储备制度，按照规划预留城镇燃气应急气源储备设施建设用地，组织建设燃气应急储备设施，编制燃气储备应急预案，提高燃气应急保障能力", .require⟩
theorem cases_5f04f24adbbb_10 : Cases norm_5f04f24adbbb_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　管道燃气经营者应当对燃气用户进行定期入户安全检查。 -/
def norm_5f04f24adbbb_23 : Norm := ⟨"管道燃气经营者", "对燃气用户进行定期入户安全检查", .require⟩
theorem cases_5f04f24adbbb_23 : Cases norm_5f04f24adbbb_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府应当组织有关部门建立市级燃气安全管理服务平台，对燃气安全实行全程监管。 -/
def norm_5f04f24adbbb_27 : Norm := ⟨"市人民政府", "组织有关部门建立市级燃气安全管理服务平台，对燃气安全实行全程监管", .require⟩
theorem cases_5f04f24adbbb_27 : Cases norm_5f04f24adbbb_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　管道和瓶装燃气经营者应当建立具备数据采集与监控功能的燃气信息化管理系统，并与市级燃气安全管理服务平台相对接，实时上传数据，保证数据的时效性、完整性及准确性。 -/
def norm_5f04f24adbbb_28 : Norm := ⟨"管道和瓶装燃气经营者", "建立具备数据采集与监控功能的燃气信息化管理系统，并与市级燃气安全管理服务平台相对接，实时上传数据，保证数据的时效性、完整性及准确性", .require⟩
theorem cases_5f04f24adbbb_28 : Cases norm_5f04f24adbbb_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　管道和瓶装燃气经营者应当印制并免费发放燃气使用宣传资料，指导燃气用户安全用气、节约用气。 -/
def norm_5f04f24adbbb_30 : Norm := ⟨"管道和瓶装燃气经营者", "印制并免费发放燃气使用宣传资料，指导燃气用户安全用气、节约用气", .require⟩
theorem cases_5f04f24adbbb_30 : Cases norm_5f04f24adbbb_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市及区（市）县燃气管理部门应当会同有关部门制定本行政区域内的燃气事故应急预案，并定期组织演练。 -/
def norm_5f04f24adbbb_36 : Norm := ⟨"市及区（市）县燃气管理部门", "会同有关部门制定本行政区域内的燃气事故应急预案，并定期组织演练", .require⟩
theorem cases_5f04f24adbbb_36 : Cases norm_5f04f24adbbb_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　燃气经营者应当制定本单位的燃气安全事故应急预案，报经营活动所在地区（市）县燃气管理部门备案，并依法向社会公布。 -/
def norm_5f04f24adbbb_37 : Norm := ⟨"燃气经营者", "制定本单位的燃气安全事故应急预案，报经营活动所在地区（市）县燃气管理部门备案，并依法向社会公布", .require⟩
theorem cases_5f04f24adbbb_37 : Cases norm_5f04f24adbbb_37 .aligned .opposed := obligation _ _

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
-/
/- 原文节选　第四条　市及区（市）县基层社会治理统筹协调机构应当在同级党委的领导下，建立健全议事协调机制，制定本行政区域内基层社会治理的总体方案，研究解决基层社会治理中的重要事项、重大问题。 -/
def norm_39094a5725f9_4 : Norm := ⟨"市及区（市）县基层社会治理统筹协调机构", "在同级党委的领导下，建立健全议事协调机制，制定本行政区域内基层社会治理的总体方案，研究解决基层社会治理中的重要事项、重大问题", .require⟩
theorem cases_39094a5725f9_4 : Cases norm_39094a5725f9_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　市及区（市）县人民政府应当将基层社会治理纳入国民经济和社会发展规划，加强治理体系和治理能力建设，将基层社会治理必要经费纳入本级财政预算予以保障。 -/
def norm_39094a5725f9_5 : Norm := ⟨"市及区（市）县人民政府", "将基层社会治理纳入国民经济和社会发展规划，加强治理体系和治理能力建设，将基层社会治理必要经费纳入本级财政预算予以保障", .require⟩
theorem cases_39094a5725f9_5 : Cases norm_39094a5725f9_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　居（村）民委员会应当依法发挥基层群众性自治组织作用，协助乡镇人民政府、街道办事处做好基层社会治理相关工作。 -/
def norm_39094a5725f9_7 : Norm := ⟨"居（村）民委员会", "依法发挥基层群众性自治组织作用，协助乡镇人民政府、街道办事处做好基层社会治理相关工作", .require⟩
theorem cases_39094a5725f9_7 : Cases norm_39094a5725f9_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市及区（市）县人民政府应当按照国家、省有关规定，对基层社会治理工作中成绩突出的组织和个人予以表彰奖励。 -/
def norm_39094a5725f9_11 : Norm := ⟨"市及区（市）县人民政府", "按照国家、省有关规定，对基层社会治理工作中成绩突出的组织和个人予以表彰奖励", .require⟩
theorem cases_39094a5725f9_11 : Cases norm_39094a5725f9_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市及区（市）县人民政府应当加强城乡社区综合服务设施建设，并将其纳入国土空间规划，按照国家建设标准，逐步实现城乡社区综合服务设施全覆盖。 -/
def norm_39094a5725f9_14 : Norm := ⟨"市及区（市）县人民政府", "加强城乡社区综合服务设施建设，并将其纳入国土空间规划，按照国家建设标准，逐步实现城乡社区综合服务设施全覆盖", .require⟩
theorem cases_39094a5725f9_14 : Cases norm_39094a5725f9_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　区（市）县人民政府应当组织乡镇人民政府、街道办事处按照国家和省市有关规定，科学划分综合网格和专属网格，合理配置网格人员。 -/
def norm_39094a5725f9_20 : Norm := ⟨"区（市）县人民政府", "组织乡镇人民政府、街道办事处按照国家和省市有关规定，科学划分综合网格和专属网格，合理配置网格人员", .require⟩
theorem cases_39094a5725f9_20 : Cases norm_39094a5725f9_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　居（村）民委员会应当实行居（村）务公开和民主管理，引导居（村）民开展民主协商、参与公共事务，促进居（村）民自治。 -/
def norm_39094a5725f9_23 : Norm := ⟨"居（村）民委员会", "实行居（村）务公开和民主管理，引导居（村）民开展民主协商、参与公共事务，促进居（村）民自治", .require⟩
theorem cases_39094a5725f9_23 : Cases norm_39094a5725f9_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　负责矛盾纠纷多元预防化解指导工作的机构应当完善人民调解、行政调解、司法调解联动工作体系，拓宽第三方参与矛盾纠纷化解渠道，引导仲裁机构、律师事务所、法律援助机构、行业协会等参与矛盾纠纷化解工作。 -/
def norm_39094a5725f9_26 : Norm := ⟨"负责矛盾纠纷多元预防化解指导工作的机构", "完善人民调解、行政调解、司法调解联动工作体系，拓宽第三方参与矛盾纠纷化解渠道，引导仲裁机构、律师事务所、法律援助机构、行业协会等参与矛盾纠纷化解工作", .require⟩
theorem cases_39094a5725f9_26 : Cases norm_39094a5725f9_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市及区（市）县人民政府应当加强社会保障、医疗卫生、文化、教育、体育、法律援助等基本公共服务体系建设，积极推动服务资源向城乡社区下沉，促进基本公共服务均等化、普惠化、便捷化。 -/
def norm_39094a5725f9_29 : Norm := ⟨"市及区（市）县人民政府", "加强社会保障、医疗卫生、文化、教育、体育、法律援助等基本公共服务体系建设，积极推动服务资源向城乡社区下沉，促进基本公共服务均等化、普惠化、便捷化", .require⟩
theorem cases_39094a5725f9_29 : Cases norm_39094a5725f9_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市及区（市）县人民政府应当将社会心理服务纳入城乡基本公共服务体系，构建心理健康教育、咨询服务、评估治疗、危机干预和心理援助公共服务网络。 -/
def norm_39094a5725f9_30 : Norm := ⟨"市及区（市）县人民政府", "将社会心理服务纳入城乡基本公共服务体系，构建心理健康教育、咨询服务、评估治疗、危机干预和心理援助公共服务网络", .require⟩
theorem cases_39094a5725f9_30 : Cases norm_39094a5725f9_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市及区（市）县人民政府民政等主管部门应当加强对城乡社区低保对象、特困人员、残疾人、困境儿童、留守儿童等特殊人群和困难群体的关爱照护，建立城乡社区定点联系服务机制，为其提供社会工作专业服务。 -/
def norm_39094a5725f9_35 : Norm := ⟨"市及区（市）县人民政府民政等主管部门", "加强对城乡社区低保对象、特困人员、残疾人、困境儿童、留守儿童等特殊人群和困难群体的关爱照护，建立城乡社区定点联系服务机制，为其提供社会工作专业服务", .require⟩
theorem cases_39094a5725f9_35 : Cases norm_39094a5725f9_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市及区（市）县人民政府应当加强精神文明建设，实施公民道德建设工程，统筹推动文明创建、文明实践、文明培育，推进城乡精神文明建设融合发展，提升全社会文明程度。 -/
def norm_39094a5725f9_36 : Norm := ⟨"市及区（市）县人民政府", "加强精神文明建设，实施公民道德建设工程，统筹推动文明创建、文明实践、文明培育，推进城乡精神文明建设融合发展，提升全社会文明程度", .require⟩
theorem cases_39094a5725f9_36 : Cases norm_39094a5725f9_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市及区（市）县人民政府应当落实城乡社区服务税收、公用事业收费、用工保险和社会组织登记等优惠政策。 -/
def norm_39094a5725f9_39 : Norm := ⟨"市及区（市）县人民政府", "落实城乡社区服务税收、公用事业收费、用工保险和社会组织登记等优惠政策", .require⟩
theorem cases_39094a5725f9_39 : Cases norm_39094a5725f9_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市及区（市）县人民政府应当加强社区工作者职业体系建设，将社区工作者队伍建设纳入本级人才发展规划，按照社区规模、人口密度、服务半径、居民结构、辖区单位数量等因素，合理确定社区工作者数量。 -/
def norm_39094a5725f9_41 : Norm := ⟨"市及区（市）县人民政府", "加强社区工作者职业体系建设，将社区工作者队伍建设纳入本级人才发展规划，按照社区规模、人口密度、服务半径、居民结构、辖区单位数量等因素，合理确定社区工作者数量", .require⟩
theorem cases_39094a5725f9_41 : Cases norm_39094a5725f9_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　区（市）县人民政府应当建立乡镇人民政府、街道办事处和居（村）民委员会履职履约双向评价机制，评价结果作为相关职能部门绩效考核的依据。 -/
def norm_39094a5725f9_43 : Norm := ⟨"区（市）县人民政府", "建立乡镇人民政府、街道办事处和居（村）民委员会履职履约双向评价机制，评价结果作为相关职能部门绩效考核的依据", .require⟩
theorem cases_39094a5725f9_43 : Cases norm_39094a5725f9_43 .aligned .opposed := obligation _ _

/- 《大连市外商投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32
-/
/- 原文节选　第五条　市及区（市）县人民政府应当加强对外商投资促进工作的领导，制定外商投资促进政策措施，建立健全外商投资协调机制，及时协调、解决外商投资工作中的重大问题。 -/
def norm_f976b1814a85_5 : Norm := ⟨"市及区（市）县人民政府", "加强对外商投资促进工作的领导，制定外商投资促进政策措施，建立健全外商投资协调机制，及时协调、解决外商投资工作中的重大问题", .require⟩
theorem cases_f976b1814a85_5 : Cases norm_f976b1814a85_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市及区（市）县人民政府应当建立健全由政府主导，专业机构、商会、协会和企业等共同参与的外商投资促进服务体系，为外国投资者、外商投资企业提供全方位、精准化的投资促进服务。 -/
def norm_f976b1814a85_6 : Norm := ⟨"市及区（市）县人民政府", "建立健全由政府主导，专业机构、商会、协会和企业等共同参与的外商投资促进服务体系，为外国投资者、外商投资企业提供全方位、精准化的投资促进服务", .require⟩
theorem cases_f976b1814a85_6 : Cases norm_f976b1814a85_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当建立外商投资促进服务信息平台，归集外商投资相关法律、法规、规章、规范性文件、政策措施，发布行业动态、投资促进项目信息等，线上线下联动提供投资资讯、项目配对、投资对接等服务。 -/
def norm_f976b1814a85_7 : Norm := ⟨"市人民政府", "建立外商投资促进服务信息平台，归集外商投资相关法律、法规、规章、规范性文件、政策措施，发布行业动态、投资促进项目信息等，线上线下联动提供投资资讯、项目配对、投资对接等服务", .require⟩
theorem cases_f976b1814a85_7 : Cases norm_f976b1814a85_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市及区（市）县人民政府应当采取城市推介、区域推介、产业推介、项目谋划、集中签约等多种形式，充分利用境内外商会、协会、专业招商公司、中介机构、金融机构等社会化、市场化招商力量，运用互联网、大数据、云平台等技术，加大投资环境和合作项目宣传推介力度，创新开展投资促进工作。 -/
def norm_f976b1814a85_11 : Norm := ⟨"市及区（市）县人民政府", "采取城市推介、区域推介、产业推介、项目谋划、集中签约等多种形式，充分利用境内外商会、协会、专业招商公司、中介机构、金融机构等社会化、市场化招商力量，运用互联网、大数据、云平台等技术，加大投资环境和合作项目宣传推介力度，创新开展投资促进工作", .require⟩
theorem cases_f976b1814a85_11 : Cases norm_f976b1814a85_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府及其有关部门应当充分利用中国国际进口博览会、中国国际数字和软件服务交易会、辽宁国际投资贸易洽谈会以及世界经济论坛等重大经贸与合作活动，为外国投资者、外商投资企业与本市进行信息交流、产业合作和项目对接等搭建平台，拓展对外招商资源网络。 -/
def norm_f976b1814a85_13 : Norm := ⟨"市人民政府及其有关部门", "充分利用中国国际进口博览会、中国国际数字和软件服务交易会、辽宁国际投资贸易洽谈会以及世界经济论坛等重大经贸与合作活动，为外国投资者、外商投资企业与本市进行信息交流、产业合作和项目对接等搭建平台，拓展对外招商资源网络", .require⟩
theorem cases_f976b1814a85_13 : Cases norm_f976b1814a85_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府商务主管部门及其他相关部门应当通过持续创新资金、人才、物流、通关等便利化措施，鼓励外国投资者在本市设立跨国公司地区总部和总部型机构，支持其集聚业务、拓展功能，升级为亚太总部、全球总部。 -/
def norm_f976b1814a85_14 : Norm := ⟨"市人民政府商务主管部门及其他相关部门", "通过持续创新资金、人才、物流、通关等便利化措施，鼓励外国投资者在本市设立跨国公司地区总部和总部型机构，支持其集聚业务、拓展功能，升级为亚太总部、全球总部", .require⟩
theorem cases_f976b1814a85_14 : Cases norm_f976b1814a85_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市及区（市）县人民政府应当围绕本行政区域重点发展产业和外商优势投资领域完善产业布局，促进相关配套产业发展，推动产业集聚，增强外商投资企业竞争力。 -/
def norm_f976b1814a85_17 : Norm := ⟨"市及区（市）县人民政府", "围绕本行政区域重点发展产业和外商优势投资领域完善产业布局，促进相关配套产业发展，推动产业集聚，增强外商投资企业竞争力", .require⟩
theorem cases_f976b1814a85_17 : Cases norm_f976b1814a85_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市及区（市）县人民政府商务主管部门应当会同有关部门建立健全重大外商投资项目跟踪服务机制和重点外商投资企业联系制度，配备重大项目和重点企业专门服务人员，实施台账管理，统筹推进准入、规划、用地、环保、用能、建设、外汇等事项，支持项目落地，服务企业发展。 -/
def norm_f976b1814a85_22 : Norm := ⟨"市及区（市）县人民政府商务主管部门", "会同有关部门建立健全重大外商投资项目跟踪服务机制和重点外商投资企业联系制度，配备重大项目和重点企业专门服务人员，实施台账管理，统筹推进准入、规划、用地、环保、用能、建设、外汇等事项，支持项目落地，服务企业发展", .require⟩
theorem cases_f976b1814a85_22 : Cases norm_f976b1814a85_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府及其有关部门应当按照有关规定，为外国创新创业人才、专业技能人才、高层次人才及其家属在本市出入境、停居留提供便利。 -/
def norm_f976b1814a85_24 : Norm := ⟨"市人民政府及其有关部门", "按照有关规定，为外国创新创业人才、专业技能人才、高层次人才及其家属在本市出入境、停居留提供便利", .require⟩
theorem cases_f976b1814a85_24 : Cases norm_f976b1814a85_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市及区（市）县人民政府司法行政主管部门应当加大涉外法治人才培养，鼓励和引导法律服务专业机构高质量满足外国投资者、外商投资企业法律服务需求。 -/
def norm_f976b1814a85_25 : Norm := ⟨"市及区（市）县人民政府司法行政主管部门", "加大涉外法治人才培养，鼓励和引导法律服务专业机构高质量满足外国投资者、外商投资企业法律服务需求", .require⟩
theorem cases_f976b1814a85_25 : Cases norm_f976b1814a85_25 .aligned .opposed := obligation _ _

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
-/
/- 原文节选　第六条　市及区（市）县人民政府应当根据国民经济和社会发展规划制定安全生产规划并组织实施。 -/
def norm_a35407d43299_6 : Norm := ⟨"市及区（市）县人民政府", "根据国民经济和社会发展规划制定安全生产规划并组织实施", .require⟩
theorem cases_a35407d43299_6 : Cases norm_a35407d43299_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市及区（市）县人民政府应当设立安全生产专项资金，列入本级财政预算，保障专项资金用于加强安全生产基础设施、监管能力和应急救援体系建设、促进生产安全事故隐患治理、提高安全生产本质安全水平等方面的投入。 -/
def norm_a35407d43299_10 : Norm := ⟨"市及区（市）县人民政府", "设立安全生产专项资金，列入本级财政预算，保障专项资金用于加强安全生产基础设施、监管能力和应急救援体系建设、促进生产安全事故隐患治理、提高安全生产本质安全水平等方面的投入", .require⟩
theorem cases_a35407d43299_10 : Cases norm_a35407d43299_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市应急管理部门应当会同有关部门统筹推进安全生产监督管理信息化建设，整合数字资源，实现安全生产数据共享和业务协同。 -/
def norm_a35407d43299_11 : Norm := ⟨"市应急管理部门", "会同有关部门统筹推进安全生产监督管理信息化建设，整合数字资源，实现安全生产数据共享和业务协同", .require⟩
theorem cases_a35407d43299_11 : Cases norm_a35407d43299_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　生产经营单位应当依法建立健全全员安全生产责任制，根据工作岗位的性质、特点和具体工作内容，明确各岗位的责任人员、责任内容、责任范围和考核标准，编制全员安全生产责任清单，把安全生产工作纳入生产经营全过程。 -/
def norm_a35407d43299_12 : Norm := ⟨"生产经营单位", "依法建立健全全员安全生产责任制，根据工作岗位的性质、特点和具体工作内容，明确各岗位的责任人员、责任内容、责任范围和考核标准，编制全员安全生产责任清单，把安全生产工作纳入生产经营全过程", .require⟩
theorem cases_a35407d43299_12 : Cases norm_a35407d43299_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　生产经营单位应当加强安全生产标准化建设，推进安全管理、设备设施、作业环境、岗位操作等标准化。 -/
def norm_a35407d43299_14 : Norm := ⟨"生产经营单位", "加强安全生产标准化建设，推进安全管理、设备设施、作业环境、岗位操作等标准化", .require⟩
theorem cases_a35407d43299_14 : Cases norm_a35407d43299_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　生产经营单位应当依法建立健全安全生产规章制度，并负责组织实施。 -/
def norm_a35407d43299_15 : Norm := ⟨"生产经营单位", "依法建立健全安全生产规章制度，并负责组织实施", .require⟩
theorem cases_a35407d43299_15 : Cases norm_a35407d43299_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　生产经营单位主要负责人和安全生产管理人员应当按照国家和省有关规定，参加安全培训并经考核合格。 -/
def norm_a35407d43299_21 : Norm := ⟨"生产经营单位主要负责人和安全生产管理人员", "按照国家和省有关规定，参加安全培训并经考核合格", .require⟩
theorem cases_a35407d43299_21 : Cases norm_a35407d43299_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　生产经营单位应当建立健全安全风险分级管控制度，按照国家相关标准规范确定安全风险类别和等级，编制重大安全风险清单。 -/
def norm_a35407d43299_23 : Norm := ⟨"生产经营单位", "建立健全安全风险分级管控制度，按照国家相关标准规范确定安全风险类别和等级，编制重大安全风险清单", .require⟩
theorem cases_a35407d43299_23 : Cases norm_a35407d43299_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市及区（市）县人民政府有关部门应当加强危险化学品信息化监管，对危险化学品实行电子标识和全生命周期信息化管理和监控。 -/
def norm_a35407d43299_33 : Norm := ⟨"市及区（市）县人民政府有关部门", "加强危险化学品信息化监管，对危险化学品实行电子标识和全生命周期信息化管理和监控", .require⟩
theorem cases_a35407d43299_33 : Cases norm_a35407d43299_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市及区（市）县人民政府应当加强危险化学品运输安全保障，建立健全危险化学品运输联合监管机制，强化运输全过程安全监管。 -/
def norm_a35407d43299_35 : Norm := ⟨"市及区（市）县人民政府", "加强危险化学品运输安全保障，建立健全危险化学品运输联合监管机制，强化运输全过程安全监管", .require⟩
theorem cases_a35407d43299_35 : Cases norm_a35407d43299_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市及区（市）县人民政府及其有关部门应当采取多种形式，加强安全生产法律、法规和安全生产知识的宣传教育，普及安全知识，培育安全文化，增强全社会的安全生产意识，提升风险防范意识和自救互救能力。 -/
def norm_a35407d43299_37 : Norm := ⟨"市及区（市）县人民政府及其有关部门", "采取多种形式，加强安全生产法律、法规和安全生产知识的宣传教育，普及安全知识，培育安全文化，增强全社会的安全生产意识，提升风险防范意识和自救互救能力", .require⟩
theorem cases_a35407d43299_37 : Cases norm_a35407d43299_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　生产经营单位必须依法参加工伤保险，为从业人员缴纳保险费。 -/
def norm_a35407d43299_44 : Norm := ⟨"生产经营单位", "依法参加工伤保险，为从业人员缴纳保险费", .require⟩
theorem cases_a35407d43299_44 : Cases norm_a35407d43299_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市及区（市）县人民政府应当建立安全生产约谈制度，对未依法履行安全生产监督管理职责，未按时完成重要安全生产任务，或者辖区内发生较大以上生产安全事故的本级人民政府有关部门、下级人民政府及有关单位主要负责人进行约谈。 -/
def norm_a35407d43299_45 : Norm := ⟨"市及区（市）县人民政府", "建立安全生产约谈制度，对未依法履行安全生产监督管理职责，未按时完成重要安全生产任务，或者辖区内发生较大以上生产安全事故的本级人民政府有关部门、下级人民政府及有关单位主要负责人进行约谈", .require⟩
theorem cases_a35407d43299_45 : Cases norm_a35407d43299_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市及区（市）县人民政府应当组织负有安全生产监督管理职责的部门依法编制安全生产权力和责任清单，公开并接受社会监督。 -/
def norm_a35407d43299_46 : Norm := ⟨"市及区（市）县人民政府", "组织负有安全生产监督管理职责的部门依法编制安全生产权力和责任清单，公开并接受社会监督", .require⟩
theorem cases_a35407d43299_46 : Cases norm_a35407d43299_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　市及区（市）县人民政府负有安全生产监督管理职责的部门应当建立健全跨领域、跨层级、跨部门的安全生产联合检查工作机制，合理确定安全生产检查比例和频次，避免重复检查。 -/
def norm_a35407d43299_48 : Norm := ⟨"市及区（市）县人民政府负有安全生产监督管理职责的部门", "建立健全跨领域、跨层级、跨部门的安全生产联合检查工作机制，合理确定安全生产检查比例和频次，避免重复检查", .require⟩
theorem cases_a35407d43299_48 : Cases norm_a35407d43299_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　市及区（市）县人民政府应当建立健全生产安全事故预警和应急救援体系，组织制定本行政区域内生产安全事故应急救援预案，推动应急救援队伍建设，配备应急救援装备，储备应急救援物资，加强安全生产应急救援资源共享和信息互通。 -/
def norm_a35407d43299_52 : Norm := ⟨"市及区（市）县人民政府", "建立健全生产安全事故预警和应急救援体系，组织制定本行政区域内生产安全事故应急救援预案，推动应急救援队伍建设，配备应急救援装备，储备应急救援物资，加强安全生产应急救援资源共享和信息互通", .require⟩
theorem cases_a35407d43299_52 : Cases norm_a35407d43299_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　生产经营单位应当建立健全应急救援预案管理和演练制度，并根据本单位的事故风险辨识、评估和应急资源调查情况，制定生产安全事故应急救援预案和年度应急演练计划。 -/
def norm_a35407d43299_53 : Norm := ⟨"生产经营单位", "建立健全应急救援预案管理和演练制度，并根据本单位的事故风险辨识、评估和应急资源调查情况，制定生产安全事故应急救援预案和年度应急演练计划", .require⟩
theorem cases_a35407d43299_53 : Cases norm_a35407d43299_53 .aligned .opposed := obligation _ _

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
-/
/- 原文节选　第五条　市交通主管部门应当根据本市经济、社会发展情况和城乡客运状况，编制客运出租汽车行业发展规划和年度计划，对客运出租汽车行业规模和客运出租汽车及其停车场（站）、乘降点等的数量实施调控。 -/
def norm_968474dd1085_5 : Norm := ⟨"市交通主管部门", "根据本市经济、社会发展情况和城乡客运状况，编制客运出租汽车行业发展规划和年度计划，对客运出租汽车行业规模和客运出租汽车及其停车场（站）、乘降点等的数量实施调控", .require⟩
theorem cases_968474dd1085_5 : Cases norm_968474dd1085_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　交通主管部门应当组织客运出租汽车行业开展优质服务，创建文明行业、文明单位、文明个人等活动，并会同有关部门和新闻媒体宣传客运出租汽车行业的先进典型。 -/
def norm_968474dd1085_9 : Norm := ⟨"交通主管部门", "组织客运出租汽车行业开展优质服务，创建文明行业、文明单位、文明个人等活动，并会同有关部门和新闻媒体宣传客运出租汽车行业的先进典型", .require⟩
theorem cases_968474dd1085_9 : Cases norm_968474dd1085_9 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　客运出租汽车管理机构应当加强对客运出租汽车经营活动的监督检查，建立、健全经营者的经营信誉考核制度和驾驶员的服务记分考核制度。 -/
def norm_968474dd1085_34 : Norm := ⟨"客运出租汽车管理机构", "加强对客运出租汽车经营活动的监督检查，建立、健全经营者的经营信誉考核制度和驾驶员的服务记分考核制度", .require⟩
theorem cases_968474dd1085_34 : Cases norm_968474dd1085_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　客运出租汽车管理机构应当建立、健全投诉、举报制度，公开投诉、举报电话以及通讯地址、电子邮件信箱等，并设立投诉、举报接待室，配备相关工作人员。 -/
def norm_968474dd1085_35 : Norm := ⟨"客运出租汽车管理机构", "建立、健全投诉、举报制度，公开投诉、举报电话以及通讯地址、电子邮件信箱等，并设立投诉、举报接待室，配备相关工作人员", .require⟩
theorem cases_968474dd1085_35 : Cases norm_968474dd1085_35 .aligned .opposed := obligation _ _

/- 《大连市引水供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a8fe2df0a5b
-/
/- 原文节选　第十一条　任何单位和个人不得向水库、输水河道和引水供水工程设施保护范围内倾倒废渣、废液、污物及其他有毒有害物质。 -/
def norm_f432d589e71f_11 : Norm := ⟨"任何单位和个人", "向水库、输水河道和引水供水工程设施保护范围内倾倒废渣、废液、污物及其他有毒有害物质", .forbid⟩
theorem cases_f432d589e71f_11 : Cases norm_f432d589e71f_11 .opposed .aligned := prohibition _ _

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
-/
/- 原文节选　第四条　市及区（市）县人民政府应当将志愿服务事业纳入国民经济和社会发展规划，为志愿服务活动提供必要支持，促进和保障志愿服务事业的发展。 -/
def norm_674908747713_4 : Norm := ⟨"市及区（市）县人民政府", "将志愿服务事业纳入国民经济和社会发展规划，为志愿服务活动提供必要支持，促进和保障志愿服务事业的发展", .require⟩
theorem cases_674908747713_4 : Cases norm_674908747713_4 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市及区（市）县民政主管部门应当定期向社会公告志愿服务组织的名称、服务范围、联系方式以及设立、变更、注销等信息。 -/
def norm_674908747713_14 : Norm := ⟨"市及区（市）县民政主管部门", "定期向社会公告志愿服务组织的名称、服务范围、联系方式以及设立、变更、注销等信息", .require⟩
theorem cases_674908747713_14 : Cases norm_674908747713_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　志愿服务组织应当通过适当方式向社会公开志愿服务的具体范围和项目。 -/
def norm_674908747713_20 : Norm := ⟨"志愿服务组织", "通过适当方式向社会公开志愿服务的具体范围和项目", .require⟩
theorem cases_674908747713_20 : Cases norm_674908747713_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　志愿服务组织应当安排志愿者从事与其年龄、技能和身体状况相适应的志愿服务活动。 -/
def norm_674908747713_25 : Norm := ⟨"志愿服务组织", "安排志愿者从事与其年龄、技能和身体状况相适应的志愿服务活动", .require⟩
theorem cases_674908747713_25 : Cases norm_674908747713_25 .aligned .opposed := obligation _ _

/- 《大连市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350
-/
/- 原文节选　第四条　市及区（市）县人民政府应当加强对控制吸烟工作的领导，将控制吸烟工作纳入卫生健康事业发展规划，所需经费列入本级财政预算。 -/
def norm_5201e509f8de_4 : Norm := ⟨"市及区（市）县人民政府", "加强对控制吸烟工作的领导，将控制吸烟工作纳入卫生健康事业发展规划，所需经费列入本级财政预算", .require⟩
theorem cases_5201e509f8de_4 : Cases norm_5201e509f8de_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市及区（市）县人民政府应当将控制吸烟工作纳入本地区文明城市和卫生城市等创建工作中，开展无烟机关、无烟医院、无烟学校等无烟单位建设。 -/
def norm_5201e509f8de_7 : Norm := ⟨"市及区（市）县人民政府", "将控制吸烟工作纳入本地区文明城市和卫生城市等创建工作中，开展无烟机关、无烟医院、无烟学校等无烟单位建设", .require⟩
theorem cases_5201e509f8de_7 : Cases norm_5201e509f8de_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市及区（市）县人民政府应当组织开展多种形式的控制吸烟宣传教育工作。 -/
def norm_5201e509f8de_15 : Norm := ⟨"市及区（市）县人民政府", "组织开展多种形式的控制吸烟宣传教育工作", .require⟩
theorem cases_5201e509f8de_15 : Cases norm_5201e509f8de_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　教育主管部门应当将控制吸烟教育纳入学校健康教育的教学计划，采取措施预防学生吸烟。 -/
def norm_5201e509f8de_17 : Norm := ⟨"教育主管部门", "将控制吸烟教育纳入学校健康教育的教学计划，采取措施预防学生吸烟", .require⟩
theorem cases_5201e509f8de_17 : Cases norm_5201e509f8de_17 .aligned .opposed := obligation _ _

/- 《大连市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280301d544a4
-/
/- 原文节选　第十六条　被督导单位应当接受教育督导机构或者督学的督导，按照督导结论的要求和限定的时间进行整改，并向教育督导机构报告。 -/
def norm_d7e5847b1a5c_16 : Norm := ⟨"被督导单位", "接受教育督导机构或者督学的督导，按照督导结论的要求和限定的时间进行整改，并向教育督导机构报告", .require⟩
theorem cases_d7e5847b1a5c_16 : Cases norm_d7e5847b1a5c_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　教育督导机构应当建立督导结论向本级人民政府和上级教育督导机构报告制度、向有关部门和单位通报制度、重大事项督导结论向社会公告制度。 -/
def norm_d7e5847b1a5c_18 : Norm := ⟨"教育督导机构", "建立督导结论向本级人民政府和上级教育督导机构报告制度、向有关部门和单位通报制度、重大事项督导结论向社会公告制度", .require⟩
theorem cases_d7e5847b1a5c_18 : Cases norm_d7e5847b1a5c_18 .aligned .opposed := obligation _ _

end LocalLaw.Duty
