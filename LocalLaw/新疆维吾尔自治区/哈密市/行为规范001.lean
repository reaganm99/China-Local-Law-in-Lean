import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
-/
/- 原文节选　第十五条　农业农村部门应当按照合理布局、方便接种的原则设置狂犬病免疫接种点。 -/
def norm_057c25c95265_15 : Norm := ⟨"农业农村部门", "按照合理布局、方便接种的原则设置狂犬病免疫接种点", .require⟩
theorem cases_057c25c95265_15 : Cases norm_057c25c95265_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　公安机关和农业农村部门应当将犬只的狂犬病免疫接种与养犬登记发证设置在同一场所，并向社会公布办理地点。 -/
def norm_057c25c95265_22 : Norm := ⟨"公安机关和农业农村部门", "将犬只的狂犬病免疫接种与养犬登记发证设置在同一场所，并向社会公布办理地点", .require⟩
theorem cases_057c25c95265_22 : Cases norm_057c25c95265_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　区（县）公安机关应当建立养犬管理信息系统和养犬管理电子档案，与农业农村、城市管理、市场监管、卫生健康等部门实行登记、免疫和监管等信息共享。 -/
def norm_057c25c95265_25 : Norm := ⟨"区（县）公安机关", "建立养犬管理信息系统和养犬管理电子档案，与农业农村、城市管理、市场监管、卫生健康等部门实行登记、免疫和监管等信息共享", .require⟩
theorem cases_057c25c95265_25 : Cases norm_057c25c95265_25 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　区（县）城市管理执法部门应当适时在各街道社区、城乡结合部、各乡（镇）村落和牧区开展流浪犬只的捕捉工作，防止流浪犬只扰民、伤人和侵害农牧民家禽、牲畜事件发生。 -/
def norm_057c25c95265_41 : Norm := ⟨"区（县）城市管理执法部门", "适时在各街道社区、城乡结合部、各乡（镇）村落和牧区开展流浪犬只的捕捉工作，防止流浪犬只扰民、伤人和侵害农牧民家禽、牲畜事件发生", .require⟩
theorem cases_057c25c95265_41 : Cases norm_057c25c95265_41 .aligned .opposed := obligation _ _

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
-/
/- 原文节选　第六条　市人民代表大会及其常务委员会应当坚持和完善党委领导、人大主导、政府依托、各方参与的立法工作格局，完善立法制度，健全立法机制，推进科学立法、民主立法、依法立法。 -/
def norm_0e16491dc8bb_6 : Norm := ⟨"市人民代表大会及其常务委员会", "坚持和完善党委领导、人大主导、政府依托、各方参与的立法工作格局，完善立法制度，健全立法机制，推进科学立法、民主立法、依法立法", .require⟩
theorem cases_0e16491dc8bb_6 : Cases norm_0e16491dc8bb_6 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市司法行政部门应当按照常务委员会法制工作机构编制立法规划和年度立法计划的工作要求，做好市人民政府及有关部门立法建议项目的统筹、协调、筛选、调研和论证工作。 -/
def norm_0e16491dc8bb_17 : Norm := ⟨"市司法行政部门", "按照常务委员会法制工作机构编制立法规划和年度立法计划的工作要求，做好市人民政府及有关部门立法建议项目的统筹、协调、筛选、调研和论证工作", .require⟩
theorem cases_0e16491dc8bb_17 : Cases norm_0e16491dc8bb_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　有关单位和部门应当按照年度立法计划，做好地方性法规草案的起草工作。 -/
def norm_0e16491dc8bb_19 : Norm := ⟨"有关单位和部门", "按照年度立法计划，做好地方性法规草案的起草工作", .require⟩
theorem cases_0e16491dc8bb_19 : Cases norm_0e16491dc8bb_19 .aligned .opposed := obligation _ _

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
-/
/- 原文节选　第三十条　建设单位应当依法承担供热设施两个供热期的保修责任，保修期自供热设施正式投入运营之日起计算。 -/
def norm_6b3f4aedbbce_30 : Norm := ⟨"建设单位", "依法承担供热设施两个供热期的保修责任，保修期自供热设施正式投入运营之日起计算", .require⟩
theorem cases_6b3f4aedbbce_30 : Cases norm_6b3f4aedbbce_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　区（县）住房和城乡建设主管部门应当划定供热设施安全保护范围。 -/
def norm_6b3f4aedbbce_32 : Norm := ⟨"区（县）住房和城乡建设主管部门", "划定供热设施安全保护范围", .require⟩
theorem cases_6b3f4aedbbce_32 : Cases norm_6b3f4aedbbce_32 .aligned .opposed := obligation _ _

