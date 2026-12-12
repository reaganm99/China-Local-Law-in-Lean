import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《辽宁省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6
-/
/- 原文节选　第四条　省人民政府应当建立促进就业工作协调机制，研究解决促进就业工作中的重大问题，协调推动全省促进就业工作。 -/
def norm_baf4a6cf44c1_4 : Norm := ⟨"省人民政府", "建立促进就业工作协调机制，研究解决促进就业工作中的重大问题，协调推动全省促进就业工作", .require⟩
theorem cases_baf4a6cf44c1_4 : Cases norm_baf4a6cf44c1_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县以上人民政府应当建立并逐步增加小额贷款担保基金，完善担保基金风险补偿机制，为符合规定条件的创业人员、劳动密集型的中小微型企业提供小额贷款担保服务和贴息扶持。 -/
def norm_baf4a6cf44c1_10 : Norm := ⟨"县以上人民政府", "建立并逐步增加小额贷款担保基金，完善担保基金风险补偿机制，为符合规定条件的创业人员、劳动密集型的中小微型企业提供小额贷款担保服务和贴息扶持", .require⟩
theorem cases_baf4a6cf44c1_10 : Cases norm_baf4a6cf44c1_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县以上人民政府应当建立健全被征地农民社会保障制度，从土地出让收益中安排适当比例资金，帮助被征地农民实现就业。 -/
def norm_baf4a6cf44c1_13 : Norm := ⟨"县以上人民政府", "建立健全被征地农民社会保障制度，从土地出让收益中安排适当比例资金，帮助被征地农民实现就业", .require⟩
theorem cases_baf4a6cf44c1_13 : Cases norm_baf4a6cf44c1_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县以上人民政府及其相关部门应当根据本地区产业发展实际，确定劳动者创业的扶持重点，改善创业环境，落实国家和省有关促进创业的各项优惠政策，鼓励劳动者自主创业。 -/
def norm_baf4a6cf44c1_14 : Norm := ⟨"县以上人民政府及其相关部门", "根据本地区产业发展实际，确定劳动者创业的扶持重点，改善创业环境，落实国家和省有关促进创业的各项优惠政策，鼓励劳动者自主创业", .require⟩
theorem cases_baf4a6cf44c1_14 : Cases norm_baf4a6cf44c1_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县以上人民政府应当制定并落实高校毕业生就业政策，引导和鼓励高校毕业生到城乡基层、艰苦边远地区、非公有制企业就业。 -/
def norm_baf4a6cf44c1_15 : Norm := ⟨"县以上人民政府", "制定并落实高校毕业生就业政策，引导和鼓励高校毕业生到城乡基层、艰苦边远地区、非公有制企业就业", .require⟩
theorem cases_baf4a6cf44c1_15 : Cases norm_baf4a6cf44c1_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县以上人民政府应当建立健全延伸至乡镇（街道）、居民（村民）委员会的公共就业服务体系，并为公共就业服务机构基本设施的运行等提供保障。 -/
def norm_baf4a6cf44c1_18 : Norm := ⟨"县以上人民政府", "建立健全延伸至乡镇（街道）、居民（村民）委员会的公共就业服务体系，并为公共就业服务机构基本设施的运行等提供保障", .require⟩
theorem cases_baf4a6cf44c1_18 : Cases norm_baf4a6cf44c1_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县以上人民政府应当加强人力资源市场信息网络平台及其相关设施建设，实现省、市、县、乡镇（街道）、居民（村民）委员会五级联网和信息共享。 -/
def norm_baf4a6cf44c1_19 : Norm := ⟨"县以上人民政府", "加强人力资源市场信息网络平台及其相关设施建设，实现省、市、县、乡镇（街道）、居民（村民）委员会五级联网和信息共享", .require⟩
theorem cases_baf4a6cf44c1_19 : Cases norm_baf4a6cf44c1_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　公共就业服务机构应当依法为劳动者免费提供就业服务。 -/
def norm_baf4a6cf44c1_20 : Norm := ⟨"公共就业服务机构", "依法为劳动者免费提供就业服务", .require⟩
theorem cases_baf4a6cf44c1_20 : Cases norm_baf4a6cf44c1_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县以上人民政府应当建立失业预警制度，制定失业预警指标体系和防范规模失业工作预案，适时发布失业预警信息，实施预防、调节和控制，保障失业人员的基本生活，并促进其再就业。 -/
def norm_baf4a6cf44c1_26 : Norm := ⟨"县以上人民政府", "建立失业预警制度，制定失业预警指标体系和防范规模失业工作预案，适时发布失业预警信息，实施预防、调节和控制，保障失业人员的基本生活，并促进其再就业", .require⟩
theorem cases_baf4a6cf44c1_26 : Cases norm_baf4a6cf44c1_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县以上人民政府应当根据市场需求和产业结构调整方向，扶持各类职业（技工）院校发展，建立布局层次合理、覆盖城乡劳动者的公共职业教育体系。 -/
def norm_baf4a6cf44c1_27 : Norm := ⟨"县以上人民政府", "根据市场需求和产业结构调整方向，扶持各类职业（技工）院校发展，建立布局层次合理、覆盖城乡劳动者的公共职业教育体系", .require⟩
theorem cases_baf4a6cf44c1_27 : Cases norm_baf4a6cf44c1_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　人力资源社会保障等有关行政部门应当完善职业培训补贴制度，规范培训机构的培训活动，建立健全培训补贴与培训质量、促进就业效果挂钩等考评机制。 -/
def norm_baf4a6cf44c1_29 : Norm := ⟨"人力资源社会保障等有关行政部门", "完善职业培训补贴制度，规范培训机构的培训活动，建立健全培训补贴与培训质量、促进就业效果挂钩等考评机制", .require⟩
theorem cases_baf4a6cf44c1_29 : Cases norm_baf4a6cf44c1_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县以上人民政府应当实施劳动预备制度，对城乡有就业要求的初高中毕业生，提供一至两个学期的职业教育和培训。 -/
def norm_baf4a6cf44c1_30 : Norm := ⟨"县以上人民政府", "实施劳动预备制度，对城乡有就业要求的初高中毕业生，提供一至两个学期的职业教育和培训", .require⟩
theorem cases_baf4a6cf44c1_30 : Cases norm_baf4a6cf44c1_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当组织做好企业公共实训基地建设工作，并采取鼓励措施提高实训基地利用率，提高师资水平。 -/
def norm_baf4a6cf44c1_32 : Norm := ⟨"市人民政府", "组织做好企业公共实训基地建设工作，并采取鼓励措施提高实训基地利用率，提高师资水平", .require⟩
theorem cases_baf4a6cf44c1_32 : Cases norm_baf4a6cf44c1_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县以上人民政府应当采取措施组织和引导进城就业的农村劳动者参加技能培训，鼓励各类培训机构为进城就业的农村劳动者提供技能培训，利用广播电视等远程教育手段传授就业技能、外出就业基本知识，增强农村劳动者就业能力、创业能力和外出适应能力。 -/
def norm_baf4a6cf44c1_33 : Norm := ⟨"县以上人民政府", "采取措施组织和引导进城就业的农村劳动者参加技能培训，鼓励各类培训机构为进城就业的农村劳动者提供技能培训，利用广播电视等远程教育手段传授就业技能、外出就业基本知识，增强农村劳动者就业能力、创业能力和外出适应能力", .require⟩
theorem cases_baf4a6cf44c1_33 : Cases norm_baf4a6cf44c1_33 .aligned .opposed := obligation _ _

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
-/
/- 原文节选　第六条　中介组织及其从业人员应当遵守法律、法规，维护国家利益和社会公共利益，遵循独立客观、平等自愿、公平公正、诚实信用的原则，恪守执业规则和职业道德。 -/
def norm_08781e342b86_6 : Norm := ⟨"中介组织及其从业人员", "遵守法律、法规，维护国家利益和社会公共利益，遵循独立客观、平等自愿、公平公正、诚实信用的原则，恪守执业规则和职业道德", .require⟩
theorem cases_08781e342b86_6 : Cases norm_08781e342b86_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　中介组织行业协会应当认真履行行业服务、自律、协调等职能，制定行业服务标准和自律规范，提高中介组织及其从业人员的服务水平，促进诚信经营，引导依法竞争，维护中介组织的合法权益，推进本行业中介组织的健康发展。 -/
def norm_08781e342b86_7 : Norm := ⟨"中介组织行业协会", "认真履行行业服务、自律、协调等职能，制定行业服务标准和自律规范，提高中介组织及其从业人员的服务水平，促进诚信经营，引导依法竞争，维护中介组织的合法权益，推进本行业中介组织的健康发展", .require⟩
theorem cases_08781e342b86_7 : Cases norm_08781e342b86_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　发展改革部门应当组织建立工商行政管理部门与其他相关行政管理部门之间的协作机制，及时沟通和公布中介组织设立、变更、吊销、注销营业执照或者吊销许可证、降低或者取消资质等信息。 -/
def norm_08781e342b86_11 : Norm := ⟨"发展改革部门", "组织建立工商行政管理部门与其他相关行政管理部门之间的协作机制，及时沟通和公布中介组织设立、变更、吊销、注销营业执照或者吊销许可证、降低或者取消资质等信息", .require⟩
theorem cases_08781e342b86_11 : Cases norm_08781e342b86_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　中介组织应当建立业务记录制度。 -/
def norm_08781e342b86_17 : Norm := ⟨"中介组织", "建立业务记录制度", .require⟩
theorem cases_08781e342b86_17 : Cases norm_08781e342b86_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　行业协会应当依照有关规定制定并组织实施本行业中介组织及其从业人员的职业道德准则、业务规范、合同示范文本等自律性行规，建立健全行业自律约束机制，维护公平竞争的市场环境。 -/
def norm_08781e342b86_21 : Norm := ⟨"行业协会", "依照有关规定制定并组织实施本行业中介组织及其从业人员的职业道德准则、业务规范、合同示范文本等自律性行规，建立健全行业自律约束机制，维护公平竞争的市场环境", .require⟩
theorem cases_08781e342b86_21 : Cases norm_08781e342b86_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　行政管理部门应当加强对中介组织及其从业人员的从业行为、执业资质（资格）实施监督检查，按照职权分工，依法查处相关违法行为。 -/
def norm_08781e342b86_28 : Norm := ⟨"行政管理部门", "加强对中介组织及其从业人员的从业行为、执业资质（资格）实施监督检查，按照职权分工，依法查处相关违法行为", .require⟩
theorem cases_08781e342b86_28 : Cases norm_08781e342b86_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　行政管理部门应当依法对相关行业协会履行职能的情况进行指导和监督，培育和扶持行业协会的设立和发展。 -/
def norm_08781e342b86_29 : Norm := ⟨"行政管理部门", "依法对相关行业协会履行职能的情况进行指导和监督，培育和扶持行业协会的设立和发展", .require⟩
theorem cases_08781e342b86_29 : Cases norm_08781e342b86_29 .aligned .opposed := obligation _ _

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
-/
/- 原文节选　第十一条　任何单位和个人不得擅自挖掘道路。 -/
def norm_af4bfef039e4_11 : Norm := ⟨"任何单位和个人", "擅自挖掘道路", .forbid⟩
theorem cases_af4bfef039e4_11 : Cases norm_af4bfef039e4_11 .opposed .aligned := prohibition _ _

/- 原文节选　第十二条　任何单位和个人不得擅自在道路上设置各类检查井、广告牌匾等。 -/
def norm_af4bfef039e4_12 : Norm := ⟨"任何单位和个人", "擅自在道路上设置各类检查井、广告牌匾等", .forbid⟩
theorem cases_af4bfef039e4_12 : Cases norm_af4bfef039e4_12 .opposed .aligned := prohibition _ _

/- 原文节选　第十四条　市政道路设施管理单位必须有计划维修、养护道路及其附属设施，对损坏的道路应按规定维修。 -/
def norm_af4bfef039e4_14 : Norm := ⟨"市政道路设施管理单位", "有计划维修、养护道路及其附属设施，对损坏的道路应按规定维修", .require⟩
theorem cases_af4bfef039e4_14 : Cases norm_af4bfef039e4_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何单位和个人不得擅自在排水设施上接设管道、挖掘排水设施。 -/
def norm_af4bfef039e4_26 : Norm := ⟨"任何单位和个人", "擅自在排水设施上接设管道、挖掘排水设施", .forbid⟩
theorem cases_af4bfef039e4_26 : Cases norm_af4bfef039e4_26 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　任何单位和个人不得擅自改装、拆除或者迁移供气设施。 -/
def norm_af4bfef039e4_28 : Norm := ⟨"任何单位和个人", "擅自改装、拆除或者迁移供气设施", .forbid⟩
theorem cases_af4bfef039e4_28 : Cases norm_af4bfef039e4_28 .opposed .aligned := prohibition _ _

/- 原文节选　第三十三条　任何单位和个人不得擅自改建、拆除或者迁移供热设施。 -/
def norm_af4bfef039e4_33 : Norm := ⟨"任何单位和个人", "擅自改建、拆除或者迁移供热设施", .forbid⟩
theorem cases_af4bfef039e4_33 : Cases norm_af4bfef039e4_33 .opposed .aligned := prohibition _ _

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
-/
/- 原文节选　第十五条　志愿服务组织应当制定志愿服务计划，组织志愿服务活动实施。 -/
def norm_64cbf5323ab4_15 : Norm := ⟨"志愿服务组织", "制定志愿服务计划，组织志愿服务活动实施", .require⟩
theorem cases_64cbf5323ab4_15 : Cases norm_64cbf5323ab4_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　志愿服务组织应当为志愿者从事志愿服务提供必要的安全、卫生、医疗等条件和保障，解决志愿者在志愿服务过程中遇到的困难，维护志愿者的合法权益。 -/
def norm_64cbf5323ab4_16 : Norm := ⟨"志愿服务组织", "为志愿者从事志愿服务提供必要的安全、卫生、医疗等条件和保障，解决志愿者在志愿服务过程中遇到的困难，维护志愿者的合法权益", .require⟩
theorem cases_64cbf5323ab4_16 : Cases norm_64cbf5323ab4_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　志愿服务组织应当建立志愿者和志愿服务档案，对志愿者参加志愿服务活动的基本状况和服务时间、内容、评价等如实记录。 -/
def norm_64cbf5323ab4_17 : Norm := ⟨"志愿服务组织", "建立志愿者和志愿服务档案，对志愿者参加志愿服务活动的基本状况和服务时间、内容、评价等如实记录", .require⟩
theorem cases_64cbf5323ab4_17 : Cases norm_64cbf5323ab4_17 .aligned .opposed := obligation _ _

/- 《辽宁省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
-/
/- 原文节选　第六条　各级人民政府应当加强对技术市场的培育、扶持和管理，引导技术市场健康发展。 -/
def norm_7edd109c8392_6 : Norm := ⟨"各级人民政府", "加强对技术市场的培育、扶持和管理，引导技术市场健康发展", .require⟩
theorem cases_7edd109c8392_6 : Cases norm_7edd109c8392_6 .aligned .opposed := obligation _ _

