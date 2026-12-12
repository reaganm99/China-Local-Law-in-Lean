import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
-/
/- 原文节选　第四条　各级人民政府应当加强人民调解工作，将人民调解工作纳入社会治理体系，推动人民调解组织的建设和工作机制的健全。 -/
def norm_7bba3c8420ee_4 : Norm := ⟨"各级人民政府", "加强人民调解工作，将人民调解工作纳入社会治理体系，推动人民调解组织的建设和工作机制的健全", .require⟩
theorem cases_7bba3c8420ee_4 : Cases norm_7bba3c8420ee_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　人民调解委员会应当依法设立，调解民间纠纷不收取任何费用。 -/
def norm_7bba3c8420ee_6 : Norm := ⟨"人民调解委员会", "依法设立，调解民间纠纷不收取任何费用", .require⟩
theorem cases_7bba3c8420ee_6 : Cases norm_7bba3c8420ee_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当对人民调解工作经费给予必要的支持和保障，对有突出贡献的人民调解委员会和人民调解员给予表彰奖励。 -/
def norm_7bba3c8420ee_7 : Norm := ⟨"县级以上人民政府", "对人民调解工作经费给予必要的支持和保障，对有突出贡献的人民调解委员会和人民调解员给予表彰奖励", .require⟩
theorem cases_7bba3c8420ee_7 : Cases norm_7bba3c8420ee_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　人民调解组织应当使用统一规范的名称和人民调解标识，公开人民调解员名单、调解原则、工作纪律等信息。 -/
def norm_7bba3c8420ee_15 : Norm := ⟨"人民调解组织", "使用统一规范的名称和人民调解标识，公开人民调解员名单、调解原则、工作纪律等信息", .require⟩
theorem cases_7bba3c8420ee_15 : Cases norm_7bba3c8420ee_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　人民调解委员会应当建立健全岗位责任制、业务登记、统计和档案管理等各项调解工作制度。 -/
def norm_7bba3c8420ee_17 : Norm := ⟨"人民调解委员会", "建立健全岗位责任制、业务登记、统计和档案管理等各项调解工作制度", .require⟩
theorem cases_7bba3c8420ee_17 : Cases norm_7bba3c8420ee_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　人民调解委员会应当将人民调解员的有关情况向社会公示。 -/
def norm_7bba3c8420ee_22 : Norm := ⟨"人民调解委员会", "将人民调解员的有关情况向社会公示", .require⟩
theorem cases_7bba3c8420ee_22 : Cases norm_7bba3c8420ee_22 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　司法行政部门应当对初任人民调解员进行岗位培训，对在岗人民调解员进行年度业务培训。 -/
def norm_7bba3c8420ee_45 : Norm := ⟨"司法行政部门", "对初任人民调解员进行岗位培训，对在岗人民调解员进行年度业务培训", .require⟩
theorem cases_7bba3c8420ee_45 : Cases norm_7bba3c8420ee_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　人民调解委员会的设立单位应当对该人民调解委员会进行专门指导和监督，并定期向该人民调解委员会所在地县级或者不设区的地级市人民政府司法行政部门通报该人民调解委员会工作情况。 -/
def norm_7bba3c8420ee_48 : Norm := ⟨"人民调解委员会的设立单位", "对该人民调解委员会进行专门指导和监督，并定期向该人民调解委员会所在地县级或者不设区的地级市人民政府司法行政部门通报该人民调解委员会工作情况", .require⟩
theorem cases_7bba3c8420ee_48 : Cases norm_7bba3c8420ee_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　各级人民政府应当将人民调解工作指导经费列入财政预算，建立健全政府购买人民调解服务机制，根据当地经济社会发展水平和财力状况，适当安排人民调解委员会、人民调解专家库补助经费和人民调解员、人民调解咨询专家补贴经费。 -/
def norm_7bba3c8420ee_52 : Norm := ⟨"各级人民政府", "将人民调解工作指导经费列入财政预算，建立健全政府购买人民调解服务机制，根据当地经济社会发展水平和财力状况，适当安排人民调解委员会、人民调解专家库补助经费和人民调解员、人民调解咨询专家补贴经费", .require⟩
theorem cases_7bba3c8420ee_52 : Cases norm_7bba3c8420ee_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　人民调解委员会的设立单位应当为人民调解委员会提供办公条件和必要的工作经费。 -/
def norm_7bba3c8420ee_53 : Norm := ⟨"人民调解委员会的设立单位", "为人民调解委员会提供办公条件和必要的工作经费", .require⟩
theorem cases_7bba3c8420ee_53 : Cases norm_7bba3c8420ee_53 .aligned .opposed := obligation _ _

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
-/
/- 原文节选　第四条　各级人民政府应当依法履行职责，做好价格工作。 -/
def norm_a286ee24b324_4 : Norm := ⟨"各级人民政府", "依法履行职责，做好价格工作", .require⟩
theorem cases_a286ee24b324_4 : Cases norm_a286ee24b324_4 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　行业组织应当配合政府价格主管部门依法开展行业价格管理、协调工作。 -/
def norm_a286ee24b324_12 : Norm := ⟨"行业组织", "配合政府价格主管部门依法开展行业价格管理、协调工作", .require⟩
theorem cases_a286ee24b324_12 : Cases norm_a286ee24b324_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　接受定价成本监审的经营者应当按照规定提供有关商品或者服务的成本资料，并对成本资料的合法性、真实性负责。 -/
def norm_a286ee24b324_20 : Norm := ⟨"接受定价成本监审的经营者", "按照规定提供有关商品或者服务的成本资料，并对成本资料的合法性、真实性负责", .require⟩
theorem cases_a286ee24b324_20 : Cases norm_a286ee24b324_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　价格决策部门应当对听证会的意见进行分析，并作为价格决策的依据之一。 -/
def norm_a286ee24b324_23 : Norm := ⟨"价格决策部门", "对听证会的意见进行分析，并作为价格决策的依据之一", .require⟩
theorem cases_a286ee24b324_23 : Cases norm_a286ee24b324_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　省人民政府应当根据本省经济社会发展需要和社会承受能力，确定市场价格总水平调控目标，综合运用价格、财政、投资等政策和措施予以实现。 -/
def norm_a286ee24b324_26 : Norm := ⟨"省人民政府", "根据本省经济社会发展需要和社会承受能力，确定市场价格总水平调控目标，综合运用价格、财政、投资等政策和措施予以实现", .require⟩
theorem cases_a286ee24b324_26 : Cases norm_a286ee24b324_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当建立、健全稳定价格应急机制，严格执行稳定价格应急预案。 -/
def norm_a286ee24b324_27 : Norm := ⟨"县级以上人民政府", "建立、健全稳定价格应急机制，严格执行稳定价格应急预案", .require⟩
theorem cases_a286ee24b324_27 : Cases norm_a286ee24b324_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府价格主管部门应当依法做好商品价格和服务价格的跟踪、采集、分析、预测、预警等工作，定期向社会公布重要商品价格和服务价格变动情况。 -/
def norm_a286ee24b324_30 : Norm := ⟨"县级以上人民政府价格主管部门", "依法做好商品价格和服务价格的跟踪、采集、分析、预测、预警等工作，定期向社会公布重要商品价格和服务价格变动情况", .require⟩
theorem cases_a286ee24b324_30 : Cases norm_a286ee24b324_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　省人民政府价格主管部门应当根据国家规定，制定本省价格监测目录和价格监测报告制度。 -/
def norm_a286ee24b324_31 : Norm := ⟨"省人民政府价格主管部门", "根据国家规定，制定本省价格监测目录和价格监测报告制度", .require⟩
theorem cases_a286ee24b324_31 : Cases norm_a286ee24b324_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府价格主管部门应当建立、健全价格服务制度，提供优质、便捷、高效的价格服务。 -/
def norm_a286ee24b324_35 : Norm := ⟨"县级以上人民政府价格主管部门", "建立、健全价格服务制度，提供优质、便捷、高效的价格服务", .require⟩
theorem cases_a286ee24b324_35 : Cases norm_a286ee24b324_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府价格主管部门应当逐步建立价格信息化系统，及时公布定价目录、听证目录、成本监审目录等重要价格管理依据，并公示政府指导价、政府定价的项目、标准、依据等，发布本地区重要商品和服务的价格信息，引导生产、流通和消费，向社会提供价格政策咨询。 -/
def norm_a286ee24b324_36 : Norm := ⟨"县级以上人民政府价格主管部门", "逐步建立价格信息化系统，及时公布定价目录、听证目录、成本监审目录等重要价格管理依据，并公示政府指导价、政府定价的项目、标准、依据等，发布本地区重要商品和服务的价格信息，引导生产、流通和消费，向社会提供价格政策咨询", .require⟩
theorem cases_a286ee24b324_36 : Cases norm_a286ee24b324_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府价格主管部门应当建立对价格违法行为的价格举报制度，充分发挥群众、社会组织和新闻舆论的价格监督作用。 -/
def norm_a286ee24b324_43 : Norm := ⟨"县级以上人民政府价格主管部门", "建立对价格违法行为的价格举报制度，充分发挥群众、社会组织和新闻舆论的价格监督作用", .require⟩
theorem cases_a286ee24b324_43 : Cases norm_a286ee24b324_43 .aligned .opposed := obligation _ _

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
-/
/- 原文节选　第三条　代表应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路。 -/
def norm_50cc24033005_3 : Norm := ⟨"代表", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路", .require⟩
theorem cases_50cc24033005_3 : Cases norm_50cc24033005_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　代表应当坚持以人民为中心，践行全过程人民民主，始终同人民群众保持密切联系，忠实代表人民的利益和意志，自觉接受人民监督。 -/
def norm_50cc24033005_5 : Norm := ⟨"代表", "坚持以人民为中心，践行全过程人民民主，始终同人民群众保持密切联系，忠实代表人民的利益和意志，自觉接受人民监督", .require⟩
theorem cases_50cc24033005_5 : Cases norm_50cc24033005_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　代表应当忠于宪法，弘扬宪法精神，维护宪法权威，维护社会主义法制的统一和尊严，为推进全面依法治国、建设更高水平的社会主义法治国家贡献力量。 -/
def norm_50cc24033005_6 : Norm := ⟨"代表", "忠于宪法，弘扬宪法精神，维护宪法权威，维护社会主义法制的统一和尊严，为推进全面依法治国、建设更高水平的社会主义法治国家贡献力量", .require⟩
theorem cases_50cc24033005_6 : Cases norm_50cc24033005_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　代表应当按时出席本级人民代表大会会议，遵守会议纪律。 -/
def norm_50cc24033005_8 : Norm := ⟨"代表", "按时出席本级人民代表大会会议，遵守会议纪律", .require⟩
theorem cases_50cc24033005_8 : Cases norm_50cc24033005_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上的地方各级人民代表大会常务委员会应当采取多种方式密切同本级人民代表大会代表的联系，建立健全常务委员会组成人员、各专门委员会和常务委员会办事机构、工作机构联系代表的工作机制，扩大代表对立法、监督等各项工作的参与，支持、协助代表提出高质量的议案以及建议、批评和意见。 -/
def norm_50cc24033005_22 : Norm := ⟨"县级以上的地方各级人民代表大会常务委员会", "采取多种方式密切同本级人民代表大会代表的联系，建立健全常务委员会组成人员、各专门委员会和常务委员会办事机构、工作机构联系代表的工作机制，扩大代表对立法、监督等各项工作的参与，支持、协助代表提出高质量的议案以及建议、批评和意见", .require⟩
theorem cases_50cc24033005_22 : Cases norm_50cc24033005_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上的地方各级人民代表大会常务委员会应当有计划地组织代表参加政治理论、宪法法律、专业知识等履职学习培训和交流，提高代表政治素养和依法履职能力，并对本行政区域内乡、民族乡、镇的人民代表大会代表的履职学习培训，有计划地作出安排。 -/
def norm_50cc24033005_26 : Norm := ⟨"县级以上的地方各级人民代表大会常务委员会", "有计划地组织代表参加政治理论、宪法法律、专业知识等履职学习培训和交流，提高代表政治素养和依法履职能力，并对本行政区域内乡、民族乡、镇的人民代表大会代表的履职学习培训，有计划地作出安排", .require⟩
theorem cases_50cc24033005_26 : Cases norm_50cc24033005_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　代表所在单位应当保障代表优先执行代表职务。 -/
def norm_50cc24033005_30 : Norm := ⟨"代表所在单位", "保障代表优先执行代表职务", .require⟩
theorem cases_50cc24033005_30 : Cases norm_50cc24033005_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　代表应当坚定政治立场，履行政治责任，加强思想作风建设，模范地遵守宪法、法律、法规，带头践行社会主义核心价值观，铸牢中华民族共同体意识，自觉遵守社会公德，保守国家秘密，在自己参加的生产、工作和社会活动中，协助宪法、法律、法规的实施，自觉接受监督，自觉维护代表形象。 -/
def norm_50cc24033005_34 : Norm := ⟨"代表", "坚定政治立场，履行政治责任，加强思想作风建设，模范地遵守宪法、法律、法规，带头践行社会主义核心价值观，铸牢中华民族共同体意识，自觉遵守社会公德，保守国家秘密，在自己参加的生产、工作和社会活动中，协助宪法、法律、法规的实施，自觉接受监督，自觉维护代表形象", .require⟩
theorem cases_50cc24033005_34 : Cases norm_50cc24033005_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　代表应当采取多种方式经常听取人民群众对代表履职的意见，回答原选区选民或者原选举单位对代表工作和代表活动的询问，采取口头或者书面报告等方式向原选区选民或者原选举单位报告履职情况。 -/
def norm_50cc24033005_35 : Norm := ⟨"代表", "采取多种方式经常听取人民群众对代表履职的意见，回答原选区选民或者原选举单位对代表工作和代表活动的询问，采取口头或者书面报告等方式向原选区选民或者原选举单位报告履职情况", .require⟩
theorem cases_50cc24033005_35 : Cases norm_50cc24033005_35 .aligned .opposed := obligation _ _

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
-/
/- 原文节选　第四条　各级人民政府应当鼓励、支持和保护一切组织或者个人向监督检查部门检举、揭发不正当竞争行为，并为其保密，对有功者给予奖励。 -/
def norm_1cd413525f61_4 : Norm := ⟨"各级人民政府", "鼓励、支持和保护一切组织或者个人向监督检查部门检举、揭发不正当竞争行为，并为其保密，对有功者给予奖励", .require⟩
theorem cases_1cd413525f61_4 : Cases norm_1cd413525f61_4 .aligned .opposed := obligation _ _

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
-/
/- 原文节选　第五条　县级以上人民政府应当加强对反家庭暴力工作的组织领导，建立健全反家庭暴力联动工作机制，将反家庭暴力工作纳入精神文明建设和基层社会治理工作内容，将反家庭暴力工作所需经费列入本级财政预算。 -/
def norm_ba712d508c39_5 : Norm := ⟨"县级以上人民政府", "加强对反家庭暴力工作的组织领导，建立健全反家庭暴力联动工作机制，将反家庭暴力工作纳入精神文明建设和基层社会治理工作内容，将反家庭暴力工作所需经费列入本级财政预算", .require⟩
theorem cases_ba712d508c39_5 : Cases norm_ba712d508c39_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当将反家庭暴力法律法规宣传纳入普法工作规划，组织开展反家庭暴力宣传教育，将家庭教育指导服务纳入城乡公共服务体系。 -/
def norm_ba712d508c39_10 : Norm := ⟨"各级人民政府", "将反家庭暴力法律法规宣传纳入普法工作规划，组织开展反家庭暴力宣传教育，将家庭教育指导服务纳入城乡公共服务体系", .require⟩
theorem cases_ba712d508c39_10 : Cases norm_ba712d508c39_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　教育部门应当将家庭美德和反家庭暴力宣传教育纳入学校、幼儿园日常教育工作。 -/
def norm_ba712d508c39_13 : Norm := ⟨"教育部门", "将家庭美德和反家庭暴力宣传教育纳入学校、幼儿园日常教育工作", .require⟩
theorem cases_ba712d508c39_13 : Cases norm_ba712d508c39_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　民政部门应当指导婚姻登记机关对婚姻登记当事人开展家庭美德和反家庭暴力宣传教育，并在当事人自愿的前提下提供婚姻家庭辅导服务，预防家庭矛盾和纠纷。 -/
def norm_ba712d508c39_14 : Norm := ⟨"民政部门", "指导婚姻登记机关对婚姻登记当事人开展家庭美德和反家庭暴力宣传教育，并在当事人自愿的前提下提供婚姻家庭辅导服务，预防家庭矛盾和纠纷", .require⟩
theorem cases_ba712d508c39_14 : Cases norm_ba712d508c39_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　司法行政部门应当将预防家庭暴力工作纳入基层公共法律服务，开展与婚姻家庭相关的法律咨询、纠纷调解等工作。 -/
def norm_ba712d508c39_17 : Norm := ⟨"司法行政部门", "将预防家庭暴力工作纳入基层公共法律服务，开展与婚姻家庭相关的法律咨询、纠纷调解等工作", .require⟩
theorem cases_ba712d508c39_17 : Cases norm_ba712d508c39_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当组织公安、民政、司法行政等部门，会同妇女联合会、工会、共产主义青年团、残疾人联合会等单位，制定反家庭暴力工作流程，建立家庭暴力受害人投诉的受理、跟进和转介等制度。 -/
def norm_ba712d508c39_20 : Norm := ⟨"县级以上人民政府", "组织公安、民政、司法行政等部门，会同妇女联合会、工会、共产主义青年团、残疾人联合会等单位，制定反家庭暴力工作流程，建立家庭暴力受害人投诉的受理、跟进和转介等制度", .require⟩
theorem cases_ba712d508c39_20 : Cases norm_ba712d508c39_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　公安机关应当将告诫书送达加害人、受害人，通知居民委员会、村民委员会、妇女联合会，并将告诫情况告知社区民警。 -/
def norm_ba712d508c39_27 : Norm := ⟨"公安机关", "将告诫书送达加害人、受害人，通知居民委员会、村民委员会、妇女联合会，并将告诫情况告知社区民警", .require⟩
theorem cases_ba712d508c39_27 : Cases norm_ba712d508c39_27 .aligned .opposed := obligation _ _

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
-/
/- 原文节选　第二十二条　各级人民政府应当建立健全妇女全生命周期健康服务体系，保障妇女享有基本医疗卫生服务，开展妇女常见病、多发病的预防、筛查和诊疗。 -/
def norm_085a7ebd5578_22 : Norm := ⟨"各级人民政府", "建立健全妇女全生命周期健康服务体系，保障妇女享有基本医疗卫生服务，开展妇女常见病、多发病的预防、筛查和诊疗", .require⟩
theorem cases_085a7ebd5578_22 : Cases norm_085a7ebd5578_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府及其卫生健康等部门应当提供生育全程基本医疗保健服务，将孕产妇健康管理纳入基本公共卫生服务范围，加强孕期、产期和产后抑郁等妇女心理健康疾病防治，开展相关知识的科普宣传，将符合条件的分娩镇痛类医疗服务项目纳入基本医疗保险支付范围，推动将产前分娩镇痛评估纳入产检项目。 -/
def norm_085a7ebd5578_23 : Norm := ⟨"县级以上人民政府及其卫生健康等部门", "提供生育全程基本医疗保健服务，将孕产妇健康管理纳入基本公共卫生服务范围，加强孕期、产期和产后抑郁等妇女心理健康疾病防治，开展相关知识的科普宣传，将符合条件的分娩镇痛类医疗服务项目纳入基本医疗保险支付范围，推动将产前分娩镇痛评估纳入产检项目", .require⟩
theorem cases_085a7ebd5578_23 : Cases norm_085a7ebd5578_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　学校和有关部门应当执行国家有关规定，保障妇女在入学、升学、授予学位、派出留学、就业指导和服务、继续教育等方面享有与男子平等的权利。 -/
def norm_085a7ebd5578_28 : Norm := ⟨"学校和有关部门", "执行国家有关规定，保障妇女在入学、升学、授予学位、派出留学、就业指导和服务、继续教育等方面享有与男子平等的权利", .require⟩
theorem cases_085a7ebd5578_28 : Cases norm_085a7ebd5578_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府和有关部门应当扩大教育资源供给，提供便捷的社区和在线教育等服务，为妇女终身学习创造条件。 -/
def norm_085a7ebd5578_29 : Norm := ⟨"各级人民政府和有关部门", "扩大教育资源供给，提供便捷的社区和在线教育等服务，为妇女终身学习创造条件", .require⟩
theorem cases_085a7ebd5578_29 : Cases norm_085a7ebd5578_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当健全生育支持政策体系，完善与生育相关的保障制度，按照国家规定实施生育保险制度。 -/
def norm_085a7ebd5578_37 : Norm := ⟨"县级以上人民政府", "健全生育支持政策体系，完善与生育相关的保障制度，按照国家规定实施生育保险制度", .require⟩
theorem cases_085a7ebd5578_37 : Cases norm_085a7ebd5578_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府及其人力资源社会保障等部门应当为女性生育后回归岗位或者再就业提供职业技能培训等支持。 -/
def norm_085a7ebd5578_38 : Norm := ⟨"县级以上人民政府及其人力资源社会保障等部门", "为女性生育后回归岗位或者再就业提供职业技能培训等支持", .require⟩
theorem cases_085a7ebd5578_38 : Cases norm_085a7ebd5578_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府应当综合采取规划、土地、住房、财政、金融、人才等措施，推动建立普惠托育服务体系，发展社区托育服务，扩大托育服务供给。 -/
def norm_085a7ebd5578_39 : Norm := ⟨"县级以上人民政府", "综合采取规划、土地、住房、财政、金融、人才等措施，推动建立普惠托育服务体系，发展社区托育服务，扩大托育服务供给", .require⟩
theorem cases_085a7ebd5578_39 : Cases norm_085a7ebd5578_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府应当提供免费的婚前医学检查服务。 -/
def norm_085a7ebd5578_46 : Norm := ⟨"县级以上人民政府", "提供免费的婚前医学检查服务", .require⟩
theorem cases_085a7ebd5578_46 : Cases norm_085a7ebd5578_46 .aligned .opposed := obligation _ _

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
-/
/- 原文节选　第二条　各级人民政府应当将扩大就业作为经济和社会发展的重要目标，纳入国民经济和社会发展规划和年度计划，并制定促进就业中长期规划和年度工作计划。 -/
def norm_2445601d2c54_2 : Norm := ⟨"各级人民政府", "将扩大就业作为经济和社会发展的重要目标，纳入国民经济和社会发展规划和年度计划，并制定促进就业中长期规划和年度工作计划", .require⟩
theorem cases_2445601d2c54_2 : Cases norm_2445601d2c54_2 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府应当采取各种措施创造就业条件，促进充分就业。 -/
def norm_2445601d2c54_5 : Norm := ⟨"各级人民政府", "采取各种措施创造就业条件，促进充分就业", .require⟩
theorem cases_2445601d2c54_5 : Cases norm_2445601d2c54_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当加强财政政策、产业政策与就业政策的协调配合，在实施宏观经济调控、经济结构调整以及安排主要产业布局和重大项目时，综合考虑对就业的影响。 -/
def norm_2445601d2c54_6 : Norm := ⟨"县级以上人民政府", "加强财政政策、产业政策与就业政策的协调配合，在实施宏观经济调控、经济结构调整以及安排主要产业布局和重大项目时，综合考虑对就业的影响", .require⟩
theorem cases_2445601d2c54_6 : Cases norm_2445601d2c54_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当发挥政府投资和重大建设项目对就业的带动作用，积极增加就业岗位。 -/
def norm_2445601d2c54_7 : Norm := ⟨"县级以上人民政府", "发挥政府投资和重大建设项目对就业的带动作用，积极增加就业岗位", .require⟩
theorem cases_2445601d2c54_7 : Cases norm_2445601d2c54_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当根据就业状况和就业工作目标，在财政预算中安排就业专项资金用于促进就业工作。 -/
def norm_2445601d2c54_8 : Norm := ⟨"各级人民政府", "根据就业状况和就业工作目标，在财政预算中安排就业专项资金用于促进就业工作", .require⟩
theorem cases_2445601d2c54_8 : Cases norm_2445601d2c54_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府应当制定并实施区域就业协调发展战略，促进不同地区就业水平、公共就业服务能力、就业扶持政策等方面均衡发展。 -/
def norm_2445601d2c54_10 : Norm := ⟨"省人民政府", "制定并实施区域就业协调发展战略，促进不同地区就业水平、公共就业服务能力、就业扶持政策等方面均衡发展", .require⟩
theorem cases_2445601d2c54_10 : Cases norm_2445601d2c54_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当完善创业扶持政策，建立小额贷款担保基金持续补充机制，鼓励和扶持劳动者自主创业和自谋职业，为创业人员提供政策咨询、创业培训、项目开发、开业指导、小额贷款等服务和扶持。 -/
def norm_2445601d2c54_11 : Norm := ⟨"县级以上人民政府", "完善创业扶持政策，建立小额贷款担保基金持续补充机制，鼓励和扶持劳动者自主创业和自谋职业，为创业人员提供政策咨询、创业培训、项目开发、开业指导、小额贷款等服务和扶持", .require⟩
theorem cases_2445601d2c54_11 : Cases norm_2445601d2c54_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府及其有关部门应当根据国家和本省的规定，明确补贴、资助、小额担保贷款和贷款贴息等就业扶持政策的对象、条件、标准、期限等内容，并向社会公开。 -/
def norm_2445601d2c54_17 : Norm := ⟨"县级以上人民政府及其有关部门", "根据国家和本省的规定，明确补贴、资助、小额担保贷款和贷款贴息等就业扶持政策的对象、条件、标准、期限等内容，并向社会公开", .require⟩
theorem cases_2445601d2c54_17 : Cases norm_2445601d2c54_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当逐步完善覆盖城乡的就业服务体系和就业服务制度，发展就业服务事业。 -/
def norm_2445601d2c54_25 : Norm := ⟨"县级以上人民政府", "逐步完善覆盖城乡的就业服务体系和就业服务制度，发展就业服务事业", .require⟩
theorem cases_2445601d2c54_25 : Cases norm_2445601d2c54_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　省人力资源和社会保障主管部门应当组织建立全省统一、共享的人力资源和市场供求信息库，免费供求职者和用人单位查询。 -/
def norm_2445601d2c54_26 : Norm := ⟨"省人力资源和社会保障主管部门", "组织建立全省统一、共享的人力资源和市场供求信息库，免费供求职者和用人单位查询", .require⟩
theorem cases_2445601d2c54_26 : Cases norm_2445601d2c54_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　公共就业服务机构应当按照规定的公共就业服务标准和程序开展服务，公开服务流程、服务内容和服务效果，接受社会监督。 -/
def norm_2445601d2c54_28 : Norm := ⟨"公共就业服务机构", "按照规定的公共就业服务标准和程序开展服务，公开服务流程、服务内容和服务效果，接受社会监督", .require⟩
theorem cases_2445601d2c54_28 : Cases norm_2445601d2c54_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当开展劳动力调查统计工作，建立健全人力资源信息库，定期发布城镇登记失业率、调查失业率、新增就业人数等就业失业指标。 -/
def norm_2445601d2c54_35 : Norm := ⟨"县级以上人民政府", "开展劳动力调查统计工作，建立健全人力资源信息库，定期发布城镇登记失业率、调查失业率、新增就业人数等就业失业指标", .require⟩
theorem cases_2445601d2c54_35 : Cases norm_2445601d2c54_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当建立以促进就业为导向的职业技能教育培训机制，推动产教结合、校企合作制度的建立，制定并实施有利于促进就业的职业技能教育培训政策。 -/
def norm_2445601d2c54_36 : Norm := ⟨"县级以上人民政府", "建立以促进就业为导向的职业技能教育培训机制，推动产教结合、校企合作制度的建立，制定并实施有利于促进就业的职业技能教育培训政策", .require⟩
theorem cases_2445601d2c54_36 : Cases norm_2445601d2c54_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当建立健全面向全体劳动者的职业技能教育培训制度，研究开发职业技能培训项目，发布职业技能培训和配置信息，开展职业技能培训指导和政策咨询等服务。 -/
def norm_2445601d2c54_37 : Norm := ⟨"县级以上人民政府", "建立健全面向全体劳动者的职业技能教育培训制度，研究开发职业技能培训项目，发布职业技能培训和配置信息，开展职业技能培训指导和政策咨询等服务", .require⟩
theorem cases_2445601d2c54_37 : Cases norm_2445601d2c54_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　各级人力资源和社会保障主管部门应当加强对各类职业技能鉴定的指导和服务，为劳动者和用人单位提供职业发展信息和政策咨询、技能考核鉴定、职业资格证书查询等公共服务。 -/
def norm_2445601d2c54_38 : Norm := ⟨"各级人力资源和社会保障主管部门", "加强对各类职业技能鉴定的指导和服务，为劳动者和用人单位提供职业发展信息和政策咨询、技能考核鉴定、职业资格证书查询等公共服务", .require⟩
theorem cases_2445601d2c54_38 : Cases norm_2445601d2c54_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　各类企业应当按照上年度职工工资总额的百分之一点五至百分之二点五足额提取职工教育经费，用于在职职工的职业技能培训和继续教育培训。 -/
def norm_2445601d2c54_39 : Norm := ⟨"各类企业", "按照上年度职工工资总额的百分之一点五至百分之二点五足额提取职工教育经费，用于在职职工的职业技能培训和继续教育培训", .require⟩
theorem cases_2445601d2c54_39 : Cases norm_2445601d2c54_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当支持和鼓励中等职业学校、技工学校、职业技能培训机构开展劳动预备制培训，为不能继续升学的初中、高中毕业（肄业）生开展为期三个月至三年的职业技能教育培训，使其取得相应的职业资格或者掌握一定的职业技能。 -/
def norm_2445601d2c54_40 : Norm := ⟨"县级以上人民政府", "支持和鼓励中等职业学校、技工学校、职业技能培训机构开展劳动预备制培训，为不能继续升学的初中、高中毕业（肄业）生开展为期三个月至三年的职业技能教育培训，使其取得相应的职业资格或者掌握一定的职业技能", .require⟩
theorem cases_2445601d2c54_40 : Cases norm_2445601d2c54_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当逐步建立青年职业见习制度，引导和鼓励各类用人单位接收无就业经历的青年劳动者见习。 -/
def norm_2445601d2c54_41 : Norm := ⟨"县级以上人民政府", "逐步建立青年职业见习制度，引导和鼓励各类用人单位接收无就业经历的青年劳动者见习", .require⟩
theorem cases_2445601d2c54_41 : Cases norm_2445601d2c54_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　各级人民政府应当建立健全被征地农民就业保障制度，被征地农民按照规定享受相关就业扶持政策。 -/
def norm_2445601d2c54_48 : Norm := ⟨"各级人民政府", "建立健全被征地农民就业保障制度，被征地农民按照规定享受相关就业扶持政策", .require⟩
theorem cases_2445601d2c54_48 : Cases norm_2445601d2c54_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上人民政府应当定期开展就业工作目标责任制考核，将新增就业人数、城镇登记失业率、就业困难人员就业率、农业富余劳动力转移就业人数、落实就业扶持政策和就业专项资金等指标作为对下一级人民政府、有关行政部门政绩考核的重要内容。 -/
def norm_2445601d2c54_49 : Norm := ⟨"县级以上人民政府", "定期开展就业工作目标责任制考核，将新增就业人数、城镇登记失业率、就业困难人员就业率、农业富余劳动力转移就业人数、落实就业扶持政策和就业专项资金等指标作为对下一级人民政府、有关行政部门政绩考核的重要内容", .require⟩
theorem cases_2445601d2c54_49 : Cases norm_2445601d2c54_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府人力资源和社会保障主管部门应当对用人单位、有关机构和劳动者执行本办法的情况进行监督检查，加强对下级人力资源和社会保障主管部门及所属公共就业服务机构开展就业促进工作的监督指导。 -/
def norm_2445601d2c54_51 : Norm := ⟨"县级以上人民政府人力资源和社会保障主管部门", "对用人单位、有关机构和劳动者执行本办法的情况进行监督检查，加强对下级人力资源和社会保障主管部门及所属公共就业服务机构开展就业促进工作的监督指导", .require⟩
theorem cases_2445601d2c54_51 : Cases norm_2445601d2c54_51 .aligned .opposed := obligation _ _

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
-/
/- 原文节选　第三十五条　各级人民政府和用人单位应当为工会办公和开展活动提供必要的设施、活动场所等条件。 -/
def norm_9aa041a76dfb_35 : Norm := ⟨"各级人民政府和用人单位", "为工会办公和开展活动提供必要的设施、活动场所等条件", .require⟩
theorem cases_9aa041a76dfb_35 : Cases norm_9aa041a76dfb_35 .aligned .opposed := obligation _ _

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
-/
/- 原文节选　第四条　各级人民政府应当把律师法律服务业纳入当地经济社会发展规划，支持和保障律师行业发展，研究、制定符合律师行业特点的扶持保障政策。 -/
def norm_3f7309f9e04f_4 : Norm := ⟨"各级人民政府", "把律师法律服务业纳入当地经济社会发展规划，支持和保障律师行业发展，研究、制定符合律师行业特点的扶持保障政策", .require⟩
theorem cases_3f7309f9e04f_4 : Cases norm_3f7309f9e04f_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　司法行政部门和律师协会应当建立健全律师事务所、律师的奖惩制度和诚信信息的记录、通报、公示制度。 -/
def norm_3f7309f9e04f_6 : Norm := ⟨"司法行政部门和律师协会", "建立健全律师事务所、律师的奖惩制度和诚信信息的记录、通报、公示制度", .require⟩
theorem cases_3f7309f9e04f_6 : Cases norm_3f7309f9e04f_6 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　侦查机关应当在案件移送审查起诉之后，及时通知律师移送审查起诉的具体日期、审查起诉机关名称、审查起诉罪名。 -/
def norm_3f7309f9e04f_33 : Norm := ⟨"侦查机关", "在案件移送审查起诉之后，及时通知律师移送审查起诉的具体日期、审查起诉机关名称、审查起诉罪名", .require⟩
theorem cases_3f7309f9e04f_33 : Cases norm_3f7309f9e04f_33 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　律师协会应当指导律师参与立法、政府决策、涉法涉诉信访、村（社区）法律顾问、法律援助、人民调解、纠纷化解、基层治理等工作，组织律师开展公益法律服务。 -/
def norm_3f7309f9e04f_57 : Norm := ⟨"律师协会", "指导律师参与立法、政府决策、涉法涉诉信访、村（社区）法律顾问、法律援助、人民调解、纠纷化解、基层治理等工作，组织律师开展公益法律服务", .require⟩
theorem cases_3f7309f9e04f_57 : Cases norm_3f7309f9e04f_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　律师协会应当建立和完善内部治理结构，建立健全议事、决策、执行和监督机制。 -/
def norm_3f7309f9e04f_58 : Norm := ⟨"律师协会", "建立和完善内部治理结构，建立健全议事、决策、执行和监督机制", .require⟩
theorem cases_3f7309f9e04f_58 : Cases norm_3f7309f9e04f_58 .aligned .opposed := obligation _ _

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
-/
/- 原文节选　第三条　县级以上人民政府应当加强发展循环经济的组织领导，建立健全工作机制，统筹解决循环经济发展中的重大问题，促进循环经济发展。 -/
def norm_c16cb11b4deb_3 : Norm := ⟨"县级以上人民政府", "加强发展循环经济的组织领导，建立健全工作机制，统筹解决循环经济发展中的重大问题，促进循环经济发展", .require⟩
theorem cases_c16cb11b4deb_3 : Cases norm_c16cb11b4deb_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府应当加强循环经济宣传教育，向社会普及循环经济相关知识，引导形成发展循环经济的良好氛围。 -/
def norm_c16cb11b4deb_5 : Norm := ⟨"各级人民政府", "加强循环经济宣传教育，向社会普及循环经济相关知识，引导形成发展循环经济的良好氛围", .require⟩
theorem cases_c16cb11b4deb_5 : Cases norm_c16cb11b4deb_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　单位和个人应当增强节约资源和保护环境意识，合理消费，尽可能使用和推广节能、节水、节材和再生产品，减少废物的产生量和排放量。 -/
def norm_c16cb11b4deb_7 : Norm := ⟨"单位和个人", "增强节约资源和保护环境意识，合理消费，尽可能使用和推广节能、节水、节材和再生产品，减少废物的产生量和排放量", .require⟩
theorem cases_c16cb11b4deb_7 : Cases norm_c16cb11b4deb_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府环境保护部门应当加强生态环保工作，按照职责负责有关循环经济的监督管理工作。 -/
def norm_c16cb11b4deb_11 : Norm := ⟨"各级人民政府环境保护部门", "加强生态环保工作，按照职责负责有关循环经济的监督管理工作", .require⟩
theorem cases_c16cb11b4deb_11 : Cases norm_c16cb11b4deb_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府质量技术监督部门应当加强循环经济相关标准的贯彻实施和监督管理工作，支持和引导企业建立先进的计量管理体系。 -/
def norm_c16cb11b4deb_12 : Norm := ⟨"各级人民政府质量技术监督部门", "加强循环经济相关标准的贯彻实施和监督管理工作，支持和引导企业建立先进的计量管理体系", .require⟩
theorem cases_c16cb11b4deb_12 : Cases norm_c16cb11b4deb_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府统计部门应当加强资源消耗、综合利用和废物产生等方面的统计调查，定期公布本地区循环经济统计指标，及时反映循环经济发展状况。 -/
def norm_c16cb11b4deb_13 : Norm := ⟨"各级人民政府统计部门", "加强资源消耗、综合利用和废物产生等方面的统计调查，定期公布本地区循环经济统计指标，及时反映循环经济发展状况", .require⟩
theorem cases_c16cb11b4deb_13 : Cases norm_c16cb11b4deb_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府科技部门应当会同其他有关管理部门，制定发展循环经济技术的政策和技术导向目录，支持循环经济科学技术的研究和推广，提高循环经济技术支撑能力和创新能力。 -/
def norm_c16cb11b4deb_14 : Norm := ⟨"各级人民政府科技部门", "会同其他有关管理部门，制定发展循环经济技术的政策和技术导向目录，支持循环经济科学技术的研究和推广，提高循环经济技术支撑能力和创新能力", .require⟩
theorem cases_c16cb11b4deb_14 : Cases norm_c16cb11b4deb_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级人民政府国土资源部门应当按照发展循环经济的要求统筹国土资源管理，促进节约集约用地。 -/
def norm_c16cb11b4deb_15 : Norm := ⟨"各级人民政府国土资源部门", "按照发展循环经济的要求统筹国土资源管理，促进节约集约用地", .require⟩
theorem cases_c16cb11b4deb_15 : Cases norm_c16cb11b4deb_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府农业部门应当制定农业循环经济发展规划，鼓励和指导农业生产经营者使用循环经济技术及对农业废弃物进行综合利用，推动农业面源污染减量，促进农业循环经济发展。 -/
def norm_c16cb11b4deb_17 : Norm := ⟨"各级人民政府农业部门", "制定农业循环经济发展规划，鼓励和指导农业生产经营者使用循环经济技术及对农业废弃物进行综合利用，推动农业面源污染减量，促进农业循环经济发展", .require⟩
theorem cases_c16cb11b4deb_17 : Cases norm_c16cb11b4deb_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府教育部门应当在基础教育、高等教育和职业教育中开展循环经济教育。 -/
def norm_c16cb11b4deb_18 : Norm := ⟨"各级人民政府教育部门", "在基础教育、高等教育和职业教育中开展循环经济教育", .require⟩
theorem cases_c16cb11b4deb_18 : Cases norm_c16cb11b4deb_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府应当调整产业结构，合理利用资源，减少废物排放，限制高消耗、高排放企业的建设和发展，淘汰落后工艺、技术和设备，实现产业技术升级。 -/
def norm_c16cb11b4deb_20 : Norm := ⟨"各级人民政府", "调整产业结构，合理利用资源，减少废物排放，限制高消耗、高排放企业的建设和发展，淘汰落后工艺、技术和设备，实现产业技术升级", .require⟩
theorem cases_c16cb11b4deb_20 : Cases norm_c16cb11b4deb_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　企业应当依法建立资源节约和循环利用管理制度，提升技术和管理水平，从生产源头上减少能源资源消耗量，实现减量化。 -/
def norm_c16cb11b4deb_22 : Norm := ⟨"企业", "依法建立资源节约和循环利用管理制度，提升技术和管理水平，从生产源头上减少能源资源消耗量，实现减量化", .require⟩
theorem cases_c16cb11b4deb_22 : Cases norm_c16cb11b4deb_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　企业应当根据需要，对生产和服务实施清洁生产审核。 -/
def norm_c16cb11b4deb_24 : Norm := ⟨"企业", "根据需要，对生产和服务实施清洁生产审核", .require⟩
theorem cases_c16cb11b4deb_24 : Cases norm_c16cb11b4deb_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　单位和个人应当节约和合理使用水、电、气等资源性产品。 -/
def norm_c16cb11b4deb_26 : Norm := ⟨"单位和个人", "节约和合理使用水、电、气等资源性产品", .require⟩
theorem cases_c16cb11b4deb_26 : Cases norm_c16cb11b4deb_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　各级人民政府应当制定有利于再生水利用的政策措施，鼓励和支持再生水生产和利用。 -/
def norm_c16cb11b4deb_31 : Norm := ⟨"各级人民政府", "制定有利于再生水利用的政策措施，鼓励和支持再生水生产和利用", .require⟩
theorem cases_c16cb11b4deb_31 : Cases norm_c16cb11b4deb_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　各级人民政府应当按照统筹规划、合理布局的原则，根据本地经济发展水平、人口密度、环境和资源等具体情况，制定再生资源回收行业发展规划，设置再生资源回收网点和交易市场。 -/
def norm_c16cb11b4deb_32 : Norm := ⟨"各级人民政府", "按照统筹规划、合理布局的原则，根据本地经济发展水平、人口密度、环境和资源等具体情况，制定再生资源回收行业发展规划，设置再生资源回收网点和交易市场", .require⟩
theorem cases_c16cb11b4deb_32 : Cases norm_c16cb11b4deb_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府应当鼓励企业在减量化、再利用和资源化方面进行科研攻关和技术创新，通过无偿资助、贷款贴息、补助资金等形式，支持企业开展相关科技成果的转化和技术改造。 -/
def norm_c16cb11b4deb_43 : Norm := ⟨"县级以上人民政府", "鼓励企业在减量化、再利用和资源化方面进行科研攻关和技术创新，通过无偿资助、贷款贴息、补助资金等形式，支持企业开展相关科技成果的转化和技术改造", .require⟩
theorem cases_c16cb11b4deb_43 : Cases norm_c16cb11b4deb_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　省人民政府应当逐步建立碳排放权交易体系。 -/
def norm_c16cb11b4deb_46 : Norm := ⟨"省人民政府", "逐步建立碳排放权交易体系", .require⟩
theorem cases_c16cb11b4deb_46 : Cases norm_c16cb11b4deb_46 .aligned .opposed := obligation _ _

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
-/
/- 原文节选　第二十五条　任何单位和个人不得非法向潜在投标人、投标人、中标人收取费用。 -/
def norm_5a53884468f0_25 : Norm := ⟨"任何单位和个人", "非法向潜在投标人、投标人、中标人收取费用", .forbid⟩
theorem cases_5a53884468f0_25 : Cases norm_5a53884468f0_25 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　各级人民政府及有关行政监督部门应当将招标投标市场纳入全省统一的社会信用体系管理，加强对招标人、投标人、招标代理机构及其从业人员、评标评审专家等当事人的信用监管，对失信主体参与招标投标活动依法予以限制，对严重失信主体参与招标投标活动依法实施市场禁入。 -/
def norm_5a53884468f0_26 : Norm := ⟨"各级人民政府及有关行政监督部门", "将招标投标市场纳入全省统一的社会信用体系管理，加强对招标人、投标人、招标代理机构及其从业人员、评标评审专家等当事人的信用监管，对失信主体参与招标投标活动依法予以限制，对严重失信主体参与招标投标活动依法实施市场禁入", .require⟩
theorem cases_5a53884468f0_26 : Cases norm_5a53884468f0_26 .aligned .opposed := obligation _ _

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
-/
/- 原文节选　第六条　各级人民政府应当重视文物保护，正确处理经济建设、社会发展与文物保护的关系，确保文物安全。 -/
def norm_796684305ebc_6 : Norm := ⟨"各级人民政府", "重视文物保护，正确处理经济建设、社会发展与文物保护的关系，确保文物安全", .require⟩
theorem cases_796684305ebc_6 : Cases norm_796684305ebc_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当将文物保护事业纳入本级国民经济和社会发展规划，所需经费列入本级财政预算。 -/
def norm_796684305ebc_8 : Norm := ⟨"县级以上人民政府", "将文物保护事业纳入本级国民经济和社会发展规划，所需经费列入本级财政预算", .require⟩
theorem cases_796684305ebc_8 : Cases norm_796684305ebc_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上文物行政主管部门应当根据不同文物的保护需要，自文物保护单位核定公布和尚未核定公布为文物保护单位的不可移动文物登记公布之日起一年内制定具体保护措施，并公告施行。 -/
def norm_796684305ebc_15 : Norm := ⟨"县级以上文物行政主管部门", "根据不同文物的保护需要，自文物保护单位核定公布和尚未核定公布为文物保护单位的不可移动文物登记公布之日起一年内制定具体保护措施，并公告施行", .require⟩
theorem cases_796684305ebc_15 : Cases norm_796684305ebc_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当组织编制本辖区内文物保护单位的保护规划。 -/
def norm_796684305ebc_16 : Norm := ⟨"县级以上人民政府", "组织编制本辖区内文物保护单位的保护规划", .require⟩
theorem cases_796684305ebc_16 : Cases norm_796684305ebc_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级文物行政主管部门应当加强对本行政区域内地下文物勘查工作的管理。 -/
def norm_796684305ebc_28 : Norm := ⟨"各级文物行政主管部门", "加强对本行政区域内地下文物勘查工作的管理", .require⟩
theorem cases_796684305ebc_28 : Cases norm_796684305ebc_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　文物行政主管部门和市场监督管理部门应当加强对文物商业经营活动的监督管理，依法查处文物违法经营行为。 -/
def norm_796684305ebc_32 : Norm := ⟨"文物行政主管部门和市场监督管理部门", "加强对文物商业经营活动的监督管理，依法查处文物违法经营行为", .require⟩
theorem cases_796684305ebc_32 : Cases norm_796684305ebc_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　各级人民政府应当建立文物安全责任制，并督促有关部门落实文物安全事故防范措施。 -/
def norm_796684305ebc_34 : Norm := ⟨"各级人民政府", "建立文物安全责任制，并督促有关部门落实文物安全事故防范措施", .require⟩
theorem cases_796684305ebc_34 : Cases norm_796684305ebc_34 .aligned .opposed := obligation _ _

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
-/
/- 原文节选　第十条　村民委员会及其成员应当遵守宪法、法律、法规和国家政策，遵守并组织实施村民自治章程和村规民约，履行法律法规规定的职责，办事公道，廉洁奉公，热心为村民服务，接受村民监督。 -/
def norm_232e4e643036_10 : Norm := ⟨"村民委员会及其成员", "遵守宪法、法律、法规和国家政策，遵守并组织实施村民自治章程和村规民约，履行法律法规规定的职责，办事公道，廉洁奉公，热心为村民服务，接受村民监督", .require⟩
theorem cases_232e4e643036_10 : Cases norm_232e4e643036_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　村民委员会应当发扬民主，依法办事，实行少数服从多数的民主决策机制和公开透明的工作原则，建立健全各项工作制度。 -/
def norm_232e4e643036_31 : Norm := ⟨"村民委员会", "发扬民主，依法办事，实行少数服从多数的民主决策机制和公开透明的工作原则，建立健全各项工作制度", .require⟩
theorem cases_232e4e643036_31 : Cases norm_232e4e643036_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　村民委员会应当保证村务公开事项全面、准确、真实，并接受村民查询。 -/
def norm_232e4e643036_33 : Norm := ⟨"村民委员会", "保证村务公开事项全面、准确、真实，并接受村民查询", .require⟩
theorem cases_232e4e643036_33 : Cases norm_232e4e643036_33 .aligned .opposed := obligation _ _

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
-/
/- 原文节选　第三条　各级人民政府应当加强对残疾人工作的领导。 -/
def norm_effc2d126e0f_3 : Norm := ⟨"各级人民政府", "加强对残疾人工作的领导", .require⟩
theorem cases_effc2d126e0f_3 : Cases norm_effc2d126e0f_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当将残疾人事业所需经费列入财政预算，建立稳定的经费保障机制。 -/
def norm_effc2d126e0f_5 : Norm := ⟨"县级以上人民政府", "将残疾人事业所需经费列入财政预算，建立稳定的经费保障机制", .require⟩
theorem cases_effc2d126e0f_5 : Cases norm_effc2d126e0f_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当通过政府补贴、政府购买服务等形式，培育、扶持专门面向残疾人服务的社会组织。 -/
def norm_effc2d126e0f_6 : Norm := ⟨"各级人民政府", "通过政府补贴、政府购买服务等形式，培育、扶持专门面向残疾人服务的社会组织", .require⟩
theorem cases_effc2d126e0f_6 : Cases norm_effc2d126e0f_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当将残疾人服务业纳入政府公共服务体系建设规划。 -/
def norm_effc2d126e0f_7 : Norm := ⟨"各级人民政府", "将残疾人服务业纳入政府公共服务体系建设规划", .require⟩
theorem cases_effc2d126e0f_7 : Cases norm_effc2d126e0f_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当建立健全残疾预防体系，实行残疾报告和残疾人统计调查制度，以遗传、疾病、意外伤害等主要致残因素和高危人群为重点，开展以社区和家庭为基础的预防工作，控制和减少残疾发生。 -/
def norm_effc2d126e0f_12 : Norm := ⟨"各级人民政府", "建立健全残疾预防体系，实行残疾报告和残疾人统计调查制度，以遗传、疾病、意外伤害等主要致残因素和高危人群为重点，开展以社区和家庭为基础的预防工作，控制和减少残疾发生", .require⟩
theorem cases_effc2d126e0f_12 : Cases norm_effc2d126e0f_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府卫生健康部门应当推进婚前、孕前健康检查和产前筛查，加强出生缺陷监测，建立和完善残疾儿童的筛查、诊断和早期干预机制。 -/
def norm_effc2d126e0f_13 : Norm := ⟨"县级以上人民政府卫生健康部门", "推进婚前、孕前健康检查和产前筛查，加强出生缺陷监测，建立和完善残疾儿童的筛查、诊断和早期干预机制", .require⟩
theorem cases_effc2d126e0f_13 : Cases norm_effc2d126e0f_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府和有关部门应当将残疾人康复工作纳入基本医疗卫生制度、基本社会保障制度和基层医疗卫生服务内容，建立健全以社区康复为基础、专业康复机构为骨干、残疾人家庭为依托的残疾人康复服务体系。 -/
def norm_effc2d126e0f_14 : Norm := ⟨"各级人民政府和有关部门", "将残疾人康复工作纳入基本医疗卫生制度、基本社会保障制度和基层医疗卫生服务内容，建立健全以社区康复为基础、专业康复机构为骨干、残疾人家庭为依托的残疾人康复服务体系", .require⟩
theorem cases_effc2d126e0f_14 : Cases norm_effc2d126e0f_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级人民政府应当根据辖区人口数和当地残疾人康复任务，按照不低于省人民政府确定的标准安排日常康复经费。 -/
def norm_effc2d126e0f_15 : Norm := ⟨"各级人民政府", "根据辖区人口数和当地残疾人康复任务，按照不低于省人民政府确定的标准安排日常康复经费", .require⟩
theorem cases_effc2d126e0f_15 : Cases norm_effc2d126e0f_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　省医疗保障部门应当将白内障复明手术、功能性肢体残疾矫治、小儿脑瘫治疗、精神病治疗等医疗康复项目纳入基本医疗保险支付范围，按规定扩大基本医疗保险支付的残疾人医疗康复项目范围，按规定将基本的治疗性康复辅助器具纳入基本医疗保险支付范围。 -/
def norm_effc2d126e0f_18 : Norm := ⟨"省医疗保障部门", "将白内障复明手术、功能性肢体残疾矫治、小儿脑瘫治疗、精神病治疗等医疗康复项目纳入基本医疗保险支付范围，按规定扩大基本医疗保险支付的残疾人医疗康复项目范围，按规定将基本的治疗性康复辅助器具纳入基本医疗保险支付范围", .require⟩
theorem cases_effc2d126e0f_18 : Cases norm_effc2d126e0f_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当扶持残疾人辅助技术和辅助器具研发、生产和推广，促进相关产业发展。 -/
def norm_effc2d126e0f_21 : Norm := ⟨"县级以上人民政府", "扶持残疾人辅助技术和辅助器具研发、生产和推广，促进相关产业发展", .require⟩
theorem cases_effc2d126e0f_21 : Cases norm_effc2d126e0f_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当将残疾人教育作为教育事业的组成部分，统一规划，组织实施，使残疾人教育事业与残疾人教育需求相适应。 -/
def norm_effc2d126e0f_22 : Norm := ⟨"各级人民政府", "将残疾人教育作为教育事业的组成部分，统一规划，组织实施，使残疾人教育事业与残疾人教育需求相适应", .require⟩
theorem cases_effc2d126e0f_22 : Cases norm_effc2d126e0f_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当将残疾人教育经费列为教育事业费的组成部分，随教育事业费的增加逐年递增。 -/
def norm_effc2d126e0f_23 : Norm := ⟨"各级人民政府", "将残疾人教育经费列为教育事业费的组成部分，随教育事业费的增加逐年递增", .require⟩
theorem cases_effc2d126e0f_23 : Cases norm_effc2d126e0f_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当根据实际需要发展残疾人职业教育，改善办学条件，扩大残疾人中等职业学校招生规模。 -/
def norm_effc2d126e0f_26 : Norm := ⟨"县级以上人民政府", "根据实际需要发展残疾人职业教育，改善办学条件，扩大残疾人中等职业学校招生规模", .require⟩
theorem cases_effc2d126e0f_26 : Cases norm_effc2d126e0f_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当全面普及各类残疾儿童、少年九年义务教育，免收杂费、书本费，补助寄宿生生活费。 -/
def norm_effc2d126e0f_27 : Norm := ⟨"各级人民政府", "全面普及各类残疾儿童、少年九年义务教育，免收杂费、书本费，补助寄宿生生活费", .require⟩
theorem cases_effc2d126e0f_27 : Cases norm_effc2d126e0f_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当建立残疾学生普通高中教育和中等职业技术教育免费制度，免收学杂费、书本费。 -/
def norm_effc2d126e0f_28 : Norm := ⟨"县级以上人民政府", "建立残疾学生普通高中教育和中等职业技术教育免费制度，免收学杂费、书本费", .require⟩
theorem cases_effc2d126e0f_28 : Cases norm_effc2d126e0f_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当按照国家和省的规定，保障特殊教育学校、特教班师资配备，为招收残疾学生的普通学校配备专兼职资源教师。 -/
def norm_effc2d126e0f_30 : Norm := ⟨"县级以上人民政府", "按照国家和省的规定，保障特殊教育学校、特教班师资配备，为招收残疾学生的普通学校配备专兼职资源教师", .require⟩
theorem cases_effc2d126e0f_30 : Cases norm_effc2d126e0f_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　各级人民政府应当举办或者鼓励社会举办集中安置残疾人就业的企业、盲人按摩机构、工疗或者农疗机构、辅助性就业工场或者农场等残疾人集中就业和生产劳动单位。 -/
def norm_effc2d126e0f_38 : Norm := ⟨"各级人民政府", "举办或者鼓励社会举办集中安置残疾人就业的企业、盲人按摩机构、工疗或者农疗机构、辅助性就业工场或者农场等残疾人集中就业和生产劳动单位", .require⟩
theorem cases_effc2d126e0f_38 : Cases norm_effc2d126e0f_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　各级人民政府应当做好农村残疾人劳动力转移工作，加强农村残疾人劳动力转移就业培训，提高农村残疾人劳动技能。 -/
def norm_effc2d126e0f_39 : Norm := ⟨"各级人民政府", "做好农村残疾人劳动力转移工作，加强农村残疾人劳动力转移就业培训，提高农村残疾人劳动技能", .require⟩
theorem cases_effc2d126e0f_39 : Cases norm_effc2d126e0f_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当将残疾人就业创业纳入当地就业困难人员就业创业补贴范围，给予职业介绍、职业培训（含鉴定）、岗位培训、创业培训、创业资助、社会保险等补贴，对用人单位招用残疾人，签订一年以上劳动合同并按照规定缴纳社会保险的，按照实际招用人数给予岗位补贴。 -/
def norm_effc2d126e0f_41 : Norm := ⟨"县级以上人民政府", "将残疾人就业创业纳入当地就业困难人员就业创业补贴范围，给予职业介绍、职业培训（含鉴定）、岗位培训、创业培训、创业资助、社会保险等补贴，对用人单位招用残疾人，签订一年以上劳动合同并按照规定缴纳社会保险的，按照实际招用人数给予岗位补贴", .require⟩
theorem cases_effc2d126e0f_41 : Cases norm_effc2d126e0f_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　各级人民政府和有关部门应当有计划地建设残疾人文化、体育、娱乐设施，积极创造条件，丰富残疾人精神文化生活。 -/
def norm_effc2d126e0f_44 : Norm := ⟨"各级人民政府和有关部门", "有计划地建设残疾人文化、体育、娱乐设施，积极创造条件，丰富残疾人精神文化生活", .require⟩
theorem cases_effc2d126e0f_44 : Cases norm_effc2d126e0f_44 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府应当对低保家庭残疾人等困难残疾人给予生活补贴，对重度残疾人和非重度智力、精神残疾人给予护理补贴。 -/
def norm_effc2d126e0f_50 : Norm := ⟨"县级以上人民政府", "对低保家庭残疾人等困难残疾人给予生活补贴，对重度残疾人和非重度智力、精神残疾人给予护理补贴", .require⟩
theorem cases_effc2d126e0f_50 : Cases norm_effc2d126e0f_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　各级人民政府应当对符合条件的困难残疾人、重度精神残疾人给予医疗救助。 -/
def norm_effc2d126e0f_52 : Norm := ⟨"各级人民政府", "对符合条件的困难残疾人、重度精神残疾人给予医疗救助", .require⟩
theorem cases_effc2d126e0f_52 : Cases norm_effc2d126e0f_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　各级人民政府应当按照社会救助有关规定，对本行政区域范围内生活无着的流浪乞讨及走失残疾人给予救助。 -/
def norm_effc2d126e0f_53 : Norm := ⟨"各级人民政府", "按照社会救助有关规定，对本行政区域范围内生活无着的流浪乞讨及走失残疾人给予救助", .require⟩
theorem cases_effc2d126e0f_53 : Cases norm_effc2d126e0f_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　县级以上人民政府应当建立健全以家庭为基础、社区为依托、机构为支撑的残疾人托养服务体系，对生活不能自理的残疾人实施集中托养或者日间照料。 -/
def norm_effc2d126e0f_54 : Norm := ⟨"县级以上人民政府", "建立健全以家庭为基础、社区为依托、机构为支撑的残疾人托养服务体系，对生活不能自理的残疾人实施集中托养或者日间照料", .require⟩
theorem cases_effc2d126e0f_54 : Cases norm_effc2d126e0f_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　各级人民政府应当按照国家规定，采取分类补助等措施，对无力自筹资金实施危房改造的农村残疾人家庭给予倾斜照顾。 -/
def norm_effc2d126e0f_57 : Norm := ⟨"各级人民政府", "按照国家规定，采取分类补助等措施，对无力自筹资金实施危房改造的农村残疾人家庭给予倾斜照顾", .require⟩
theorem cases_effc2d126e0f_57 : Cases norm_effc2d126e0f_57 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　县级以上人民政府应当建立残疾人法律救助体系，做好残疾人法律服务、法律援助、司法救助等方面的工作，协调有关部门依法查处侵害残疾人合法权益的行为。 -/
def norm_effc2d126e0f_60 : Norm := ⟨"县级以上人民政府", "建立残疾人法律救助体系，做好残疾人法律服务、法律援助、司法救助等方面的工作，协调有关部门依法查处侵害残疾人合法权益的行为", .require⟩
theorem cases_effc2d126e0f_60 : Cases norm_effc2d126e0f_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　各级人民政府应当对无障碍环境建设进行统筹规划，逐步完善无障碍设施。 -/
def norm_effc2d126e0f_61 : Norm := ⟨"各级人民政府", "对无障碍环境建设进行统筹规划，逐步完善无障碍设施", .require⟩
theorem cases_effc2d126e0f_61 : Cases norm_effc2d126e0f_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　任何组织和个人不得损毁、擅自侵占无障碍设施，或者擅自改变无障碍设施的用途。 -/
def norm_effc2d126e0f_66 : Norm := ⟨"任何组织和个人", "损毁、擅自侵占无障碍设施，或者擅自改变无障碍设施的用途", .forbid⟩
theorem cases_effc2d126e0f_66 : Cases norm_effc2d126e0f_66 .opposed .aligned := prohibition _ _