/- 《哈密市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027
-/
/- 原文节选　第十七条　公民应当文明经营，公平竞争，诚实守信，履行法定和约定义务，保障消费者合法权益。 -/
def norm_6dfdd79723ff_17 : Norm := ⟨"公民", "文明经营，公平竞争，诚实守信，履行法定和约定义务，保障消费者合法权益", .require⟩
theorem cases_6dfdd79723ff_17 : Cases norm_6dfdd79723ff_17 .aligned .opposed := obligation _ _

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
-/
/- 原文节选　第二十九条　取水单位和个人应当安装符合井电双控技术要求的取水计量设施和远程监控装置。 -/
def norm_e74a124d20f1_29 : Norm := ⟨"取水单位和个人", "安装符合井电双控技术要求的取水计量设施和远程监控装置", .require⟩
theorem cases_e74a124d20f1_29 : Cases norm_e74a124d20f1_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　取水单位和个人应当按照批准的取水用途取水。 -/
def norm_e74a124d20f1_31 : Norm := ⟨"取水单位和个人", "按照批准的取水用途取水", .require⟩
theorem cases_e74a124d20f1_31 : Cases norm_e74a124d20f1_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　工业企业应当加强内部用水管理，建立节约用水管理制度，按照国家和自治区有关规定配套建设再生水利用设施，并采取循环用水、综合利用以及废水处理回用等措施，提高用水效率。 -/
def norm_e74a124d20f1_35 : Norm := ⟨"工业企业", "加强内部用水管理，建立节约用水管理制度，按照国家和自治区有关规定配套建设再生水利用设施，并采取循环用水、综合利用以及废水处理回用等措施，提高用水效率", .require⟩
theorem cases_e74a124d20f1_35 : Cases norm_e74a124d20f1_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　供水企业应当积极引导用户节约用水，加强供水、用水设施的更新和维护管理。 -/
def norm_e74a124d20f1_39 : Norm := ⟨"供水企业", "积极引导用户节约用水，加强供水、用水设施的更新和维护管理", .require⟩
theorem cases_e74a124d20f1_39 : Cases norm_e74a124d20f1_39 .aligned .opposed := obligation _ _

/- 《哈密市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8eca74c60d6
-/
/- 原文节选　第四条　哈密市人民政府应当加强百里风区极端天气监测网络建设，合理增设气象、地质、水文等监测站点，运用物联网、大数据等技术提升监测精度与时效性，实现对极端天气及气象因素引发的次生、衍生灾害的全时段、全方位监测。 -/
def norm_e9ba955037ec_4 : Norm := ⟨"哈密市人民政府", "加强百里风区极端天气监测网络建设，合理增设气象、地质、水文等监测站点，运用物联网、大数据等技术提升监测精度与时效性，实现对极端天气及气象因素引发的次生、衍生灾害的全时段、全方位监测", .require⟩
theorem cases_e9ba955037ec_4 : Cases norm_e9ba955037ec_4 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　哈密市人民政府及其有关部门应当在百里风区公路沿线科学设置物资储备点位，储备生活必需品和应急处置装备等必要物资，动态更新、维护，确保应急物资储备充足、调配有序。 -/
def norm_e9ba955037ec_12 : Norm := ⟨"哈密市人民政府及其有关部门", "在百里风区公路沿线科学设置物资储备点位，储备生活必需品和应急处置装备等必要物资，动态更新、维护，确保应急物资储备充足、调配有序", .require⟩
theorem cases_e9ba955037ec_12 : Cases norm_e9ba955037ec_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　哈密市人民政府应当组织开展百里风区公路极端天气应对防范知识宣传教育活动和必要的应急演练，通过多种形式向公众普及防灾避险、自救互救知识，提高公众防范意识与应对能力。 -/
def norm_e9ba955037ec_17 : Norm := ⟨"哈密市人民政府", "组织开展百里风区公路极端天气应对防范知识宣传教育活动和必要的应急演练，通过多种形式向公众普及防灾避险、自救互救知识，提高公众防范意识与应对能力", .require⟩
theorem cases_e9ba955037ec_17 : Cases norm_e9ba955037ec_17 .aligned .opposed := obligation _ _