/- 《辽宁省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
-/
/- 原文节选　第十二条　文化市场经营者应当维持其经营场所的秩序和安全，保障消费者和雇员的合法权益。 -/
def norm_808fd3eea8c1_12 : Norm := ⟨"文化市场经营者", "维持其经营场所的秩序和安全，保障消费者和雇员的合法权益", .require⟩
theorem cases_808fd3eea8c1_12 : Cases norm_808fd3eea8c1_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当健全文化市场综合执法队伍，提高文化市场综合执法人员素质，做好文化市场的综合执法工作。 -/
def norm_808fd3eea8c1_17 : Norm := ⟨"各级人民政府", "健全文化市场综合执法队伍，提高文化市场综合执法人员素质，做好文化市场的综合执法工作", .require⟩
theorem cases_808fd3eea8c1_17 : Cases norm_808fd3eea8c1_17 .aligned .opposed := obligation _ _

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
-/
/- 原文节选　第五条　县级以上人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，明确总体目标、任务和要求，制定相关政策措施，推动文明行为促进与经济社会协调发展。 -/
def norm_20b8f0a91543_5 : Norm := ⟨"县级以上人民政府", "将文明行为促进工作纳入国民经济和社会发展规划，明确总体目标、任务和要求，制定相关政策措施，推动文明行为促进与经济社会协调发展", .require⟩
theorem cases_20b8f0a91543_5 : Cases norm_20b8f0a91543_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当建立志愿服务保障和激励机制，维护志愿者和志愿服务组织的合法权益。 -/
def norm_20b8f0a91543_27 : Norm := ⟨"县级以上人民政府", "建立志愿服务保障和激励机制，维护志愿者和志愿服务组织的合法权益", .require⟩
theorem cases_20b8f0a91543_27 : Cases norm_20b8f0a91543_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上精神文明建设工作机构应当结合精神文明创建活动工作周期，制定并公布不文明行为重点治理清单，定期对本行政区域内文明行为促进工作进行评估。 -/
def norm_20b8f0a91543_31 : Norm := ⟨"县级以上精神文明建设工作机构", "结合精神文明创建活动工作周期，制定并公布不文明行为重点治理清单，定期对本行政区域内文明行为促进工作进行评估", .require⟩
theorem cases_20b8f0a91543_31 : Cases norm_20b8f0a91543_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上精神文明建设工作机构应当统筹推动有关部门建立健全对不文明行为的投诉、举报制度，及时受理、查处不文明行为。 -/
def norm_20b8f0a91543_33 : Norm := ⟨"县级以上精神文明建设工作机构", "统筹推动有关部门建立健全对不文明行为的投诉、举报制度，及时受理、查处不文明行为", .require⟩
theorem cases_20b8f0a91543_33 : Cases norm_20b8f0a91543_33 .aligned .opposed := obligation _ _

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
-/
/- 原文节选　第六条　旅游行业组织应当加强行业自律，维护公平竞争秩序，开展行业交流和协作，维护会员的合法权益，向政府及其有关部门提出促进旅游业发展的建议。 -/
def norm_590508e1bd80_6 : Norm := ⟨"旅游行业组织", "加强行业自律，维护公平竞争秩序，开展行业交流和协作，维护会员的合法权益，向政府及其有关部门提出促进旅游业发展的建议", .require⟩
theorem cases_590508e1bd80_6 : Cases norm_590508e1bd80_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省旅游主管部门应当会同有关部门制定旅游市场开发方案，整合旅游资源，打造特色的旅游精品，形成旅游服务产业链，拓展省内外旅游客源市场。 -/
def norm_590508e1bd80_20 : Norm := ⟨"省旅游主管部门", "会同有关部门制定旅游市场开发方案，整合旅游资源，打造特色的旅游精品，形成旅游服务产业链，拓展省内外旅游客源市场", .require⟩
theorem cases_590508e1bd80_20 : Cases norm_590508e1bd80_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　旅游经营者应当在经营场所显著位置公示其经营范围以及旅游产品的名称、标识、服务项目、价格或者收费标准等信息，对旅游者的咨询作出真实、明确的解答。 -/
def norm_590508e1bd80_29 : Norm := ⟨"旅游经营者", "在经营场所显著位置公示其经营范围以及旅游产品的名称、标识、服务项目、价格或者收费标准等信息，对旅游者的咨询作出真实、明确的解答", .require⟩
theorem cases_590508e1bd80_29 : Cases norm_590508e1bd80_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　旅游经营者应当按照国家和省有关规定，建立健全安全责任制，制定应急处置预案，配备必要的设施设备和安全管理人员，保证设施设备完好和正常运转。 -/
def norm_590508e1bd80_35 : Norm := ⟨"旅游经营者", "按照国家和省有关规定，建立健全安全责任制，制定应急处置预案，配备必要的设施设备和安全管理人员，保证设施设备完好和正常运转", .require⟩
theorem cases_590508e1bd80_35 : Cases norm_590508e1bd80_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　省旅游主管部门应当建立和完善全省统一的旅游市场电子化监管平台，对旅游市场实行电子化动态监管和服务，实现信息共享。 -/
def norm_590508e1bd80_39 : Norm := ⟨"省旅游主管部门", "建立和完善全省统一的旅游市场电子化监管平台，对旅游市场实行电子化动态监管和服务，实现信息共享", .require⟩
theorem cases_590508e1bd80_39 : Cases norm_590508e1bd80_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　旅游主管部门应当制定旅游相关服务质量等级评定标准，鼓励旅游经营者申报评定服务质量等级，提高服务质量。 -/
def norm_590508e1bd80_44 : Norm := ⟨"旅游主管部门", "制定旅游相关服务质量等级评定标准，鼓励旅游经营者申报评定服务质量等级，提高服务质量", .require⟩
theorem cases_590508e1bd80_44 : Cases norm_590508e1bd80_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　旅游主管部门及相关部门应当加强旅游诚信体系建设，完善旅游诚信记录，实行旅游经营者和旅游从业人员信息公示，及时向社会公布诚信和违规企业及个人名单。 -/
def norm_590508e1bd80_45 : Norm := ⟨"旅游主管部门及相关部门", "加强旅游诚信体系建设，完善旅游诚信记录，实行旅游经营者和旅游从业人员信息公示，及时向社会公布诚信和违规企业及个人名单", .require⟩
theorem cases_590508e1bd80_45 : Cases norm_590508e1bd80_45 .aligned .opposed := obligation _ _

/- 《辽宁省机关团体企业事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128612cb2204b
-/
/- 原文节选　第十八条　公安机关及其工作人员必须忠于职守，秉公执法。 -/
def norm_6d71afaefa2a_18 : Norm := ⟨"公安机关及其工作人员", "忠于职守，秉公执法", .require⟩
theorem cases_6d71afaefa2a_18 : Cases norm_6d71afaefa2a_18 .aligned .opposed := obligation _ _

/- 《辽宁省机动车污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
-/
/- 原文节选　第九条　省人民政府应当编制规划，市、县人民政府根据省人民政府规划制定具体政策和措施，扶持城市公共交通采用清洁能源。 -/
def norm_0d77b392756f_9 : Norm := ⟨"省人民政府", "编制规划，市、县人民政府根据省人民政府规划制定具体政策和措施，扶持城市公共交通采用清洁能源", .require⟩
theorem cases_0d77b392756f_9 : Cases norm_0d77b392756f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　生态环境主管部门应当依法建立并规范机动车排放检验制度。 -/
def norm_0d77b392756f_15 : Norm := ⟨"生态环境主管部门", "依法建立并规范机动车排放检验制度", .require⟩
theorem cases_0d77b392756f_15 : Cases norm_0d77b392756f_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　机动车排放检验机构应当依法通过计量认证，使用经依法检定合格的机动车排放检验设备，按照国务院环境保护主管部门制定的规范，对机动车进行排放检验，并与生态环境主管部门联网，实现检验数据实时共享。 -/
def norm_0d77b392756f_16 : Norm := ⟨"机动车排放检验机构", "依法通过计量认证，使用经依法检定合格的机动车排放检验设备，按照国务院环境保护主管部门制定的规范，对机动车进行排放检验，并与生态环境主管部门联网，实现检验数据实时共享", .require⟩
theorem cases_0d77b392756f_16 : Cases norm_0d77b392756f_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府应当按照有关规定，根据机动车污染防治的需要，采取经济鼓励、限制行驶等措施加快更新淘汰高排放机动车。 -/
def norm_0d77b392756f_21 : Norm := ⟨"市人民政府", "按照有关规定，根据机动车污染防治的需要，采取经济鼓励、限制行驶等措施加快更新淘汰高排放机动车", .require⟩
theorem cases_0d77b392756f_21 : Cases norm_0d77b392756f_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　生态环境主管部门应当与公安、交通运输等部门建立和完善机动车污染防治监督管理信息系统，建立机动车污染监管平台，并定期向社会公布机动车污染防治情况。 -/
def norm_0d77b392756f_22 : Norm := ⟨"生态环境主管部门", "与公安、交通运输等部门建立和完善机动车污染防治监督管理信息系统，建立机动车污染监管平台，并定期向社会公布机动车污染防治情况", .require⟩
theorem cases_0d77b392756f_22 : Cases norm_0d77b392756f_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　生态环境主管部门及其他有关部门应当建立机动车污染投诉和有奖举报制度，公布举报电话和电子信箱，接受举报和投诉。 -/
def norm_0d77b392756f_24 : Norm := ⟨"生态环境主管部门及其他有关部门", "建立机动车污染投诉和有奖举报制度，公布举报电话和电子信箱，接受举报和投诉", .require⟩
theorem cases_0d77b392756f_24 : Cases norm_0d77b392756f_24 .aligned .opposed := obligation _ _

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
-/
/- 原文节选　第二十四条　村民选举委员会应当在投票前组织村民委员会成员候选人与村民见面，由候选人介绍履行职责的设想，回答村民提出的问题。 -/
def norm_444f7ceef8f3_24 : Norm := ⟨"村民选举委员会", "在投票前组织村民委员会成员候选人与村民见面，由候选人介绍履行职责的设想，回答村民提出的问题", .require⟩
theorem cases_444f7ceef8f3_24 : Cases norm_444f7ceef8f3_24 .aligned .opposed := obligation _ _

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
-/
/- 原文节选　第七条　林业主管部门应当会同有关部门加强林业有害生物防治的宣传教育和知识普及工作，增强公众的林业有害生物防治意识。 -/
def norm_a57b32c2d1d4_7 : Norm := ⟨"林业主管部门", "会同有关部门加强林业有害生物防治的宣传教育和知识普及工作，增强公众的林业有害生物防治意识", .require⟩
theorem cases_a57b32c2d1d4_7 : Cases norm_a57b32c2d1d4_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省林业主管部门应当每五年组织开展一次全省林业有害生物普查，建立健全普查档案数据库。 -/
def norm_a57b32c2d1d4_9 : Norm := ⟨"省林业主管部门", "每五年组织开展一次全省林业有害生物普查，建立健全普查档案数据库", .require⟩
theorem cases_a57b32c2d1d4_9 : Cases norm_a57b32c2d1d4_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　林业主管部门应当根据林业有害生物发生危害情况，科学布局林业有害生物监测站点，确定重点监测对象，划定监测责任区，对林业有害生物实施监测。 -/
def norm_a57b32c2d1d4_10 : Norm := ⟨"林业主管部门", "根据林业有害生物发生危害情况，科学布局林业有害生物监测站点，确定重点监测对象，划定监测责任区，对林业有害生物实施监测", .require⟩
theorem cases_a57b32c2d1d4_10 : Cases norm_a57b32c2d1d4_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　林业主管部门应当建立健全林业有害生物预警预报制度，根据林业有害生物监测结果，向本级人民政府和上级林业主管部门报告林业有害生物预警预报信息，并按照规定向社会发布。 -/
def norm_a57b32c2d1d4_12 : Norm := ⟨"林业主管部门", "建立健全林业有害生物预警预报制度，根据林业有害生物监测结果，向本级人民政府和上级林业主管部门报告林业有害生物预警预报信息，并按照规定向社会发布", .require⟩
theorem cases_a57b32c2d1d4_12 : Cases norm_a57b32c2d1d4_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　省林业主管部门应当根据国家检疫性林业有害生物名单和本省林业有害生物疫情情况，确定和调整本省的补充名单，报国家林业主管部门备案，并向社会公布。 -/
def norm_a57b32c2d1d4_17 : Norm := ⟨"省林业主管部门", "根据国家检疫性林业有害生物名单和本省林业有害生物疫情情况，确定和调整本省的补充名单，报国家林业主管部门备案，并向社会公布", .require⟩
theorem cases_a57b32c2d1d4_17 : Cases norm_a57b32c2d1d4_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　省林业主管部门应当编制松材线虫病防治指南，加强对林业经营者、管理者的指导，规范松材线虫病疫区和疫木管理。 -/
def norm_a57b32c2d1d4_37 : Norm := ⟨"省林业主管部门", "编制松材线虫病防治指南，加强对林业经营者、管理者的指导，规范松材线虫病疫区和疫木管理", .require⟩
theorem cases_a57b32c2d1d4_37 : Cases norm_a57b32c2d1d4_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　省林业主管部门应当加强林业有害生物监管平台建设，统筹监测预警、防治防控、流程监管、应急处置等，实现信息共享，业务协同。 -/
def norm_a57b32c2d1d4_41 : Norm := ⟨"省林业主管部门", "加强林业有害生物监管平台建设，统筹监测预警、防治防控、流程监管、应急处置等，实现信息共享，业务协同", .require⟩
theorem cases_a57b32c2d1d4_41 : Cases norm_a57b32c2d1d4_41 .aligned .opposed := obligation _ _

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
-/
/- 原文节选　第五条　省林业行政主管部门应当建立林木种质资源库、种质资源保护区或者种质资源保护地，确定并公布具体林木种子的采摘期和采摘范围，合理开发利用名、特、优种质资源和野生种质资源。 -/
def norm_ad0f5e45c51b_5 : Norm := ⟨"省林业行政主管部门", "建立林木种质资源库、种质资源保护区或者种质资源保护地，确定并公布具体林木种子的采摘期和采摘范围，合理开发利用名、特、优种质资源和野生种质资源", .require⟩
theorem cases_ad0f5e45c51b_5 : Cases norm_ad0f5e45c51b_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当根据林业发展的需要制定林木种子发展规划，鼓励和支持单位或者个人进行林木良种的选育、技术开发和使用林木新品种、新技术，依法保护选育者的合法利益。 -/
def norm_ad0f5e45c51b_6 : Norm := ⟨"县级以上人民政府", "根据林业发展的需要制定林木种子发展规划，鼓励和支持单位或者个人进行林木良种的选育、技术开发和使用林木新品种、新技术，依法保护选育者的合法利益", .require⟩
theorem cases_ad0f5e45c51b_6 : Cases norm_ad0f5e45c51b_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上林业行政主管部门应当及时发布林木种子需求预测信息，提供技术咨询，定期发布本地区可利用的林木种质资源目录和推广品种名录，对林木种子抽查检验的结果向社会公布，积极引导生产者、使用者选育、使用林木良种。 -/
def norm_ad0f5e45c51b_8 : Norm := ⟨"县级以上林业行政主管部门", "及时发布林木种子需求预测信息，提供技术咨询，定期发布本地区可利用的林木种质资源目录和推广品种名录，对林木种子抽查检验的结果向社会公布，积极引导生产者、使用者选育、使用林木良种", .require⟩
theorem cases_ad0f5e45c51b_8 : Cases norm_ad0f5e45c51b_8 .aligned .opposed := obligation _ _

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
-/
/- 原文节选　第四条　各级人民政府应当加强对母婴保健工作的领导，将母婴保健事业纳入本地区国民经济和社会发展计划，逐步增加对母婴保健事业的投入，完善行政管理，建立健全技术服务体系，实行母婴保健保偿责任制，组织、协调有关部门做好母婴保健工作。 -/
def norm_e4c371b8f299_4 : Norm := ⟨"各级人民政府", "加强对母婴保健工作的领导，将母婴保健事业纳入本地区国民经济和社会发展计划，逐步增加对母婴保健事业的投入，完善行政管理，建立健全技术服务体系，实行母婴保健保偿责任制，组织、协调有关部门做好母婴保健工作", .require⟩
theorem cases_e4c371b8f299_4 : Cases norm_e4c371b8f299_4 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　医疗保健机构应当按照市以上卫生行政部门划定的区域，负责对育龄妇女和孕产妇提供医疗保健服务。 -/
def norm_e4c371b8f299_14 : Norm := ⟨"医疗保健机构", "按照市以上卫生行政部门划定的区域，负责对育龄妇女和孕产妇提供医疗保健服务", .require⟩
theorem cases_e4c371b8f299_14 : Cases norm_e4c371b8f299_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　医疗保健机构应当执行卫生行政部门制定的有关孕产妇保健技术管理常规，建立健全各项规章制度，认真履行职责。 -/
def norm_e4c371b8f299_15 : Norm := ⟨"医疗保健机构", "执行卫生行政部门制定的有关孕产妇保健技术管理常规，建立健全各项规章制度，认真履行职责", .require⟩
theorem cases_e4c371b8f299_15 : Cases norm_e4c371b8f299_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　医疗保健机构应当宣传科学育儿知识，推选和支持母乳喂养，为新生儿生长发育提供医疗保健服务。 -/
def norm_e4c371b8f299_21 : Norm := ⟨"医疗保健机构", "宣传科学育儿知识，推选和支持母乳喂养，为新生儿生长发育提供医疗保健服务", .require⟩
theorem cases_e4c371b8f299_21 : Cases norm_e4c371b8f299_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　母婴保健医学技术鉴定委员会应当在收到鉴定申请之日起30日内作出医学技术鉴定结论。 -/
def norm_e4c371b8f299_29 : Norm := ⟨"母婴保健医学技术鉴定委员会", "在收到鉴定申请之日起30日内作出医学技术鉴定结论", .require⟩
theorem cases_e4c371b8f299_29 : Cases norm_e4c371b8f299_29 .aligned .opposed := obligation _ _

