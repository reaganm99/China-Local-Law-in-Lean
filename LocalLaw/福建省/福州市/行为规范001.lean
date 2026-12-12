import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
-/
/- 原文节选　第三十五条　报告机关应当根据代表的审议意见对工作报告进行修改。 -/
def norm_89354d4785b3_35 : Norm := ⟨"报告机关", "根据代表的审议意见对工作报告进行修改", .require⟩
theorem cases_89354d4785b3_35 : Cases norm_89354d4785b3_35 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　调查委员会应当向市人民代表大会提出调查报告。 -/
def norm_89354d4785b3_59 : Norm := ⟨"调查委员会", "向市人民代表大会提出调查报告", .require⟩
theorem cases_89354d4785b3_59 : Cases norm_89354d4785b3_59 .aligned .opposed := obligation _ _

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
-/
/- 原文节选　第六条　设立民办学校应当符合当地教育发展规划要求。 -/
def norm_03b79c1e8901_6 : Norm := ⟨"设立民办学校", "符合当地教育发展规划要求", .require⟩
theorem cases_03b79c1e8901_6 : Cases norm_03b79c1e8901_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　民办学校应当有相对固定、独立、集中的校舍和场地。 -/
def norm_03b79c1e8901_8 : Norm := ⟨"民办学校", "有相对固定、独立、集中的校舍和场地", .require⟩
theorem cases_03b79c1e8901_8 : Cases norm_03b79c1e8901_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　民办学校应当在取得办学许可证后一个月内，向与负责审批的教育行政部门同级的民政部门申请办理法人登记手续。 -/
def norm_03b79c1e8901_14 : Norm := ⟨"民办学校", "在取得办学许可证后一个月内，向与负责审批的教育行政部门同级的民政部门申请办理法人登记手续", .require⟩
theorem cases_03b79c1e8901_14 : Cases norm_03b79c1e8901_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　民办学校应当依法保障教职工的工资、福利待遇、寒暑假期间带薪休假、业务培训等方面的合法权益，并依法为教职工办理养老、医疗等各类社会保险，按时缴纳保险费。 -/
def norm_03b79c1e8901_20 : Norm := ⟨"民办学校", "依法保障教职工的工资、福利待遇、寒暑假期间带薪休假、业务培训等方面的合法权益，并依法为教职工办理养老、医疗等各类社会保险，按时缴纳保险费", .require⟩
theorem cases_03b79c1e8901_20 : Cases norm_03b79c1e8901_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　教育行政部门及有关部门应当依法对民办学校实行督导，建立对民办学校的督导制度和评估制度，完善评价体系，鼓励和支持民办学校开展教育教学研究工作，促进民办学校提高办学水平和教育质量。 -/
def norm_03b79c1e8901_22 : Norm := ⟨"教育行政部门及有关部门", "依法对民办学校实行督导，建立对民办学校的督导制度和评估制度，完善评价体系，鼓励和支持民办学校开展教育教学研究工作，促进民办学校提高办学水平和教育质量", .require⟩
theorem cases_03b79c1e8901_22 : Cases norm_03b79c1e8901_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　民办学校应当依法建立财务、会计制度和资产管理制度，建立会计账册，并按年度制作财务会计报告，报负责审批的教育行政部门备案。 -/
def norm_03b79c1e8901_25 : Norm := ⟨"民办学校", "依法建立财务、会计制度和资产管理制度，建立会计账册，并按年度制作财务会计报告，报负责审批的教育行政部门备案", .require⟩
theorem cases_03b79c1e8901_25 : Cases norm_03b79c1e8901_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　民办学校应当在每个会计年度结束时，委托会计师事务所对学校财务进行审计，并公布审计结果。 -/
def norm_03b79c1e8901_26 : Norm := ⟨"民办学校", "在每个会计年度结束时，委托会计师事务所对学校财务进行审计，并公布审计结果", .require⟩
theorem cases_03b79c1e8901_26 : Cases norm_03b79c1e8901_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　民办学校不得发布虚假的招生简章和广告。 -/
def norm_03b79c1e8901_27 : Norm := ⟨"民办学校", "发布虚假的招生简章和广告", .forbid⟩
theorem cases_03b79c1e8901_27 : Cases norm_03b79c1e8901_27 .opposed .aligned := prohibition _ _

/- 《福州市农业技术推广若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007e7041d4
-/
/- 原文节选　第十九条　任何单位和个人不得平调、挪用和侵占农业技术推广机构所属的房屋、试验基地、资金、仪器设备和其他财产。 -/
def norm_10ebe3a58610_19 : Norm := ⟨"任何单位和个人", "平调、挪用和侵占农业技术推广机构所属的房屋、试验基地、资金、仪器设备和其他财产", .forbid⟩
theorem cases_10ebe3a58610_19 : Cases norm_10ebe3a58610_19 .opposed .aligned := prohibition _ _

/- 《福州市城市部分社会事业设施建设和保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128637403227d
-/
/- 原文节选　第十一条　任何单位和个人不得擅自改变社会事业设施的用途。 -/
def norm_e974e3eb899a_11 : Norm := ⟨"任何单位和个人", "擅自改变社会事业设施的用途", .forbid⟩
theorem cases_e974e3eb899a_11 : Cases norm_e974e3eb899a_11 .opposed .aligned := prohibition _ _

/- 《福州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86
-/
/- 原文节选　第三条　各级人民政府应当加强对殡葬工作的领导，在推行火葬的同时，积极做好殡葬设施建设，并将殡葬设施建设列入城乡建设规划和地方公共设施建设规划。 -/
def norm_76ae26ece708_3 : Norm := ⟨"各级人民政府", "加强对殡葬工作的领导，在推行火葬的同时，积极做好殡葬设施建设，并将殡葬设施建设列入城乡建设规划和地方公共设施建设规划", .require⟩
theorem cases_76ae26ece708_3 : Cases norm_76ae26ece708_3 .aligned .opposed := obligation _ _

/- 《福州市环境噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffbf4f846f7
-/
/- 原文节选　第四条　村（居）民委员会应当协助当地人民政府及相关部门做好居住区噪声污染防治的宣传教育和噪声污染纠纷调解工作。 -/
def norm_64e94754a8af_4 : Norm := ⟨"村（居）民委员会", "协助当地人民政府及相关部门做好居住区噪声污染防治的宣传教育和噪声污染纠纷调解工作", .require⟩
theorem cases_64e94754a8af_4 : Cases norm_64e94754a8af_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　生态环境主管部门应当设置并公开环境噪声污染举报投诉电话、电子信箱等，统一受理有关环境噪声污染的举报、投诉，并按照职责分工，及时交由相关职能部门办理。 -/
def norm_64e94754a8af_5 : Norm := ⟨"生态环境主管部门", "设置并公开环境噪声污染举报投诉电话、电子信箱等，统一受理有关环境噪声污染的举报、投诉，并按照职责分工，及时交由相关职能部门办理", .require⟩
theorem cases_64e94754a8af_5 : Cases norm_64e94754a8af_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　生态环境主管部门应当会同有关部门在市区的交通主干道、噪声敏感建筑物集中区域，合理设置环境噪声自动监测设施，加强环境噪声监控并督促有关部门采取有效防护措施。 -/
def norm_64e94754a8af_6 : Norm := ⟨"生态环境主管部门", "会同有关部门在市区的交通主干道、噪声敏感建筑物集中区域，合理设置环境噪声自动监测设施，加强环境噪声监控并督促有关部门采取有效防护措施", .require⟩
theorem cases_64e94754a8af_6 : Cases norm_64e94754a8af_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各种车辆的驾乘人员应当按照国家有关规定使用声响装置。 -/
def norm_64e94754a8af_11 : Norm := ⟨"各种车辆的驾乘人员", "按照国家有关规定使用声响装置", .require⟩
theorem cases_64e94754a8af_11 : Cases norm_64e94754a8af_11 .aligned .opposed := obligation _ _

/- 《福州市私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce
-/
/- 原文节选　第四条　私营企业应当在开业投产的同时依法建立工会。 -/
def norm_5fb2c26f7de6_4 : Norm := ⟨"私营企业", "在开业投产的同时依法建立工会", .require⟩
theorem cases_5fb2c26f7de6_4 : Cases norm_5fb2c26f7de6_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　私营企业应当依照有关法律法规的规定，每月按照上月企业全部职工工资总额的百分之二向本企业工会拨交工会经费。 -/
def norm_5fb2c26f7de6_20 : Norm := ⟨"私营企业", "依照有关法律法规的规定，每月按照上月企业全部职工工资总额的百分之二向本企业工会拨交工会经费", .require⟩
theorem cases_5fb2c26f7de6_20 : Cases norm_5fb2c26f7de6_20 .aligned .opposed := obligation _ _

/- 《福州市科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8
-/
/- 原文节选　第二十三条　市人民政府应当建立科技人才储备机制，制定科技人才培养、选拔、引进、使用和管理的有关制度。 -/
def norm_22c06a0b0122_23 : Norm := ⟨"市人民政府", "建立科技人才储备机制，制定科技人才培养、选拔、引进、使用和管理的有关制度", .require⟩
theorem cases_22c06a0b0122_23 : Cases norm_22c06a0b0122_23 .aligned .opposed := obligation _ _

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
-/
/- 原文节选　第三十五条　开发区内企业必须执行国家有关劳动保护的法律、法规和规章制度，采取各项有效的劳动保护措施，接受劳动管理部门的监督检查，改善劳动条件，保证职工在安全、卫生的条件下作业。 -/
def norm_de5e858c9b1f_35 : Norm := ⟨"开发区内企业", "执行国家有关劳动保护的法律、法规和规章制度，采取各项有效的劳动保护措施，接受劳动管理部门的监督检查，改善劳动条件，保证职工在安全、卫生的条件下作业", .require⟩
theorem cases_de5e858c9b1f_35 : Cases norm_de5e858c9b1f_35 .aligned .opposed := obligation _ _

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
-/
/- 原文节选　第十八条　开发区内企业必须遵守国家有关的劳动法律、法规，并接受开发区劳动行政部门的检查和监督。 -/
def norm_30687452a989_18 : Norm := ⟨"开发区内企业", "遵守国家有关的劳动法律、法规，并接受开发区劳动行政部门的检查和监督", .require⟩
theorem cases_30687452a989_18 : Cases norm_30687452a989_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　开发区内企业应当依照国家环境、劳动保护的规定，防止环境污染，改善劳动条件，保障职工在安全、卫生的条件下工作。 -/
def norm_30687452a989_22 : Norm := ⟨"开发区内企业", "依照国家环境、劳动保护的规定，防止环境污染，改善劳动条件，保障职工在安全、卫生的条件下工作", .require⟩
theorem cases_30687452a989_22 : Cases norm_30687452a989_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　开发区内的企事业单位应当依法建立工会组织，并为开展工会活动提供必要的条件。 -/
def norm_30687452a989_23 : Norm := ⟨"开发区内的企事业单位", "依法建立工会组织，并为开展工会活动提供必要的条件", .require⟩
theorem cases_30687452a989_23 : Cases norm_30687452a989_23 .aligned .opposed := obligation _ _

/- 《福州市专利保护与促进若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812a1115328
-/
/- 原文节选　第五条　市管理专利工作的部门应当建立专利展示交易中心、专利信息网络、公共阅览室等专利公共服务平台，为社会提供专利政策法规、专利检索、技术交易等专利信息服务，促进专利信息的开发与利用。 -/
def norm_d30c9db2523d_5 : Norm := ⟨"市管理专利工作的部门", "建立专利展示交易中心、专利信息网络、公共阅览室等专利公共服务平台，为社会提供专利政策法规、专利检索、技术交易等专利信息服务，促进专利信息的开发与利用", .require⟩
theorem cases_d30c9db2523d_5 : Cases norm_d30c9db2523d_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市管理专利工作的部门应当加强对企事业单位专利工作的指导，帮助企事业单位制定和实施专利战略、培养培训专利人才。 -/
def norm_d30c9db2523d_6 : Norm := ⟨"市管理专利工作的部门", "加强对企事业单位专利工作的指导，帮助企事业单位制定和实施专利战略、培养培训专利人才", .require⟩
theorem cases_d30c9db2523d_6 : Cases norm_d30c9db2523d_6 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市管理专利工作的部门应当依法处理专利侵权纠纷，依法查处假冒他人专利、冒充专利、非法实施他人专利或者为假冒他人专利、冒充专利、非法实施他人专利提供便利条件等专利违法行为。 -/
def norm_d30c9db2523d_15 : Norm := ⟨"市管理专利工作的部门", "依法处理专利侵权纠纷，依法查处假冒他人专利、冒充专利、非法实施他人专利或者为假冒他人专利、冒充专利、非法实施他人专利提供便利条件等专利违法行为", .require⟩
theorem cases_d30c9db2523d_15 : Cases norm_d30c9db2523d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当建立涉外专利纠纷的协调机制。 -/
def norm_d30c9db2523d_18 : Norm := ⟨"市人民政府", "建立涉外专利纠纷的协调机制", .require⟩
theorem cases_d30c9db2523d_18 : Cases norm_d30c9db2523d_18 .aligned .opposed := obligation _ _