/- 《哈密市经营主体政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9
-/
/- 原文节选　第九条　政务服务部门应当将经营主体政务服务事项集中到一个内设机构，代表本部门整体进驻政务服务中心，统一受理、审批、办结经营主体政务服务事项。 -/
def norm_b0f68332bc60_9 : Norm := ⟨"政务服务部门", "将经营主体政务服务事项集中到一个内设机构，代表本部门整体进驻政务服务中心，统一受理、审批、办结经营主体政务服务事项", .require⟩
theorem cases_b0f68332bc60_9 : Cases norm_b0f68332bc60_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　政务服务部门应当按照国家和自治区推进一体化政务服务平台规范化、标准化、集约化建设和运行要求，提升线上政务服务能力，为经营主体提供咨询、预约、申请、办理、查询和评价等全流程网上政务服务，实现一网通办、全程网办。 -/
def norm_b0f68332bc60_10 : Norm := ⟨"政务服务部门", "按照国家和自治区推进一体化政务服务平台规范化、标准化、集约化建设和运行要求，提升线上政务服务能力，为经营主体提供咨询、预约、申请、办理、查询和评价等全流程网上政务服务，实现一网通办、全程网办", .require⟩
theorem cases_b0f68332bc60_10 : Cases norm_b0f68332bc60_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　政务服务部门应当选派业务能力强的人员进驻政务服务中心，选派人员数量与政务服务工作量相适应。 -/
def norm_b0f68332bc60_12 : Norm := ⟨"政务服务部门", "选派业务能力强的人员进驻政务服务中心，选派人员数量与政务服务工作量相适应", .require⟩
theorem cases_b0f68332bc60_12 : Cases norm_b0f68332bc60_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　政务服务部门应当按照减环节、减材料、减时限、减费用、减跑动、优流程的要求编制经营主体政务服务事项标准化工作流程，在政务服务中心和在线政务服务平台等场所公示，并及时动态更新。 -/
def norm_b0f68332bc60_13 : Norm := ⟨"政务服务部门", "按照减环节、减材料、减时限、减费用、减跑动、优流程的要求编制经营主体政务服务事项标准化工作流程，在政务服务中心和在线政务服务平台等场所公示，并及时动态更新", .require⟩
theorem cases_b0f68332bc60_13 : Cases norm_b0f68332bc60_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　政务服务部门应当完善经营主体政务服务容缺受理服务机制，公开容缺受理的事项、缺项材料、办理条件等。 -/
def norm_b0f68332bc60_15 : Norm := ⟨"政务服务部门", "完善经营主体政务服务容缺受理服务机制，公开容缺受理的事项、缺项材料、办理条件等", .require⟩
theorem cases_b0f68332bc60_15 : Cases norm_b0f68332bc60_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　政务服务部门应当推动电子签名、电子印章、电子证照、电子档案、电子合同、电子会计凭证等电子材料应用尽用。 -/
def norm_b0f68332bc60_16 : Norm := ⟨"政务服务部门", "推动电子签名、电子印章、电子证照、电子档案、电子合同、电子会计凭证等电子材料应用尽用", .require⟩
theorem cases_b0f68332bc60_16 : Cases norm_b0f68332bc60_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　政务服务部门应当推进政务服务线上线下并行服务，由经营主体自主选择办理渠道，实现线上线下无差别受理、同标准办理。 -/
def norm_b0f68332bc60_17 : Norm := ⟨"政务服务部门", "推进政务服务线上线下并行服务，由经营主体自主选择办理渠道，实现线上线下无差别受理、同标准办理", .require⟩
theorem cases_b0f68332bc60_17 : Cases norm_b0f68332bc60_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　政务服务部门应当推进关联性强、办理频次高的跨部门、跨层级经营主体政务服务事项集成化办理、极简式审批，实现更多政务服务事项“一件事一次办”。 -/
def norm_b0f68332bc60_18 : Norm := ⟨"政务服务部门", "推进关联性强、办理频次高的跨部门、跨层级经营主体政务服务事项集成化办理、极简式审批，实现更多政务服务事项“一件事一次办”", .require⟩
theorem cases_b0f68332bc60_18 : Cases norm_b0f68332bc60_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府及有关政务服务部门应当按照国家有关规定，优化工程建设项目（不包括特殊工程和交通、水利、能源等领域的重大工程）审批流程，推行并联审批、联审联办、联合踏勘、多规合一、多图联审、联合竣工验收等方式，简化审批手续，提高审批效能。 -/
def norm_b0f68332bc60_21 : Norm := ⟨"市人民政府及有关政务服务部门", "按照国家有关规定，优化工程建设项目（不包括特殊工程和交通、水利、能源等领域的重大工程）审批流程，推行并联审批、联审联办、联合踏勘、多规合一、多图联审、联合竣工验收等方式，简化审批手续，提高审批效能", .require⟩
theorem cases_b0f68332bc60_21 : Cases norm_b0f68332bc60_21 .aligned .opposed := obligation _ _