/- 《辽宁省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
-/
/- 原文节选　第三条　各级人民政府应当将民办教育事业纳入国民经济和社会发展规划，实行积极鼓励、大力支持、正确引导、依法管理的方针，及时研究解决民办教育发展中的重大问题。 -/
def norm_91b213a26f54_3 : Norm := ⟨"各级人民政府", "将民办教育事业纳入国民经济和社会发展规划，实行积极鼓励、大力支持、正确引导、依法管理的方针，及时研究解决民办教育发展中的重大问题", .require⟩
theorem cases_91b213a26f54_3 : Cases norm_91b213a26f54_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　民办学校应当遵守法律、法规和规章，贯彻国家的教育方针，保证教育教学质量，致力于培养社会主义建设各类人才。 -/
def norm_91b213a26f54_5 : Norm := ⟨"民办学校", "遵守法律、法规和规章，贯彻国家的教育方针，保证教育教学质量，致力于培养社会主义建设各类人才", .require⟩
theorem cases_91b213a26f54_5 : Cases norm_91b213a26f54_5 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　民办学校应当严格遵守国家以及省有关法律、法规，提供符合标准的校舍和教育教学设施、设备，提供安全的教育教学环境，切实保障受教育者的人身安全和财产安全。 -/
def norm_91b213a26f54_12 : Norm := ⟨"民办学校", "严格遵守国家以及省有关法律、法规，提供符合标准的校舍和教育教学设施、设备，提供安全的教育教学环境，切实保障受教育者的人身安全和财产安全", .require⟩
theorem cases_91b213a26f54_12 : Cases norm_91b213a26f54_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　民办学校应当与聘任的教师、职员签订聘任合同，明确双方的具体权利和义务。 -/
def norm_91b213a26f54_13 : Norm := ⟨"民办学校", "与聘任的教师、职员签订聘任合同，明确双方的具体权利和义务", .require⟩
theorem cases_91b213a26f54_13 : Cases norm_91b213a26f54_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　民办学校应当依法保障教职工的工资、福利待遇，并为教职工缴纳社会保险费。 -/
def norm_91b213a26f54_15 : Norm := ⟨"民办学校", "依法保障教职工的工资、福利待遇，并为教职工缴纳社会保险费", .require⟩
theorem cases_91b213a26f54_15 : Cases norm_91b213a26f54_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　民办学校应当依法建立财务、会计制度和资产管理制度，聘任具有从业资格的专职财务人员，对举办者投入的办学资产、国有资产、受赠的财产、收取的费用以及办学积累等应分别登记建账。 -/
def norm_91b213a26f54_17 : Norm := ⟨"民办学校", "依法建立财务、会计制度和资产管理制度，聘任具有从业资格的专职财务人员，对举办者投入的办学资产、国有资产、受赠的财产、收取的费用以及办学积累等应分别登记建账", .require⟩
theorem cases_91b213a26f54_17 : Cases norm_91b213a26f54_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　民办学校应当严格执行国家、省有关收费、退费方面的规定。 -/
def norm_91b213a26f54_18 : Norm := ⟨"民办学校", "严格执行国家、省有关收费、退费方面的规定", .require⟩
theorem cases_91b213a26f54_18 : Cases norm_91b213a26f54_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　民办学校必须按照《中华人民共和国广告法》等相关法律、法规的规定，发布广告和招生简章。 -/
def norm_91b213a26f54_21 : Norm := ⟨"民办学校", "按照《中华人民共和国广告法》等相关法律、法规的规定，发布广告和招生简章", .require⟩
theorem cases_91b213a26f54_21 : Cases norm_91b213a26f54_21 .aligned .opposed := obligation _ _

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
-/
/- 原文节选　第二十五条　气象灾害防御重点单位应当根据气象灾害情况和气象灾害应急预案，组织实施本单位的应急处置工作，加强对防御重点部位和关键环节的巡查，保障运营安全。 -/
def norm_bb2b6795256d_25 : Norm := ⟨"气象灾害防御重点单位", "根据气象灾害情况和气象灾害应急预案，组织实施本单位的应急处置工作，加强对防御重点部位和关键环节的巡查，保障运营安全", .require⟩
theorem cases_bb2b6795256d_25 : Cases norm_bb2b6795256d_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　学校应当在教育部门、气象主管机构的指导下，将气象灾害防御知识融入有关课程和课外教育活动，定期开展科普宣传、应急演练等活动，培养和提高学生的气象灾害防范意识和应对能力。 -/
def norm_bb2b6795256d_29 : Norm := ⟨"学校", "在教育部门、气象主管机构的指导下，将气象灾害防御知识融入有关课程和课外教育活动，定期开展科普宣传、应急演练等活动，培养和提高学生的气象灾害防范意识和应对能力", .require⟩
theorem cases_bb2b6795256d_29 : Cases norm_bb2b6795256d_29 .aligned .opposed := obligation _ _

/- 《辽宁省水产苗种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c711135b
-/
/- 原文节选　第五条　县级以上人民政府应当加强水产优良品种体系建设，根据水产养殖需要制定水产优良品种发展规划，鼓励和支持单位或者个人进行水产优良品种的选育、技术开发，实现水产苗种生产标准化、产业化。 -/
def norm_24cfc3f36006_5 : Norm := ⟨"县级以上人民政府", "加强水产优良品种体系建设，根据水产养殖需要制定水产优良品种发展规划，鼓励和支持单位或者个人进行水产优良品种的选育、技术开发，实现水产苗种生产标准化、产业化", .require⟩
theorem cases_24cfc3f36006_5 : Cases norm_24cfc3f36006_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上渔业行政主管部门应当开展水产苗种病害监测和预报工作，组织检疫水产苗种和制定水产苗种病害防治预案，发现重大水产苗种病害及时向当地人民政府和上一级渔业行政主管部门报告并通报有关部门，防止水产苗种病害的传播和蔓延。 -/
def norm_24cfc3f36006_8 : Norm := ⟨"县级以上渔业行政主管部门", "开展水产苗种病害监测和预报工作，组织检疫水产苗种和制定水产苗种病害防治预案，发现重大水产苗种病害及时向当地人民政府和上一级渔业行政主管部门报告并通报有关部门，防止水产苗种病害的传播和蔓延", .require⟩
theorem cases_24cfc3f36006_8 : Cases norm_24cfc3f36006_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省渔业行政主管部门应当根据渔业资源状况制定渔业资源增殖放流规划，组织实施向自然水域放流水产苗种。 -/
def norm_24cfc3f36006_9 : Norm := ⟨"省渔业行政主管部门", "根据渔业资源状况制定渔业资源增殖放流规划，组织实施向自然水域放流水产苗种", .require⟩
theorem cases_24cfc3f36006_9 : Cases norm_24cfc3f36006_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省渔业行政主管部门应当规划和组织建设水产原种场、良种场。 -/
def norm_24cfc3f36006_10 : Norm := ⟨"省渔业行政主管部门", "规划和组织建设水产原种场、良种场", .require⟩
theorem cases_24cfc3f36006_10 : Cases norm_24cfc3f36006_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　水产苗种生产单位和个人应当按照水产苗种生产许可证规定的范围、种类等进行生产。 -/
def norm_24cfc3f36006_15 : Norm := ⟨"水产苗种生产单位和个人", "按照水产苗种生产许可证规定的范围、种类等进行生产", .require⟩
theorem cases_24cfc3f36006_15 : Cases norm_24cfc3f36006_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　水产苗种生产单位和个人应当对生产的水产苗种按照相关标准进行质量检验，检验合格后方可销售。 -/
def norm_24cfc3f36006_18 : Norm := ⟨"水产苗种生产单位和个人", "对生产的水产苗种按照相关标准进行质量检验，检验合格后方可销售", .require⟩
theorem cases_24cfc3f36006_18 : Cases norm_24cfc3f36006_18 .aligned .opposed := obligation _ _

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
-/
/- 原文节选　第三十二条　水利工程管理单位应当严格执行防汛抗旱调度指令。 -/
def norm_9e757a629462_32 : Norm := ⟨"水利工程管理单位", "严格执行防汛抗旱调度指令", .require⟩
theorem cases_9e757a629462_32 : Cases norm_9e757a629462_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　水利工程管理单位应当综合运用卫星遥感、视频监控等技术，对重要的水库大坝、水闸、堤防、泵站以及险工险段等水利工程进行实时监测预警，保障水利工程安全运行。 -/
def norm_9e757a629462_33 : Norm := ⟨"水利工程管理单位", "综合运用卫星遥感、视频监控等技术，对重要的水库大坝、水闸、堤防、泵站以及险工险段等水利工程进行实时监测预警，保障水利工程安全运行", .require⟩
theorem cases_9e757a629462_33 : Cases norm_9e757a629462_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　水利工程管理单位不得擅自改变水利工程的设计和使用功能。 -/
def norm_9e757a629462_36 : Norm := ⟨"水利工程管理单位", "擅自改变水利工程的设计和使用功能", .forbid⟩
theorem cases_9e757a629462_36 : Cases norm_9e757a629462_36 .opposed .aligned := prohibition _ _

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
-/
/- 原文节选　第六条　各级人民政府及其有关部门应当加强水土保持宣传和教育工作，普及水土保持科学知识，增强公众水土保持意识，支持有关高等院校、科研单位开展水土保持科学技术研究，培养水土保持科学技术人才，推广先进实用新技术、新工艺、新材料，提高水土保持科学技术服务水平。 -/
def norm_f7223c0aa50d_6 : Norm := ⟨"各级人民政府及其有关部门", "加强水土保持宣传和教育工作，普及水土保持科学知识，增强公众水土保持意识，支持有关高等院校、科研单位开展水土保持科学技术研究，培养水土保持科学技术人才，推广先进实用新技术、新工艺、新材料，提高水土保持科学技术服务水平", .require⟩
theorem cases_f7223c0aa50d_6 : Cases norm_f7223c0aa50d_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省水行政主管部门应当每五年开展一次全省水土流失调查并公告调查结果。 -/
def norm_f7223c0aa50d_7 : Norm := ⟨"省水行政主管部门", "每五年开展一次全省水土流失调查并公告调查结果", .require⟩
theorem cases_f7223c0aa50d_7 : Cases norm_f7223c0aa50d_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　省水行政主管部门应当合理设置监测站点，健全完善全省水土保持监测网络，开展水土流失动态监测，并充分利用气象、自然资源、生态环境、林业草原、水文等监测资源成果，定期发布水土保持监测公告。 -/
def norm_f7223c0aa50d_30 : Norm := ⟨"省水行政主管部门", "合理设置监测站点，健全完善全省水土保持监测网络，开展水土流失动态监测，并充分利用气象、自然资源、生态环境、林业草原、水文等监测资源成果，定期发布水土保持监测公告", .require⟩
theorem cases_f7223c0aa50d_30 : Cases norm_f7223c0aa50d_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　水行政主管部门应当建立水土保持工作信息平台，向社会公开并接受群众监督。 -/
def norm_f7223c0aa50d_37 : Norm := ⟨"水行政主管部门", "建立水土保持工作信息平台，向社会公开并接受群众监督", .require⟩
theorem cases_f7223c0aa50d_37 : Cases norm_f7223c0aa50d_37 .aligned .opposed := obligation _ _