/- 《福州市中小学校学生安全防范和伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e14b478f
-/
/- 原文节选　第四条　教育行政部门应当加强学生安全防范工作，指导学校落实预防学生伤害事故的措施，指导、协助学校妥善处理学生伤害事故，维护学校正常的教育教学秩序。 -/
def norm_0db562e02bfe_4 : Norm := ⟨"教育行政部门", "加强学生安全防范工作，指导学校落实预防学生伤害事故的措施，指导、协助学校妥善处理学生伤害事故，维护学校正常的教育教学秩序", .require⟩
theorem cases_0db562e02bfe_4 : Cases norm_0db562e02bfe_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　公安部门应当在学校门前路段设置交通警示标志，施划人行横道线，加强学校周边的治安、交通巡逻，及时查处侵害学生人身、财产安全的违法犯罪行为。 -/
def norm_0db562e02bfe_7 : Norm := ⟨"公安部门", "在学校门前路段设置交通警示标志，施划人行横道线，加强学校周边的治安、交通巡逻，及时查处侵害学生人身、财产安全的违法犯罪行为", .require⟩
theorem cases_0db562e02bfe_7 : Cases norm_0db562e02bfe_7 .aligned .opposed := obligation _ _

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
-/
/- 原文节选　第八条　代表应当通过视察、专题调研和代表小组活动等，深入实际，深入基层，了解本市的重要情况和问题，了解人民群众的意见和要求，认真提出建议、批评和意见。 -/
def norm_a35e949f4005_8 : Norm := ⟨"代表", "通过视察、专题调研和代表小组活动等，深入实际，深入基层，了解本市的重要情况和问题，了解人民群众的意见和要求，认真提出建议、批评和意见", .require⟩
theorem cases_a35e949f4005_8 : Cases norm_a35e949f4005_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人大常委会代表工作机构应当在对代表建议、批评和意见进行综合分析的基础上，列出拟作重点办理的代表建议、批评和意见，会同市人民政府、市中级人民法院、市人民检察院和其他有关机关、组织共同研究后，提交市人大常委会主任会议确定，并告知有关机关、组织重点研究办理。 -/
def norm_a35e949f4005_11 : Norm := ⟨"市人大常委会代表工作机构", "在对代表建议、批评和意见进行综合分析的基础上，列出拟作重点办理的代表建议、批评和意见，会同市人民政府、市中级人民法院、市人民检察院和其他有关机关、组织共同研究后，提交市人大常委会主任会议确定，并告知有关机关、组织重点研究办理", .require⟩
theorem cases_a35e949f4005_11 : Cases norm_a35e949f4005_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　承办单位应当把办理代表建议、批评和意见工作列入重要议事日程，建立健全代表建议、批评和意见办理工作制度，实行主管领导和具体承办人员分级负责制，严格办理程序，努力提高办理工作的效率和水平。 -/
def norm_a35e949f4005_17 : Norm := ⟨"承办单位", "把办理代表建议、批评和意见工作列入重要议事日程，建立健全代表建议、批评和意见办理工作制度，实行主管领导和具体承办人员分级负责制，严格办理程序，努力提高办理工作的效率和水平", .require⟩
theorem cases_a35e949f4005_17 : Cases norm_a35e949f4005_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人大常委会有关工作机构应当对各自分工联系的单位办理代表建议、批评和意见的情况，进行督促和检查。 -/
def norm_a35e949f4005_29 : Norm := ⟨"市人大常委会有关工作机构", "对各自分工联系的单位办理代表建议、批评和意见的情况，进行督促和检查", .require⟩
theorem cases_a35e949f4005_29 : Cases norm_a35e949f4005_29 .aligned .opposed := obligation _ _

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
-/
/- 原文节选　第五条　市人民代表大会及其常务委员会应当完善立法机制，加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。 -/
def norm_9a18f0e06cd7_5 : Norm := ⟨"市人民代表大会及其常务委员会", "完善立法机制，加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用", .require⟩
theorem cases_9a18f0e06cd7_5 : Cases norm_9a18f0e06cd7_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民代表大会及其常务委员会应当加强对地方立法工作的统筹安排，通过制定、修改、废止、解释地方性法规等多种形式，发挥地方性法规的实施性、补充性、探索性作用，增强立法的系统性、整体性、协同性、时效性。 -/
def norm_9a18f0e06cd7_6 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的统筹安排，通过制定、修改、废止、解释地方性法规等多种形式，发挥地方性法规的实施性、补充性、探索性作用，增强立法的系统性、整体性、协同性、时效性", .require⟩
theorem cases_9a18f0e06cd7_6 : Cases norm_9a18f0e06cd7_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民代表大会常务委员会应当公开向公民、法人或者其他组织征集立法建议。 -/
def norm_9a18f0e06cd7_9 : Norm := ⟨"市人民代表大会常务委员会", "公开向公民、法人或者其他组织征集立法建议", .require⟩
theorem cases_9a18f0e06cd7_9 : Cases norm_9a18f0e06cd7_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　常务委员会法制工作委员会应当会同有关专门委员会、常务委员会其他工作机构、市人民政府司法行政部门，在广泛征求市人民代表大会代表和社会各方面意见的基础上编制立法规划、年度立法计划。 -/
def norm_9a18f0e06cd7_10 : Norm := ⟨"常务委员会法制工作委员会", "会同有关专门委员会、常务委员会其他工作机构、市人民政府司法行政部门，在广泛征求市人民代表大会代表和社会各方面意见的基础上编制立法规划、年度立法计划", .require⟩
theorem cases_9a18f0e06cd7_10 : Cases norm_9a18f0e06cd7_10 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　常务委员会应当完善备案审查工作机制，细化审查内容，规范审查程序，综合运用依申请审查、主动审查、专项审查、移送审查和联合审查等方式，依法开展审查工作。 -/
def norm_9a18f0e06cd7_59 : Norm := ⟨"常务委员会", "完善备案审查工作机制，细化审查内容，规范审查程序，综合运用依申请审查、主动审查、专项审查、移送审查和联合审查等方式，依法开展审查工作", .require⟩
theorem cases_9a18f0e06cd7_59 : Cases norm_9a18f0e06cd7_59 .aligned .opposed := obligation _ _

/- 《福州市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671
-/
/- 原文节选　第二十二条　听证会工作人员应当制作听证记录。 -/
def norm_71a1000ee845_22 : Norm := ⟨"听证会工作人员", "制作听证记录", .require⟩
theorem cases_71a1000ee845_22 : Cases norm_71a1000ee845_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　听证机构应当将听证报告提交常委会会议和法制委员会会议。 -/
def norm_71a1000ee845_25 : Norm := ⟨"听证机构", "将听证报告提交常委会会议和法制委员会会议", .require⟩
theorem cases_71a1000ee845_25 : Cases norm_71a1000ee845_25 .aligned .opposed := obligation _ _

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
-/
/- 原文节选　第七条　市住房和城乡建设主管部门应当建立全市统一的住宅专项维修资金信息化管理平台，与财政部门电子票据平台和不动产登记机构信息化平台互联互通，对住宅专项维修资金的交存、使用、查询、监督等活动实行智能化、信息化管理。 -/
def norm_a7b399073dfb_7 : Norm := ⟨"市住房和城乡建设主管部门", "建立全市统一的住宅专项维修资金信息化管理平台，与财政部门电子票据平台和不动产登记机构信息化平台互联互通，对住宅专项维修资金的交存、使用、查询、监督等活动实行智能化、信息化管理", .require⟩
theorem cases_a7b399073dfb_7 : Cases norm_a7b399073dfb_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　业主应当按照国家和本省的有关规定，将首期住宅专项维修资金一次性足额存入住房和城乡建设主管部门开立的住宅专项维修资金专户。 -/
def norm_a7b399073dfb_11 : Norm := ⟨"业主", "按照国家和本省的有关规定，将首期住宅专项维修资金一次性足额存入住房和城乡建设主管部门开立的住宅专项维修资金专户", .require⟩
theorem cases_a7b399073dfb_11 : Cases norm_a7b399073dfb_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市住房和城乡建设主管部门应当规范申请使用住宅专项维修资金的办理流程，健全办理机制，公开办理事项，明确办理时限。 -/
def norm_a7b399073dfb_22 : Norm := ⟨"市住房和城乡建设主管部门", "规范申请使用住宅专项维修资金的办理流程，健全办理机制，公开办理事项，明确办理时限", .require⟩
theorem cases_a7b399073dfb_22 : Cases norm_a7b399073dfb_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　申请人应当对申请使用住宅专项维修资金提供资料的真实性、合法性负责，并在物业服务区域内醒目位置公布住宅专项维修资金的申请、使用、分摊和工程验收情况。 -/
def norm_a7b399073dfb_31 : Norm := ⟨"申请人", "对申请使用住宅专项维修资金提供资料的真实性、合法性负责，并在物业服务区域内醒目位置公布住宅专项维修资金的申请、使用、分摊和工程验收情况", .require⟩
theorem cases_a7b399073dfb_31 : Cases norm_a7b399073dfb_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市人民政府应当根据本办法制定实施细则。 -/
def norm_a7b399073dfb_43 : Norm := ⟨"市人民政府", "根据本办法制定实施细则", .require⟩
theorem cases_a7b399073dfb_43 : Cases norm_a7b399073dfb_43 .aligned .opposed := obligation _ _

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
-/
/- 原文节选　第九条　市人民政府应当运用智能化调度技术，结合城区内河水系的实际情况，对水库、水闸、泵站、高水高排等水利工程实施联合调度，提升排水防涝、引水补水效率，保障内河畅通、生态流量和水体质量。 -/
def norm_7b43cc60864e_9 : Norm := ⟨"市人民政府", "运用智能化调度技术，结合城区内河水系的实际情况，对水库、水闸、泵站、高水高排等水利工程实施联合调度，提升排水防涝、引水补水效率，保障内河畅通、生态流量和水体质量", .require⟩
theorem cases_7b43cc60864e_9 : Cases norm_7b43cc60864e_9 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　农业农村主管部门和其他有关部门应当推广高效低毒低残留农药和测土配方施肥技术，合理使用农药和化肥，防止水污染。 -/
def norm_7b43cc60864e_31 : Norm := ⟨"农业农村主管部门和其他有关部门", "推广高效低毒低残留农药和测土配方施肥技术，合理使用农药和化肥，防止水污染", .require⟩
theorem cases_7b43cc60864e_31 : Cases norm_7b43cc60864e_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　本市各级人民政府应当按照水土保持规划，采取封育保护、自然修复等措施，扩大林草覆盖面积，涵养水源，预防和减轻水土流失。 -/
def norm_7b43cc60864e_37 : Norm := ⟨"本市各级人民政府", "按照水土保持规划，采取封育保护、自然修复等措施，扩大林草覆盖面积，涵养水源，预防和减轻水土流失", .require⟩
theorem cases_7b43cc60864e_37 : Cases norm_7b43cc60864e_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市人民政府应当按照节约用水、适度从紧、优先满足受水区居民生活用水需要的原则，运用一闸三线、福清市闽江调水等工程进行科学调度，合理配置水量。 -/
def norm_7b43cc60864e_45 : Norm := ⟨"市人民政府", "按照节约用水、适度从紧、优先满足受水区居民生活用水需要的原则，运用一闸三线、福清市闽江调水等工程进行科学调度，合理配置水量", .require⟩
theorem cases_7b43cc60864e_45 : Cases norm_7b43cc60864e_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　高水高排工程管理者应当按照水利工程管理规范要求，建立健全安全生产责任制，加强对高水高排工程的泵站、主隧洞、排洪支洞、补水支洞、截洪坝、控制闸等设施的监测、检查、巡查、维修和养护，配备必要的人员和设备，定期进行应急演练，保障工程安全运行。 -/
def norm_7b43cc60864e_46 : Norm := ⟨"高水高排工程管理者", "按照水利工程管理规范要求，建立健全安全生产责任制，加强对高水高排工程的泵站、主隧洞、排洪支洞、补水支洞、截洪坝、控制闸等设施的监测、检查、巡查、维修和养护，配备必要的人员和设备，定期进行应急演练，保障工程安全运行", .require⟩
theorem cases_7b43cc60864e_46 : Cases norm_7b43cc60864e_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　工业企业应当建立节约用水管理制度，采用先进技术、工艺和设备，增加循环用水次数。 -/
def norm_7b43cc60864e_50 : Norm := ⟨"工业企业", "建立节约用水管理制度，采用先进技术、工艺和设备，增加循环用水次数", .require⟩
theorem cases_7b43cc60864e_50 : Cases norm_7b43cc60864e_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　水行政主管部门应当会同其他有关部门编制地下水保护利用规划，经本级人民政府批准后公布，并报上一级水行政主管部门备案。 -/
def norm_7b43cc60864e_53 : Norm := ⟨"水行政主管部门", "会同其他有关部门编制地下水保护利用规划，经本级人民政府批准后公布，并报上一级水行政主管部门备案", .require⟩
theorem cases_7b43cc60864e_53 : Cases norm_7b43cc60864e_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　市人民政府应当建立温泉保护和利用制度，划定温泉保护区域，加强温泉资源的管理，保障温泉资源可持续利用。 -/
def norm_7b43cc60864e_55 : Norm := ⟨"市人民政府", "建立温泉保护和利用制度，划定温泉保护区域，加强温泉资源的管理，保障温泉资源可持续利用", .require⟩
theorem cases_7b43cc60864e_55 : Cases norm_7b43cc60864e_55 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　市人民政府应当加强福州温泉文化宣传，因地制宜建设温泉特色旅游项目，推进福州温泉文化保护与传承。 -/
def norm_7b43cc60864e_60 : Norm := ⟨"市人民政府", "加强福州温泉文化宣传，因地制宜建设温泉特色旅游项目，推进福州温泉文化保护与传承", .require⟩
theorem cases_7b43cc60864e_60 : Cases norm_7b43cc60864e_60 .aligned .opposed := obligation _ _