/- 原文节选　第六十七条　各级人民政府应当推进住宅、社区的无障碍设施建设和改造。 -/
def norm_effc2d126e0f_67 : Norm := ⟨"各级人民政府", "推进住宅、社区的无障碍设施建设和改造", .require⟩
theorem cases_effc2d126e0f_67 : Cases norm_effc2d126e0f_67 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　县级以上人民政府应当将无障碍信息交流建设纳入信息化建设规划，为残疾人信息交流无障碍创造条件。 -/
def norm_effc2d126e0f_68 : Norm := ⟨"县级以上人民政府", "将无障碍信息交流建设纳入信息化建设规划，为残疾人信息交流无障碍创造条件", .require⟩
theorem cases_effc2d126e0f_68 : Cases norm_effc2d126e0f_68 .aligned .opposed := obligation _ _

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
-/
/- 原文节选　第四条　县级以上人民政府应当将水资源开发、利用、节约、保护、管理和防治水害工作纳入本级政府国民经济和社会发展规划，保障资金投入，加强水利基础设施建设。 -/
def norm_f60d1610963a_4 : Norm := ⟨"县级以上人民政府", "将水资源开发、利用、节约、保护、管理和防治水害工作纳入本级政府国民经济和社会发展规划，保障资金投入，加强水利基础设施建设", .require⟩
theorem cases_f60d1610963a_4 : Cases norm_f60d1610963a_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当建立用水总量控制制度、用水效率控制制度、水功能区限制纳污制度和责任考核制度。 -/
def norm_f60d1610963a_5 : Norm := ⟨"县级以上人民政府", "建立用水总量控制制度、用水效率控制制度、水功能区限制纳污制度和责任考核制度", .require⟩
theorem cases_f60d1610963a_5 : Cases norm_f60d1610963a_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当统筹规划、协调实施取水、供水、用水、排水、水环境治理和防洪排涝等涉水事务，实行城乡水资源统一管理。 -/
def norm_f60d1610963a_6 : Norm := ⟨"县级以上人民政府", "统筹规划、协调实施取水、供水、用水、排水、水环境治理和防洪排涝等涉水事务，实行城乡水资源统一管理", .require⟩
theorem cases_f60d1610963a_6 : Cases norm_f60d1610963a_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当推行节约用水措施，推广节约用水新技术、新工艺，发展节水型工业、农业和服务业。 -/
def norm_f60d1610963a_7 : Norm := ⟨"各级人民政府", "推行节约用水措施，推广节约用水新技术、新工艺，发展节水型工业、农业和服务业", .require⟩
theorem cases_f60d1610963a_7 : Cases norm_f60d1610963a_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当加强基本水情和水法制宣传教育，提高公民的水资源保护意识、节水意识和水患意识。 -/
def norm_f60d1610963a_8 : Norm := ⟨"各级人民政府", "加强基本水情和水法制宣传教育，提高公民的水资源保护意识、节水意识和水患意识", .require⟩
theorem cases_f60d1610963a_8 : Cases norm_f60d1610963a_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府水行政主管部门和省流域管理机构应当根据水量分配方案制定水量调度计划并组织实施。 -/
def norm_f60d1610963a_20 : Norm := ⟨"县级以上人民政府水行政主管部门和省流域管理机构", "根据水量分配方案制定水量调度计划并组织实施", .require⟩
theorem cases_f60d1610963a_20 : Cases norm_f60d1610963a_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府水行政主管部门应当配合国土资源等部门，根据矿泉水、地热水储藏情况确定矿泉水、地热水的开采区域。 -/
def norm_f60d1610963a_27 : Norm := ⟨"县级以上人民政府水行政主管部门", "配合国土资源等部门，根据矿泉水、地热水储藏情况确定矿泉水、地热水的开采区域", .require⟩
theorem cases_f60d1610963a_27 : Cases norm_f60d1610963a_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　取水单位和个人应当在取水点安装符合国家技术标准的取水计量设施，按规定进行定期检验，保证其正常运行。 -/
def norm_f60d1610963a_29 : Norm := ⟨"取水单位和个人", "在取水点安装符合国家技术标准的取水计量设施，按规定进行定期检验，保证其正常运行", .require⟩
theorem cases_f60d1610963a_29 : Cases norm_f60d1610963a_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府水行政主管部门应当加强水资源用途管理，保障水资源使用单位和个人的合法权益。 -/
def norm_f60d1610963a_30 : Norm := ⟨"县级以上人民政府水行政主管部门", "加强水资源用途管理，保障水资源使用单位和个人的合法权益", .require⟩
theorem cases_f60d1610963a_30 : Cases norm_f60d1610963a_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　取水单位和个人应当依法缴纳水资源费。 -/
def norm_f60d1610963a_31 : Norm := ⟨"取水单位和个人", "依法缴纳水资源费", .require⟩
theorem cases_f60d1610963a_31 : Cases norm_f60d1610963a_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　取水单位和个人应当按照经批准的取水计划取水。 -/
def norm_f60d1610963a_32 : Norm := ⟨"取水单位和个人", "按照经批准的取水计划取水", .require⟩
theorem cases_f60d1610963a_32 : Cases norm_f60d1610963a_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当开展生态脆弱河流和地区的水生态修复工作，加快污染严重的江河湖泊水环境治理，加强重要生态保护区、水源林保护区、水源涵养区、江河源头区、水生野生动物自然保护区、水产种质资源保护区和湿地的保护，维护河道、湖泊、水库的生态环境。 -/
def norm_f60d1610963a_33 : Norm := ⟨"县级以上人民政府", "开展生态脆弱河流和地区的水生态修复工作，加快污染严重的江河湖泊水环境治理，加强重要生态保护区、水源林保护区、水源涵养区、江河源头区、水生野生动物自然保护区、水产种质资源保护区和湿地的保护，维护河道、湖泊、水库的生态环境", .require⟩
theorem cases_f60d1610963a_33 : Cases norm_f60d1610963a_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　省人民政府水行政主管部门应当会同省环境保护等部门，按照流域综合规划、水资源保护规划和经济社会发展要求，拟定跨地级以上市行政区域江河和主要湖泊、水库及全省地下水的水功能区划，报省人民政府批准。 -/
def norm_f60d1610963a_34 : Norm := ⟨"省人民政府水行政主管部门", "会同省环境保护等部门，按照流域综合规划、水资源保护规划和经济社会发展要求，拟定跨地级以上市行政区域江河和主要湖泊、水库及全省地下水的水功能区划，报省人民政府批准", .require⟩
theorem cases_f60d1610963a_34 : Cases norm_f60d1610963a_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府水行政主管部门应当加强对用水单位用水情况的监督管理，建立重点用水单位监控名录，并将监控情况向社会公开。 -/
def norm_f60d1610963a_46 : Norm := ⟨"县级以上人民政府水行政主管部门", "加强对用水单位用水情况的监督管理，建立重点用水单位监控名录，并将监控情况向社会公开", .require⟩
theorem cases_f60d1610963a_46 : Cases norm_f60d1610963a_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　用水单位应当根据国家相关规定和技术标准，对用水情况进行水平衡测试，改进用水工艺或者方法，提高水的重复利用率和再生水利用率。 -/
def norm_f60d1610963a_48 : Norm := ⟨"用水单位", "根据国家相关规定和技术标准，对用水情况进行水平衡测试，改进用水工艺或者方法，提高水的重复利用率和再生水利用率", .require⟩
theorem cases_f60d1610963a_48 : Cases norm_f60d1610963a_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上人民政府应当支持节水设施技术改造和节水产品的研发、示范和推广，支持雨水、海水、微咸水、再生水等非常规水源利用工程建设。 -/
def norm_f60d1610963a_49 : Norm := ⟨"县级以上人民政府", "支持节水设施技术改造和节水产品的研发、示范和推广，支持雨水、海水、微咸水、再生水等非常规水源利用工程建设", .require⟩
theorem cases_f60d1610963a_49 : Cases norm_f60d1610963a_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府应当将水资源开发、利用、节约和保护的主要指标纳入本级人民政府经济社会发展综合评价体系。 -/
def norm_f60d1610963a_50 : Norm := ⟨"县级以上人民政府", "将水资源开发、利用、节约和保护的主要指标纳入本级人民政府经济社会发展综合评价体系", .require⟩
theorem cases_f60d1610963a_50 : Cases norm_f60d1610963a_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　上一级人民政府应当对下一级人民政府用水总量、用水效率和水功能区限制纳污等水资源管理工作情况进行考核，并将考核结果纳入被考核人民政府主要负责人综合考核评价内容。 -/
def norm_f60d1610963a_51 : Norm := ⟨"上一级人民政府", "对下一级人民政府用水总量、用水效率和水功能区限制纳污等水资源管理工作情况进行考核，并将考核结果纳入被考核人民政府主要负责人综合考核评价内容", .require⟩
theorem cases_f60d1610963a_51 : Cases norm_f60d1610963a_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上人民政府水行政主管部门应当建立监督检查制度，对其决定的行政许可事项的实施情况依法进行监督检查。 -/
def norm_f60d1610963a_52 : Norm := ⟨"县级以上人民政府水行政主管部门", "建立监督检查制度，对其决定的行政许可事项的实施情况依法进行监督检查", .require⟩
theorem cases_f60d1610963a_52 : Cases norm_f60d1610963a_52 .aligned .opposed := obligation _ _

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
-/
/- 原文节选　第十六条　各级人民政府应当组织有关部门加强城乡公共消防设施的建设、维护和管理，保障其正常使用。 -/
def norm_376e2d9f083a_16 : Norm := ⟨"各级人民政府", "组织有关部门加强城乡公共消防设施的建设、维护和管理，保障其正常使用", .require⟩
theorem cases_376e2d9f083a_16 : Cases norm_376e2d9f083a_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　提供消防技术服务的单位和执业人员应当依照法律、行政法规、国家标准、行业标准和执业准则提供消防技术服务，并接受消防救援机构、住房城乡建设、市场监督管理及其他有关部门的监督管理。 -/
def norm_376e2d9f083a_20 : Norm := ⟨"提供消防技术服务的单位和执业人员", "依照法律、行政法规、国家标准、行业标准和执业准则提供消防技术服务，并接受消防救援机构、住房城乡建设、市场监督管理及其他有关部门的监督管理", .require⟩
theorem cases_376e2d9f083a_20 : Cases norm_376e2d9f083a_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府应当统筹规划、合理布局、因地制宜配套建立多种形式的消防组织。 -/
def norm_376e2d9f083a_26 : Norm := ⟨"各级人民政府", "统筹规划、合理布局、因地制宜配套建立多种形式的消防组织", .require⟩
theorem cases_376e2d9f083a_26 : Cases norm_376e2d9f083a_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当按照有关规定加强乡镇、街道专职消防队建设，推动形成覆盖城乡、就近救援的消防救援力量布局。 -/
def norm_376e2d9f083a_27 : Norm := ⟨"各级人民政府", "按照有关规定加强乡镇、街道专职消防队建设，推动形成覆盖城乡、就近救援的消防救援力量布局", .require⟩
theorem cases_376e2d9f083a_27 : Cases norm_376e2d9f083a_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　专职消防队的组建单位应当按照规定为专职消防队员办理基本养老、基本医疗、工伤、失业、生育等社会保险，并为其购买必要的商业保险。 -/
def norm_376e2d9f083a_28 : Norm := ⟨"专职消防队的组建单位", "按照规定为专职消防队员办理基本养老、基本医疗、工伤、失业、生育等社会保险，并为其购买必要的商业保险", .require⟩
theorem cases_376e2d9f083a_28 : Cases norm_376e2d9f083a_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当健全消防工作考核评价体系，明确消防工作目标责任，加强对下级人民政府和本级人民政府有关部门履行消防工作职责情况的监督检查。 -/
def norm_376e2d9f083a_36 : Norm := ⟨"县级以上人民政府", "健全消防工作考核评价体系，明确消防工作目标责任，加强对下级人民政府和本级人民政府有关部门履行消防工作职责情况的监督检查", .require⟩
theorem cases_376e2d9f083a_36 : Cases norm_376e2d9f083a_36 .aligned .opposed := obligation _ _