/- 《辽宁省水文条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
-/
/- 原文节选　第十条　水文机构应当对水功能区、饮用水水源保护区、重要取水口、入河排污口、跨界河流断面的水量、水质进行动态监测、评价，并将监测、评价结果报送水行政主管部门。 -/
def norm_5448d1d67fce_10 : Norm := ⟨"水文机构", "对水功能区、饮用水水源保护区、重要取水口、入河排污口、跨界河流断面的水量、水质进行动态监测、评价，并将监测、评价结果报送水行政主管部门", .require⟩
theorem cases_5448d1d67fce_10 : Cases norm_5448d1d67fce_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　水文机构应当建立健全水文监测应急保障机制，对突发水污染事件、水环境生态变化进行跟踪监测和调查，及时将监测、调查情况和处理建议报所在地水行政主管部门和生态环境主管部门。 -/
def norm_5448d1d67fce_11 : Norm := ⟨"水文机构", "建立健全水文监测应急保障机制，对突发水污染事件、水环境生态变化进行跟踪监测和调查，及时将监测、调查情况和处理建议报所在地水行政主管部门和生态环境主管部门", .require⟩
theorem cases_5448d1d67fce_11 : Cases norm_5448d1d67fce_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　水文机构应当建立健全水情自动测报系统，采用现代科学技术对水文信息进行实时遥测、传送和处理，提高水情测报速度和预报精度。 -/
def norm_5448d1d67fce_12 : Norm := ⟨"水文机构", "建立健全水情自动测报系统，采用现代科学技术对水文信息进行实时遥测、传送和处理，提高水情测报速度和预报精度", .require⟩
theorem cases_5448d1d67fce_12 : Cases norm_5448d1d67fce_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何单位和个人不得侵占、毁坏、擅自移动或者擅自使用水文监测设施。 -/
def norm_5448d1d67fce_21 : Norm := ⟨"任何单位和个人", "侵占、毁坏、擅自移动或者擅自使用水文监测设施", .forbid⟩
theorem cases_5448d1d67fce_21 : Cases norm_5448d1d67fce_21 .opposed .aligned := prohibition _ _

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
-/
/- 原文节选　第二十八条　农业主管部门和其他有关部门应当采取措施，指导农业生产者科学、合理施用化肥和农药，推广测土配方施肥技术和高效低毒低残留农药，控制化肥和农药的过量使用，防止污染水体。 -/
def norm_759fe2726129_28 : Norm := ⟨"农业主管部门和其他有关部门", "采取措施，指导农业生产者科学、合理施用化肥和农药，推广测土配方施肥技术和高效低毒低残留农药，控制化肥和农药的过量使用，防止污染水体", .require⟩
theorem cases_759fe2726129_28 : Cases norm_759fe2726129_28 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　负有水污染防治监督管理职责的部门应当按照各自职责对排污口、水污染防治设施、固体废物贮存和处置设施以及有毒有害物质存放场所进行环境安全监督检查。 -/
def norm_759fe2726129_41 : Norm := ⟨"负有水污染防治监督管理职责的部门", "按照各自职责对排污口、水污染防治设施、固体废物贮存和处置设施以及有毒有害物质存放场所进行环境安全监督检查", .require⟩
theorem cases_759fe2726129_41 : Cases norm_759fe2726129_41 .aligned .opposed := obligation _ _

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
-/
/- 原文节选　第五条　水行政主管部门应当编制河道整治、岸线保护与利用、采砂等专业规划，报本级人民政府批准，并向社会公布。 -/
def norm_5f86fcfe0080_5 : Norm := ⟨"水行政主管部门", "编制河道整治、岸线保护与利用、采砂等专业规划，报本级人民政府批准，并向社会公布", .require⟩
theorem cases_5f86fcfe0080_5 : Cases norm_5f86fcfe0080_5 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　水行政主管部门应当会同有关部门根据河道整治规划，制定河道整治年度计划，报本级人民政府批准后实施。 -/
def norm_5f86fcfe0080_19 : Norm := ⟨"水行政主管部门", "会同有关部门根据河道整治规划，制定河道整治年度计划，报本级人民政府批准后实施", .require⟩
theorem cases_5f86fcfe0080_19 : Cases norm_5f86fcfe0080_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　水行政主管部门应当根据河道采砂规划和本地实际情况，确定河道采砂禁采区和禁采期，并向社会公告。 -/
def norm_5f86fcfe0080_24 : Norm := ⟨"水行政主管部门", "根据河道采砂规划和本地实际情况，确定河道采砂禁采区和禁采期，并向社会公告", .require⟩
theorem cases_5f86fcfe0080_24 : Cases norm_5f86fcfe0080_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　采砂权人应当按照规定的开采地点、期限、范围、深度、数量、作业方式和弃料处理、砂石堆放等要求进行作业，服从防洪调度，保证行洪安全。 -/
def norm_5f86fcfe0080_29 : Norm := ⟨"采砂权人", "按照规定的开采地点、期限、范围、深度、数量、作业方式和弃料处理、砂石堆放等要求进行作业，服从防洪调度，保证行洪安全", .require⟩
theorem cases_5f86fcfe0080_29 : Cases norm_5f86fcfe0080_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　水行政主管部门应当建立河道检查制度，定期组织有关部门对本行政区域内河道保护、整治、利用等情况开展巡查和检查。 -/
def norm_5f86fcfe0080_33 : Norm := ⟨"水行政主管部门", "建立河道检查制度，定期组织有关部门对本行政区域内河道保护、整治、利用等情况开展巡查和检查", .require⟩
theorem cases_5f86fcfe0080_33 : Cases norm_5f86fcfe0080_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　省水行政主管部门应当按照国家有关规定加强全省河道管理数据信息管理。 -/
def norm_5f86fcfe0080_34 : Norm := ⟨"省水行政主管部门", "按照国家有关规定加强全省河道管理数据信息管理", .require⟩
theorem cases_5f86fcfe0080_34 : Cases norm_5f86fcfe0080_34 .aligned .opposed := obligation _ _

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
-/
/- 原文节选　第二十六条　法律援助机构应当实行便民窗口化服务，提高服务效率。 -/
def norm_0d78b7c20544_26 : Norm := ⟨"法律援助机构", "实行便民窗口化服务，提高服务效率", .require⟩
theorem cases_0d78b7c20544_26 : Cases norm_0d78b7c20544_26 .aligned .opposed := obligation _ _

/- 《辽宁省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
-/
/- 原文节选　第七条　省自然资源主管部门应当会同有关部门建立全省统一的卫星导航定位基准服务系统，并免费向社会提供导航定位基准信息公共服务。 -/
def norm_fa85c2912a87_7 : Norm := ⟨"省自然资源主管部门", "会同有关部门建立全省统一的卫星导航定位基准服务系统，并免费向社会提供导航定位基准信息公共服务", .require⟩
theorem cases_fa85c2912a87_7 : Cases norm_fa85c2912a87_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　自然资源主管部门应当向有关部门提供已建的永久性测量标志、卫星导航定位基准站、测绘专用仪器计量检定场的分布信息。 -/
def norm_fa85c2912a87_9 : Norm := ⟨"自然资源主管部门", "向有关部门提供已建的永久性测量标志、卫星导航定位基准站、测绘专用仪器计量检定场的分布信息", .require⟩
theorem cases_fa85c2912a87_9 : Cases norm_fa85c2912a87_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　任何单位和个人不得损毁测绘地理信息基础设施，或者从事危害测绘地理信息基础设施安全和使用效能的活动。 -/
def norm_fa85c2912a87_10 : Norm := ⟨"任何单位和个人", "损毁测绘地理信息基础设施，或者从事危害测绘地理信息基础设施安全和使用效能的活动", .forbid⟩
theorem cases_fa85c2912a87_10 : Cases norm_fa85c2912a87_10 .opposed .aligned := prohibition _ _

/- 原文节选　第十一条　自然资源主管部门应当会同本级发展改革、财政等部门，根据国家和上一级人民政府的基础测绘规划及本级人民政府的国民经济和社会发展规划，组织编制本行政区域的基础测绘规划，报本级人民政府批准后组织实施。 -/
def norm_fa85c2912a87_11 : Norm := ⟨"自然资源主管部门", "会同本级发展改革、财政等部门，根据国家和上一级人民政府的基础测绘规划及本级人民政府的国民经济和社会发展规划，组织编制本行政区域的基础测绘规划，报本级人民政府批准后组织实施", .require⟩
theorem cases_fa85c2912a87_11 : Cases norm_fa85c2912a87_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　自然资源主管部门应当根据突发事件应对工作需要，建立健全应急测绘保障机制，制定应急测绘保障预案。 -/
def norm_fa85c2912a87_18 : Norm := ⟨"自然资源主管部门", "根据突发事件应对工作需要，建立健全应急测绘保障机制，制定应急测绘保障预案", .require⟩
theorem cases_fa85c2912a87_18 : Cases norm_fa85c2912a87_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　自然资源主管部门应当会同有关部门编制本行政区域年度基础地理信息的遥感影像资料采购计划，加强基础地理信息的遥感影像资料获取与分发的统筹协调，做好基础地理信息的遥感影像资料应急保障工作，配备相应的装备和器材，组织开展培训和演练，提高基础地理信息的遥感影像资料应急保障服务能力。 -/
def norm_fa85c2912a87_19 : Norm := ⟨"自然资源主管部门", "会同有关部门编制本行政区域年度基础地理信息的遥感影像资料采购计划，加强基础地理信息的遥感影像资料获取与分发的统筹协调，做好基础地理信息的遥感影像资料应急保障工作，配备相应的装备和器材，组织开展培训和演练，提高基础地理信息的遥感影像资料应急保障服务能力", .require⟩
theorem cases_fa85c2912a87_19 : Cases norm_fa85c2912a87_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　中标的测绘单位应当按照合同约定履行义务，完成中标项目。 -/
def norm_fa85c2912a87_25 : Norm := ⟨"中标的测绘单位", "按照合同约定履行义务，完成中标项目", .require⟩
theorem cases_fa85c2912a87_25 : Cases norm_fa85c2912a87_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　自然资源主管部门应当依托云计算、大数据等现代信息技术，及时获取、处理、更新基础地理信息数据，增加地理信息供给，开放可公开的地理信息资源，通过政务服务网和地理信息公共服务平台向社会提供地理信息服务。 -/
def norm_fa85c2912a87_29 : Norm := ⟨"自然资源主管部门", "依托云计算、大数据等现代信息技术，及时获取、处理、更新基础地理信息数据，增加地理信息供给，开放可公开的地理信息资源，通过政务服务网和地理信息公共服务平台向社会提供地理信息服务", .require⟩
theorem cases_fa85c2912a87_29 : Cases norm_fa85c2912a87_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　自然资源主管部门应当会同有关部门，创新服务方式，推动地理信息应用，为政府履行经济调节、市场监管、社会管理、公共服务和生态保护等职能提供服务。 -/
def norm_fa85c2912a87_31 : Norm := ⟨"自然资源主管部门", "会同有关部门，创新服务方式，推动地理信息应用，为政府履行经济调节、市场监管、社会管理、公共服务和生态保护等职能提供服务", .require⟩
theorem cases_fa85c2912a87_31 : Cases norm_fa85c2912a87_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　互联网地图服务单位应当使用经依法审核批准的地图，建立地图数据安全管理制度，采取安全保障措施，定期对互联网地图服务网站进行安全检测。 -/
def norm_fa85c2912a87_34 : Norm := ⟨"互联网地图服务单位", "使用经依法审核批准的地图，建立地图数据安全管理制度，采取安全保障措施，定期对互联网地图服务网站进行安全检测", .require⟩
theorem cases_fa85c2912a87_34 : Cases norm_fa85c2912a87_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　自然资源主管部门应当会同保密、国家安全等有关部门，加强对卫星导航定位基准站建设和运行维护的规范和指导，并依法对卫星导航定位基准站的备案信息进行核查。 -/
def norm_fa85c2912a87_35 : Norm := ⟨"自然资源主管部门", "会同保密、国家安全等有关部门，加强对卫星导航定位基准站建设和运行维护的规范和指导，并依法对卫星导航定位基准站的备案信息进行核查", .require⟩
theorem cases_fa85c2912a87_35 : Cases norm_fa85c2912a87_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　测绘单位应当在测绘地理信息项目实施前，向项目所在地自然资源主管部门备案。 -/
def norm_fa85c2912a87_36 : Norm := ⟨"测绘单位", "在测绘地理信息项目实施前，向项目所在地自然资源主管部门备案", .require⟩
theorem cases_fa85c2912a87_36 : Cases norm_fa85c2912a87_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　自然资源主管部门应当健全测绘地理信息违法行为投诉和举报制度，公开投诉举报方式，并对接到的投诉和举报依法进行处理。 -/
def norm_fa85c2912a87_37 : Norm := ⟨"自然资源主管部门", "健全测绘地理信息违法行为投诉和举报制度，公开投诉举报方式，并对接到的投诉和举报依法进行处理", .require⟩
theorem cases_fa85c2912a87_37 : Cases norm_fa85c2912a87_37 .aligned .opposed := obligation _ _

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
-/
/- 原文节选　第六条　海洋渔业船舶设计单位应当确保船体结构、安全性能、动力装置等与作业类型和作业场所相适应，船型符合安全要求。 -/
def norm_5b40b9fb44f8_6 : Norm := ⟨"海洋渔业船舶设计单位", "确保船体结构、安全性能、动力装置等与作业类型和作业场所相适应，船型符合安全要求", .require⟩
theorem cases_5b40b9fb44f8_6 : Cases norm_5b40b9fb44f8_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　渔业船舶检验机构应当根据法律、法规、规章和检验技术规范，遵循客观公正、科学规范、诚实信用的原则开展检验，严格保证检验完成时，图纸符合检验技术规范要求、船舶与图纸相符、证书与实船相符。 -/
def norm_5b40b9fb44f8_7 : Norm := ⟨"渔业船舶检验机构", "根据法律、法规、规章和检验技术规范，遵循客观公正、科学规范、诚实信用的原则开展检验，严格保证检验完成时，图纸符合检验技术规范要求、船舶与图纸相符、证书与实船相符", .require⟩
theorem cases_5b40b9fb44f8_7 : Cases norm_5b40b9fb44f8_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　渔业渔政主管部门应当按照国家和省有关规定，依法办理海洋渔业船舶登记，优化审批流程，提高登记管理和服务水平，保障船舶当事人合法权益。 -/
def norm_5b40b9fb44f8_9 : Norm := ⟨"渔业渔政主管部门", "按照国家和省有关规定，依法办理海洋渔业船舶登记，优化审批流程，提高登记管理和服务水平，保障船舶当事人合法权益", .require⟩
theorem cases_5b40b9fb44f8_9 : Cases norm_5b40b9fb44f8_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　渔业渔政主管部门与海事部门应当按照职责分工，加强网位仪、船舶自动识别系统、船员等管理协同，共同防范海洋渔业船舶和商船碰撞事故发生，保障相关人员生命财产安全。 -/
def norm_5b40b9fb44f8_15 : Norm := ⟨"渔业渔政主管部门与海事部门", "按照职责分工，加强网位仪、船舶自动识别系统、船员等管理协同，共同防范海洋渔业船舶和商船碰撞事故发生，保障相关人员生命财产安全", .require⟩
theorem cases_5b40b9fb44f8_15 : Cases norm_5b40b9fb44f8_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　船籍港地渔业渔政主管部门应当加强异地作业海洋渔业船舶监管，督促其依法从事渔业生产。 -/
def norm_5b40b9fb44f8_19 : Norm := ⟨"船籍港地渔业渔政主管部门", "加强异地作业海洋渔业船舶监管，督促其依法从事渔业生产", .require⟩
theorem cases_5b40b9fb44f8_19 : Cases norm_5b40b9fb44f8_19 .aligned .opposed := obligation _ _

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
-/
/- 原文节选　第二十七条　洗染业经营者应当与消费者共同确认洗染前的衣物状况，并在服务单据中注明。 -/
def norm_7a9adcfda7c8_27 : Norm := ⟨"洗染业经营者", "与消费者共同确认洗染前的衣物状况，并在服务单据中注明", .require⟩
theorem cases_7a9adcfda7c8_27 : Cases norm_7a9adcfda7c8_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　有关行政管理部门应当按照有关规定加强消费者权益保护领域信用体系建设，建立守信激励和失信惩戒联动机制，将经营者守法诚信和违法失信的信息录入公共信用信息系统，对经营者信用状况进行分类分级、动态监管。 -/
def norm_7a9adcfda7c8_35 : Norm := ⟨"有关行政管理部门", "按照有关规定加强消费者权益保护领域信用体系建设，建立守信激励和失信惩戒联动机制，将经营者守法诚信和违法失信的信息录入公共信用信息系统，对经营者信用状况进行分类分级、动态监管", .require⟩
theorem cases_7a9adcfda7c8_35 : Cases norm_7a9adcfda7c8_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市场监督管理部门应当会同有关行政管理部门指导和督促在商场、市场、旅游景区、社区等生活消费集中区域建立消费维权服务站，定期对有关人员进行业务知识培训，提高消费维权效率。 -/
def norm_7a9adcfda7c8_36 : Norm := ⟨"市场监督管理部门", "会同有关行政管理部门指导和督促在商场、市场、旅游景区、社区等生活消费集中区域建立消费维权服务站，定期对有关人员进行业务知识培训，提高消费维权效率", .require⟩
theorem cases_7a9adcfda7c8_36 : Cases norm_7a9adcfda7c8_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　有关行政管理部门应当在各自职责范围内制定年度抽查检验计划，定期或者不定期对经营者提供的商品和服务进行抽查检验，并及时通过大众传播媒介向社会公布抽查检验结果。 -/
def norm_7a9adcfda7c8_37 : Norm := ⟨"有关行政管理部门", "在各自职责范围内制定年度抽查检验计划，定期或者不定期对经营者提供的商品和服务进行抽查检验，并及时通过大众传播媒介向社会公布抽查检验结果", .require⟩
theorem cases_7a9adcfda7c8_37 : Cases norm_7a9adcfda7c8_37 .aligned .opposed := obligation _ _

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
-/
/- 原文节选　第六条　各级人民政府应当组织开展经常性的消防宣传教育，提高公民的消防安全意识。 -/
def norm_7de84bb45287_6 : Norm := ⟨"各级人民政府", "组织开展经常性的消防宣传教育，提高公民的消防安全意识", .require⟩
theorem cases_7de84bb45287_6 : Cases norm_7de84bb45287_6 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　消防救援机构应当将容易造成群死群伤火灾的人员密集场所、易燃易爆单位、高层和地下公共建筑等确定为火灾高危单位。 -/
def norm_7de84bb45287_15 : Norm := ⟨"消防救援机构", "将容易造成群死群伤火灾的人员密集场所、易燃易爆单位、高层和地下公共建筑等确定为火灾高危单位", .require⟩
theorem cases_7de84bb45287_15 : Cases norm_7de84bb45287_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府应当将消防站、消防供水、消防车通道、消防通信等公共消防设施与其他市政基础设施统一规划，按照消防规划和技术标准同步设计和建设，并进行维护管理。 -/
def norm_7de84bb45287_20 : Norm := ⟨"各级人民政府", "将消防站、消防供水、消防车通道、消防通信等公共消防设施与其他市政基础设施统一规划，按照消防规划和技术标准同步设计和建设，并进行维护管理", .require⟩
theorem cases_7de84bb45287_20 : Cases norm_7de84bb45287_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　公共交通工具经营者应当按照有关规定在公共交通工具上配备完好有效的消防器材和逃生救助设施。 -/
def norm_7de84bb45287_35 : Norm := ⟨"公共交通工具经营者", "按照有关规定在公共交通工具上配备完好有效的消防器材和逃生救助设施", .require⟩
theorem cases_7de84bb45287_35 : Cases norm_7de84bb45287_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　各级人民政府应当采取措施加强农村消防水源、适合消防车通行的道路等公共消防设施建设，提高农村防火灭火能力。 -/
def norm_7de84bb45287_37 : Norm := ⟨"各级人民政府", "采取措施加强农村消防水源、适合消防车通行的道路等公共消防设施建设，提高农村防火灭火能力", .require⟩
theorem cases_7de84bb45287_37 : Cases norm_7de84bb45287_37 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　应急管理部门和消防救援机构应当按照国家有关规定，指导化工园区、危险化学品企业进行安全风险隐患排查评估，推动危险化学品企业履行消防安全职责，指导企业加强专职消防队建设，组织开展灭火救援演练，提升专业灭火救援能力。 -/
def norm_7de84bb45287_55 : Norm := ⟨"应急管理部门和消防救援机构", "按照国家有关规定，指导化工园区、危险化学品企业进行安全风险隐患排查评估，推动危险化学品企业履行消防安全职责，指导企业加强专职消防队建设，组织开展灭火救援演练，提升专业灭火救援能力", .require⟩
theorem cases_7de84bb45287_55 : Cases norm_7de84bb45287_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　消防救援机构和有关行业主管部门应当按照各自职责，加强对容易造成群死群伤火灾的人员密集场所、易燃易爆单位、高层和地下公共建筑等火灾高危单位的消防安全检查，及时发现并督促整改火灾隐患。 -/
def norm_7de84bb45287_56 : Norm := ⟨"消防救援机构和有关行业主管部门", "按照各自职责，加强对容易造成群死群伤火灾的人员密集场所、易燃易爆单位、高层和地下公共建筑等火灾高危单位的消防安全检查，及时发现并督促整改火灾隐患", .require⟩
theorem cases_7de84bb45287_56 : Cases norm_7de84bb45287_56 .aligned .opposed := obligation _ _