/- 《福州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb4123fe5
-/
/- 原文节选　第四条　各级人民政府应当加强对本行政区域内控制吸烟工作的领导。 -/
def norm_c628b85c2c8b_4 : Norm := ⟨"各级人民政府", "加强对本行政区域内控制吸烟工作的领导", .require⟩
theorem cases_c628b85c2c8b_4 : Cases norm_c628b85c2c8b_4 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　有条件的二级以上医疗机构应当设立戒烟门诊，为吸烟者提供戒烟咨询、指导和治疗。 -/
def norm_c628b85c2c8b_14 : Norm := ⟨"有条件的二级以上医疗机构", "设立戒烟门诊，为吸烟者提供戒烟咨询、指导和治疗", .require⟩
theorem cases_c628b85c2c8b_14 : Cases norm_c628b85c2c8b_14 .aligned .opposed := obligation _ _

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
-/
/- 原文节选　第八条　市人民政府应当推动世界文化遗产申报，打造闽都文化国际品牌。 -/
def norm_25f57fdafde8_8 : Norm := ⟨"市人民政府", "推动世界文化遗产申报，打造闽都文化国际品牌", .require⟩
theorem cases_25f57fdafde8_8 : Cases norm_25f57fdafde8_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市历史文化名城保护管理机构应当会同自然资源和规划、城乡建设、文化和旅游、文物等主管部门和园林部门根据保护名录，采取文字、录音、录像、测绘、数字化多媒体等技术手段，全面系统整理历史文化名城的各类档案资料，建立历史文化名城档案数据库，实施数字化管理，并及时更新。 -/
def norm_25f57fdafde8_14 : Norm := ⟨"市历史文化名城保护管理机构", "会同自然资源和规划、城乡建设、文化和旅游、文物等主管部门和园林部门根据保护名录，采取文字、录音、录像、测绘、数字化多媒体等技术手段，全面系统整理历史文化名城的各类档案资料，建立历史文化名城档案数据库，实施数字化管理，并及时更新", .require⟩
theorem cases_25f57fdafde8_14 : Cases norm_25f57fdafde8_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当组织市历史文化名城保护管理机构、自然资源和规划、城乡建设、文物等有关单位，编制福州历史文化名城保护规划，依法报经批准后，向社会公布，并将其纳入国土空间规划。 -/
def norm_25f57fdafde8_15 : Norm := ⟨"市人民政府", "组织市历史文化名城保护管理机构、自然资源和规划、城乡建设、文物等有关单位，编制福州历史文化名城保护规划，依法报经批准后，向社会公布，并将其纳入国土空间规划", .require⟩
theorem cases_25f57fdafde8_15 : Cases norm_25f57fdafde8_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市历史文化名城保护管理机构应当根据历史文化名城保护规划，会同自然资源和规划、城乡建设、文物等有关主管部门，编制历史文化街区、名镇、名村，历史风貌区、历史建筑群等专项保护规划。 -/
def norm_25f57fdafde8_16 : Norm := ⟨"市历史文化名城保护管理机构", "根据历史文化名城保护规划，会同自然资源和规划、城乡建设、文物等有关主管部门，编制历史文化街区、名镇、名村，历史风貌区、历史建筑群等专项保护规划", .require⟩
theorem cases_25f57fdafde8_16 : Cases norm_25f57fdafde8_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府应当对公布的历史文化街区、名镇、名村，历史风貌区、传统村落和历史建筑群、历史建筑、传统风貌建筑设置明显的保护标志，标明保护范围。 -/
def norm_25f57fdafde8_27 : Norm := ⟨"市人民政府", "对公布的历史文化街区、名镇、名村，历史风貌区、传统村落和历史建筑群、历史建筑、传统风貌建筑设置明显的保护标志，标明保护范围", .require⟩
theorem cases_25f57fdafde8_27 : Cases norm_25f57fdafde8_27 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市人民政府应当根据本条例制定实施细则。 -/
def norm_25f57fdafde8_46 : Norm := ⟨"市人民政府", "根据本条例制定实施细则", .require⟩
theorem cases_25f57fdafde8_46 : Cases norm_25f57fdafde8_46 .aligned .opposed := obligation _ _

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
-/
/- 原文节选　第二十一条　园林绿化主管部门应当会同有关部门加强园林绿化企业及其从业人员的监督和管理，建立园林绿化企业的诚信档案，并及时公布有关信息。 -/
def norm_29311054c9b5_21 : Norm := ⟨"园林绿化主管部门", "会同有关部门加强园林绿化企业及其从业人员的监督和管理，建立园林绿化企业的诚信档案，并及时公布有关信息", .require⟩
theorem cases_29311054c9b5_21 : Cases norm_29311054c9b5_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市园林绿化主管部门应当制定园林绿化养护技术规范。 -/
def norm_29311054c9b5_24 : Norm := ⟨"市园林绿化主管部门", "制定园林绿化养护技术规范", .require⟩
theorem cases_29311054c9b5_24 : Cases norm_29311054c9b5_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　任何单位和个人不得擅自砍伐、移植树木。 -/
def norm_29311054c9b5_27 : Norm := ⟨"任何单位和个人", "擅自砍伐、移植树木", .forbid⟩
theorem cases_29311054c9b5_27 : Cases norm_29311054c9b5_27 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　园林绿化主管部门应当建立园林绿化病虫害及有害生物疫情监测预报系统，编制病虫害灾害事件应急预案，防止病虫害及外来有害物种入侵。 -/
def norm_29311054c9b5_31 : Norm := ⟨"园林绿化主管部门", "建立园林绿化病虫害及有害生物疫情监测预报系统，编制病虫害灾害事件应急预案，防止病虫害及外来有害物种入侵", .require⟩
theorem cases_29311054c9b5_31 : Cases norm_29311054c9b5_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　园林绿化主管部门应当建立现有城乡园林绿地和规划园林绿地的数据库，实施园林绿地数据的动态管理，并向社会开放。 -/
def norm_29311054c9b5_32 : Norm := ⟨"园林绿化主管部门", "建立现有城乡园林绿地和规划园林绿地的数据库，实施园林绿地数据的动态管理，并向社会开放", .require⟩
theorem cases_29311054c9b5_32 : Cases norm_29311054c9b5_32 .aligned .opposed := obligation _ _

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
-/
/- 原文节选　第十一条　开采取用温泉的单位和个人必须计划用水、节约用水。 -/
def norm_dd06532b5e90_11 : Norm := ⟨"开采取用温泉的单位和个人", "计划用水、节约用水", .require⟩
theorem cases_dd06532b5e90_11 : Cases norm_dd06532b5e90_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　温泉管理部门及管理人员必须忠于职守，依法办事，接受有关部门和群众的监督。 -/
def norm_dd06532b5e90_29 : Norm := ⟨"温泉管理部门及管理人员", "忠于职守，依法办事，接受有关部门和群众的监督", .require⟩
theorem cases_dd06532b5e90_29 : Cases norm_dd06532b5e90_29 .aligned .opposed := obligation _ _

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
-/
/- 原文节选　第六条　各级人民政府应当根据城乡规划工作的需要，配备相应的城乡规划管理人员和专业技术人员，将城乡规划的编制和管理经费纳入本级财政预算。 -/
def norm_563a7d952d40_6 : Norm := ⟨"各级人民政府", "根据城乡规划工作的需要，配备相应的城乡规划管理人员和专业技术人员，将城乡规划的编制和管理经费纳入本级财政预算", .require⟩
theorem cases_563a7d952d40_6 : Cases norm_563a7d952d40_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　城乡规划主管部门应当制定年度规划编制计划，报同级人民政府批准。 -/
def norm_563a7d952d40_10 : Norm := ⟨"城乡规划主管部门", "制定年度规划编制计划，报同级人民政府批准", .require⟩
theorem cases_563a7d952d40_10 : Cases norm_563a7d952d40_10 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当根据城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划等，制定近期建设规划，并报总体规划审批机关备案。 -/
def norm_563a7d952d40_19 : Norm := ⟨"各级人民政府", "根据城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划等，制定近期建设规划，并报总体规划审批机关备案", .require⟩
theorem cases_563a7d952d40_19 : Cases norm_563a7d952d40_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当根据本地经济社会发展水平，量力而行，尊重群众意愿，按照先规划、后建设的原则，组织实施城乡规划。 -/
def norm_563a7d952d40_22 : Norm := ⟨"各级人民政府", "根据本地经济社会发展水平，量力而行，尊重群众意愿，按照先规划、后建设的原则，组织实施城乡规划", .require⟩
theorem cases_563a7d952d40_22 : Cases norm_563a7d952d40_22 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　各级人民政府应当向本级人民代表大会常务委员会或者镇、乡人民代表大会报告城乡规划的编制、实施、修改情况，并接受监督。 -/
def norm_563a7d952d40_49 : Norm := ⟨"各级人民政府", "向本级人民代表大会常务委员会或者镇、乡人民代表大会报告城乡规划的编制、实施、修改情况，并接受监督", .require⟩
theorem cases_563a7d952d40_49 : Cases norm_563a7d952d40_49 .aligned .opposed := obligation _ _

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
-/
/- 原文节选　第五条　城市供水行政主管部门应当根据城市供水专项规划，制定年度建设计划，报同级人民政府批准后实施。 -/
def norm_d57f67a8d2c5_5 : Norm := ⟨"城市供水行政主管部门", "根据城市供水专项规划，制定年度建设计划，报同级人民政府批准后实施", .require⟩
theorem cases_d57f67a8d2c5_5 : Cases norm_d57f67a8d2c5_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　供水企业应当建立健全水质管理和检测制度，设置水质监测点，确保供水水质符合国家规定的标准。 -/
def norm_d57f67a8d2c5_11 : Norm := ⟨"供水企业", "建立健全水质管理和检测制度，设置水质监测点，确保供水水质符合国家规定的标准", .require⟩
theorem cases_d57f67a8d2c5_11 : Cases norm_d57f67a8d2c5_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　供水企业应当按照国家有关规定设置供水管网测压点。 -/
def norm_d57f67a8d2c5_12 : Norm := ⟨"供水企业", "按照国家有关规定设置供水管网测压点", .require⟩
theorem cases_d57f67a8d2c5_12 : Cases norm_d57f67a8d2c5_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　供水企业应当保持不间断供水。 -/
def norm_d57f67a8d2c5_16 : Norm := ⟨"供水企业", "保持不间断供水", .require⟩
theorem cases_d57f67a8d2c5_16 : Cases norm_d57f67a8d2c5_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　供水企业应当制定供水服务规范和重大事故、不可抗力等各种情况的应急预案，设立供水管网设施应急抢修队伍和维修服务网点，提供二十四小时服务热线和紧急抢修抢险服务。 -/
def norm_d57f67a8d2c5_17 : Norm := ⟨"供水企业", "制定供水服务规范和重大事故、不可抗力等各种情况的应急预案，设立供水管网设施应急抢修队伍和维修服务网点，提供二十四小时服务热线和紧急抢修抢险服务", .require⟩
theorem cases_d57f67a8d2c5_17 : Cases norm_d57f67a8d2c5_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　供水企业应当向最终用户收取水费。 -/
def norm_d57f67a8d2c5_23 : Norm := ⟨"供水企业", "向最终用户收取水费", .require⟩
theorem cases_d57f67a8d2c5_23 : Cases norm_d57f67a8d2c5_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　任何单位和个人不得擅自从公共消火栓和消防旁通管取水用于与灭火无关的用途。 -/
def norm_d57f67a8d2c5_27 : Norm := ⟨"任何单位和个人", "擅自从公共消火栓和消防旁通管取水用于与灭火无关的用途", .forbid⟩
theorem cases_d57f67a8d2c5_27 : Cases norm_d57f67a8d2c5_27 .opposed .aligned := prohibition _ _

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
-/
/- 原文节选　第八条　市园林绿化主管部门应当会同市城乡规划等行政主管部门审查各个公园规划方案，确定其特性、规模、布局和发展方向，划定用地范围和保护范围，报市人民政府批准。 -/
def norm_db2744900f6b_8 : Norm := ⟨"市园林绿化主管部门", "会同市城乡规划等行政主管部门审查各个公园规划方案，确定其特性、规模、布局和发展方向，划定用地范围和保护范围，报市人民政府批准", .require⟩
theorem cases_db2744900f6b_8 : Cases norm_db2744900f6b_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　公园管理单位应当按照公园游客容量接纳、疏导游客。 -/
def norm_db2744900f6b_22 : Norm := ⟨"公园管理单位", "按照公园游客容量接纳、疏导游客", .require⟩
theorem cases_db2744900f6b_22 : Cases norm_db2744900f6b_22 .aligned .opposed := obligation _ _

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
-/
/- 原文节选　第六条　市城市管理部门应当建立养犬管理信息系统，实行养犬登记网上办理。 -/
def norm_a9d12d9a9870_6 : Norm := ⟨"市城市管理部门", "建立养犬管理信息系统，实行养犬登记网上办理", .require⟩
theorem cases_a9d12d9a9870_6 : Cases norm_a9d12d9a9870_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　农业农村部门认定的动物诊疗机构应当将犬只免疫档案实时录入养犬管理信息系统。 -/
def norm_a9d12d9a9870_20 : Norm := ⟨"农业农村部门认定的动物诊疗机构", "将犬只免疫档案实时录入养犬管理信息系统", .require⟩
theorem cases_a9d12d9a9870_20 : Cases norm_a9d12d9a9870_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市人民政府应当设立犬只收容留检所，由市城市管理部门负责监督管理。 -/
def norm_a9d12d9a9870_34 : Norm := ⟨"市人民政府", "设立犬只收容留检所，由市城市管理部门负责监督管理", .require⟩
theorem cases_a9d12d9a9870_34 : Cases norm_a9d12d9a9870_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市人民政府应当按照本条例规定制定实施细则。 -/
def norm_a9d12d9a9870_44 : Norm := ⟨"市人民政府", "按照本条例规定制定实施细则", .require⟩
theorem cases_a9d12d9a9870_44 : Cases norm_a9d12d9a9870_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　本市六城区以外县（市）人民政府应当依据本条例制定本行政区域养犬管理相关规定。 -/
def norm_a9d12d9a9870_45 : Norm := ⟨"本市六城区以外县（市）人民政府", "依据本条例制定本行政区域养犬管理相关规定", .require⟩
theorem cases_a9d12d9a9870_45 : Cases norm_a9d12d9a9870_45 .aligned .opposed := obligation _ _

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
-/
/- 原文节选　第九条　市住房和城乡建设行政主管部门应当会同自然资源和规划、园林绿化、水利、生态环境、城市管理、交通运输、文化和旅游等有关主管部门编制城市内河专项规划，报市人民政府批准后公布实施。 -/
def norm_4b6be2c98b9b_9 : Norm := ⟨"市住房和城乡建设行政主管部门", "会同自然资源和规划、园林绿化、水利、生态环境、城市管理、交通运输、文化和旅游等有关主管部门编制城市内河专项规划，报市人民政府批准后公布实施", .require⟩
theorem cases_4b6be2c98b9b_9 : Cases norm_4b6be2c98b9b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　住房和城乡建设行政主管部门应当组织对城市内河水系流域范围内的截污管、截流井、调蓄池、步道、绿化等设施状况以及驳岸、河床、岸线等基础数据进行调查，并建立和完善城市内河档案，实行城市内河信息化管理。 -/
def norm_4b6be2c98b9b_13 : Norm := ⟨"住房和城乡建设行政主管部门", "组织对城市内河水系流域范围内的截污管、截流井、调蓄池、步道、绿化等设施状况以及驳岸、河床、岸线等基础数据进行调查，并建立和完善城市内河档案，实行城市内河信息化管理", .require⟩
theorem cases_4b6be2c98b9b_13 : Cases norm_4b6be2c98b9b_13 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市人民政府应当根据本条例制定实施细则。 -/
def norm_4b6be2c98b9b_34 : Norm := ⟨"市人民政府", "根据本条例制定实施细则", .require⟩
theorem cases_4b6be2c98b9b_34 : Cases norm_4b6be2c98b9b_34 .aligned .opposed := obligation _ _

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
-/
/- 原文节选　第十三条　市生态环境主管部门应当依据环境空气质量监测站点布设技术规范要求，规划和建设市级环境空气质量监测站点，并向社会公布。 -/
def norm_d6b2df6b6a33_13 : Norm := ⟨"市生态环境主管部门", "依据环境空气质量监测站点布设技术规范要求，规划和建设市级环境空气质量监测站点，并向社会公布", .require⟩
theorem cases_d6b2df6b6a33_13 : Cases norm_d6b2df6b6a33_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　排放大气污染物的企业事业单位和其他生产经营者应当按照有关规定，安装、使用污染防治设施，并维持其正常运行。 -/
def norm_d6b2df6b6a33_17 : Norm := ⟨"排放大气污染物的企业事业单位和其他生产经营者", "按照有关规定，安装、使用污染防治设施，并维持其正常运行", .require⟩
theorem cases_d6b2df6b6a33_17 : Cases norm_d6b2df6b6a33_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　实行排污许可重点管理的企业事业单位和其他生产经营者应当按照有关规定，安装、使用、维护大气污染物排放自动监测设备，开展监控、自动监测，保存原始监测记录，并与生态环境主管部门的监测监控网络联网。 -/
def norm_d6b2df6b6a33_18 : Norm := ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者", "按照有关规定，安装、使用、维护大气污染物排放自动监测设备，开展监控、自动监测，保存原始监测记录，并与生态环境主管部门的监测监控网络联网", .require⟩
theorem cases_d6b2df6b6a33_18 : Cases norm_d6b2df6b6a33_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市生态环境主管部门应当对实行排污许可重点管理的企业事业单位和其他生产经营者的大气污染物排放自动监测数据进行核查。 -/
def norm_d6b2df6b6a33_19 : Norm := ⟨"市生态环境主管部门", "对实行排污许可重点管理的企业事业单位和其他生产经营者的大气污染物排放自动监测数据进行核查", .require⟩
theorem cases_d6b2df6b6a33_19 : Cases norm_d6b2df6b6a33_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　建设单位应当督促施工单位制定并落实扬尘污染防治实施方案。 -/
def norm_d6b2df6b6a33_21 : Norm := ⟨"建设单位", "督促施工单位制定并落实扬尘污染防治实施方案", .require⟩
theorem cases_d6b2df6b6a33_21 : Cases norm_d6b2df6b6a33_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　施工单位应当按照扬尘污染防治实施方案开展施工作业，采取工地周边围挡、物料堆放覆盖、土方开挖湿法作业、施工道路硬化、出入车辆清洗、建筑垃圾车辆密闭运输等扬尘污染防治措施。 -/
def norm_d6b2df6b6a33_22 : Norm := ⟨"施工单位", "按照扬尘污染防治实施方案开展施工作业，采取工地周边围挡、物料堆放覆盖、土方开挖湿法作业、施工道路硬化、出入车辆清洗、建筑垃圾车辆密闭运输等扬尘污染防治措施", .require⟩
theorem cases_d6b2df6b6a33_22 : Cases norm_d6b2df6b6a33_22 .aligned .opposed := obligation _ _