/- 《哈密河国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194022f18f60e92
-/
/- 原文节选　第十四条　湿地公园管理机构应当采取挂牌、围栏、苗木繁育等措施保护湿地公园内的左公柳、沙拐枣等传统特色植物。 -/
def norm_593cb5228a2f_14 : Norm := ⟨"湿地公园管理机构", "采取挂牌、围栏、苗木繁育等措施保护湿地公园内的左公柳、沙拐枣等传统特色植物", .require⟩
theorem cases_593cb5228a2f_14 : Cases norm_593cb5228a2f_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　湿地公园管理机构应当加强湿地知识科普宣传，合理规划科普研学路线，设置湿地野生植物铭牌，建立湿地宣传栏，提高公众湿地保护意识。 -/
def norm_593cb5228a2f_15 : Norm := ⟨"湿地公园管理机构", "加强湿地知识科普宣传，合理规划科普研学路线，设置湿地野生植物铭牌，建立湿地宣传栏，提高公众湿地保护意识", .require⟩
theorem cases_593cb5228a2f_15 : Cases norm_593cb5228a2f_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　湿地公园管理机构应当根据周边环境，结合湿地公园实际设置自动噪声监测设备和公共电子显示屏，实时监测噪声值。 -/
def norm_593cb5228a2f_18 : Norm := ⟨"湿地公园管理机构", "根据周边环境，结合湿地公园实际设置自动噪声监测设备和公共电子显示屏，实时监测噪声值", .require⟩
theorem cases_593cb5228a2f_18 : Cases norm_593cb5228a2f_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　湿地公园管理机构应当加强湿地公园内的环境卫生管理，建立环境卫生责任制。 -/
def norm_593cb5228a2f_20 : Norm := ⟨"湿地公园管理机构", "加强湿地公园内的环境卫生管理，建立环境卫生责任制", .require⟩
theorem cases_593cb5228a2f_20 : Cases norm_593cb5228a2f_20 .aligned .opposed := obligation _ _

end LocalLaw.Duty