/- 《辽宁省涉案物品估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128690f0f27b4
-/
/- 原文节选　第六条　涉案物品的估价人员必须由省物价部门统一组织考试。 -/
def norm_a171c15d6162_6 : Norm := ⟨"涉案物品的估价人员", "由省物价部门统一组织考试", .require⟩
theorem cases_a171c15d6162_6 : Cases norm_a171c15d6162_6 .aligned .opposed := obligation _ _

/- 《辽宁省渔业船舶监督检验条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859368a1898
-/
/- 原文节选　第十六条　渔业船舶检验人员必须具备相应的专业知识和检验技能，并经国家渔业船舶检验局考核，取得由国家渔业船舶检验局统一制发的验船人员资格证书。 -/
def norm_31a9e93aeb2b_16 : Norm := ⟨"渔业船舶检验人员", "具备相应的专业知识和检验技能，并经国家渔业船舶检验局考核，取得由国家渔业船舶检验局统一制发的验船人员资格证书", .require⟩
theorem cases_31a9e93aeb2b_16 : Cases norm_31a9e93aeb2b_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　渔业船舶检验及其他执法人员应当忠于职守、秉公办事。 -/
def norm_31a9e93aeb2b_21 : Norm := ⟨"渔业船舶检验及其他执法人员", "忠于职守、秉公办事", .require⟩
theorem cases_31a9e93aeb2b_21 : Cases norm_31a9e93aeb2b_21 .aligned .opposed := obligation _ _

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
-/
/- 原文节选　第六条　各级人民政府应当加强湿地保护宣传教育，普及湿地保护知识，提高公众湿地保护意识。 -/
def norm_bf7631348d3d_6 : Norm := ⟨"各级人民政府", "加强湿地保护宣传教育，普及湿地保护知识，提高公众湿地保护意识", .require⟩
theorem cases_bf7631348d3d_6 : Cases norm_bf7631348d3d_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　林业草原主管部门应当在列入湿地保护名录的湿地周边设立保护标志，标明湿地名称、类型、保护级别、保护范围、保护责任单位、监督电话等。 -/
def norm_bf7631348d3d_11 : Norm := ⟨"林业草原主管部门", "在列入湿地保护名录的湿地周边设立保护标志，标明湿地名称、类型、保护级别、保护范围、保护责任单位、监督电话等", .require⟩
theorem cases_bf7631348d3d_11 : Cases norm_bf7631348d3d_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　林业草原主管部门应当会同有关部门编制本行政区域内的湿地保护规划，报同级人民政府批准后组织实施。 -/
def norm_bf7631348d3d_12 : Norm := ⟨"林业草原主管部门", "会同有关部门编制本行政区域内的湿地保护规划，报同级人民政府批准后组织实施", .require⟩
theorem cases_bf7631348d3d_12 : Cases norm_bf7631348d3d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省林业草原主管部门应当建立湿地保护专家库，成立湿地保护专家委员会，实行专家资源共享。 -/
def norm_bf7631348d3d_13 : Norm := ⟨"省林业草原主管部门", "建立湿地保护专家库，成立湿地保护专家委员会，实行专家资源共享", .require⟩
theorem cases_bf7631348d3d_13 : Cases norm_bf7631348d3d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　省林业草原主管部门应当统筹规划湿地监测站（点）设置，建立省级重要湿地监测网络。 -/
def norm_bf7631348d3d_16 : Norm := ⟨"省林业草原主管部门", "统筹规划湿地监测站（点）设置，建立省级重要湿地监测网络", .require⟩
theorem cases_bf7631348d3d_16 : Cases norm_bf7631348d3d_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级人民政府和水行政主管部门应当因地制宜采取水系连通、清淤疏浚、水源涵养与水土保持等治理修复措施，严格控制河流源头和蓄滞洪区、水土流失严重区等区域的湿地开发利用活动，减轻对湿地及其生物多样性的不利影响。 -/
def norm_bf7631348d3d_21 : Norm := ⟨"各级人民政府和水行政主管部门", "因地制宜采取水系连通、清淤疏浚、水源涵养与水土保持等治理修复措施，严格控制河流源头和蓄滞洪区、水土流失严重区等区域的湿地开发利用活动，减轻对湿地及其生物多样性的不利影响", .require⟩
theorem cases_bf7631348d3d_21 : Cases norm_bf7631348d3d_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府和住房城乡建设主管部门应当采取城市水系治理和生态修复等措施，提升城市湿地生态质量，发挥城市湿地雨洪调蓄、净化水质、休闲游憩、科普教育等功能。 -/
def norm_bf7631348d3d_23 : Norm := ⟨"各级人民政府和住房城乡建设主管部门", "采取城市水系治理和生态修复等措施，提升城市湿地生态质量，发挥城市湿地雨洪调蓄、净化水质、休闲游憩、科普教育等功能", .require⟩
theorem cases_bf7631348d3d_23 : Cases norm_bf7631348d3d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府及其有关部门应当采取措施，预防和控制人为活动对湿地及其生物多样性的不利影响，加强湿地污染防治，减缓人为因素和自然因素导致的湿地退化，维护湿地生态功能稳定。 -/
def norm_bf7631348d3d_26 : Norm := ⟨"各级人民政府及其有关部门", "采取措施，预防和控制人为活动对湿地及其生物多样性的不利影响，加强湿地污染防治，减缓人为因素和自然因素导致的湿地退化，维护湿地生态功能稳定", .require⟩
theorem cases_bf7631348d3d_26 : Cases norm_bf7631348d3d_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　各级人民政府应当按照国家和省有关规定、技术规范加强对小微湿地的保护和管理，对各类型小微湿地资源调查登记。 -/
def norm_bf7631348d3d_34 : Norm := ⟨"各级人民政府", "按照国家和省有关规定、技术规范加强对小微湿地的保护和管理，对各类型小微湿地资源调查登记", .require⟩
theorem cases_bf7631348d3d_34 : Cases norm_bf7631348d3d_34 .aligned .opposed := obligation _ _

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
-/
/- 原文节选　第七条　煤矿企业应当依法取得采矿许可证、安全生产许可证和营业执照后，方可从事生产活动。 -/
def norm_80cae21d12f7_7 : Norm := ⟨"煤矿企业", "依法取得采矿许可证、安全生产许可证和营业执照后，方可从事生产活动", .require⟩
theorem cases_80cae21d12f7_7 : Cases norm_80cae21d12f7_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　煤矿企业应当建立、健全安全生产教育和培训制度，按照规定对职工进行岗前、在岗、转（返）岗等安全生产教育和培训。 -/
def norm_80cae21d12f7_10 : Norm := ⟨"煤矿企业", "建立、健全安全生产教育和培训制度，按照规定对职工进行岗前、在岗、转（返）岗等安全生产教育和培训", .require⟩
theorem cases_80cae21d12f7_10 : Cases norm_80cae21d12f7_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省发展改革部门应当会同有关部门组织编制本省煤矿安全改造规划，并会同省煤矿安全生产监督管理部门、煤矿安全监察机构根据本省煤矿安全改造规划及上年度煤矿安全改造计划实施情况，提出本省煤矿安全改造年度计划。 -/
def norm_80cae21d12f7_14 : Norm := ⟨"省发展改革部门", "会同有关部门组织编制本省煤矿安全改造规划，并会同省煤矿安全生产监督管理部门、煤矿安全监察机构根据本省煤矿安全改造规划及上年度煤矿安全改造计划实施情况，提出本省煤矿安全改造年度计划", .require⟩
theorem cases_80cae21d12f7_14 : Cases norm_80cae21d12f7_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　煤矿企业应当建立、健全职业危害防治领导机构和职业危害防治管理机构，配备专职管理人员及必要的仪器设备，依法做好职业危害防治与管理工作。 -/
def norm_80cae21d12f7_15 : Norm := ⟨"煤矿企业", "建立、健全职业危害防治领导机构和职业危害防治管理机构，配备专职管理人员及必要的仪器设备，依法做好职业危害防治与管理工作", .require⟩
theorem cases_80cae21d12f7_15 : Cases norm_80cae21d12f7_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　煤矿企业应当按照国家和省有关规定提取、使用安全费用。 -/
def norm_80cae21d12f7_16 : Norm := ⟨"煤矿企业", "按照国家和省有关规定提取、使用安全费用", .require⟩
theorem cases_80cae21d12f7_16 : Cases norm_80cae21d12f7_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　煤矿企业应当按照国家有关规定建立、健全领导带班下井制度。 -/
def norm_80cae21d12f7_17 : Norm := ⟨"煤矿企业", "按照国家有关规定建立、健全领导带班下井制度", .require⟩
theorem cases_80cae21d12f7_17 : Cases norm_80cae21d12f7_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　煤矿企业应当建立、健全安全生产隐患排查、治理、报告和建档监控制度。 -/
def norm_80cae21d12f7_20 : Norm := ⟨"煤矿企业", "建立、健全安全生产隐患排查、治理、报告和建档监控制度", .require⟩
theorem cases_80cae21d12f7_20 : Cases norm_80cae21d12f7_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　煤矿企业应当按照规定逐级建立并落实隐患排查治理和监控责任制。 -/
def norm_80cae21d12f7_21 : Norm := ⟨"煤矿企业", "按照规定逐级建立并落实隐患排查治理和监控责任制", .require⟩
theorem cases_80cae21d12f7_21 : Cases norm_80cae21d12f7_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　煤矿企业应当加强对自然灾害的预防。 -/
def norm_80cae21d12f7_23 : Norm := ⟨"煤矿企业", "加强对自然灾害的预防", .require⟩
theorem cases_80cae21d12f7_23 : Cases norm_80cae21d12f7_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　煤矿安全生产监督管理部门应当建立安全生产隐患排查治理监督检查制度，定期组织开展对煤矿安全生产隐患排查治理情况的监督检查。 -/
def norm_80cae21d12f7_24 : Norm := ⟨"煤矿安全生产监督管理部门", "建立安全生产隐患排查治理监督检查制度，定期组织开展对煤矿安全生产隐患排查治理情况的监督检查", .require⟩
theorem cases_80cae21d12f7_24 : Cases norm_80cae21d12f7_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　煤矿安全生产监督管理部门应当制定安全生产监督检查计划和相关措施，按职责分工依法对煤矿企业的安全生产进行检查。 -/
def norm_80cae21d12f7_27 : Norm := ⟨"煤矿安全生产监督管理部门", "制定安全生产监督检查计划和相关措施，按职责分工依法对煤矿企业的安全生产进行检查", .require⟩
theorem cases_80cae21d12f7_27 : Cases norm_80cae21d12f7_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　煤矿安全生产监督管理部门应当建立举报制度，公开举报电话、信箱或者电子邮箱，受理有关煤矿安全生产的举报。 -/
def norm_80cae21d12f7_29 : Norm := ⟨"煤矿安全生产监督管理部门", "建立举报制度，公开举报电话、信箱或者电子邮箱，受理有关煤矿安全生产的举报", .require⟩
theorem cases_80cae21d12f7_29 : Cases norm_80cae21d12f7_29 .aligned .opposed := obligation _ _

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
-/
/- 原文节选　第六条　各级人民政府必须把爱国卫生工作纳入国民经济和社会发展的总体规划，分步实施，实行科学管理，逐步实现爱国卫生工作的经常化、制度化、规范化。 -/
def norm_e67428e3329d_6 : Norm := ⟨"各级人民政府", "把爱国卫生工作纳入国民经济和社会发展的总体规划，分步实施，实行科学管理，逐步实现爱国卫生工作的经常化、制度化、规范化", .require⟩
theorem cases_e67428e3329d_6 : Cases norm_e67428e3329d_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　爱卫会各成员单位应当在爱卫会的协调下，按照工作分工履行职责。 -/
def norm_e67428e3329d_9 : Norm := ⟨"爱卫会各成员单位", "在爱卫会的协调下，按照工作分工履行职责", .require⟩
theorem cases_e67428e3329d_9 : Cases norm_e67428e3329d_9 .aligned .opposed := obligation _ _