/- 《福州市寿山石资源保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ad4641a33
-/
/- 原文节选　第五条　勘查寿山石资源的单位和个人应当依法申请取得勘查许可证。 -/
def norm_48bfa20e89df_5 : Norm := ⟨"勘查寿山石资源的单位和个人", "依法申请取得勘查许可证", .require⟩
theorem cases_48bfa20e89df_5 : Cases norm_48bfa20e89df_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　采矿权人应当在采矿许可证批准的期限、采矿作业区、年度开采量内开采寿山石。 -/
def norm_48bfa20e89df_7 : Norm := ⟨"采矿权人", "在采矿许可证批准的期限、采矿作业区、年度开采量内开采寿山石", .require⟩
theorem cases_48bfa20e89df_7 : Cases norm_48bfa20e89df_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　采矿权人应当采用先进的开采工艺，并定期向福州市国土资源行政主管部门报备采掘工程平面图，报告寿山石开采掘进量。 -/
def norm_48bfa20e89df_8 : Norm := ⟨"采矿权人", "采用先进的开采工艺，并定期向福州市国土资源行政主管部门报备采掘工程平面图，报告寿山石开采掘进量", .require⟩
theorem cases_48bfa20e89df_8 : Cases norm_48bfa20e89df_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　福州市人民政府应当在寿山石资源区域划定可采区、限采区和禁采区。 -/
def norm_48bfa20e89df_11 : Norm := ⟨"福州市人民政府", "在寿山石资源区域划定可采区、限采区和禁采区", .require⟩
theorem cases_48bfa20e89df_11 : Cases norm_48bfa20e89df_11 .aligned .opposed := obligation _ _

/- 《福州市寿山石雕刻技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08b162961bd3
-/
/- 原文节选　第七条　市寿山石行业协会应当发挥其对寿山石雕刻技艺保护的组织和桥梁作用，整合行业力量，加强行业自律，规范行业行为，组织技艺培训，开展研讨交流，促进寿山石雕刻技艺的传承和发展。 -/
def norm_23bec4089733_7 : Norm := ⟨"市寿山石行业协会", "发挥其对寿山石雕刻技艺保护的组织和桥梁作用，整合行业力量，加强行业自律，规范行业行为，组织技艺培训，开展研讨交流，促进寿山石雕刻技艺的传承和发展", .require⟩
theorem cases_23bec4089733_7 : Cases norm_23bec4089733_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市工业和信息化行政主管部门应当开展寿山石雕刻技艺的调查整理工作，综合运用图片、文字、录音、录像、数字化多媒体等技术手段，建立寿山石雕刻技艺档案数据库。 -/
def norm_23bec4089733_8 : Norm := ⟨"市工业和信息化行政主管部门", "开展寿山石雕刻技艺的调查整理工作，综合运用图片、文字、录音、录像、数字化多媒体等技术手段，建立寿山石雕刻技艺档案数据库", .require⟩
theorem cases_23bec4089733_8 : Cases norm_23bec4089733_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市工业和信息化行政主管部门应当组织开展寿山石雕刻技艺示范工作室评审，报市人民政府批准后公布。 -/
def norm_23bec4089733_9 : Norm := ⟨"市工业和信息化行政主管部门", "组织开展寿山石雕刻技艺示范工作室评审，报市人民政府批准后公布", .require⟩
theorem cases_23bec4089733_9 : Cases norm_23bec4089733_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人力资源和社会保障等行政主管部门应当健全人才评价标准，规范寿山石雕从艺人员职业技能等级、专业技术职务任职资格等认定、评审工作，完善人才培养体系。 -/
def norm_23bec4089733_10 : Norm := ⟨"市人力资源和社会保障等行政主管部门", "健全人才评价标准，规范寿山石雕从艺人员职业技能等级、专业技术职务任职资格等认定、评审工作，完善人才培养体系", .require⟩
theorem cases_23bec4089733_10 : Cases norm_23bec4089733_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当规划建设与寿山石文化品牌影响力相适应的寿山石雕文化综合产业基地。 -/
def norm_23bec4089733_13 : Norm := ⟨"市人民政府", "规划建设与寿山石文化品牌影响力相适应的寿山石雕文化综合产业基地", .require⟩
theorem cases_23bec4089733_13 : Cases norm_23bec4089733_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当在市博物馆、市非物质文化遗产展示馆等文化机构设置寿山石雕专区，用于展示寿山石品种石、雕刻工具、雕刻技艺、代表性作品，宣传寿山石雕文化。 -/
def norm_23bec4089733_15 : Norm := ⟨"市人民政府", "在市博物馆、市非物质文化遗产展示馆等文化机构设置寿山石雕专区，用于展示寿山石品种石、雕刻工具、雕刻技艺、代表性作品，宣传寿山石雕文化", .require⟩
theorem cases_23bec4089733_15 : Cases norm_23bec4089733_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市工业和信息化等行政主管部门应当推进寿山石雕刻技艺的理论研究，支持寿山石雕刻技艺研究机构开展研究和交流。 -/
def norm_23bec4089733_18 : Norm := ⟨"市工业和信息化等行政主管部门", "推进寿山石雕刻技艺的理论研究，支持寿山石雕刻技艺研究机构开展研究和交流", .require⟩
theorem cases_23bec4089733_18 : Cases norm_23bec4089733_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市工业和信息化行政主管部门应当定期举办寿山石雕刻技艺竞赛，评选寿山石雕优秀作品，为寿山石雕刻技艺的保护和传承提供平台。 -/
def norm_23bec4089733_19 : Norm := ⟨"市工业和信息化行政主管部门", "定期举办寿山石雕刻技艺竞赛，评选寿山石雕优秀作品，为寿山石雕刻技艺的保护和传承提供平台", .require⟩
theorem cases_23bec4089733_19 : Cases norm_23bec4089733_19 .aligned .opposed := obligation _ _

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
-/
/- 原文节选　第五条　市容和环境卫生行政主管部门应当加强市容和环境卫生科学研究，推广先进技术。 -/
def norm_37220ab34002_5 : Norm := ⟨"市容和环境卫生行政主管部门", "加强市容和环境卫生科学研究，推广先进技术", .require⟩
theorem cases_37220ab34002_5 : Cases norm_37220ab34002_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当加强城市市容和环境卫生科学知识的宣传，提高公民的环境卫生意识，养成良好的卫生习惯。 -/
def norm_37220ab34002_6 : Norm := ⟨"各级人民政府", "加强城市市容和环境卫生科学知识的宣传，提高公民的环境卫生意识，养成良好的卫生习惯", .require⟩
theorem cases_37220ab34002_6 : Cases norm_37220ab34002_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　城市园林绿化部门和有关单位应当经常保持园林绿化设施的整洁美观。 -/
def norm_37220ab34002_11 : Norm := ⟨"城市园林绿化部门和有关单位", "经常保持园林绿化设施的整洁美观", .require⟩
theorem cases_37220ab34002_11 : Cases norm_37220ab34002_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府及其规划部门应当将环境卫生设施的建设纳入城市规划，与城市建设协调发展。 -/
def norm_37220ab34002_25 : Norm := ⟨"各级人民政府及其规划部门", "将环境卫生设施的建设纳入城市规划，与城市建设协调发展", .require⟩
theorem cases_37220ab34002_25 : Cases norm_37220ab34002_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　环境卫生管理部门应当在人行道按环境卫生要求设置果皮箱等卫生设施，并定期组织清掏、保洁、维修。 -/
def norm_37220ab34002_27 : Norm := ⟨"环境卫生管理部门", "在人行道按环境卫生要求设置果皮箱等卫生设施，并定期组织清掏、保洁、维修", .require⟩
theorem cases_37220ab34002_27 : Cases norm_37220ab34002_27 .aligned .opposed := obligation _ _