/- 《广东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841f0210173
-/
/- 原文节选　第三条　县级以上人民政府必须加强对所管辖矿山的安全工作的领导，督促有关部门和企业执行矿山安全的法律、法规，及时研究处理安全生产中出现的重大问题。 -/
def norm_0450a1482a92_3 : Norm := ⟨"县级以上人民政府", "加强对所管辖矿山的安全工作的领导，督促有关部门和企业执行矿山安全的法律、法规，及时研究处理安全生产中出现的重大问题", .require⟩
theorem cases_0450a1482a92_3 : Cases norm_0450a1482a92_3 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　矿山企业必须从矿产品销售额中提取安全技术措施专项经费（以下简称安措费）。 -/
def norm_0450a1482a92_14 : Norm := ⟨"矿山企业", "从矿产品销售额中提取安全技术措施专项经费（以下简称安措费）", .require⟩
theorem cases_0450a1482a92_14 : Cases norm_0450a1482a92_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　小型矿山企业应当交纳安全风险基金。 -/
def norm_0450a1482a92_20 : Norm := ⟨"小型矿山企业", "交纳安全风险基金", .require⟩
theorem cases_0450a1482a92_20 : Cases norm_0450a1482a92_20 .aligned .opposed := obligation _ _

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
-/
/- 原文节选　第五条　各级人民政府应当有计划地发展计量事业，支持计量科学技术研究，推广先进的计量科学技术和计量管理方法，引导企事业单位建立健全计量保证体系和能源计量管理体系。 -/
def norm_ee598fe0c04e_5 : Norm := ⟨"各级人民政府", "有计划地发展计量事业，支持计量科学技术研究，推广先进的计量科学技术和计量管理方法，引导企事业单位建立健全计量保证体系和能源计量管理体系", .require⟩
theorem cases_ee598fe0c04e_5 : Cases norm_ee598fe0c04e_5 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　计量行政主管部门应当引导计量技术机构提高节能服务水平，指导有能力的技术机构帮助用能单位开展能源计量管理体系认证工作。 -/
def norm_ee598fe0c04e_39 : Norm := ⟨"计量行政主管部门", "引导计量技术机构提高节能服务水平，指导有能力的技术机构帮助用能单位开展能源计量管理体系认证工作", .require⟩
theorem cases_ee598fe0c04e_39 : Cases norm_ee598fe0c04e_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　计量行政主管部门应当加强计量监督管理，依法实施行政许可，及时查处计量违法行为，并组织对计量器具质量、定量包装商品净含量和用户、消费者反映的其他突出问题实施重点检查。 -/
def norm_ee598fe0c04e_40 : Norm := ⟨"计量行政主管部门", "加强计量监督管理，依法实施行政许可，及时查处计量违法行为，并组织对计量器具质量、定量包装商品净含量和用户、消费者反映的其他突出问题实施重点检查", .require⟩
theorem cases_ee598fe0c04e_40 : Cases norm_ee598fe0c04e_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　计量行政主管部门及其工作人员应当对举报人、投诉人的情况以及在实施计量监督检查、查处计量违法行为过程中获知的商业秘密、技术秘密和个人隐私，予以保密。 -/
def norm_ee598fe0c04e_49 : Norm := ⟨"计量行政主管部门及其工作人员", "对举报人、投诉人的情况以及在实施计量监督检查、查处计量违法行为过程中获知的商业秘密、技术秘密和个人隐私，予以保密", .require⟩
theorem cases_ee598fe0c04e_49 : Cases norm_ee598fe0c04e_49 .aligned .opposed := obligation _ _

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
-/
/- 原文节选　第六条　各级人民政府及其部门应当收集、听取社会各界对规划纲要的实施工作提出的意见和建议，并在实施规划纲要过程中予以考虑。 -/
def norm_7ac62ae1d96d_6 : Norm := ⟨"各级人民政府及其部门", "收集、听取社会各界对规划纲要的实施工作提出的意见和建议，并在实施规划纲要过程中予以考虑", .require⟩
theorem cases_7ac62ae1d96d_6 : Cases norm_7ac62ae1d96d_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民政府应当制订省实施规划纲要的年度工作计划。 -/
def norm_7ac62ae1d96d_9 : Norm := ⟨"省人民政府", "制订省实施规划纲要的年度工作计划", .require⟩
theorem cases_7ac62ae1d96d_9 : Cases norm_7ac62ae1d96d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省人民政府应当建立健全实施规划纲要的工作机制，协调解决实施规划纲要中的重大问题和跨部门、跨地区的重大事项。 -/
def norm_7ac62ae1d96d_12 : Norm := ⟨"省人民政府", "建立健全实施规划纲要的工作机制，协调解决实施规划纲要中的重大问题和跨部门、跨地区的重大事项", .require⟩
theorem cases_7ac62ae1d96d_12 : Cases norm_7ac62ae1d96d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　珠江三角洲地区地级以上市人民政府应当通过协作会议等形式，对涉及区域协作发展的重要事项进行沟通、协商，取得一致意见后作出决定或者签订合作协议，并严格执行。 -/
def norm_7ac62ae1d96d_13 : Norm := ⟨"珠江三角洲地区地级以上市人民政府", "通过协作会议等形式，对涉及区域协作发展的重要事项进行沟通、协商，取得一致意见后作出决定或者签订合作协议，并严格执行", .require⟩
theorem cases_7ac62ae1d96d_13 : Cases norm_7ac62ae1d96d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省人民政府应当根据经济社会发展需要，加强与香港、澳门特别行政区政府的沟通、协调，推动重大基础设施建设、产业发展、环境保护、共建优质生活圈、区域合作规划等方面的合作。 -/
def norm_7ac62ae1d96d_15 : Norm := ⟨"省人民政府", "根据经济社会发展需要，加强与香港、澳门特别行政区政府的沟通、协调，推动重大基础设施建设、产业发展、环境保护、共建优质生活圈、区域合作规划等方面的合作", .require⟩
theorem cases_7ac62ae1d96d_15 : Cases norm_7ac62ae1d96d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　省人民政府应当制定并组织实施珠江三角洲地区基础设施建设、产业布局、城乡规划、环境保护、基本公共服务等一体化的发展规划。 -/
def norm_7ac62ae1d96d_17 : Norm := ⟨"省人民政府", "制定并组织实施珠江三角洲地区基础设施建设、产业布局、城乡规划、环境保护、基本公共服务等一体化的发展规划", .require⟩
theorem cases_7ac62ae1d96d_17 : Cases norm_7ac62ae1d96d_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　省人民政府应当统筹跨行政区域的产业发展规划，明确区域内产业发展定位、发展重点和空间布局，完善有关政策措施，在珠江三角洲地区重大产业项目布局和共建共享方面建立协调机制，支持珠江三角洲地区和珠江三角洲以外的地区的产业和劳动力转移。 -/
def norm_7ac62ae1d96d_18 : Norm := ⟨"省人民政府", "统筹跨行政区域的产业发展规划，明确区域内产业发展定位、发展重点和空间布局，完善有关政策措施，在珠江三角洲地区重大产业项目布局和共建共享方面建立协调机制，支持珠江三角洲地区和珠江三角洲以外的地区的产业和劳动力转移", .require⟩
theorem cases_7ac62ae1d96d_18 : Cases norm_7ac62ae1d96d_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　省人民政府应当统筹规划交通、能源、水资源、信息基础网络等基础设施建设，在珠江三角洲地区项目规划、选址、建设进度、技术标准等方面建立协调机制，促进珠江三角洲地区基础设施建设一体化。 -/
def norm_7ac62ae1d96d_19 : Norm := ⟨"省人民政府", "统筹规划交通、能源、水资源、信息基础网络等基础设施建设，在珠江三角洲地区项目规划、选址、建设进度、技术标准等方面建立协调机制，促进珠江三角洲地区基础设施建设一体化", .require⟩
theorem cases_7ac62ae1d96d_19 : Cases norm_7ac62ae1d96d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省人民政府应当统筹珠江三角洲地区城市、各类园区、开发区、合作区的布局、规模和规划建设标准，加强对区域绿地、绿道和重点发展地区的强制性监督控制，促进珠江三角洲地区城镇空间布局协调，城乡一体化发展。 -/
def norm_7ac62ae1d96d_20 : Norm := ⟨"省人民政府", "统筹珠江三角洲地区城市、各类园区、开发区、合作区的布局、规模和规划建设标准，加强对区域绿地、绿道和重点发展地区的强制性监督控制，促进珠江三角洲地区城镇空间布局协调，城乡一体化发展", .require⟩
theorem cases_7ac62ae1d96d_20 : Cases norm_7ac62ae1d96d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省人民政府应当确定珠江三角洲地区基本公共服务一体化的范围，逐步建立珠江三角洲地区基本公共服务一体化的财政投入及其保障机制。 -/
def norm_7ac62ae1d96d_21 : Norm := ⟨"省人民政府", "确定珠江三角洲地区基本公共服务一体化的范围，逐步建立珠江三角洲地区基本公共服务一体化的财政投入及其保障机制", .require⟩
theorem cases_7ac62ae1d96d_21 : Cases norm_7ac62ae1d96d_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　省人民政府应当统筹规划建设珠江三角洲地区环境保护基础设施。 -/
def norm_7ac62ae1d96d_22 : Norm := ⟨"省人民政府", "统筹规划建设珠江三角洲地区环境保护基础设施", .require⟩
theorem cases_7ac62ae1d96d_22 : Cases norm_7ac62ae1d96d_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　地方性法规和政府规章的制定机关应当根据实施规划纲要的需要，适时制定、修改或者废止有关地方性法规和政府规章。 -/
def norm_7ac62ae1d96d_26 : Norm := ⟨"地方性法规和政府规章的制定机关", "根据实施规划纲要的需要，适时制定、修改或者废止有关地方性法规和政府规章", .require⟩
theorem cases_7ac62ae1d96d_26 : Cases norm_7ac62ae1d96d_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　省人民政府应当建立健全科学合理的评估考核制度，对珠江三角洲地区地级以上市人民政府和省人民政府各部门实施规划纲要的情况进行评估考核。 -/
def norm_7ac62ae1d96d_30 : Norm := ⟨"省人民政府", "建立健全科学合理的评估考核制度，对珠江三角洲地区地级以上市人民政府和省人民政府各部门实施规划纲要的情况进行评估考核", .require⟩
theorem cases_7ac62ae1d96d_30 : Cases norm_7ac62ae1d96d_30 .aligned .opposed := obligation _ _

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
-/
/- 原文节选　第三十二条　省人民政府科学技术主管部门应当制定实验动物生产、使用的年度监督计划，定期对实验动物生产、使用情况进行监督检查，组织开展监督工作。 -/
def norm_ffc39548f648_32 : Norm := ⟨"省人民政府科学技术主管部门", "制定实验动物生产、使用的年度监督计划，定期对实验动物生产、使用情况进行监督检查，组织开展监督工作", .require⟩
theorem cases_ffc39548f648_32 : Cases norm_ffc39548f648_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　省实验动物监测机构应当汇总其对实验动物和动物实验质量的检测结果，上报省人民政府科学技术主管部门，由省人民政府科学技术主管部门向社会公布检测结果。 -/
def norm_ffc39548f648_39 : Norm := ⟨"省实验动物监测机构", "汇总其对实验动物和动物实验质量的检测结果，上报省人民政府科学技术主管部门，由省人民政府科学技术主管部门向社会公布检测结果", .require⟩
theorem cases_ffc39548f648_39 : Cases norm_ffc39548f648_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　省人民政府科学技术主管部门应当建立从事实验动物生产、使用的单位和个人的信用制度，并通过媒体、网络等形式依法公布实验动物生产、使用、管理等方面的相关信息。 -/
def norm_ffc39548f648_41 : Norm := ⟨"省人民政府科学技术主管部门", "建立从事实验动物生产、使用的单位和个人的信用制度，并通过媒体、网络等形式依法公布实验动物生产、使用、管理等方面的相关信息", .require⟩
theorem cases_ffc39548f648_41 : Cases norm_ffc39548f648_41 .aligned .opposed := obligation _ _

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
-/
/- 原文节选　第五条　县级以上人民政府应当将家庭教育工作纳入国民经济和社会发展规划，组织推进覆盖城乡的家庭教育指导服务体系建设，将家庭教育指导服务纳入城乡公共服务体系和政府购买服务目录，将家庭教育工作所需经费列入本级财政预算。 -/
def norm_b7f049e921a7_5 : Norm := ⟨"县级以上人民政府", "将家庭教育工作纳入国民经济和社会发展规划，组织推进覆盖城乡的家庭教育指导服务体系建设，将家庭教育指导服务纳入城乡公共服务体系和政府购买服务目录，将家庭教育工作所需经费列入本级财政预算", .require⟩
theorem cases_b7f049e921a7_5 : Cases norm_b7f049e921a7_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当指导家庭教育工作，建立健全家庭学校社会协同育人机制、家庭教育工作联动机制。 -/
def norm_b7f049e921a7_6 : Norm := ⟨"各级人民政府", "指导家庭教育工作，建立健全家庭学校社会协同育人机制、家庭教育工作联动机制", .require⟩
theorem cases_b7f049e921a7_6 : Cases norm_b7f049e921a7_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府及有关部门应当加强家庭教育的宣传和引导，结合家庭教育宣传周等组织开展多种形式的家庭教育宣传活动。 -/
def norm_b7f049e921a7_10 : Norm := ⟨"县级以上人民政府及有关部门", "加强家庭教育的宣传和引导，结合家庭教育宣传周等组织开展多种形式的家庭教育宣传活动", .require⟩
theorem cases_b7f049e921a7_10 : Cases norm_b7f049e921a7_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省人民政府应当组织教育行政、民政、卫生健康等部门以及妇女联合会、共产主义青年团，统筹建设家庭教育信息化共享服务平台，通过开设公益性网上家长学校、集成免费的网络课程等家庭教育资源、开通便民服务热线等方式提供线上家庭教育指导服务，促进优质家庭教育资源共建共享和推广应用。 -/
def norm_b7f049e921a7_20 : Norm := ⟨"省人民政府", "组织教育行政、民政、卫生健康等部门以及妇女联合会、共产主义青年团，统筹建设家庭教育信息化共享服务平台，通过开设公益性网上家长学校、集成免费的网络课程等家庭教育资源、开通便民服务热线等方式提供线上家庭教育指导服务，促进优质家庭教育资源共建共享和推广应用", .require⟩
theorem cases_b7f049e921a7_20 : Cases norm_b7f049e921a7_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　婚姻登记机构应当通过举办结婚登记颁证仪式、开展婚姻家庭辅导、播放宣传教育片等形式，向办理婚姻登记的当事人宣传优生优育等知识，倡导正确的婚姻家庭理念，强化婚姻家庭责任和义务。 -/
def norm_b7f049e921a7_29 : Norm := ⟨"婚姻登记机构", "通过举办结婚登记颁证仪式、开展婚姻家庭辅导、播放宣传教育片等形式，向办理婚姻登记的当事人宣传优生优育等知识，倡导正确的婚姻家庭理念，强化婚姻家庭责任和义务", .require⟩
theorem cases_b7f049e921a7_29 : Cases norm_b7f049e921a7_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　家庭教育服务机构应当制定家庭教育服务规范，配备具有教育学、心理学、社会学等专业知识或者相关工作经验的从业人员，提升其业务素质和能力，依法为未成年人的父母或者其他监护人提供家庭教育指导服务。 -/
def norm_b7f049e921a7_33 : Norm := ⟨"家庭教育服务机构", "制定家庭教育服务规范，配备具有教育学、心理学、社会学等专业知识或者相关工作经验的从业人员，提升其业务素质和能力，依法为未成年人的父母或者其他监护人提供家庭教育指导服务", .require⟩
theorem cases_b7f049e921a7_33 : Cases norm_b7f049e921a7_33 .aligned .opposed := obligation _ _