/- 《辽宁省牛河梁遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b341cc2086fa9
-/
/- 原文节选　第六条　省人民政府应当统筹文物保护等资金，支持牛河梁遗址考古发掘、研究阐释、保护展示、申遗等工作。 -/
def norm_0d324779ffc9_6 : Norm := ⟨"省人民政府", "统筹文物保护等资金，支持牛河梁遗址考古发掘、研究阐释、保护展示、申遗等工作", .require⟩
theorem cases_0d324779ffc9_6 : Cases norm_0d324779ffc9_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　朝阳市人民政府文物行政部门应当会同公安、自然资源、农业农村、生态环境、林业草原等部门，建立执法协作机制，开展联合执法，依法查处违法行为。 -/
def norm_0d324779ffc9_10 : Norm := ⟨"朝阳市人民政府文物行政部门", "会同公安、自然资源、农业农村、生态环境、林业草原等部门，建立执法协作机制，开展联合执法，依法查处违法行为", .require⟩
theorem cases_0d324779ffc9_10 : Cases norm_0d324779ffc9_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　朝阳市和牛河梁遗址所在地县级人民政府应当根据经济社会发展情况，统筹安排，有计划地组织牛河梁遗址保护范围内的居民搬迁，并予妥善安置。 -/
def norm_0d324779ffc9_11 : Norm := ⟨"朝阳市和牛河梁遗址所在地县级人民政府", "根据经济社会发展情况，统筹安排，有计划地组织牛河梁遗址保护范围内的居民搬迁，并予妥善安置", .require⟩
theorem cases_0d324779ffc9_11 : Cases norm_0d324779ffc9_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　牛河梁遗址保护管理机构应当运用多种方式，广泛开展宣传展示工作，增进公众对牛河梁遗址的认识和了解。 -/
def norm_0d324779ffc9_14 : Norm := ⟨"牛河梁遗址保护管理机构", "运用多种方式，广泛开展宣传展示工作，增进公众对牛河梁遗址的认识和了解", .require⟩
theorem cases_0d324779ffc9_14 : Cases norm_0d324779ffc9_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　朝阳市人民政府应当加大牛河梁遗址考古、研究、宣传、文化创意、陈列展览、数字化等专门人才的引进力度，加强专业保护队伍建设，建立健全人才培养、使用、评价和激励机制。 -/
def norm_0d324779ffc9_17 : Norm := ⟨"朝阳市人民政府", "加大牛河梁遗址考古、研究、宣传、文化创意、陈列展览、数字化等专门人才的引进力度，加强专业保护队伍建设，建立健全人才培养、使用、评价和激励机制", .require⟩
theorem cases_0d324779ffc9_17 : Cases norm_0d324779ffc9_17 .aligned .opposed := obligation _ _

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
-/
/- 原文节选　第七条　物业服务行业协会应当加强行业自律管理，规范行业行为，加强物业服务行业人员培训，提高物业服务水平，促进物业服务企业依法诚信经营，维护物业服务企业的合法权益。 -/
def norm_c717c743a0b1_7 : Norm := ⟨"物业服务行业协会", "加强行业自律管理，规范行业行为，加强物业服务行业人员培训，提高物业服务水平，促进物业服务企业依法诚信经营，维护物业服务企业的合法权益", .require⟩
theorem cases_c717c743a0b1_7 : Cases norm_c717c743a0b1_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县物业行政主管部门应当建立物业管理区域档案。 -/
def norm_c717c743a0b1_11 : Norm := ⟨"县物业行政主管部门", "建立物业管理区域档案", .require⟩
theorem cases_c717c743a0b1_11 : Cases norm_c717c743a0b1_11 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　建设单位应当按照国家有关规定选聘前期物业服务企业，并接受县物业行政主管部门、街道办事处或者乡镇人民政府的监督。 -/
def norm_c717c743a0b1_41 : Norm := ⟨"建设单位", "按照国家有关规定选聘前期物业服务企业，并接受县物业行政主管部门、街道办事处或者乡镇人民政府的监督", .require⟩
theorem cases_c717c743a0b1_41 : Cases norm_c717c743a0b1_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　物业服务企业应当及时将承接查验有关的文件、资料和记录归档，建立物业承接查验档案，并妥善保管。 -/
def norm_c717c743a0b1_47 : Norm := ⟨"物业服务企业", "及时将承接查验有关的文件、资料和记录归档，建立物业承接查验档案，并妥善保管", .require⟩
theorem cases_c717c743a0b1_47 : Cases norm_c717c743a0b1_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　业主应当按照物业服务合同约定按时支付物业服务费用。 -/
def norm_c717c743a0b1_58 : Norm := ⟨"业主", "按照物业服务合同约定按时支付物业服务费用", .require⟩
theorem cases_c717c743a0b1_58 : Cases norm_c717c743a0b1_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　物业服务企业应当按照法律规定和物业服务合同约定，采取网络信息化安全防范措施，协助做好物业管理区域内的安全防范工作。 -/
def norm_c717c743a0b1_61 : Norm := ⟨"物业服务企业", "按照法律规定和物业服务合同约定，采取网络信息化安全防范措施，协助做好物业管理区域内的安全防范工作", .require⟩
theorem cases_c717c743a0b1_61 : Cases norm_c717c743a0b1_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　物业行政主管部门应当建立物业服务企业服务标准与质量考核和信用评价体系，定期组织对其进行考核，听取业主、业主委员会和居（村）民委员会的评价意见，并将考核结果向社会公布。 -/
def norm_c717c743a0b1_63 : Norm := ⟨"物业行政主管部门", "建立物业服务企业服务标准与质量考核和信用评价体系，定期组织对其进行考核，听取业主、业主委员会和居（村）民委员会的评价意见，并将考核结果向社会公布", .require⟩
theorem cases_c717c743a0b1_63 : Cases norm_c717c743a0b1_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　任何单位和个人不得擅自占用物业管理区域内归业主共有的道路或者其他共有场地用于停放车辆。 -/
def norm_c717c743a0b1_68 : Norm := ⟨"任何单位和个人", "擅自占用物业管理区域内归业主共有的道路或者其他共有场地用于停放车辆", .forbid⟩
theorem cases_c717c743a0b1_68 : Cases norm_c717c743a0b1_68 .opposed .aligned := prohibition _ _

/- 原文节选　第七十四条　建设单位应当按照国家规定的物业保修范围和保修期限，承担保修责任。 -/
def norm_c717c743a0b1_74 : Norm := ⟨"建设单位", "按照国家规定的物业保修范围和保修期限，承担保修责任", .require⟩
theorem cases_c717c743a0b1_74 : Cases norm_c717c743a0b1_74 .aligned .opposed := obligation _ _

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
-/
/- 原文节选　第十一条　供水单位应当按照国家规定，组织直接从事生活饮用水供应、卫生管理、供水设备清洗、消毒、净水、取样、化验的人员和涉水产品生产单位从事水质处理器以及水处理材料生产的人员，每年进行一次身体健康检查，取得健康证明后方可上岗。 -/
def norm_cbdfd8f27e8b_11 : Norm := ⟨"供水单位", "按照国家规定，组织直接从事生活饮用水供应、卫生管理、供水设备清洗、消毒、净水、取样、化验的人员和涉水产品生产单位从事水质处理器以及水处理材料生产的人员，每年进行一次身体健康检查，取得健康证明后方可上岗", .require⟩
theorem cases_cbdfd8f27e8b_11 : Cases norm_cbdfd8f27e8b_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　农村饮水安全工程管理部门应当建立供水水质检测制度，按需配备消毒设施设备和水净化处理设备，加强管护人员培训和消毒药剂投放管理，按照有关规定进行常规水质检测，保障供水水质达到相应的国家卫生标准。 -/
def norm_cbdfd8f27e8b_22 : Norm := ⟨"农村饮水安全工程管理部门", "建立供水水质检测制度，按需配备消毒设施设备和水净化处理设备，加强管护人员培训和消毒药剂投放管理，按照有关规定进行常规水质检测，保障供水水质达到相应的国家卫生标准", .require⟩
theorem cases_cbdfd8f27e8b_22 : Cases norm_cbdfd8f27e8b_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　卫生计生行政主管部门应当对供水单位和涉水产品生产经营单位开展监督检查，组织实施年度生活饮用水卫生监测和涉水产品卫生监督抽检。 -/
def norm_cbdfd8f27e8b_25 : Norm := ⟨"卫生计生行政主管部门", "对供水单位和涉水产品生产经营单位开展监督检查，组织实施年度生活饮用水卫生监测和涉水产品卫生监督抽检", .require⟩
theorem cases_cbdfd8f27e8b_25 : Cases norm_cbdfd8f27e8b_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　卫生计生行政主管部门应当建立供水单位和涉水产品生产经营单位卫生安全信用档案，记录许可颁发、日常监督检查结果、违法行为查处等情况，并向社会公布。 -/
def norm_cbdfd8f27e8b_27 : Norm := ⟨"卫生计生行政主管部门", "建立供水单位和涉水产品生产经营单位卫生安全信用档案，记录许可颁发、日常监督检查结果、违法行为查处等情况，并向社会公布", .require⟩
theorem cases_cbdfd8f27e8b_27 : Cases norm_cbdfd8f27e8b_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　卫生计生行政主管部门应当建立生活饮用水信息报告、处理和发布制度，及时公布生活饮用水卫生标准、具备检验资质的机构名单等相关信息，为相关单位提供便利服务。 -/
def norm_cbdfd8f27e8b_30 : Norm := ⟨"卫生计生行政主管部门", "建立生活饮用水信息报告、处理和发布制度，及时公布生活饮用水卫生标准、具备检验资质的机构名单等相关信息，为相关单位提供便利服务", .require⟩
theorem cases_cbdfd8f27e8b_30 : Cases norm_cbdfd8f27e8b_30 .aligned .opposed := obligation _ _

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
-/
/- 原文节选　第四条　电信业务经营者应当依法经营、公平竞争、遵守商业道德、接受执法部门检查和社会监督，为用户提供迅速、准确、安全、方便和价格合理的电信服务。 -/
def norm_d7c453eee350_4 : Norm := ⟨"电信业务经营者", "依法经营、公平竞争、遵守商业道德、接受执法部门检查和社会监督，为用户提供迅速、准确、安全、方便和价格合理的电信服务", .require⟩
theorem cases_d7c453eee350_4 : Cases norm_d7c453eee350_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　任何单位和个人不得销售和使用没有进网许可证和进网标志的电信终端设备。 -/
def norm_d7c453eee350_9 : Norm := ⟨"任何单位和个人", "销售和使用没有进网许可证和进网标志的电信终端设备", .forbid⟩
theorem cases_d7c453eee350_9 : Cases norm_d7c453eee350_9 .opposed .aligned := prohibition _ _

/- 原文节选　第十一条　任何单位和个人不得伪造、冒用、出租、涂改、转让、转借经营许可证、进网许可证、职业资格证书及有关的批准文件。 -/
def norm_d7c453eee350_11 : Norm := ⟨"任何单位和个人", "伪造、冒用、出租、涂改、转让、转借经营许可证、进网许可证、职业资格证书及有关的批准文件", .forbid⟩
theorem cases_d7c453eee350_11 : Cases norm_d7c453eee350_11 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　省电信管理机构应当对本行政区域内电信业务经营者的服务质量和经营活动进行监督检查，并定期向社会公布监督抽查结果。 -/
def norm_d7c453eee350_20 : Norm := ⟨"省电信管理机构", "对本行政区域内电信业务经营者的服务质量和经营活动进行监督检查，并定期向社会公布监督抽查结果", .require⟩
theorem cases_d7c453eee350_20 : Cases norm_d7c453eee350_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　电信业务经营者应当规范电信业务经营秩序，运用防范通讯信息诈骗的发现、拦截、关停等技术管控手段，提升用户终端安全防护能力，配合公安机关等部门依法查处通讯信息诈骗、伪基站接入等违法行为。 -/
def norm_d7c453eee350_22 : Norm := ⟨"电信业务经营者", "规范电信业务经营秩序，运用防范通讯信息诈骗的发现、拦截、关停等技术管控手段，提升用户终端安全防护能力，配合公安机关等部门依法查处通讯信息诈骗、伪基站接入等违法行为", .require⟩
theorem cases_d7c453eee350_22 : Cases norm_d7c453eee350_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　电信业务经营者不得通过与民用建筑的建设单位、产权人或者管理人签订排他性协议等方式，阻碍其他电信业务经营者提供服务或者妨碍其他电信业务经营者使用项目配套的电信设施。 -/
def norm_d7c453eee350_29 : Norm := ⟨"电信业务经营者", "通过与民用建筑的建设单位、产权人或者管理人签订排他性协议等方式，阻碍其他电信业务经营者提供服务或者妨碍其他电信业务经营者使用项目配套的电信设施", .forbid⟩
theorem cases_d7c453eee350_29 : Cases norm_d7c453eee350_29 .opposed .aligned := prohibition _ _