/- 《福州市广播电视设施建设与管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279
-/
/- 原文节选　第五条　广播电视主管部门应当会同规划、建设等有关行政主管部门编制广播电视发展规划，按照有关规定批准后，由城乡规划行政主管部门纳入城乡建设总体规划。 -/
def norm_30e244866e2f_5 : Norm := ⟨"广播电视主管部门", "会同规划、建设等有关行政主管部门编制广播电视发展规划，按照有关规定批准后，由城乡规划行政主管部门纳入城乡建设总体规划", .require⟩
theorem cases_30e244866e2f_5 : Cases norm_30e244866e2f_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　广播电视设施管理单位应当依照有关法律法规和技术规范在广播电视设施周围设立保护标志，标明保护要求，并对机房、基站等重要广播电视设施依法确定保护范围，连同保护要求报城乡规划行政主管部门备案。 -/
def norm_30e244866e2f_6 : Norm := ⟨"广播电视设施管理单位", "依照有关法律法规和技术规范在广播电视设施周围设立保护标志，标明保护要求，并对机房、基站等重要广播电视设施依法确定保护范围，连同保护要求报城乡规划行政主管部门备案", .require⟩
theorem cases_30e244866e2f_6 : Cases norm_30e244866e2f_6 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　广播电视设施管理单位应当对广播电视设施进行维护，为用户提供咨询、维修等收视服务，并告知安全使用规定。 -/
def norm_30e244866e2f_15 : Norm := ⟨"广播电视设施管理单位", "对广播电视设施进行维护，为用户提供咨询、维修等收视服务，并告知安全使用规定", .require⟩
theorem cases_30e244866e2f_15 : Cases norm_30e244866e2f_15 .aligned .opposed := obligation _ _

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
-/
/- 原文节选　第九条　建筑垃圾运输企业应当加强运输车辆及其驾驶员的管理，建立运输车辆和驾驶员的动态管理制度，与市市容环境卫生行政主管部门建立的全市建筑垃圾处置监控平台实施信息共享。 -/
def norm_f4ed72f05a64_9 : Norm := ⟨"建筑垃圾运输企业", "加强运输车辆及其驾驶员的管理，建立运输车辆和驾驶员的动态管理制度，与市市容环境卫生行政主管部门建立的全市建筑垃圾处置监控平台实施信息共享", .require⟩
theorem cases_f4ed72f05a64_9 : Cases norm_f4ed72f05a64_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市市容环境卫生行政主管部门应当会同城乡规划、国土、林业、环保等行政主管部门，制定建筑垃圾消纳场设置规划，报市人民政府批准后公布实施。 -/
def norm_f4ed72f05a64_13 : Norm := ⟨"市市容环境卫生行政主管部门", "会同城乡规划、国土、林业、环保等行政主管部门，制定建筑垃圾消纳场设置规划，报市人民政府批准后公布实施", .require⟩
theorem cases_f4ed72f05a64_13 : Cases norm_f4ed72f05a64_13 .aligned .opposed := obligation _ _

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
-/
/- 原文节选　第十一条　志愿服务组织应当依据章程，组织志愿者开展志愿服务活动。 -/
def norm_7493a0f21be0_11 : Norm := ⟨"志愿服务组织", "依据章程，组织志愿者开展志愿服务活动", .require⟩
theorem cases_7493a0f21be0_11 : Cases norm_7493a0f21be0_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　志愿服务组织应当对注册志愿者发放志愿者证。 -/
def norm_7493a0f21be0_13 : Norm := ⟨"志愿服务组织", "对注册志愿者发放志愿者证", .require⟩
theorem cases_7493a0f21be0_13 : Cases norm_7493a0f21be0_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　志愿服务组织应当依法筹集、使用和管理志愿服务活动资金、物资。 -/
def norm_7493a0f21be0_15 : Norm := ⟨"志愿服务组织", "依法筹集、使用和管理志愿服务活动资金、物资", .require⟩
theorem cases_7493a0f21be0_15 : Cases norm_7493a0f21be0_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　任何组织和个人不得利用志愿服务组织、志愿者、志愿服务标识或者以志愿服务组织、志愿者的名义进行营利性活动及与志愿服务无关的活动。 -/
def norm_7493a0f21be0_27 : Norm := ⟨"任何组织和个人", "利用志愿服务组织、志愿者、志愿服务标识或者以志愿服务组织、志愿者的名义进行营利性活动及与志愿服务无关的活动", .forbid⟩
theorem cases_7493a0f21be0_27 : Cases norm_7493a0f21be0_27 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　各级人民政府应当将志愿服务工作经费列入年度财政预算，支持和保障本行政区域内的志愿服务活动的正常开展，对志愿服务活动中作出重大贡献的，给予表彰和奖励。 -/
def norm_7493a0f21be0_28 : Norm := ⟨"各级人民政府", "将志愿服务工作经费列入年度财政预算，支持和保障本行政区域内的志愿服务活动的正常开展，对志愿服务活动中作出重大贡献的，给予表彰和奖励", .require⟩
theorem cases_7493a0f21be0_28 : Cases norm_7493a0f21be0_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府应当鼓励基层群众自治组织设立志愿服务站，并为志愿服务站的设立及活动开展提供必要的经费与场所支持。 -/
def norm_7493a0f21be0_29 : Norm := ⟨"各级人民政府", "鼓励基层群众自治组织设立志愿服务站，并为志愿服务站的设立及活动开展提供必要的经费与场所支持", .require⟩
theorem cases_7493a0f21be0_29 : Cases norm_7493a0f21be0_29 .aligned .opposed := obligation _ _

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
-/
/- 原文节选　第六条　广告行业协会应当加强行业自律，规范行业管理，营造公平竞争、诚信经营的市场环境。 -/
def norm_b3f0046e0a4e_6 : Norm := ⟨"广告行业协会", "加强行业自律，规范行业管理，营造公平竞争、诚信经营的市场环境", .require⟩
theorem cases_b3f0046e0a4e_6 : Cases norm_b3f0046e0a4e_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市建设行政主管部门应当会同市自然资源和规划、公安机关交通管理等有关部门编制户外广告设置专项规划和详细规划，报市人民政府批准后公布实施。 -/
def norm_b3f0046e0a4e_8 : Norm := ⟨"市建设行政主管部门", "会同市自然资源和规划、公安机关交通管理等有关部门编制户外广告设置专项规划和详细规划，报市人民政府批准后公布实施", .require⟩
theorem cases_b3f0046e0a4e_8 : Cases norm_b3f0046e0a4e_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市建设行政主管部门应当会同市自然资源和规划等有关部门编制户外广告设置技术规范，明确户外广告的设计、制作、安装、验收、维护保养、安全检测等具体要求。 -/
def norm_b3f0046e0a4e_12 : Norm := ⟨"市建设行政主管部门", "会同市自然资源和规划等有关部门编制户外广告设置技术规范，明确户外广告的设计、制作、安装、验收、维护保养、安全检测等具体要求", .require⟩
theorem cases_b3f0046e0a4e_12 : Cases norm_b3f0046e0a4e_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　建设行政主管部门应当加强对户外广告设置情况的监督检查，并建立健全户外广告举报、投诉处理制度。 -/
def norm_b3f0046e0a4e_34 : Norm := ⟨"建设行政主管部门", "加强对户外广告设置情况的监督检查，并建立健全户外广告举报、投诉处理制度", .require⟩
theorem cases_b3f0046e0a4e_34 : Cases norm_b3f0046e0a4e_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市建设行政主管部门应当会同有关部门建立健全市户外广告管理信息互通机制，实现行政审批、监督检查等信息共享。 -/
def norm_b3f0046e0a4e_35 : Norm := ⟨"市建设行政主管部门", "会同有关部门建立健全市户外广告管理信息互通机制，实现行政审批、监督检查等信息共享", .require⟩
theorem cases_b3f0046e0a4e_35 : Cases norm_b3f0046e0a4e_35 .aligned .opposed := obligation _ _

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
-/
/- 原文节选　第十条　文物行政主管部门应当加强同有关教学科研单位和组织的交流、合作，开展摩崖石刻风化防治、病害防治、裂隙治理以及展示效果等方面的科学研究，推广使用摩崖石刻保护先进技术。 -/
def norm_f727615c6232_10 : Norm := ⟨"文物行政主管部门", "加强同有关教学科研单位和组织的交流、合作，开展摩崖石刻风化防治、病害防治、裂隙治理以及展示效果等方面的科学研究，推广使用摩崖石刻保护先进技术", .require⟩
theorem cases_f727615c6232_10 : Cases norm_f727615c6232_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　文物行政主管部门应当对本行政区域内所有的摩崖石刻每十年进行一次普查登记。 -/
def norm_f727615c6232_11 : Norm := ⟨"文物行政主管部门", "对本行政区域内所有的摩崖石刻每十年进行一次普查登记", .require⟩
theorem cases_f727615c6232_11 : Cases norm_f727615c6232_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当建设摩崖石刻展示馆与数字化展示平台，运用现代展陈技术，展示宣传本市摩崖石刻本体及其周边历史风貌环境和摩崖石刻承载的历史、名人、诗词、书法、石刻艺术等摩崖石刻文化。 -/
def norm_f727615c6232_26 : Norm := ⟨"市人民政府", "建设摩崖石刻展示馆与数字化展示平台，运用现代展陈技术，展示宣传本市摩崖石刻本体及其周边历史风貌环境和摩崖石刻承载的历史、名人、诗词、书法、石刻艺术等摩崖石刻文化", .require⟩
theorem cases_f727615c6232_26 : Cases norm_f727615c6232_26 .aligned .opposed := obligation _ _

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
-/
/- 原文节选　第八条　公民应当依法自觉践行文明行为，维护社会文明风尚。 -/
def norm_f90cb62a7e56_8 : Norm := ⟨"公民", "依法自觉践行文明行为，维护社会文明风尚", .require⟩
theorem cases_f90cb62a7e56_8 : Cases norm_f90cb62a7e56_8 .aligned .opposed := obligation _ _

/- 《福州市气象灾害防御重点单位管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed54f0c020db2
-/
/- 原文节选　第八条　市气象主管机构应当建立重点单位智慧管理平台。 -/
def norm_f0340ce2a788_8 : Norm := ⟨"市气象主管机构", "建立重点单位智慧管理平台", .require⟩
theorem cases_f0340ce2a788_8 : Cases norm_f0340ce2a788_8 .aligned .opposed := obligation _ _

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
-/
/- 原文节选　第二十五条　任何单位和个人不得侵占水工程管理范围内的土地和水域。 -/
def norm_2a1923a44b40_25 : Norm := ⟨"任何单位和个人", "侵占水工程管理范围内的土地和水域", .forbid⟩
theorem cases_2a1923a44b40_25 : Cases norm_2a1923a44b40_25 .opposed .aligned := prohibition _ _