/- 《广东省封山育林条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2239fc9702aa
-/
/- 原文节选　第六条　县级以上人民政府应当把封山育林所需资金列入财政预算，实行专户管理，用于人工辅助育林、护林设施设置以及封山育林区的管护等。 -/
def norm_5507fd7bc510_6 : Norm := ⟨"县级以上人民政府", "把封山育林所需资金列入财政预算，实行专户管理，用于人工辅助育林、护林设施设置以及封山育林区的管护等", .require⟩
theorem cases_5507fd7bc510_6 : Cases norm_5507fd7bc510_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府及其有关行政主管部门应当加强封山育林法律法规和封山育林技术规程的宣传教育。 -/
def norm_5507fd7bc510_7 : Norm := ⟨"各级人民政府及其有关行政主管部门", "加强封山育林法律法规和封山育林技术规程的宣传教育", .require⟩
theorem cases_5507fd7bc510_7 : Cases norm_5507fd7bc510_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当根据本行政区域的林业长远规划，制定封山育林规划。 -/
def norm_5507fd7bc510_8 : Norm := ⟨"县级以上人民政府", "根据本行政区域的林业长远规划，制定封山育林规划", .require⟩
theorem cases_5507fd7bc510_8 : Cases norm_5507fd7bc510_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当将其批准的封山育林年度计划的具体范围、方式和年限等予以公告，并在封山育林范围周界明显处设立标牌。 -/
def norm_5507fd7bc510_12 : Norm := ⟨"县级以上人民政府", "将其批准的封山育林年度计划的具体范围、方式和年限等予以公告，并在封山育林范围周界明显处设立标牌", .require⟩
theorem cases_5507fd7bc510_12 : Cases norm_5507fd7bc510_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上林业行政主管部门应当加强对封山育林的技术指导和服务，推广先进技术，引进优良树种，缩短封育周期，提高封山育林效果。 -/
def norm_5507fd7bc510_16 : Norm := ⟨"县级以上林业行政主管部门", "加强对封山育林的技术指导和服务，推广先进技术，引进优良树种，缩短封育周期，提高封山育林效果", .require⟩
theorem cases_5507fd7bc510_16 : Cases norm_5507fd7bc510_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当组织林业等有关部门建立护林队伍，配备护林员及必要的护林设施。 -/
def norm_5507fd7bc510_18 : Norm := ⟨"县级以上人民政府", "组织林业等有关部门建立护林队伍，配备护林员及必要的护林设施", .require⟩
theorem cases_5507fd7bc510_18 : Cases norm_5507fd7bc510_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当加强封山育林区林业有害生物防治工作。 -/
def norm_5507fd7bc510_19 : Norm := ⟨"各级人民政府", "加强封山育林区林业有害生物防治工作", .require⟩
theorem cases_5507fd7bc510_19 : Cases norm_5507fd7bc510_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府应当组织划定森林防火责任区，确定森林防火责任单位，落实森林防火责任制度，建立健全森林火灾预警机制，做好森林火灾预防工作。 -/
def norm_5507fd7bc510_20 : Norm := ⟨"各级人民政府", "组织划定森林防火责任区，确定森林防火责任单位，落实森林防火责任制度，建立健全森林火灾预警机制，做好森林火灾预防工作", .require⟩
theorem cases_5507fd7bc510_20 : Cases norm_5507fd7bc510_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当制定优惠政策和扶持措施，鼓励、引导封山育林地区调整和优化农业结构，发展农业产业化经营，加强农民劳动技能培训，拓宽农民增收渠道。 -/
def norm_5507fd7bc510_22 : Norm := ⟨"县级以上人民政府", "制定优惠政策和扶持措施，鼓励、引导封山育林地区调整和优化农业结构，发展农业产业化经营，加强农民劳动技能培训，拓宽农民增收渠道", .require⟩
theorem cases_5507fd7bc510_22 : Cases norm_5507fd7bc510_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当组织营造薪炭林，推广沼气、太阳能、风能等清洁能源技术，发展小水电，扶持解决封山育林区农民生活能源问题。 -/
def norm_5507fd7bc510_23 : Norm := ⟨"各级人民政府", "组织营造薪炭林，推广沼气、太阳能、风能等清洁能源技术，发展小水电，扶持解决封山育林区农民生活能源问题", .require⟩
theorem cases_5507fd7bc510_23 : Cases norm_5507fd7bc510_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当对封山育林年度计划实施情况进行检查，并定期对封山育林效果进行评估。 -/
def norm_5507fd7bc510_25 : Norm := ⟨"县级以上人民政府", "对封山育林年度计划实施情况进行检查，并定期对封山育林效果进行评估", .require⟩
theorem cases_5507fd7bc510_25 : Cases norm_5507fd7bc510_25 .aligned .opposed := obligation _ _

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
-/
/- 原文节选　第六条　省人民政府应当制定岭南中药材保护规划，统筹岭南中药材种源、产地、种植、品牌等保护工作。 -/
def norm_9a527fc6e3f4_6 : Norm := ⟨"省人民政府", "制定岭南中药材保护规划，统筹岭南中药材种源、产地、种植、品牌等保护工作", .require⟩
theorem cases_9a527fc6e3f4_6 : Cases norm_9a527fc6e3f4_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省人民政府应当安排岭南中药材保护经费，制定保护经费管理办法，为岭南中药材保护提供经费保障。 -/
def norm_9a527fc6e3f4_7 : Norm := ⟨"省人民政府", "安排岭南中药材保护经费，制定保护经费管理办法，为岭南中药材保护提供经费保障", .require⟩
theorem cases_9a527fc6e3f4_7 : Cases norm_9a527fc6e3f4_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当加强岭南中药材保护的宣传教育，普及岭南中药材常识及相关法律法规知识。 -/
def norm_9a527fc6e3f4_9 : Norm := ⟨"各级人民政府", "加强岭南中药材保护的宣传教育，普及岭南中药材常识及相关法律法规知识", .require⟩
theorem cases_9a527fc6e3f4_9 : Cases norm_9a527fc6e3f4_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府商务主管部门应当会同药品监督管理部门制定和完善保护种类的商品规格等级标准，促进岭南中药材产品质量的提高。 -/
def norm_9a527fc6e3f4_11 : Norm := ⟨"省人民政府商务主管部门", "会同药品监督管理部门制定和完善保护种类的商品规格等级标准，促进岭南中药材产品质量的提高", .require⟩
theorem cases_9a527fc6e3f4_11 : Cases norm_9a527fc6e3f4_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府商务主管部门应当会同药品监督管理、中医药主管部门利用省中药材流通追溯体系公共平台，建立保护种类育种、种植、采收、加工、流通的全过程质量追溯制度。 -/
def norm_9a527fc6e3f4_12 : Norm := ⟨"县级以上人民政府商务主管部门", "会同药品监督管理、中医药主管部门利用省中药材流通追溯体系公共平台，建立保护种类育种、种植、采收、加工、流通的全过程质量追溯制度", .require⟩
theorem cases_9a527fc6e3f4_12 : Cases norm_9a527fc6e3f4_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省人民政府中医药主管部门应当会同有关部门依托中药资源动态监测体系，发挥企业和科研机构的作用提供中药原料质量监测技术服务，根据需要建立监测站，开展中药资源信息收集、整理与动态监测，及时提供预警信息。 -/
def norm_9a527fc6e3f4_14 : Norm := ⟨"省人民政府中医药主管部门", "会同有关部门依托中药资源动态监测体系，发挥企业和科研机构的作用提供中药原料质量监测技术服务，根据需要建立监测站，开展中药资源信息收集、整理与动态监测，及时提供预警信息", .require⟩
theorem cases_9a527fc6e3f4_14 : Cases norm_9a527fc6e3f4_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府中医药主管部门应当会同科技、农业农村或者林业等有关部门促进岭南中药材传统生产技术的继承创新，推动岭南中药材生产技术创新和成果转化。 -/
def norm_9a527fc6e3f4_15 : Norm := ⟨"县级以上人民政府中医药主管部门", "会同科技、农业农村或者林业等有关部门促进岭南中药材传统生产技术的继承创新，推动岭南中药材生产技术创新和成果转化", .require⟩
theorem cases_9a527fc6e3f4_15 : Cases norm_9a527fc6e3f4_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当根据岭南中药材良种繁育基地、优质岭南中药材生产基地、岭南中药材种植以及品牌等保护需要，依法给予政策扶持和财政补贴。 -/
def norm_9a527fc6e3f4_17 : Norm := ⟨"县级以上人民政府", "根据岭南中药材良种繁育基地、优质岭南中药材生产基地、岭南中药材种植以及品牌等保护需要，依法给予政策扶持和财政补贴", .require⟩
theorem cases_9a527fc6e3f4_17 : Cases norm_9a527fc6e3f4_17 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当鼓励保险机构开发岭南中药材种植保险产品，构建市场化的岭南中药材种植风险分散和损失补偿机制。 -/
def norm_9a527fc6e3f4_40 : Norm := ⟨"县级以上人民政府", "鼓励保险机构开发岭南中药材种植保险产品，构建市场化的岭南中药材种植风险分散和损失补偿机制", .require⟩
theorem cases_9a527fc6e3f4_40 : Cases norm_9a527fc6e3f4_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当利用岭南中药材保护经费，支持行业组织设立专门的保护种类品牌推广中心，培育岭南中药材知名品牌，促进岭南中药材的品牌化经营。 -/
def norm_9a527fc6e3f4_41 : Norm := ⟨"县级以上人民政府", "利用岭南中药材保护经费，支持行业组织设立专门的保护种类品牌推广中心，培育岭南中药材知名品牌，促进岭南中药材的品牌化经营", .require⟩
theorem cases_9a527fc6e3f4_41 : Cases norm_9a527fc6e3f4_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府及其有关部门应当支持具有代表性的社会团体、保护申请机构依法申请国家地理标志产品保护。 -/
def norm_9a527fc6e3f4_42 : Norm := ⟨"县级以上人民政府及其有关部门", "支持具有代表性的社会团体、保护申请机构依法申请国家地理标志产品保护", .require⟩
theorem cases_9a527fc6e3f4_42 : Cases norm_9a527fc6e3f4_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府及其有关部门应当引导和支持岭南中药材行业协会、生产者等，及时通过申请商标注册获得专用权保护。 -/
def norm_9a527fc6e3f4_43 : Norm := ⟨"县级以上人民政府及其有关部门", "引导和支持岭南中药材行业协会、生产者等，及时通过申请商标注册获得专用权保护", .require⟩
theorem cases_9a527fc6e3f4_43 : Cases norm_9a527fc6e3f4_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府中医药主管部门应当会同文化和旅游主管部门弘扬岭南中药材文化，加强岭南中药材育种、种植、采收、加工技艺交流，做好岭南中药材珍品、精品收集和有关珍贵资料的整理工作。 -/
def norm_9a527fc6e3f4_47 : Norm := ⟨"县级以上人民政府中医药主管部门", "会同文化和旅游主管部门弘扬岭南中药材文化，加强岭南中药材育种、种植、采收、加工技艺交流，做好岭南中药材珍品、精品收集和有关珍贵资料的整理工作", .require⟩
theorem cases_9a527fc6e3f4_47 : Cases norm_9a527fc6e3f4_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府药品监督管理部门应当会同中医药、农业农村、林业、应急管理等有关部门在其职责范围内对保护活动实施以信用记录为核心的监管机制，建立保护种类质量信用等级档案，对保护种类种源、产地、种植、品牌以及生产企业质量安全管理的评价和监督结果等信息登记建档，实行分类分级管理并定期向社会公开有关信息。 -/
def norm_9a527fc6e3f4_51 : Norm := ⟨"县级以上人民政府药品监督管理部门", "会同中医药、农业农村、林业、应急管理等有关部门在其职责范围内对保护活动实施以信用记录为核心的监管机制，建立保护种类质量信用等级档案，对保护种类种源、产地、种植、品牌以及生产企业质量安全管理的评价和监督结果等信息登记建档，实行分类分级管理并定期向社会公开有关信息", .require⟩
theorem cases_9a527fc6e3f4_51 : Cases norm_9a527fc6e3f4_51 .aligned .opposed := obligation _ _

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
-/
/- 原文节选　第四条　用人单位和职工应当遵守有关安全生产和职业病防治的法律法规，执行安全卫生规程和标准，预防工伤事故，减少职业病危害。 -/
def norm_bc79c915c2e6_4 : Norm := ⟨"用人单位和职工", "遵守有关安全生产和职业病防治的法律法规，执行安全卫生规程和标准，预防工伤事故，减少职业病危害", .require⟩
theorem cases_bc79c915c2e6_4 : Cases norm_bc79c915c2e6_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当发展工伤康复事业，帮助因工致残者得到康复和从事适合身体状况的劳动。 -/
def norm_bc79c915c2e6_6 : Norm := ⟨"各级人民政府", "发展工伤康复事业，帮助因工致残者得到康复和从事适合身体状况的劳动", .require⟩
theorem cases_bc79c915c2e6_6 : Cases norm_bc79c915c2e6_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当保证工伤保险基金的征集和工伤保险待遇的给付。 -/
def norm_bc79c915c2e6_7 : Norm := ⟨"各级人民政府", "保证工伤保险基金的征集和工伤保险待遇的给付", .require⟩
theorem cases_bc79c915c2e6_7 : Cases norm_bc79c915c2e6_7 .aligned .opposed := obligation _ _

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
-/
/- 原文节选　第三条　县级以上人民政府应当将工艺美术事业发展纳入国民经济和社会发展规划，采取措施促进工艺美术事业的繁荣和发展。 -/
def norm_b2616f76cfd7_3 : Norm := ⟨"县级以上人民政府", "将工艺美术事业发展纳入国民经济和社会发展规划，采取措施促进工艺美术事业的繁荣和发展", .require⟩
theorem cases_b2616f76cfd7_3 : Cases norm_b2616f76cfd7_3 .aligned .opposed := obligation _ _