/- 原文节选　第三十三条　电信业务经营者应当按照国家有关规定，对已经在网但未登记真实身份信息或者登记信息不完整、不准确的电信用户补登记真实身份信息。 -/
def norm_d7c453eee350_33 : Norm := ⟨"电信业务经营者", "按照国家有关规定，对已经在网但未登记真实身份信息或者登记信息不完整、不准确的电信用户补登记真实身份信息", .require⟩
theorem cases_d7c453eee350_33 : Cases norm_d7c453eee350_33 .aligned .opposed := obligation _ _

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
-/
/- 原文节选　第二十七条　任何单位和个人不得擅自在电力设施周围500米范围内进行爆破作业。 -/
def norm_28c7987d7db7_27 : Norm := ⟨"任何单位和个人", "擅自在电力设施周围500米范围内进行爆破作业", .forbid⟩
theorem cases_28c7987d7db7_27 : Cases norm_28c7987d7db7_27 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　任何单位和个人不得非法收购电力设施器材设备。 -/
def norm_28c7987d7db7_28 : Norm := ⟨"任何单位和个人", "非法收购电力设施器材设备", .forbid⟩
theorem cases_28c7987d7db7_28 : Cases norm_28c7987d7db7_28 .opposed .aligned := prohibition _ _

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
-/
/- 原文节选　第七条　省市场监督管理部门应当会同有关部门和单位，运用人工智能等新一代信息技术，建立完善全省统一的电梯安全管理服务平台，对电梯生产、使用、维护保养、检验、检测、应急救援等进行全过程质量安全管理与风险控制，逐步建立数字化电梯全生命周期管理服务机制。 -/
def norm_e5f1bc90fe6c_7 : Norm := ⟨"省市场监督管理部门", "会同有关部门和单位，运用人工智能等新一代信息技术，建立完善全省统一的电梯安全管理服务平台，对电梯生产、使用、维护保养、检验、检测、应急救援等进行全过程质量安全管理与风险控制，逐步建立数字化电梯全生命周期管理服务机制", .require⟩
theorem cases_e5f1bc90fe6c_7 : Cases norm_e5f1bc90fe6c_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　政府有关部门应当组织开展多种形式的宣传活动，向社会普及电梯安全知识，加强中小学电梯安全教育，提高全民电梯安全意识。 -/
def norm_e5f1bc90fe6c_8 : Norm := ⟨"政府有关部门", "组织开展多种形式的宣传活动，向社会普及电梯安全知识，加强中小学电梯安全教育，提高全民电梯安全意识", .require⟩
theorem cases_e5f1bc90fe6c_8 : Cases norm_e5f1bc90fe6c_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　电梯相关行业协会应当建立行业自律机制，推进行业诚信体系建设，提供电梯安全培训、宣传教育、咨询等服务。 -/
def norm_e5f1bc90fe6c_9 : Norm := ⟨"电梯相关行业协会", "建立行业自律机制，推进行业诚信体系建设，提供电梯安全培训、宣传教育、咨询等服务", .require⟩
theorem cases_e5f1bc90fe6c_9 : Cases norm_e5f1bc90fe6c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　建筑设计单位应当按照国家有关规定和标准，设计建筑物内电梯的数量、参数，设置井道和轿厢移动通信设施装设空间，保证电梯选型、配置、通信装置与建筑结构、使用要求相适应，兼顾安全、急救、消防、无障碍通行等功能需求。 -/
def norm_e5f1bc90fe6c_11 : Norm := ⟨"建筑设计单位", "按照国家有关规定和标准，设计建筑物内电梯的数量、参数，设置井道和轿厢移动通信设施装设空间，保证电梯选型、配置、通信装置与建筑结构、使用要求相适应，兼顾安全、急救、消防、无障碍通行等功能需求", .require⟩
theorem cases_e5f1bc90fe6c_11 : Cases norm_e5f1bc90fe6c_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　电梯使用单位应当按照法律、法规和国家有关规定为在用电梯投保电梯安全责任保险。 -/
def norm_e5f1bc90fe6c_18 : Norm := ⟨"电梯使用单位", "按照法律、法规和国家有关规定为在用电梯投保电梯安全责任保险", .require⟩
theorem cases_e5f1bc90fe6c_18 : Cases norm_e5f1bc90fe6c_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　电梯维护保养单位应当按照电梯维护保养规则等有关规定履行维护保养责任，并对电梯的安全性能负责。 -/
def norm_e5f1bc90fe6c_28 : Norm := ⟨"电梯维护保养单位", "按照电梯维护保养规则等有关规定履行维护保养责任，并对电梯的安全性能负责", .require⟩
theorem cases_e5f1bc90fe6c_28 : Cases norm_e5f1bc90fe6c_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　电梯使用单位应当委托依法取得相应许可的单位进行日常维护保养，并签订维护保养合同，明确服务事项、服务质量、服务费用的标准和收取办法、服务期限、服务交接等条款。 -/
def norm_e5f1bc90fe6c_29 : Norm := ⟨"电梯使用单位", "委托依法取得相应许可的单位进行日常维护保养，并签订维护保养合同，明确服务事项、服务质量、服务费用的标准和收取办法、服务期限、服务交接等条款", .require⟩
theorem cases_e5f1bc90fe6c_29 : Cases norm_e5f1bc90fe6c_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　维护保养单位应当依托电梯安全管理服务平台，向社会公开现场维护保养的项目、内容、周期等信息，公开承诺所达到的维护保养质量目标和效果以及履行承诺情况。 -/
def norm_e5f1bc90fe6c_30 : Norm := ⟨"维护保养单位", "依托电梯安全管理服务平台，向社会公开现场维护保养的项目、内容、周期等信息，公开承诺所达到的维护保养质量目标和效果以及履行承诺情况", .require⟩
theorem cases_e5f1bc90fe6c_30 : Cases norm_e5f1bc90fe6c_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市场监督管理部门应当加强对检验、检测工作的统筹调配和监督检查，定期组织对电梯检验、检测人员进行考核，规范检验、检测行为。 -/
def norm_e5f1bc90fe6c_39 : Norm := ⟨"市场监督管理部门", "加强对检验、检测工作的统筹调配和监督检查，定期组织对电梯检验、检测人员进行考核，规范检验、检测行为", .require⟩
theorem cases_e5f1bc90fe6c_39 : Cases norm_e5f1bc90fe6c_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市场监督管理部门应当会同有关部门建立电梯生产、经营、使用、维护保养、检验、检测等相关信用信息公示制度，通过电梯安全管理服务平台加强信用监管，对严重违法失信企业依法予以联合惩戒。 -/
def norm_e5f1bc90fe6c_40 : Norm := ⟨"市场监督管理部门", "会同有关部门建立电梯生产、经营、使用、维护保养、检验、检测等相关信用信息公示制度，通过电梯安全管理服务平台加强信用监管，对严重违法失信企业依法予以联合惩戒", .require⟩
theorem cases_e5f1bc90fe6c_40 : Cases norm_e5f1bc90fe6c_40 .aligned .opposed := obligation _ _

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
-/
/- 原文节选　第七条　畜牧兽医主管部门应当推进畜禽产品质量安全追溯系统建设，组织建立统一的追溯方式和技术平台，实现畜禽产品质量安全可追溯。 -/
def norm_95a90ad40c50_7 : Norm := ⟨"畜牧兽医主管部门", "推进畜禽产品质量安全追溯系统建设，组织建立统一的追溯方式和技术平台，实现畜禽产品质量安全可追溯", .require⟩
theorem cases_95a90ad40c50_7 : Cases norm_95a90ad40c50_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　畜禽收购单位和个人应当建立收购记录，完整、真实地记录所收购畜禽的日期、来源、品种、数量、检疫证明编号、畜禽标识号码及销售去向等。 -/
def norm_95a90ad40c50_16 : Norm := ⟨"畜禽收购单位和个人", "建立收购记录，完整、真实地记录所收购畜禽的日期、来源、品种、数量、检疫证明编号、畜禽标识号码及销售去向等", .require⟩
theorem cases_95a90ad40c50_16 : Cases norm_95a90ad40c50_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　畜禽产品贮藏经营者应当建立进货查验制度和贮藏记录制度，查验畜禽产品检疫合格证明及质量安全检验合格证明，如实记录畜禽产品的贮藏日期、来源、品种、规格、数量、检疫证明编号、畜禽产品存货者的名称及联系方式等内容。 -/
def norm_95a90ad40c50_23 : Norm := ⟨"畜禽产品贮藏经营者", "建立进货查验制度和贮藏记录制度，查验畜禽产品检疫合格证明及质量安全检验合格证明，如实记录畜禽产品的贮藏日期、来源、品种、规格、数量、检疫证明编号、畜禽产品存货者的名称及联系方式等内容", .require⟩
theorem cases_95a90ad40c50_23 : Cases norm_95a90ad40c50_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　畜牧兽医主管部门应当建立畜禽产品相关企业信用档案，将企业信用情况通报信用主管部门，并与省信用数据交换平台实现信息共享。 -/
def norm_95a90ad40c50_31 : Norm := ⟨"畜牧兽医主管部门", "建立畜禽产品相关企业信用档案，将企业信用情况通报信用主管部门，并与省信用数据交换平台实现信息共享", .require⟩
theorem cases_95a90ad40c50_31 : Cases norm_95a90ad40c50_31 .aligned .opposed := obligation _ _

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
-/
/- 原文节选　第七条　县以上人民政府应当加强对畜禽屠宰监督管理工作的领导，及时协调、解决畜禽屠宰监督管理工作中的重大问题，将畜禽屠宰管理工作所需经费纳入本级财政预算。 -/
def norm_c7178334f4ab_7 : Norm := ⟨"县以上人民政府", "加强对畜禽屠宰监督管理工作的领导，及时协调、解决畜禽屠宰监督管理工作中的重大问题，将畜禽屠宰管理工作所需经费纳入本级财政预算", .require⟩
theorem cases_c7178334f4ab_7 : Cases norm_c7178334f4ab_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省畜牧兽医行政主管部门应当会同环保等有关部门制订畜禽定点屠宰厂（场）设置规划。 -/
def norm_c7178334f4ab_8 : Norm := ⟨"省畜牧兽医行政主管部门", "会同环保等有关部门制订畜禽定点屠宰厂（场）设置规划", .require⟩
theorem cases_c7178334f4ab_8 : Cases norm_c7178334f4ab_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市畜牧兽医行政主管部门应当会同环保等有关部门，根据省畜禽定点屠宰厂（场）设置规划，制定本行政区域内畜禽定点屠宰厂（场）和小型畜禽定点屠宰点（以下简称畜禽定点屠宰厂、点）的具体设置方案，经征求省畜牧兽医行政主管部门意见，报市人民政府批准后实施。 -/
def norm_c7178334f4ab_9 : Norm := ⟨"市畜牧兽医行政主管部门", "会同环保等有关部门，根据省畜禽定点屠宰厂（场）设置规划，制定本行政区域内畜禽定点屠宰厂（场）和小型畜禽定点屠宰点（以下简称畜禽定点屠宰厂、点）的具体设置方案，经征求省畜牧兽医行政主管部门意见，报市人民政府批准后实施", .require⟩
theorem cases_c7178334f4ab_9 : Cases norm_c7178334f4ab_9 .aligned .opposed := obligation _ _

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
-/
/- 原文节选　第十四条　行政执法部门应当严格规范公正文明执法，全面推行行政执法公示制度、执法全过程记录制度、重大执法决定法制审核制度，加强行政执法监督，依法及时纠正下级的违法或者不适当行政执法行为，防止转化为行政争议。 -/
def norm_6eb7027b236e_14 : Norm := ⟨"行政执法部门", "严格规范公正文明执法，全面推行行政执法公示制度、执法全过程记录制度、重大执法决定法制审核制度，加强行政执法监督，依法及时纠正下级的违法或者不适当行政执法行为，防止转化为行政争议", .require⟩
theorem cases_6eb7027b236e_14 : Cases norm_6eb7027b236e_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　司法机关应当依法办案，及时公开执法司法依据、程序、流程、结果和生效法律文书，通过法律文书公开查询、以案释法等形式，疏导化解案件当事人的疑惑，回应社会关切，引导当事人尊重事实、服从裁判，主动息诉息访。 -/
def norm_6eb7027b236e_18 : Norm := ⟨"司法机关", "依法办案，及时公开执法司法依据、程序、流程、结果和生效法律文书，通过法律文书公开查询、以案释法等形式，疏导化解案件当事人的疑惑，回应社会关切，引导当事人尊重事实、服从裁判，主动息诉息访", .require⟩
theorem cases_6eb7027b236e_18 : Cases norm_6eb7027b236e_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　司法行政部门应当会同人民法院、人民检察院健全完善人民陪审员、人民监督员制度，为社会大众参与司法调解、司法听证、涉诉信访等活动提供便利，通过公正司法维护群众合法权益。 -/
def norm_6eb7027b236e_19 : Norm := ⟨"司法行政部门", "会同人民法院、人民检察院健全完善人民陪审员、人民监督员制度，为社会大众参与司法调解、司法听证、涉诉信访等活动提供便利，通过公正司法维护群众合法权益", .require⟩
theorem cases_6eb7027b236e_19 : Cases norm_6eb7027b236e_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　司法行政部门应当建立科学系统的教育矫正体系，会同民政、教育、人力资源社会保障等有关部门通过多种形式为教育帮扶社区矫正对象提供必要的场所和条件，组织动员社会力量参与教育帮扶工作，提高教育矫正质量。 -/
def norm_6eb7027b236e_20 : Norm := ⟨"司法行政部门", "建立科学系统的教育矫正体系，会同民政、教育、人力资源社会保障等有关部门通过多种形式为教育帮扶社区矫正对象提供必要的场所和条件，组织动员社会力量参与教育帮扶工作，提高教育矫正质量", .require⟩
theorem cases_6eb7027b236e_20 : Cases norm_6eb7027b236e_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　司法行政部门应当会同公安、民政、人力资源社会保障、卫生健康、市场监管、税务等部门，依法做好刑满释放人员的心理疏导、就业指导、技能培训、安置帮教、困难救济等工作，促进刑满释放人员顺利融入社会。 -/
def norm_6eb7027b236e_21 : Norm := ⟨"司法行政部门", "会同公安、民政、人力资源社会保障、卫生健康、市场监管、税务等部门，依法做好刑满释放人员的心理疏导、就业指导、技能培训、安置帮教、困难救济等工作，促进刑满释放人员顺利融入社会", .require⟩
theorem cases_6eb7027b236e_21 : Cases norm_6eb7027b236e_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　负责矛盾纠纷多元预防化解指导工作的机构应当组织政府部门、司法机关、人民团体、企业事业单位和其他社会组织，有针对性地健全滚动排查、动态管控、信息共享、风险评估和协调联动等工作机制，及时消除矛盾纠纷隐患，防范引发个人极端案件。 -/
def norm_6eb7027b236e_33 : Norm := ⟨"负责矛盾纠纷多元预防化解指导工作的机构", "组织政府部门、司法机关、人民团体、企业事业单位和其他社会组织，有针对性地健全滚动排查、动态管控、信息共享、风险评估和协调联动等工作机制，及时消除矛盾纠纷隐患，防范引发个人极端案件", .require⟩
theorem cases_6eb7027b236e_33 : Cases norm_6eb7027b236e_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　负责矛盾纠纷多元预防化解指导工作的机构应当完善人民调解、行政调解、司法调解联动工作体系，综合运用纠纷调处、权益保障、法治教育、心理疏导、救济救助等形式，及时化解和管控矛盾纠纷。 -/
def norm_6eb7027b236e_35 : Norm := ⟨"负责矛盾纠纷多元预防化解指导工作的机构", "完善人民调解、行政调解、司法调解联动工作体系，综合运用纠纷调处、权益保障、法治教育、心理疏导、救济救助等形式，及时化解和管控矛盾纠纷", .require⟩
theorem cases_6eb7027b236e_35 : Cases norm_6eb7027b236e_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　公安机关应当推进治安调解，完善交通事故损害赔偿等矛盾纠纷处理工作机制，依法参与乡镇（街道）、村（社区）矛盾纠纷化解工作。 -/
def norm_6eb7027b236e_37 : Norm := ⟨"公安机关", "推进治安调解，完善交通事故损害赔偿等矛盾纠纷处理工作机制，依法参与乡镇（街道）、村（社区）矛盾纠纷化解工作", .require⟩
theorem cases_6eb7027b236e_37 : Cases norm_6eb7027b236e_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　信访工作机构应当通过法定途径分类处理信访事项，建立与调解、行政裁决、行政复议、仲裁、诉讼等途径相衔接的工作机制，有效化解重大疑难信访事项。 -/
def norm_6eb7027b236e_49 : Norm := ⟨"信访工作机构", "通过法定途径分类处理信访事项，建立与调解、行政裁决、行政复议、仲裁、诉讼等途径相衔接的工作机制，有效化解重大疑难信访事项", .require⟩
theorem cases_6eb7027b236e_49 : Cases norm_6eb7027b236e_49 .aligned .opposed := obligation _ _

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
-/
/- 原文节选　第七条　知识产权主管部门和管理部门应当加强知识产权保护宣传工作。 -/
def norm_250f920bf3a6_7 : Norm := ⟨"知识产权主管部门和管理部门", "加强知识产权保护宣传工作", .require⟩
theorem cases_250f920bf3a6_7 : Cases norm_250f920bf3a6_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省知识产权主管部门和管理部门应当引导软件、农产品、中医药、商业老字号等产业和领域的从业者，依法利用知识产权客体的保护规则，维护知识产权权利人和相关权利人的合法权益。 -/
def norm_250f920bf3a6_10 : Norm := ⟨"省知识产权主管部门和管理部门", "引导软件、农产品、中医药、商业老字号等产业和领域的从业者，依法利用知识产权客体的保护规则，维护知识产权权利人和相关权利人的合法权益", .require⟩
theorem cases_250f920bf3a6_10 : Cases norm_250f920bf3a6_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　有关行政部门应当在高技术领域政府投资项目以及其他重大经济活动立项前，对项目所涉及的与技术相关的知识产权状况进行分析、评估，防范知识产权风险。 -/
def norm_250f920bf3a6_11 : Norm := ⟨"有关行政部门", "在高技术领域政府投资项目以及其他重大经济活动立项前，对项目所涉及的与技术相关的知识产权状况进行分析、评估，防范知识产权风险", .require⟩
theorem cases_250f920bf3a6_11 : Cases norm_250f920bf3a6_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省商务部门应当会同知识产权主管部门、工业和信息化、科技等部门，根据国家有关规定，对于技术出口中涉及的知识产权对外转让，制定和完善转让审查细则，维护国家安全和重大公共利益。 -/
def norm_250f920bf3a6_12 : Norm := ⟨"省商务部门", "会同知识产权主管部门、工业和信息化、科技等部门，根据国家有关规定，对于技术出口中涉及的知识产权对外转让，制定和完善转让审查细则，维护国家安全和重大公共利益", .require⟩
theorem cases_250f920bf3a6_12 : Cases norm_250f920bf3a6_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　知识产权主管部门和管理部门应当依当事人请求，依法对知识产权纠纷作出行政裁决。 -/
def norm_250f920bf3a6_13 : Norm := ⟨"知识产权主管部门和管理部门", "依当事人请求，依法对知识产权纠纷作出行政裁决", .require⟩
theorem cases_250f920bf3a6_13 : Cases norm_250f920bf3a6_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省知识产权主管部门和管理部门应当与人民法院建立健全统一的行政执法和司法裁判的信息共享平台，建立健全知识产权保护行政执法案例指导机制，推动行政执法机关的调查取证、证据审核、判定侵权和责任承担等处理标准与司法裁判标准相一致。 -/
def norm_250f920bf3a6_15 : Norm := ⟨"省知识产权主管部门和管理部门", "与人民法院建立健全统一的行政执法和司法裁判的信息共享平台，建立健全知识产权保护行政执法案例指导机制，推动行政执法机关的调查取证、证据审核、判定侵权和责任承担等处理标准与司法裁判标准相一致", .require⟩
theorem cases_250f920bf3a6_15 : Cases norm_250f920bf3a6_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　知识产权相关行业组织应当加强自律管理，建立健全知识产权维权保护机制，督促会员配合知识产权主管部门和管理部门开展行政执法工作，引导会员规范知识产权相关活动。 -/
def norm_250f920bf3a6_27 : Norm := ⟨"知识产权相关行业组织", "加强自律管理，建立健全知识产权维权保护机制，督促会员配合知识产权主管部门和管理部门开展行政执法工作，引导会员规范知识产权相关活动", .require⟩
theorem cases_250f920bf3a6_27 : Cases norm_250f920bf3a6_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　大型专业化市场经营者应当建立知识产权保护自律机制，防范知识产权假冒和侵权风险。 -/
def norm_250f920bf3a6_28 : Norm := ⟨"大型专业化市场经营者", "建立知识产权保护自律机制，防范知识产权假冒和侵权风险", .require⟩
theorem cases_250f920bf3a6_28 : Cases norm_250f920bf3a6_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　省知识产权主管部门应当会同有关部门建立知识产权信息化综合服务平台，依法归集知识产权权属相关信息，提供知识产权保护政策指导、检索查询、维权咨询等服务。 -/
def norm_250f920bf3a6_36 : Norm := ⟨"省知识产权主管部门", "会同有关部门建立知识产权信息化综合服务平台，依法归集知识产权权属相关信息，提供知识产权保护政策指导、检索查询、维权咨询等服务", .require⟩
theorem cases_250f920bf3a6_36 : Cases norm_250f920bf3a6_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　省知识产权管理部门应当与公安机关建立执法协作机制，健全跨部门、跨区域知识产权案件的信息通报、源头追溯、数据交换和案件移送等制度，提高案件线索发现和处置能力。 -/
def norm_250f920bf3a6_37 : Norm := ⟨"省知识产权管理部门", "与公安机关建立执法协作机制，健全跨部门、跨区域知识产权案件的信息通报、源头追溯、数据交换和案件移送等制度，提高案件线索发现和处置能力", .require⟩
theorem cases_250f920bf3a6_37 : Cases norm_250f920bf3a6_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　省知识产权主管部门应当会同有关部门建立知识产权保护技术调查官专家库，为知识产权执法和司法活动提供专业技术支持。 -/
def norm_250f920bf3a6_40 : Norm := ⟨"省知识产权主管部门", "会同有关部门建立知识产权保护技术调查官专家库，为知识产权执法和司法活动提供专业技术支持", .require⟩
theorem cases_250f920bf3a6_40 : Cases norm_250f920bf3a6_40 .aligned .opposed := obligation _ _