/- 《福州市河道防洪岸线管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265
-/
/- 原文节选　第五条　各级人民政府应当将防洪岸线的规划和防洪工程的建设纳入国民经济和社会发展计划。 -/
def norm_934be0f954a0_5 : Norm := ⟨"各级人民政府", "将防洪岸线的规划和防洪工程的建设纳入国民经济和社会发展计划", .require⟩
theorem cases_934be0f954a0_5 : Cases norm_934be0f954a0_5 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　水行政主管部门应当对防洪岸线管理和保护范围内的建筑物、构筑物进行检查，对影响防洪安全的，责令限期改正直至拆除。 -/
def norm_934be0f954a0_13 : Norm := ⟨"水行政主管部门", "对防洪岸线管理和保护范围内的建筑物、构筑物进行检查，对影响防洪安全的，责令限期改正直至拆除", .require⟩
theorem cases_934be0f954a0_13 : Cases norm_934be0f954a0_13 .aligned .opposed := obligation _ _

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
-/
/- 原文节选　第十三条　市人民政府应当组织城乡规划、文物等行政主管部门编制海丝史迹保护规划，依法报批后向社会公布，并将其纳入土地利用总体规划和城乡规划。 -/
def norm_04200050cec4_13 : Norm := ⟨"市人民政府", "组织城乡规划、文物等行政主管部门编制海丝史迹保护规划，依法报批后向社会公布，并将其纳入土地利用总体规划和城乡规划", .require⟩
theorem cases_04200050cec4_13 : Cases norm_04200050cec4_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市文物行政主管部门应当建立日常监测巡查、重大事项专家咨询论证、安全保护、应急响应、年度通报等制度，并定期检查评估海丝史迹保护情况。 -/
def norm_04200050cec4_16 : Norm := ⟨"市文物行政主管部门", "建立日常监测巡查、重大事项专家咨询论证、安全保护、应急响应、年度通报等制度，并定期检查评估海丝史迹保护情况", .require⟩
theorem cases_04200050cec4_16 : Cases norm_04200050cec4_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当建立海丝史迹保护预警机制。 -/
def norm_04200050cec4_26 : Norm := ⟨"市人民政府", "建立海丝史迹保护预警机制", .require⟩
theorem cases_04200050cec4_26 : Cases norm_04200050cec4_26 .aligned .opposed := obligation _ _

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
-/
/- 原文节选　第五条　市人民政府应当加强海上交通安全管理，建立海上交通安全综合协调机制，定期组织有关单位召开海上交通安全联席会议，协调解决海上交通安全重大问题，组织开展联合执法。 -/
def norm_229fb5a4feb6_5 : Norm := ⟨"市人民政府", "加强海上交通安全管理，建立海上交通安全综合协调机制，定期组织有关单位召开海上交通安全联席会议，协调解决海上交通安全重大问题，组织开展联合执法", .require⟩
theorem cases_229fb5a4feb6_5 : Cases norm_229fb5a4feb6_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　海事管理机构应当根据国土空间规划和福州港总体规划，结合实际海况和海上交通安全管理的需要，划定、调整海上交通功能区域，并及时向社会公布。 -/
def norm_229fb5a4feb6_6 : Norm := ⟨"海事管理机构", "根据国土空间规划和福州港总体规划，结合实际海况和海上交通安全管理的需要，划定、调整海上交通功能区域，并及时向社会公布", .require⟩
theorem cases_229fb5a4feb6_6 : Cases norm_229fb5a4feb6_6 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　港口经营人应当根据航道状况、码头设计靠泊能力和港池水域条件，安排具有足够水深、长度和相应设施的泊位供船舶靠泊。 -/
def norm_229fb5a4feb6_17 : Norm := ⟨"港口经营人", "根据航道状况、码头设计靠泊能力和港池水域条件，安排具有足够水深、长度和相应设施的泊位供船舶靠泊", .require⟩
theorem cases_229fb5a4feb6_17 : Cases norm_229fb5a4feb6_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府应当科学、合理划定海上休闲活动区域，并向社会公布。 -/
def norm_229fb5a4feb6_27 : Norm := ⟨"市人民政府", "科学、合理划定海上休闲活动区域，并向社会公布", .require⟩
theorem cases_229fb5a4feb6_27 : Cases norm_229fb5a4feb6_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　海事管理机构应当根据海上交通安全需要，及时发布航行警告或者航行通告，并向船舶、海上设施播发海上交通安全信息。 -/
def norm_229fb5a4feb6_38 : Norm := ⟨"海事管理机构", "根据海上交通安全需要，及时发布航行警告或者航行通告，并向船舶、海上设施播发海上交通安全信息", .require⟩
theorem cases_229fb5a4feb6_38 : Cases norm_229fb5a4feb6_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　航道管理机构应当委托有资质的测绘机构定期对航道的水深进行测量，其中闽江口内港区每半年一次，罗源湾港区、松下港区、江阴港区每年一次。 -/
def norm_229fb5a4feb6_43 : Norm := ⟨"航道管理机构", "委托有资质的测绘机构定期对航道的水深进行测量，其中闽江口内港区每半年一次，罗源湾港区、松下港区、江阴港区每年一次", .require⟩
theorem cases_229fb5a4feb6_43 : Cases norm_229fb5a4feb6_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　海事管理机构应当公布船舶碰撞高风险警示区，会同海洋与渔业等有关单位开展该水域巡航执法、防范船舶碰撞宣传教育，提升船员规范航行操作水平和安全意识。 -/
def norm_229fb5a4feb6_44 : Norm := ⟨"海事管理机构", "公布船舶碰撞高风险警示区，会同海洋与渔业等有关单位开展该水域巡航执法、防范船舶碰撞宣传教育，提升船员规范航行操作水平和安全意识", .require⟩
theorem cases_229fb5a4feb6_44 : Cases norm_229fb5a4feb6_44 .aligned .opposed := obligation _ _

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
-/
/- 原文节选　第八条　消防救援机构应当建立智慧消防物联感知信息平台，并将消防安全委员会成员单位消防安全相关信息汇集平台，为火灾防控、火灾风险评估、火灾扑救和应急救援提供支持。 -/
def norm_31bbeea1599a_8 : Norm := ⟨"消防救援机构", "建立智慧消防物联感知信息平台，并将消防安全委员会成员单位消防安全相关信息汇集平台，为火灾防控、火灾风险评估、火灾扑救和应急救援提供支持", .require⟩
theorem cases_31bbeea1599a_8 : Cases norm_31bbeea1599a_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　历史文化街区管理机构应当建立消防安全管理制度，制定有针对性的防火安全保障方案，严格用火用电用气管理，加强防火巡查。 -/
def norm_31bbeea1599a_14 : Norm := ⟨"历史文化街区管理机构", "建立消防安全管理制度，制定有针对性的防火安全保障方案，严格用火用电用气管理，加强防火巡查", .require⟩
theorem cases_31bbeea1599a_14 : Cases norm_31bbeea1599a_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　工业园区管理机构应当落实消防安全管理的主体责任，制定灭火和应急疏散预案，组织有针对性的消防演练，定期开展防火检查。 -/
def norm_31bbeea1599a_18 : Norm := ⟨"工业园区管理机构", "落实消防安全管理的主体责任，制定灭火和应急疏散预案，组织有针对性的消防演练，定期开展防火检查", .require⟩
theorem cases_31bbeea1599a_18 : Cases norm_31bbeea1599a_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　村（居）民委员会应当加强对自建房的防火安全检查，督促整改火灾隐患，协助实施消防安全网格化管理工作。 -/
def norm_31bbeea1599a_29 : Norm := ⟨"村（居）民委员会", "加强对自建房的防火安全检查，督促整改火灾隐患，协助实施消防安全网格化管理工作", .require⟩
theorem cases_31bbeea1599a_29 : Cases norm_31bbeea1599a_29 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　住房和城乡建设主管部门应当按照法定的职权和程序实施建设工程消防设计审查、消防验收、备案和抽查，加强对房屋市政工程施工工地的消防安全监督管理，指导督促建设、设计、施工、工程监理、技术服务等单位履行消防设计、施工质量等责任。 -/
def norm_31bbeea1599a_43 : Norm := ⟨"住房和城乡建设主管部门", "按照法定的职权和程序实施建设工程消防设计审查、消防验收、备案和抽查，加强对房屋市政工程施工工地的消防安全监督管理，指导督促建设、设计、施工、工程监理、技术服务等单位履行消防设计、施工质量等责任", .require⟩
theorem cases_31bbeea1599a_43 : Cases norm_31bbeea1599a_43 .aligned .opposed := obligation _ _

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
-/
/- 原文节选　第三十四条　湿地公园管护责任单位应当遵循野生水禽迁徙规律，按照湿地公园规划，及时公布保育区、恢复重建区的禁入期，科学确定游览线路。 -/
def norm_39f63e2f1184_34 : Norm := ⟨"湿地公园管护责任单位", "遵循野生水禽迁徙规律，按照湿地公园规划，及时公布保育区、恢复重建区的禁入期，科学确定游览线路", .require⟩
theorem cases_39f63e2f1184_34 : Cases norm_39f63e2f1184_34 .aligned .opposed := obligation _ _

/- 《福州市烟花爆竹销售和燃放管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dfb3c7aec030c
-/
/- 原文节选　第六条　市各级人民政府以及相关部门应当组织开展烟花爆竹燃放管理的宣传活动，鼓励移风易俗，倡导经营、使用电子鞭炮、礼花筒等安全、环保的替代品。 -/
def norm_4e10b88741b1_6 : Norm := ⟨"市各级人民政府以及相关部门", "组织开展烟花爆竹燃放管理的宣传活动，鼓励移风易俗，倡导经营、使用电子鞭炮、礼花筒等安全、环保的替代品", .require⟩
theorem cases_4e10b88741b1_6 : Cases norm_4e10b88741b1_6 .aligned .opposed := obligation _ _

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
-/
/- 原文节选　第二十二条　燃气经营企业必须定期对燃气设施进行检查、维修，并为用户提供咨询、维修、保养等服务。 -/
def norm_101afdfa5aa6_22 : Norm := ⟨"燃气经营企业", "定期对燃气设施进行检查、维修，并为用户提供咨询、维修、保养等服务", .require⟩
theorem cases_101afdfa5aa6_22 : Cases norm_101afdfa5aa6_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　燃气经营企业应当按照物价管理部门审核的标准向用户收取燃气费及管道燃气的初装费或瓶装液化气的开户费。 -/
def norm_101afdfa5aa6_23 : Norm := ⟨"燃气经营企业", "按照物价管理部门审核的标准向用户收取燃气费及管道燃气的初装费或瓶装液化气的开户费", .require⟩
theorem cases_101afdfa5aa6_23 : Cases norm_101afdfa5aa6_23 .aligned .opposed := obligation _ _

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
-/
/- 原文节选　第二十六条　建设单位应当按照总建筑面积千分之二，最少不低于一百平方米的标准配置物业服务用房。 -/
def norm_e2cc5eec283e_26 : Norm := ⟨"建设单位", "按照总建筑面积千分之二，最少不低于一百平方米的标准配置物业服务用房", .require⟩
theorem cases_e2cc5eec283e_26 : Cases norm_e2cc5eec283e_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府应当建立专项维修资金紧急使用制度。 -/
def norm_e2cc5eec283e_39 : Norm := ⟨"市人民政府", "建立专项维修资金紧急使用制度", .require⟩
theorem cases_e2cc5eec283e_39 : Cases norm_e2cc5eec283e_39 .aligned .opposed := obligation _ _

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
-/
/- 原文节选　第七条　村（居）民委员会应当做好生活垃圾分类宣传、落实工作，配合乡（镇）人民政府、街道办事处督促辖区单位、村（居）民、分类投放管理责任人开展生活垃圾分类工作。 -/
def norm_f7489d76a3d3_7 : Norm := ⟨"村（居）民委员会", "做好生活垃圾分类宣传、落实工作，配合乡（镇）人民政府、街道办事处督促辖区单位、村（居）民、分类投放管理责任人开展生活垃圾分类工作", .require⟩
theorem cases_f7489d76a3d3_7 : Cases norm_f7489d76a3d3_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　单位和个人应当积极参与生活垃圾分类，减少生活垃圾产生，履行生活垃圾分类投放义务。 -/
def norm_f7489d76a3d3_8 : Norm := ⟨"单位和个人", "积极参与生活垃圾分类，减少生活垃圾产生，履行生活垃圾分类投放义务", .require⟩
theorem cases_f7489d76a3d3_8 : Cases norm_f7489d76a3d3_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　本市各级人民政府以及相关部门应当加强生活垃圾分类的宣传教育，推动形成全社会共同参与的良好氛围。 -/
def norm_f7489d76a3d3_9 : Norm := ⟨"本市各级人民政府以及相关部门", "加强生活垃圾分类的宣传教育，推动形成全社会共同参与的良好氛围", .require⟩
theorem cases_f7489d76a3d3_9 : Cases norm_f7489d76a3d3_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市市容环境卫生行政主管部门应当制定本市生活垃圾分类指南，明确分类的标识、颜色及投放、收集、运输、处置规则等内容，并向社会公布。 -/
def norm_f7489d76a3d3_12 : Norm := ⟨"市市容环境卫生行政主管部门", "制定本市生活垃圾分类指南，明确分类的标识、颜色及投放、收集、运输、处置规则等内容，并向社会公布", .require⟩
theorem cases_f7489d76a3d3_12 : Cases norm_f7489d76a3d3_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市市容环境卫生行政主管部门应当会同相关部门制定本市生活垃圾分类运输车辆的管理标准。 -/
def norm_f7489d76a3d3_20 : Norm := ⟨"市市容环境卫生行政主管部门", "会同相关部门制定本市生活垃圾分类运输车辆的管理标准", .require⟩
theorem cases_f7489d76a3d3_20 : Cases norm_f7489d76a3d3_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市容环境卫生行政主管部门应当建立生活垃圾转运机制，合理布局并按照有关规定和标准建设生活垃圾转运站，规范生活垃圾转运作业的时间、路线和操作规程，做好环境污染防治工作。 -/
def norm_f7489d76a3d3_22 : Norm := ⟨"市容环境卫生行政主管部门", "建立生活垃圾转运机制，合理布局并按照有关规定和标准建设生活垃圾转运站，规范生活垃圾转运作业的时间、路线和操作规程，做好环境污染防治工作", .require⟩
theorem cases_f7489d76a3d3_22 : Cases norm_f7489d76a3d3_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　企业应当遵守国家和本省、市有关规定，优先选择易回收、易拆解、易降解、无毒无害的材料和设计包装方案，生产废弃物产生量少、可循环利用的产品。 -/
def norm_f7489d76a3d3_32 : Norm := ⟨"企业", "遵守国家和本省、市有关规定，优先选择易回收、易拆解、易降解、无毒无害的材料和设计包装方案，生产废弃物产生量少、可循环利用的产品", .require⟩
theorem cases_f7489d76a3d3_32 : Cases norm_f7489d76a3d3_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　产生生活垃圾的单位和个人应当按规定缴纳生活垃圾处理费，专项用于生活垃圾的收集、运输和处置。 -/
def norm_f7489d76a3d3_36 : Norm := ⟨"产生生活垃圾的单位和个人", "按规定缴纳生活垃圾处理费，专项用于生活垃圾的收集、运输和处置", .require⟩
theorem cases_f7489d76a3d3_36 : Cases norm_f7489d76a3d3_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市人民政府应当制定并公布可回收物指导目录，构建再生资源回收体系，制定低价值可回收物回收利用的优惠政策和激励措施，鼓励企业参与低价值可回收物的回收利用。 -/
def norm_f7489d76a3d3_38 : Norm := ⟨"市人民政府", "制定并公布可回收物指导目录，构建再生资源回收体系，制定低价值可回收物回收利用的优惠政策和激励措施，鼓励企业参与低价值可回收物的回收利用", .require⟩
theorem cases_f7489d76a3d3_38 : Cases norm_f7489d76a3d3_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市容环境卫生行政主管部门应当制定本行政区域生活垃圾收集、运输、处置应急预案，建立应急机制。 -/
def norm_f7489d76a3d3_45 : Norm := ⟨"市容环境卫生行政主管部门", "制定本行政区域生活垃圾收集、运输、处置应急预案，建立应急机制", .require⟩
theorem cases_f7489d76a3d3_45 : Cases norm_f7489d76a3d3_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　市容环境卫生行政主管部门应当建立生活垃圾分类投放、收集、运输、处置管理信息系统，定期向社会公开相关信息，并与相关部门实现信息共享。 -/
def norm_f7489d76a3d3_48 : Norm := ⟨"市容环境卫生行政主管部门", "建立生活垃圾分类投放、收集、运输、处置管理信息系统，定期向社会公开相关信息，并与相关部门实现信息共享", .require⟩
theorem cases_f7489d76a3d3_48 : Cases norm_f7489d76a3d3_48 .aligned .opposed := obligation _ _

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
-/
/- 原文节选　第三条　各级人民政府应当鼓励和引导私营企业健康发展，把私营企业的发展纳入地方经济和社会发展的总体规划，为私营企业参与公平竞争创造良好环境。 -/
def norm_25865606be1a_3 : Norm := ⟨"各级人民政府", "鼓励和引导私营企业健康发展，把私营企业的发展纳入地方经济和社会发展的总体规划，为私营企业参与公平竞争创造良好环境", .require⟩
theorem cases_25865606be1a_3 : Cases norm_25865606be1a_3 .aligned .opposed := obligation _ _