/- 原文节选　第八条　认定工作社会组织应当按照认定管理办法开展认定工作，公布认定届次、种类、条件、数量、程序等，接受申请，组织评审，并根据评审结果予以认定。 -/
def norm_b2616f76cfd7_8 : Norm := ⟨"认定工作社会组织", "按照认定管理办法开展认定工作，公布认定届次、种类、条件、数量、程序等，接受申请，组织评审，并根据评审结果予以认定", .require⟩
theorem cases_b2616f76cfd7_8 : Cases norm_b2616f76cfd7_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　专家评审委员会应当自申请名单以及相关申请材料公示截止之日起三个月内，采取投票、评分、现场考核等方式进行评审，出具评审结果。 -/
def norm_b2616f76cfd7_11 : Norm := ⟨"专家评审委员会", "自申请名单以及相关申请材料公示截止之日起三个月内，采取投票、评分、现场考核等方式进行评审，出具评审结果", .require⟩
theorem cases_b2616f76cfd7_11 : Cases norm_b2616f76cfd7_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　认定工作社会组织应当根据专家评审委员会评审结果和公示结果，分别对省传统工艺美术品种和技艺、省工艺美术珍品、省工艺美术大师予以认定。 -/
def norm_b2616f76cfd7_13 : Norm := ⟨"认定工作社会组织", "根据专家评审委员会评审结果和公示结果，分别对省传统工艺美术品种和技艺、省工艺美术珍品、省工艺美术大师予以认定", .require⟩
theorem cases_b2616f76cfd7_13 : Cases norm_b2616f76cfd7_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当对艺术价值很高，但经济效益不高并且面临失传的工艺美术品种和技艺，采取必要措施给予保护、扶持和帮助。 -/
def norm_b2616f76cfd7_17 : Norm := ⟨"县级以上人民政府", "对艺术价值很高，但经济效益不高并且面临失传的工艺美术品种和技艺，采取必要措施给予保护、扶持和帮助", .require⟩
theorem cases_b2616f76cfd7_17 : Cases norm_b2616f76cfd7_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当根据本地实际，设立工艺美术珍品馆、博物馆等专业场馆，或者建设工艺美术主题公共文化设施，用于征集、收购、收藏、展示工艺美术珍品和其他优秀作品，按照有关规定向社会免费开放，并做好工艺美术知识普及推广工作。 -/
def norm_b2616f76cfd7_18 : Norm := ⟨"县级以上人民政府", "根据本地实际，设立工艺美术珍品馆、博物馆等专业场馆，或者建设工艺美术主题公共文化设施，用于征集、收购、收藏、展示工艺美术珍品和其他优秀作品，按照有关规定向社会免费开放，并做好工艺美术知识普及推广工作", .require⟩
theorem cases_b2616f76cfd7_18 : Cases norm_b2616f76cfd7_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当完善知识产权纠纷快速解决机制，提供维权援助，加强工艺美术知识产权保护。 -/
def norm_b2616f76cfd7_22 : Norm := ⟨"县级以上人民政府", "完善知识产权纠纷快速解决机制，提供维权援助，加强工艺美术知识产权保护", .require⟩
theorem cases_b2616f76cfd7_22 : Cases norm_b2616f76cfd7_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当根据本地实际，建立健全工艺美术人才培养机制，做好人才招募、引进、培训、提升及其服务保障工作。 -/
def norm_b2616f76cfd7_23 : Norm := ⟨"县级以上人民政府", "根据本地实际，建立健全工艺美术人才培养机制，做好人才招募、引进、培训、提升及其服务保障工作", .require⟩
theorem cases_b2616f76cfd7_23 : Cases norm_b2616f76cfd7_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　工艺美术主管部门以及有关部门应当根据本地实际，开展工艺美术展演、线上直播线下体验活动，引导新闻媒体推出工艺美术类节目，支持工艺美术社会组织编制发放宣传手册等，宣传和推介工艺美术产业。 -/
def norm_b2616f76cfd7_28 : Norm := ⟨"工艺美术主管部门以及有关部门", "根据本地实际，开展工艺美术展演、线上直播线下体验活动，引导新闻媒体推出工艺美术类节目，支持工艺美术社会组织编制发放宣传手册等，宣传和推介工艺美术产业", .require⟩
theorem cases_b2616f76cfd7_28 : Cases norm_b2616f76cfd7_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当推动工艺美术产业创新，支持工艺美术企业、工艺美术从业人员开展材料创新和工艺创新，开发稀缺性原材料的新型替代原料，利用科技新成果，提高产品的适用性和质量稳定性。 -/
def norm_b2616f76cfd7_30 : Norm := ⟨"县级以上人民政府", "推动工艺美术产业创新，支持工艺美术企业、工艺美术从业人员开展材料创新和工艺创新，开发稀缺性原材料的新型替代原料，利用科技新成果，提高产品的适用性和质量稳定性", .require⟩
theorem cases_b2616f76cfd7_30 : Cases norm_b2616f76cfd7_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当根据本地实际，加强工艺美术产业集群、产业园区、特色村镇、工艺美术品集聚地等工艺美术特色区域建设，在规划、立项、资金、用地等方面予以扶持。 -/
def norm_b2616f76cfd7_31 : Norm := ⟨"县级以上人民政府", "根据本地实际，加强工艺美术产业集群、产业园区、特色村镇、工艺美术品集聚地等工艺美术特色区域建设，在规划、立项、资金、用地等方面予以扶持", .require⟩
theorem cases_b2616f76cfd7_31 : Cases norm_b2616f76cfd7_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当根据本地实际，制定资金、场地、信贷担保、交流合作、展览展销等方面的产业配套支持措施。 -/
def norm_b2616f76cfd7_34 : Norm := ⟨"县级以上人民政府", "根据本地实际，制定资金、场地、信贷担保、交流合作、展览展销等方面的产业配套支持措施", .require⟩
theorem cases_b2616f76cfd7_34 : Cases norm_b2616f76cfd7_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当统一规划，培育、规范工艺美术品及原材料交易市场，支持交易代理机构、中介机构的建设。 -/
def norm_b2616f76cfd7_36 : Norm := ⟨"县级以上人民政府", "统一规划，培育、规范工艺美术品及原材料交易市场，支持交易代理机构、中介机构的建设", .require⟩
theorem cases_b2616f76cfd7_36 : Cases norm_b2616f76cfd7_36 .aligned .opposed := obligation _ _

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
-/
/- 原文节选　第五条　各级人民政府应当建立健全工资支付预警机制、信用监督机制和应急处置机制。 -/
def norm_f9550d03b971_5 : Norm := ⟨"各级人民政府", "建立健全工资支付预警机制、信用监督机制和应急处置机制", .require⟩
theorem cases_f9550d03b971_5 : Cases norm_f9550d03b971_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　用人单位应当依法制定本单位的工资支付制度，并书面告知本单位全体劳动者。 -/
def norm_f9550d03b971_7 : Norm := ⟨"用人单位", "依法制定本单位的工资支付制度，并书面告知本单位全体劳动者", .require⟩
theorem cases_f9550d03b971_7 : Cases norm_f9550d03b971_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　用人单位应当将工资直接支付给劳动者本人。 -/
def norm_f9550d03b971_11 : Norm := ⟨"用人单位", "将工资直接支付给劳动者本人", .require⟩
theorem cases_f9550d03b971_11 : Cases norm_f9550d03b971_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　用人单位与劳动者应当在劳动合同中明确约定工资支付周期和支付日期。 -/
def norm_f9550d03b971_12 : Norm := ⟨"用人单位与劳动者", "在劳动合同中明确约定工资支付周期和支付日期", .require⟩
theorem cases_f9550d03b971_12 : Cases norm_f9550d03b971_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　用人单位应当按照工资支付周期如实编制工资支付台账。 -/
def norm_f9550d03b971_16 : Norm := ⟨"用人单位", "按照工资支付周期如实编制工资支付台账", .require⟩
theorem cases_f9550d03b971_16 : Cases norm_f9550d03b971_16 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府应当制定工资支付应急预案。 -/
def norm_f9550d03b971_42 : Norm := ⟨"县级以上人民政府", "制定工资支付应急预案", .require⟩
theorem cases_f9550d03b971_42 : Cases norm_f9550d03b971_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　人力资源社会保障部门应当建立健全对用人单位工资支付行为的监督检查制度，规范监督检查程序，依法对用人单位工资支付情况进行监察，对违法行为进行处理。 -/
def norm_f9550d03b971_43 : Norm := ⟨"人力资源社会保障部门", "建立健全对用人单位工资支付行为的监督检查制度，规范监督检查程序，依法对用人单位工资支付情况进行监察，对违法行为进行处理", .require⟩
theorem cases_f9550d03b971_43 : Cases norm_f9550d03b971_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　人力资源社会保障部门应当建立健全对工资支付违法行为的举报投诉制度，设立举报投诉信箱，公布举报投诉电话，为劳动者举报投诉提供便利条件，并为举报人保密。 -/
def norm_f9550d03b971_44 : Norm := ⟨"人力资源社会保障部门", "建立健全对工资支付违法行为的举报投诉制度，设立举报投诉信箱，公布举报投诉电话，为劳动者举报投诉提供便利条件，并为举报人保密", .require⟩
theorem cases_f9550d03b971_44 : Cases norm_f9550d03b971_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府应当加强对人力资源社会保障部门工资支付执法情况的监督检查。 -/
def norm_f9550d03b971_46 : Norm := ⟨"县级以上人民政府", "加强对人力资源社会保障部门工资支付执法情况的监督检查", .require⟩
theorem cases_f9550d03b971_46 : Cases norm_f9550d03b971_46 .aligned .opposed := obligation _ _

end LocalLaw.Duty