/- 《辽宁省石油勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710653cdae762a
-/
/- 原文节选　第五条　石油勘探开发所在地的县级以上人民政府应当将石油勘探开发的环境保护纳入生态环境保护总体规划，支持石油勘探开发单位采取有利于污染防治的措施。 -/
def norm_3003a132e844_5 : Norm := ⟨"石油勘探开发所在地的县级以上人民政府", "将石油勘探开发的环境保护纳入生态环境保护总体规划，支持石油勘探开发单位采取有利于污染防治的措施", .require⟩
theorem cases_3003a132e844_5 : Cases norm_3003a132e844_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　石油勘探开发单位应当对作业产生的废水进行回收、处理或者综合利用，达标后方可回注，防止污染地下水质。 -/
def norm_3003a132e844_11 : Norm := ⟨"石油勘探开发单位", "对作业产生的废水进行回收、处理或者综合利用，达标后方可回注，防止污染地下水质", .require⟩
theorem cases_3003a132e844_11 : Cases norm_3003a132e844_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　石油勘探开发单位应当对作业产生的天然气、油田伴生气及其他可燃性气体进行回收、处理或者综合利用。 -/
def norm_3003a132e844_15 : Norm := ⟨"石油勘探开发单位", "对作业产生的天然气、油田伴生气及其他可燃性气体进行回收、处理或者综合利用", .require⟩
theorem cases_3003a132e844_15 : Cases norm_3003a132e844_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　石油勘探开发单位应当加强输油管线和储油设备的巡查、检测和维修，采取有效的防腐措施，防止发生渗漏、溢流事故。 -/
def norm_3003a132e844_17 : Norm := ⟨"石油勘探开发单位", "加强输油管线和储油设备的巡查、检测和维修，采取有效的防腐措施，防止发生渗漏、溢流事故", .require⟩
theorem cases_3003a132e844_17 : Cases norm_3003a132e844_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　石油勘探开发单位应当制定环境污染突发事件应急预案。 -/
def norm_3003a132e844_20 : Norm := ⟨"石油勘探开发单位", "制定环境污染突发事件应急预案", .require⟩
theorem cases_3003a132e844_20 : Cases norm_3003a132e844_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　石油勘探开发单位所在地人民政府应当维护石油勘探开发治安秩序，及时组织公安、生态环境等有关部门依法查处盗窃原油、破坏石油勘探开发设备、设施等违法行为。 -/
def norm_3003a132e844_21 : Norm := ⟨"石油勘探开发单位所在地人民政府", "维护石油勘探开发治安秩序，及时组织公安、生态环境等有关部门依法查处盗窃原油、破坏石油勘探开发设备、设施等违法行为", .require⟩
theorem cases_3003a132e844_21 : Cases norm_3003a132e844_21 .aligned .opposed := obligation _ _

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
-/
/- 原文节选　第十二条　省自然资源主管部门应当在收到勘查登记申请后1个月内，作出审查决定，并通知探矿权申请人。 -/
def norm_4d35f96b8c0c_12 : Norm := ⟨"省自然资源主管部门", "在收到勘查登记申请后1个月内，作出审查决定，并通知探矿权申请人", .require⟩
theorem cases_4d35f96b8c0c_12 : Cases norm_4d35f96b8c0c_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　准予登记的探矿权申请人应当在收到通知之日起1个月内，到省自然资源主管部门按规定缴纳当年探矿权使用费，领取勘查许可证，成为探矿权人。 -/
def norm_4d35f96b8c0c_13 : Norm := ⟨"准予登记的探矿权申请人", "在收到通知之日起1个月内，到省自然资源主管部门按规定缴纳当年探矿权使用费，领取勘查许可证，成为探矿权人", .require⟩
theorem cases_4d35f96b8c0c_13 : Cases norm_4d35f96b8c0c_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　探矿权人必须自领取勘查许可证之日起6个月内施工。 -/
def norm_4d35f96b8c0c_14 : Norm := ⟨"探矿权人", "自领取勘查许可证之日起6个月内施工", .require⟩
theorem cases_4d35f96b8c0c_14 : Cases norm_4d35f96b8c0c_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　探矿权人应当按照有关规定将在不同勘查阶段编写的勘查报告报储量审批机构或者有关主管部门审批，并于勘查报告批准或验收后3个月内到省自然资源主管部门办理探明储量登记，汇交地质资料。 -/
def norm_4d35f96b8c0c_18 : Norm := ⟨"探矿权人", "按照有关规定将在不同勘查阶段编写的勘查报告报储量审批机构或者有关主管部门审批，并于勘查报告批准或验收后3个月内到省自然资源主管部门办理探明储量登记，汇交地质资料", .require⟩
theorem cases_4d35f96b8c0c_18 : Cases norm_4d35f96b8c0c_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市自然资源主管部门应当将市、县自然资源主管部门审批并颁发采矿许可证的资料汇总报省自然资源主管部门备案。 -/
def norm_4d35f96b8c0c_21 : Norm := ⟨"市自然资源主管部门", "将市、县自然资源主管部门审批并颁发采矿许可证的资料汇总报省自然资源主管部门备案", .require⟩
theorem cases_4d35f96b8c0c_21 : Cases norm_4d35f96b8c0c_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　采矿权申请人应当按有关规定持开采不同矿产资源所需的地质勘查报告、复采区域有关资料或其他必要地质资料，向自然资源主管部门申请办理占用矿产储量登记，划定矿区范围。 -/
def norm_4d35f96b8c0c_22 : Norm := ⟨"采矿权申请人", "按有关规定持开采不同矿产资源所需的地质勘查报告、复采区域有关资料或其他必要地质资料，向自然资源主管部门申请办理占用矿产储量登记，划定矿区范围", .require⟩
theorem cases_4d35f96b8c0c_22 : Cases norm_4d35f96b8c0c_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　自然资源主管部门应当在收到采矿登记申请后1个月内作出审查决定，并通知采矿权申请人。 -/
def norm_4d35f96b8c0c_24 : Norm := ⟨"自然资源主管部门", "在收到采矿登记申请后1个月内作出审查决定，并通知采矿权申请人", .require⟩
theorem cases_4d35f96b8c0c_24 : Cases norm_4d35f96b8c0c_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　采矿权人应当从取得采矿许可证之日起6个月内建矿、采矿，逾期不建矿、采矿的，由原登记部门收回采矿许可证。 -/
def norm_4d35f96b8c0c_25 : Norm := ⟨"采矿权人", "从取得采矿许可证之日起6个月内建矿、采矿，逾期不建矿、采矿的，由原登记部门收回采矿许可证", .require⟩
theorem cases_4d35f96b8c0c_25 : Cases norm_4d35f96b8c0c_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　各级自然资源主管部门应当对本地区矿山企业的“三率”指标进行考核，按照设计标准予以认定和核定。 -/
def norm_4d35f96b8c0c_31 : Norm := ⟨"各级自然资源主管部门", "对本地区矿山企业的“三率”指标进行考核，按照设计标准予以认定和核定", .require⟩
theorem cases_4d35f96b8c0c_31 : Cases norm_4d35f96b8c0c_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　矿山企业应当定期进行地质测量，不能独立完成地质测量工作的，应委托有资质条件的地质测量单位进行测量。 -/
def norm_4d35f96b8c0c_33 : Norm := ⟨"矿山企业", "定期进行地质测量，不能独立完成地质测量工作的，应委托有资质条件的地质测量单位进行测量", .require⟩
theorem cases_4d35f96b8c0c_33 : Cases norm_4d35f96b8c0c_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　采矿权人应当将每年增减的矿产储量报自然资源主管部门核准。 -/
def norm_4d35f96b8c0c_36 : Norm := ⟨"采矿权人", "将每年增减的矿产储量报自然资源主管部门核准", .require⟩
theorem cases_4d35f96b8c0c_36 : Cases norm_4d35f96b8c0c_36 .aligned .opposed := obligation _ _

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
-/
/- 原文节选　第十四条　矿山企业应当按照国家有关规定，依法落实安全生产主体责任，建立、健全安全生产责任制和安全生产规章制度，加强安全生产标准化建设，改善安全生产条件，提高安全生产水平，确保安全生产。 -/
def norm_df5549b40c7b_14 : Norm := ⟨"矿山企业", "按照国家有关规定，依法落实安全生产主体责任，建立、健全安全生产责任制和安全生产规章制度，加强安全生产标准化建设，改善安全生产条件，提高安全生产水平，确保安全生产", .require⟩
theorem cases_df5549b40c7b_14 : Cases norm_df5549b40c7b_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　矿山企业应当建立安全风险分级管控和隐患排查治理双重预防机制，推行安全风险分级管控，落实生产安全事故隐患排查治理制度，采取技术、管理措施，及时发现并消除事故隐患。 -/
def norm_df5549b40c7b_15 : Norm := ⟨"矿山企业", "建立安全风险分级管控和隐患排查治理双重预防机制，推行安全风险分级管控，落实生产安全事故隐患排查治理制度，采取技术、管理措施，及时发现并消除事故隐患", .require⟩
theorem cases_df5549b40c7b_15 : Cases norm_df5549b40c7b_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当组织有关部门按照国家和省有关规定制定尾矿库综合治理实施方案，按照部门职责分工，以“头顶库”、重要水源保护区内尾矿库、废弃库、危库和险库为重点，对本地区尾矿库进行综合治理。 -/
def norm_df5549b40c7b_18 : Norm := ⟨"县级以上人民政府", "组织有关部门按照国家和省有关规定制定尾矿库综合治理实施方案，按照部门职责分工，以“头顶库”、重要水源保护区内尾矿库、废弃库、危库和险库为重点，对本地区尾矿库进行综合治理", .require⟩
theorem cases_df5549b40c7b_18 : Cases norm_df5549b40c7b_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　矿山企业应当履行尾矿库主体责任，依法合规建设，加强现场管理，定期组织尾矿库专项检查，确保尾矿库运行安全。 -/
def norm_df5549b40c7b_19 : Norm := ⟨"矿山企业", "履行尾矿库主体责任，依法合规建设，加强现场管理，定期组织尾矿库专项检查，确保尾矿库运行安全", .require⟩
theorem cases_df5549b40c7b_19 : Cases norm_df5549b40c7b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　矿山企业应当在编制环境影响报告书、环境影响报告表的矿山建设项目竣工后，对配套建设的生态环境保护设施进行验收，编制验收报告，并依法向社会公开。 -/
def norm_df5549b40c7b_24 : Norm := ⟨"矿山企业", "在编制环境影响报告书、环境影响报告表的矿山建设项目竣工后，对配套建设的生态环境保护设施进行验收，编制验收报告，并依法向社会公开", .require⟩
theorem cases_df5549b40c7b_24 : Cases norm_df5549b40c7b_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　自然资源主管部门应当建立本行政区域内的矿山地质环境监测体系，健全监测网络，对矿山地质环境进行动态监测。 -/
def norm_df5549b40c7b_28 : Norm := ⟨"自然资源主管部门", "建立本行政区域内的矿山地质环境监测体系，健全监测网络，对矿山地质环境进行动态监测", .require⟩
theorem cases_df5549b40c7b_28 : Cases norm_df5549b40c7b_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　省自然资源主管部门应当结合矿山地质环境调查评价结果，依据国家矿山地质环境保护与治理规划，编制我省矿山地质环境保护与治理规划，报省人民政府批准。 -/
def norm_df5549b40c7b_29 : Norm := ⟨"省自然资源主管部门", "结合矿山地质环境调查评价结果，依据国家矿山地质环境保护与治理规划，编制我省矿山地质环境保护与治理规划，报省人民政府批准", .require⟩
theorem cases_df5549b40c7b_29 : Cases norm_df5549b40c7b_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　矿山企业应当建立矿山地质环境治理恢复基金，用于矿山地质环境恢复治理。 -/
def norm_df5549b40c7b_33 : Norm := ⟨"矿山企业", "建立矿山地质环境治理恢复基金，用于矿山地质环境恢复治理", .require⟩
theorem cases_df5549b40c7b_33 : Cases norm_df5549b40c7b_33 .aligned .opposed := obligation _ _

end LocalLaw.Duty