/- 原文节选　第九条　任何组织和个人不得非法改变私营企业财产的权属关系。 -/
def norm_25865606be1a_9 : Norm := ⟨"任何组织和个人", "非法改变私营企业财产的权属关系", .forbid⟩
theorem cases_25865606be1a_9 : Cases norm_25865606be1a_9 .opposed .aligned := prohibition _ _

/- 《福州市结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6b0b13718
-/
/- 原文节选　第六条　医疗保健机构应当严格执行有计划的卡介苗接种制度。 -/
def norm_e0c2c02e092c_6 : Norm := ⟨"医疗保健机构", "严格执行有计划的卡介苗接种制度", .require⟩
theorem cases_e0c2c02e092c_6 : Cases norm_e0c2c02e092c_6 .aligned .opposed := obligation _ _

/- 《福州市统计工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e
-/
/- 原文节选　第九条　统计机构及统计人员必须会同有关职能机构建立健全原始记录、统计台账、统计计量检测、统计核算和统计资料审核的制度，保证统计数据的准确性。 -/
def norm_92a800910462_9 : Norm := ⟨"统计机构及统计人员", "会同有关职能机构建立健全原始记录、统计台账、统计计量检测、统计核算和统计资料审核的制度，保证统计数据的准确性", .require⟩
theorem cases_92a800910462_9 : Cases norm_92a800910462_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　统计机构必须建立统计资料分级负责审核制度，定期发布统计公报和不定期公布统计资料。 -/
def norm_92a800910462_12 : Norm := ⟨"统计机构", "建立统计资料分级负责审核制度，定期发布统计公报和不定期公布统计资料", .require⟩
theorem cases_92a800910462_12 : Cases norm_92a800910462_12 .aligned .opposed := obligation _ _

/- 《福州市绿化保护带若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3435fa8d6264
-/
/- 原文节选　第十五条　任何单位和个人不得擅自侵占绿化保护带内的林地或改变林地用途。 -/
def norm_f7de1b83eb1d_15 : Norm := ⟨"任何单位和个人", "擅自侵占绿化保护带内的林地或改变林地用途", .forbid⟩
theorem cases_f7de1b83eb1d_15 : Cases norm_f7de1b83eb1d_15 .opposed .aligned := prohibition _ _

/- 《福州市老年教育促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4
-/
/- 原文节选　第十三条　老年教育机构应当将思想政治理论学习纳入教学计划，根据老年人的特点和学习需求，结合传承和弘扬闽都文化，设置思想道德、文化艺术、健康养生、体育运动、智能运用等课程。 -/
def norm_d7bf4fdee09a_13 : Norm := ⟨"老年教育机构", "将思想政治理论学习纳入教学计划，根据老年人的特点和学习需求，结合传承和弘扬闽都文化，设置思想道德、文化艺术、健康养生、体育运动、智能运用等课程", .require⟩
theorem cases_d7bf4fdee09a_13 : Cases norm_d7bf4fdee09a_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　教育行政部门应当会同老干部工作部门建立市、县（市、区）老年教育师资信息库，制定进入和退出机制，定期组织师资评审，健全老年教育师资保障。 -/
def norm_d7bf4fdee09a_14 : Norm := ⟨"教育行政部门", "会同老干部工作部门建立市、县（市、区）老年教育师资信息库，制定进入和退出机制，定期组织师资评审，健全老年教育师资保障", .require⟩
theorem cases_d7bf4fdee09a_14 : Cases norm_d7bf4fdee09a_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　老年教育机构应当对任教人员的政治思想、业务水平和教学任务完成情况等进行考核，并按照有关规定支付报酬。 -/
def norm_d7bf4fdee09a_15 : Norm := ⟨"老年教育机构", "对任教人员的政治思想、业务水平和教学任务完成情况等进行考核，并按照有关规定支付报酬", .require⟩
theorem cases_d7bf4fdee09a_15 : Cases norm_d7bf4fdee09a_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　老年教育机构不得以养生、保健、投资、收藏等名义开展营利性讲座、培训等活动。 -/
def norm_d7bf4fdee09a_17 : Norm := ⟨"老年教育机构", "以养生、保健、投资、收藏等名义开展营利性讲座、培训等活动", .forbid⟩
theorem cases_d7bf4fdee09a_17 : Cases norm_d7bf4fdee09a_17 .opposed .aligned := prohibition _ _

/- 《福州市脱胎漆器技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d36ff92fb3f38
-/
/- 原文节选　第七条　市脱胎漆器行业协会应当发挥其对脱胎漆器技艺保护的组织和桥梁作用，加强服务指导和行业自律，通过搭建平台，组织技艺交流、举办展览展销、宣传推广等，促进脱胎漆器技艺的传承和发展。 -/
def norm_2ad1c08051fc_7 : Norm := ⟨"市脱胎漆器行业协会", "发挥其对脱胎漆器技艺保护的组织和桥梁作用，加强服务指导和行业自律，通过搭建平台，组织技艺交流、举办展览展销、宣传推广等，促进脱胎漆器技艺的传承和发展", .require⟩
theorem cases_2ad1c08051fc_7 : Cases norm_2ad1c08051fc_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当在脱胎漆器产业集中区域建立集孵化、生产、销售、展示、研发、交流等功能为一体的脱胎漆器技艺保护基地，鼓励和支持脱胎漆器相关企业、大师工作室入驻。 -/
def norm_2ad1c08051fc_8 : Norm := ⟨"市人民政府", "在脱胎漆器产业集中区域建立集孵化、生产、销售、展示、研发、交流等功能为一体的脱胎漆器技艺保护基地，鼓励和支持脱胎漆器相关企业、大师工作室入驻", .require⟩
theorem cases_2ad1c08051fc_8 : Cases norm_2ad1c08051fc_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当统筹历史文化街区资源，合理设置脱胎漆器销售、展示网点，打造朱紫坊漆文化主题街区，支持脱胎漆器产业发展。 -/
def norm_2ad1c08051fc_9 : Norm := ⟨"市人民政府", "统筹历史文化街区资源，合理设置脱胎漆器销售、展示网点，打造朱紫坊漆文化主题街区，支持脱胎漆器产业发展", .require⟩
theorem cases_2ad1c08051fc_9 : Cases norm_2ad1c08051fc_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市工业和信息化行政主管部门应当组织开展脱胎漆器技艺的调查、记录、整理工作，综合运用图片、文字、录音、录像、数字化多媒体等方式，对脱胎漆器技艺进行保护。 -/
def norm_2ad1c08051fc_10 : Norm := ⟨"市工业和信息化行政主管部门", "组织开展脱胎漆器技艺的调查、记录、整理工作，综合运用图片、文字、录音、录像、数字化多媒体等方式，对脱胎漆器技艺进行保护", .require⟩
theorem cases_2ad1c08051fc_10 : Cases norm_2ad1c08051fc_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市工业和信息化行政主管部门应当组织开展漆艺大师示范工作室评审，报市人民政府批准后公布。 -/
def norm_2ad1c08051fc_11 : Norm := ⟨"市工业和信息化行政主管部门", "组织开展漆艺大师示范工作室评审，报市人民政府批准后公布", .require⟩
theorem cases_2ad1c08051fc_11 : Cases norm_2ad1c08051fc_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府及其有关行政主管部门应当做好脱胎漆器技艺市级非物质文化遗产代表性传承人、工艺美术名艺人的认定、评审工作，鼓励脱胎漆器从艺人员参加工艺美术专业技术任职资格评审。 -/
def norm_2ad1c08051fc_13 : Norm := ⟨"市人民政府及其有关行政主管部门", "做好脱胎漆器技艺市级非物质文化遗产代表性传承人、工艺美术名艺人的认定、评审工作，鼓励脱胎漆器从艺人员参加工艺美术专业技术任职资格评审", .require⟩
theorem cases_2ad1c08051fc_13 : Cases norm_2ad1c08051fc_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市文化和旅游行政主管部门应当推动具备参观条件的脱胎漆器生产、经营场所和旧址申报工业旅游示范基地，宣传展示脱胎漆器技艺。 -/
def norm_2ad1c08051fc_17 : Norm := ⟨"市文化和旅游行政主管部门", "推动具备参观条件的脱胎漆器生产、经营场所和旧址申报工业旅游示范基地，宣传展示脱胎漆器技艺", .require⟩
theorem cases_2ad1c08051fc_17 : Cases norm_2ad1c08051fc_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当举办福州国际漆艺双年展等大型展示交流活动，振兴“中国脱胎漆艺之都”文化品牌，提升福州漆文化影响力。 -/
def norm_2ad1c08051fc_19 : Norm := ⟨"市人民政府", "举办福州国际漆艺双年展等大型展示交流活动，振兴“中国脱胎漆艺之都”文化品牌，提升福州漆文化影响力", .require⟩
theorem cases_2ad1c08051fc_19 : Cases norm_2ad1c08051fc_19 .aligned .opposed := obligation _ _

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
-/
/- 原文节选　第三条　市人民政府必须将蔬菜基地的建设和保护纳入国民经济和社会发展规划及年度计划。 -/
def norm_32a5609c54be_3 : Norm := ⟨"市人民政府", "将蔬菜基地的建设和保护纳入国民经济和社会发展规划及年度计划", .require⟩
theorem cases_32a5609c54be_3 : Cases norm_32a5609c54be_3 .aligned .opposed := obligation _ _

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
-/
/- 原文节选　第五条　市人民政府应当加强对轨道交通管理工作的统一领导，建立轨道交通综合协调机制，统筹解决轨道交通规划、建设、运营、安全等重大事项。 -/
def norm_c1c8ed7b74ac_5 : Norm := ⟨"市人民政府", "加强对轨道交通管理工作的统一领导，建立轨道交通综合协调机制，统筹解决轨道交通规划、建设、运营、安全等重大事项", .require⟩
theorem cases_c1c8ed7b74ac_5 : Cases norm_c1c8ed7b74ac_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市发展和改革主管部门应当会同城乡规划、城乡建设、交通运输、国土资源等主管部门和轨道交通沿线的县（市、区）人民政府以及高新区管委会等机构根据城乡规划组织编制轨道交通规划，征求社会公众意见并经专家论证后，按照规定程序报批并组织实施。 -/
def norm_c1c8ed7b74ac_10 : Norm := ⟨"市发展和改革主管部门", "会同城乡规划、城乡建设、交通运输、国土资源等主管部门和轨道交通沿线的县（市、区）人民政府以及高新区管委会等机构根据城乡规划组织编制轨道交通规划，征求社会公众意见并经专家论证后，按照规定程序报批并组织实施", .require⟩
theorem cases_c1c8ed7b74ac_10 : Cases norm_c1c8ed7b74ac_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市交通运输主管部门应当制定轨道交通运营服务规范和乘客守则，建立健全监督管理机制，指导和监督轨道交通运营活动。 -/
def norm_c1c8ed7b74ac_21 : Norm := ⟨"市交通运输主管部门", "制定轨道交通运营服务规范和乘客守则，建立健全监督管理机制，指导和监督轨道交通运营活动", .require⟩
theorem cases_c1c8ed7b74ac_21 : Cases norm_c1c8ed7b74ac_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　轨道交通运营单位应当按照运营管理规范制定运营管理制度，做好轨道交通设施的维护、保养和检查工作，确保其安全运行和正常使用。 -/
def norm_c1c8ed7b74ac_22 : Norm := ⟨"轨道交通运营单位", "按照运营管理规范制定运营管理制度，做好轨道交通设施的维护、保养和检查工作，确保其安全运行和正常使用", .require⟩
theorem cases_c1c8ed7b74ac_22 : Cases norm_c1c8ed7b74ac_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　轨道交通运营单位应当作出运营服务承诺，向社会公布，并编制运营服务目标实施方案，报轨道交通运营管理机构备案。 -/
def norm_c1c8ed7b74ac_23 : Norm := ⟨"轨道交通运营单位", "作出运营服务承诺，向社会公布，并编制运营服务目标实施方案，报轨道交通运营管理机构备案", .require⟩
theorem cases_c1c8ed7b74ac_23 : Cases norm_c1c8ed7b74ac_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　轨道交通运营单位应当在车站醒目位置公布首末班列车行车时间、列车运行状况提示和换乘指示，并提供有关地面交通信息。 -/
def norm_c1c8ed7b74ac_26 : Norm := ⟨"轨道交通运营单位", "在车站醒目位置公布首末班列车行车时间、列车运行状况提示和换乘指示，并提供有关地面交通信息", .require⟩
theorem cases_c1c8ed7b74ac_26 : Cases norm_c1c8ed7b74ac_26 .aligned .opposed := obligation _ _

/- 《福州市软木画技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b61232bb601c1
-/
/- 原文节选　第八条　市软木画行业协会应当广泛吸纳软木画从业人员，加强服务、指导、培训和行业自律，发挥其对软木画技艺保护的组织和桥梁作用，促进软木画技艺传承和发展。 -/
def norm_458bcebead27_8 : Norm := ⟨"市软木画行业协会", "广泛吸纳软木画从业人员，加强服务、指导、培训和行业自律，发挥其对软木画技艺保护的组织和桥梁作用，促进软木画技艺传承和发展", .require⟩
theorem cases_458bcebead27_8 : Cases norm_458bcebead27_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当在软木画产业集中区域建立集生产、销售、展示、研发、交流等功能为一体且具有一定规模的软木画技艺保护基地。 -/
def norm_458bcebead27_9 : Norm := ⟨"市人民政府", "在软木画产业集中区域建立集生产、销售、展示、研发、交流等功能为一体且具有一定规模的软木画技艺保护基地", .require⟩
theorem cases_458bcebead27_9 : Cases norm_458bcebead27_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市工业和信息化行政主管部门应当组织开展软木画技艺的调查、记录、整理工作，综合运用图片、文字、录音、录像等多媒体形式，对软木画技艺进行数字化保护。 -/
def norm_458bcebead27_10 : Norm := ⟨"市工业和信息化行政主管部门", "组织开展软木画技艺的调查、记录、整理工作，综合运用图片、文字、录音、录像等多媒体形式，对软木画技艺进行数字化保护", .require⟩
theorem cases_458bcebead27_10 : Cases norm_458bcebead27_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市工业和信息化行政主管部门应当组织开展软木画技艺保护示范工作室评审，报市人民政府批准后公布。 -/
def norm_458bcebead27_11 : Norm := ⟨"市工业和信息化行政主管部门", "组织开展软木画技艺保护示范工作室评审，报市人民政府批准后公布", .require⟩
theorem cases_458bcebead27_11 : Cases norm_458bcebead27_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府及其有关行政主管部门应当做好软木画技艺市级非物质文化遗产代表性传承人、工艺美术名艺人的认定、评审工作，鼓励软木画从业人员参加工艺美术专业技术任职资格评审。 -/
def norm_458bcebead27_12 : Norm := ⟨"市人民政府及其有关行政主管部门", "做好软木画技艺市级非物质文化遗产代表性传承人、工艺美术名艺人的认定、评审工作，鼓励软木画从业人员参加工艺美术专业技术任职资格评审", .require⟩
theorem cases_458bcebead27_12 : Cases norm_458bcebead27_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市工业和信息化行政主管部门应当加强软木画从艺人才培养，建立完善年轻艺人和学徒生活补助机制，加大优秀艺人的扶持力度。 -/
def norm_458bcebead27_14 : Norm := ⟨"市工业和信息化行政主管部门", "加强软木画从艺人才培养，建立完善年轻艺人和学徒生活补助机制，加大优秀艺人的扶持力度", .require⟩
theorem cases_458bcebead27_14 : Cases norm_458bcebead27_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当统筹三坊七巷、上下杭等历史文化街区的资源，合理布置软木画销售网点，给予租金减免或者财政补助，支持软木画的推广。 -/
def norm_458bcebead27_15 : Norm := ⟨"市人民政府", "统筹三坊七巷、上下杭等历史文化街区的资源，合理布置软木画销售网点，给予租金减免或者财政补助，支持软木画的推广", .require⟩
theorem cases_458bcebead27_15 : Cases norm_458bcebead27_15 .aligned .opposed := obligation _ _

/- 《福州市闽剧保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd
-/
/- 原文节选　第十五条　有关部门应当依法保障闽剧艺术创作、表演单位和个人的合法权益，指导其依法维护著作权等知识产权。 -/
def norm_1087593c9d7e_15 : Norm := ⟨"有关部门", "依法保障闽剧艺术创作、表演单位和个人的合法权益，指导其依法维护著作权等知识产权", .require⟩
theorem cases_1087593c9d7e_15 : Cases norm_1087593c9d7e_15 .aligned .opposed := obligation _ _

/- 《福州市闽菜技艺文化保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e864a5fe0
-/
/- 原文节选　第五条　市人民政府应当将闽菜技艺文化的保护工作纳入国民经济和社会发展规划，所需经费列入财政预算。 -/
def norm_00618cc66b09_5 : Norm := ⟨"市人民政府", "将闽菜技艺文化的保护工作纳入国民经济和社会发展规划，所需经费列入财政预算", .require⟩
theorem cases_00618cc66b09_5 : Cases norm_00618cc66b09_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　餐饮烹饪行业协会应当发挥对闽菜技艺文化保护的组织和桥梁作用，加强服务、指导以及行业自律，促进闽菜技艺文化交流与融合。 -/
def norm_00618cc66b09_7 : Norm := ⟨"餐饮烹饪行业协会", "发挥对闽菜技艺文化保护的组织和桥梁作用，加强服务、指导以及行业自律，促进闽菜技艺文化交流与融合", .require⟩
theorem cases_00618cc66b09_7 : Cases norm_00618cc66b09_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市商务行政主管部门应当组织开展闽菜技艺文化的调查、征集、整理工作，建立名店、名厨、名菜以及菜谱的档案和数据库。 -/
def norm_00618cc66b09_9 : Norm := ⟨"市商务行政主管部门", "组织开展闽菜技艺文化的调查、征集、整理工作，建立名店、名厨、名菜以及菜谱的档案和数据库", .require⟩
theorem cases_00618cc66b09_9 : Cases norm_00618cc66b09_9 .aligned .opposed := obligation _ _

/- 《福州市除四害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77
-/
/- 原文节选　第六条　各级人民政府应当将除四害工作纳入国民经济和社会发展计划，将除四害经费列入财政预算，加强公共卫生设施建设，组织动员全社会参加除四害活动。 -/
def norm_d4bce5fd1a53_6 : Norm := ⟨"各级人民政府", "将除四害工作纳入国民经济和社会发展计划，将除四害经费列入财政预算，加强公共卫生设施建设，组织动员全社会参加除四害活动", .require⟩
theorem cases_d4bce5fd1a53_6 : Cases norm_d4bce5fd1a53_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当按照四害孳生、消长规律，结合爱国卫生活动，组织开展统一的环境卫生整治、消除四害及其孳生场所等除四害活动。 -/
def norm_d4bce5fd1a53_7 : Norm := ⟨"各级人民政府", "按照四害孳生、消长规律，结合爱国卫生活动，组织开展统一的环境卫生整治、消除四害及其孳生场所等除四害活动", .require⟩
theorem cases_d4bce5fd1a53_7 : Cases norm_d4bce5fd1a53_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　爱国卫生主管部门应当制定除四害规划及年度工作计划，开展除四害宣传活动，组织除四害工作，并加强日常监督、检查。 -/
def norm_d4bce5fd1a53_8 : Norm := ⟨"爱国卫生主管部门", "制定除四害规划及年度工作计划，开展除四害宣传活动，组织除四害工作，并加强日常监督、检查", .require⟩
theorem cases_d4bce5fd1a53_8 : Cases norm_d4bce5fd1a53_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　卫生行政主管部门应当依法将除四害纳入食品生产经营卫生管理内容，并对食品卫生经营的防蝇、防鼠设施或者四害密度控制情况进行监督检查。 -/
def norm_d4bce5fd1a53_11 : Norm := ⟨"卫生行政主管部门", "依法将除四害纳入食品生产经营卫生管理内容，并对食品卫生经营的防蝇、防鼠设施或者四害密度控制情况进行监督检查", .require⟩
theorem cases_d4bce5fd1a53_11 : Cases norm_d4bce5fd1a53_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　建设行政主管部门应当将建筑工地除四害工作纳入建设工程文明施工管理内容。 -/
def norm_d4bce5fd1a53_12 : Norm := ⟨"建设行政主管部门", "将建筑工地除四害工作纳入建设工程文明施工管理内容", .require⟩
theorem cases_d4bce5fd1a53_12 : Cases norm_d4bce5fd1a53_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　单位应当开展除害防病健康教育宣传。 -/
def norm_d4bce5fd1a53_16 : Norm := ⟨"单位", "开展除害防病健康教育宣传", .require⟩
theorem cases_d4bce5fd1a53_16 : Cases norm_d4bce5fd1a53_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　除四害专业协会应当在爱国卫生主管部门指导下，对除四害专业服务组织进行行业规范，建立公平有序的除四害专业服务市场。 -/
def norm_d4bce5fd1a53_23 : Norm := ⟨"除四害专业协会", "在爱国卫生主管部门指导下，对除四害专业服务组织进行行业规范，建立公平有序的除四害专业服务市场", .require⟩
theorem cases_d4bce5fd1a53_23 : Cases norm_d4bce5fd1a53_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　除四害药品经营者和专业服务组织应当按照国家有关危险品及其废弃物管理规定，对废弃的药品及容器等进行管理和处置。 -/
def norm_d4bce5fd1a53_24 : Norm := ⟨"除四害药品经营者和专业服务组织", "按照国家有关危险品及其废弃物管理规定，对废弃的药品及容器等进行管理和处置", .require⟩
theorem cases_d4bce5fd1a53_24 : Cases norm_d4bce5fd1a53_24 .aligned .opposed := obligation _ _

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
-/
/- 原文节选　第十六条　市人民政府应当创建软木画、脱胎漆器髹饰技艺等传统工艺美术传承保护基地，用于生产、传习以及展示，并给予场地、资金、成果转化等方面的支持。 -/
def norm_f3a21e21da68_16 : Norm := ⟨"市人民政府", "创建软木画、脱胎漆器髹饰技艺等传统工艺美术传承保护基地，用于生产、传习以及展示，并给予场地、资金、成果转化等方面的支持", .require⟩
theorem cases_f3a21e21da68_16 : Cases norm_f3a21e21da68_16 .aligned .opposed := obligation _ _

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
-/
/- 原文节选　第八条　风景名胜区主管部门应当组织有关部门和专家，按照国家规定对风景名胜资源进行调查、评价。 -/
def norm_f0449ff03fe0_8 : Norm := ⟨"风景名胜区主管部门", "组织有关部门和专家，按照国家规定对风景名胜资源进行调查、评价", .require⟩
theorem cases_f0449ff03fe0_8 : Cases norm_f0449ff03fe0_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　风景名胜区所在地人民政府及主管部门应当按照国民经济发展计划和风景名胜区规划的要求，组织有关专家论证，有计划、有步骤地开发利用风景名胜资源。 -/
def norm_f0449ff03fe0_12 : Norm := ⟨"风景名胜区所在地人民政府及主管部门", "按照国民经济发展计划和风景名胜区规划的要求，组织有关专家论证，有计划、有步骤地开发利用风景名胜资源", .require⟩
theorem cases_f0449ff03fe0_12 : Cases norm_f0449ff03fe0_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　风景名胜区管理机构应当在核心景区设置界桩和标志。 -/
def norm_f0449ff03fe0_20 : Norm := ⟨"风景名胜区管理机构", "在核心景区设置界桩和标志", .require⟩
theorem cases_f0449ff03fe0_20 : Cases norm_f0449ff03fe0_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　风景名胜区管理机构应当会同有关部门对古建筑、古园林、重要史迹等不可移动文物和古树名木设置保护标志，建立档案，采取防盗、防损、防腐、防治病虫害等保护措施。 -/
def norm_f0449ff03fe0_21 : Norm := ⟨"风景名胜区管理机构", "会同有关部门对古建筑、古园林、重要史迹等不可移动文物和古树名木设置保护标志，建立档案，采取防盗、防损、防腐、防治病虫害等保护措施", .require⟩
theorem cases_f0449ff03fe0_21 : Cases norm_f0449ff03fe0_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　风景名胜区管理机构应当建立、健全安全管理制度，在风景名胜区入口处、景点和游客集中的区域按照国家标准设置规范的景点说明、地名标志、指路牌，在险要地段和部位设置必要的安全设施和警示牌，定期对车、船、索道、缆车等交通游览设施进行检查和维护，及时发现并排除危岩险石和其他不安全因素。 -/
def norm_f0449ff03fe0_24 : Norm := ⟨"风景名胜区管理机构", "建立、健全安全管理制度，在风景名胜区入口处、景点和游客集中的区域按照国家标准设置规范的景点说明、地名标志、指路牌，在险要地段和部位设置必要的安全设施和警示牌，定期对车、船、索道、缆车等交通游览设施进行检查和维护，及时发现并排除危岩险石和其他不安全因素", .require⟩
theorem cases_f0449ff03fe0_24 : Cases norm_f0449ff03fe0_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　风景名胜区管理机构应当加强景区防火安全管理，完善消防管理制度，建立火险监测点，配齐消防设施。 -/
def norm_f0449ff03fe0_25 : Norm := ⟨"风景名胜区管理机构", "加强景区防火安全管理，完善消防管理制度，建立火险监测点，配齐消防设施", .require⟩
theorem cases_f0449ff03fe0_25 : Cases norm_f0449ff03fe0_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　风景名胜区管理机构应当加强景区防山洪、山体滑坡、海潮等方面的安全工作，制定防灾救灾紧急处置预案。 -/
def norm_f0449ff03fe0_26 : Norm := ⟨"风景名胜区管理机构", "加强景区防山洪、山体滑坡、海潮等方面的安全工作，制定防灾救灾紧急处置预案", .require⟩
theorem cases_f0449ff03fe0_26 : Cases norm_f0449ff03fe0_26 .aligned .opposed := obligation _ _

/- 《福州市食用农产品质量安全管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2
-/
/- 原文节选　第五条　食用农产品行业协会应当协助政府相关部门实施食用农产品质量安全的监督管理。 -/
def norm_f6bc89bb9f93_5 : Norm := ⟨"食用农产品行业协会", "协助政府相关部门实施食用农产品质量安全的监督管理", .require⟩
theorem cases_f6bc89bb9f93_5 : Cases norm_f6bc89bb9f93_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　食用农产品质量安全检测检疫人员应当具有相应的专业技术和资格条件。 -/
def norm_f6bc89bb9f93_20 : Norm := ⟨"食用农产品质量安全检测检疫人员", "具有相应的专业技术和资格条件", .require⟩
theorem cases_f6bc89bb9f93_20 : Cases norm_f6bc89bb9f93_20 .aligned .opposed := obligation _ _

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
-/
/- 原文节选　第十一条　机场管理机构应当按照国家规定和技术标准编制机场净空障碍物限制图，报国务院民用航空行政主管部门批准后，送福州市、长乐市城乡规划行政主管部门执行。 -/
def norm_e74110da441e_11 : Norm := ⟨"机场管理机构", "按照国家规定和技术标准编制机场净空障碍物限制图，报国务院民用航空行政主管部门批准后，送福州市、长乐市城乡规划行政主管部门执行", .require⟩
theorem cases_e74110da441e_11 : Cases norm_e74110da441e_11 .aligned .opposed := obligation _ _

end LocalLaw.Duty
