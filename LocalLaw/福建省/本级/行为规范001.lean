import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
-/
/- 原文节选　第三十五条　金融管理部门应当完善自贸试验区金融风险监测、评估、防范和处置制度，健全风险监控指标和分类规则，建立跨境资金流动风险全面监管机制。 -/
def norm_8238a70eabf2_35 : Norm := ⟨"金融管理部门", "完善自贸试验区金融风险监测、评估、防范和处置制度，健全风险监控指标和分类规则，建立跨境资金流动风险全面监管机制", .require⟩
theorem cases_8238a70eabf2_35 : Cases norm_8238a70eabf2_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　税务部门应当在自贸试验区建立便捷的税务服务体系，开展税收征管现代化试点，推行联合办税，逐步实现跨区域税务便利化。 -/
def norm_8238a70eabf2_37 : Norm := ⟨"税务部门", "在自贸试验区建立便捷的税务服务体系，开展税收征管现代化试点，推行联合办税，逐步实现跨区域税务便利化", .require⟩
theorem cases_8238a70eabf2_37 : Cases norm_8238a70eabf2_37 .aligned .opposed := obligation _ _

/- 《官井洋大黄鱼繁殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c70a8a6b18
-/
/- 原文节选　第三条　省人民政府应当加强对官井洋大黄鱼种质资源与生态环境的保护，建立调查与评估制度。 -/
def norm_2b5ab6ebacc1_3 : Norm := ⟨"省人民政府", "加强对官井洋大黄鱼种质资源与生态环境的保护，建立调查与评估制度", .require⟩
theorem cases_2b5ab6ebacc1_3 : Cases norm_2b5ab6ebacc1_3 .aligned .opposed := obligation _ _

/- 原文节选　第九条　保护区所在地的县级以上地方人民政府海洋行政主管部门应当加强对保护区及其周边海域的水环境污染防治的监督管理工作，进行动态监测，对保护区周边的海域实行排污总量控制，保持保护区的水质达到《海水水质标准》的一类标准要求。 -/
def norm_2b5ab6ebacc1_9 : Norm := ⟨"保护区所在地的县级以上地方人民政府海洋行政主管部门", "加强对保护区及其周边海域的水环境污染防治的监督管理工作，进行动态监测，对保护区周边的海域实行排污总量控制，保持保护区的水质达到《海水水质标准》的一类标准要求", .require⟩
theorem cases_2b5ab6ebacc1_9 : Cases norm_2b5ab6ebacc1_9 .aligned .opposed := obligation _ _

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
-/
/- 原文节选　第八条　省人民政府应当加强对实验区工作的领导，协调解决、督促落实实验区开放开发中的重大问题。 -/
def norm_f566009be44a_8 : Norm := ⟨"省人民政府", "加强对实验区工作的领导，协调解决、督促落实实验区开放开发中的重大问题", .require⟩
theorem cases_f566009be44a_8 : Cases norm_f566009be44a_8 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　实验区司法机关应当依法公正高效地保障境内外当事人合法权益。 -/
def norm_f566009be44a_60 : Norm := ⟨"实验区司法机关", "依法公正高效地保障境内外当事人合法权益", .require⟩
theorem cases_f566009be44a_60 : Cases norm_f566009be44a_60 .aligned .opposed := obligation _ _

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
-/
/- 原文节选　第十三条　省人大常委会人事代表工作机构应当对任免案进行初步审查，并向主任会议报告。 -/
def norm_810702b3ed5d_13 : Norm := ⟨"省人大常委会人事代表工作机构", "对任免案进行初步审查，并向主任会议报告", .require⟩
theorem cases_810702b3ed5d_13 : Cases norm_810702b3ed5d_13 .aligned .opposed := obligation _ _

/- 《福建省人民代表大会常务委员会关于加强对法律法规执行情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f97d7e3a39
-/
/- 原文节选　第十二条　被检查单位应当按照省人大常委会的决议、决定或者审议意见切实改进执法工作，在三个月内将改进执法工作的措施以及取得的效果向省人大常委会书面汇报。 -/
def norm_7567bd1001b7_12 : Norm := ⟨"被检查单位", "按照省人大常委会的决议、决定或者审议意见切实改进执法工作，在三个月内将改进执法工作的措施以及取得的效果向省人大常委会书面汇报", .require⟩
theorem cases_7567bd1001b7_12 : Cases norm_7567bd1001b7_12 .aligned .opposed := obligation _ _

/- 《福建省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc58ba49075e
-/
/- 原文节选　第三条　常委会组成人员应当认真学习并模范遵守宪法和法律、法规，坚持以人民为中心的发展思想，践行全心全意为人民服务的根本宗旨，发展全过程人民民主，推进法治中国建设，维护国家和人民的根本利益，自觉接受人大代表和人民群众的监督。 -/
def norm_fca926bf7974_3 : Norm := ⟨"常委会组成人员", "认真学习并模范遵守宪法和法律、法规，坚持以人民为中心的发展思想，践行全心全意为人民服务的根本宗旨，发展全过程人民民主，推进法治中国建设，维护国家和人民的根本利益，自觉接受人大代表和人民群众的监督", .require⟩
theorem cases_fca926bf7974_3 : Cases norm_fca926bf7974_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　常委会组成人员应当认真学习贯彻习近平新时代中国特色社会主义思想和党的基本理论、基本路线、基本方略，不断提高政治判断力、政治领悟力、政治执行力，带头践行政治机关、国家权力机关、工作机关、代表机关的建设要求。 -/
def norm_fca926bf7974_4 : Norm := ⟨"常委会组成人员", "认真学习贯彻习近平新时代中国特色社会主义思想和党的基本理论、基本路线、基本方略，不断提高政治判断力、政治领悟力、政治执行力，带头践行政治机关、国家权力机关、工作机关、代表机关的建设要求", .require⟩
theorem cases_fca926bf7974_4 : Cases norm_fca926bf7974_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　常委会组成人员应当遵守政治纪律和政治规矩，认真负责地行使职权，确保党的主张通过法定程序成为全省人民的共同意志，确保党组织推荐的人选通过法定程序成为国家机关领导人员。 -/
def norm_fca926bf7974_5 : Norm := ⟨"常委会组成人员", "遵守政治纪律和政治规矩，认真负责地行使职权，确保党的主张通过法定程序成为全省人民的共同意志，确保党组织推荐的人选通过法定程序成为国家机关领导人员", .require⟩
theorem cases_fca926bf7974_5 : Cases norm_fca926bf7974_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　常委会组成人员应当根据年度各次常委会会议的预定日期，妥善安排工作，保证履行职责。 -/
def norm_fca926bf7974_6 : Norm := ⟨"常委会组成人员", "根据年度各次常委会会议的预定日期，妥善安排工作，保证履行职责", .require⟩
theorem cases_fca926bf7974_6 : Cases norm_fca926bf7974_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　常委会组成人员应当按时出席常委会会议，严格遵守议事规则和其他有关程序性的规定，坚持集体行使职权。 -/
def norm_fca926bf7974_7 : Norm := ⟨"常委会组成人员", "按时出席常委会会议，严格遵守议事规则和其他有关程序性的规定，坚持集体行使职权", .require⟩
theorem cases_fca926bf7974_7 : Cases norm_fca926bf7974_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　常委会组成人员应当参加常委会组织的学习培训、专题讲座等活动，按照常委会的安排参加专门委员会和常委会工作机构的工作，遵守有关工作规则和制度。 -/
def norm_fca926bf7974_11 : Norm := ⟨"常委会组成人员", "参加常委会组织的学习培训、专题讲座等活动，按照常委会的安排参加专门委员会和常委会工作机构的工作，遵守有关工作规则和制度", .require⟩
theorem cases_fca926bf7974_11 : Cases norm_fca926bf7974_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　常委会组成人员应当密切联系人大代表和人民群众，注重调查研究，了解社情民意，如实向常委会反映情况。 -/
def norm_fca926bf7974_12 : Norm := ⟨"常委会组成人员", "密切联系人大代表和人民群众，注重调查研究，了解社情民意，如实向常委会反映情况", .require⟩
theorem cases_fca926bf7974_12 : Cases norm_fca926bf7974_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　常委会组成人员应当贯彻落实中央八项规定及其实施细则精神和我省实施办法，弘扬“马上就办、真抓实干”优良作风，解放思想、实事求是，与时俱进、开拓创新，勤奋敬业、清正廉洁，保持良好的作风和形象。 -/
def norm_fca926bf7974_15 : Norm := ⟨"常委会组成人员", "贯彻落实中央八项规定及其实施细则精神和我省实施办法，弘扬“马上就办、真抓实干”优良作风，解放思想、实事求是，与时俱进、开拓创新，勤奋敬业、清正廉洁，保持良好的作风和形象", .require⟩
theorem cases_fca926bf7974_15 : Cases norm_fca926bf7974_15 .aligned .opposed := obligation _ _

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
-/
/- 原文节选　第二十二条　省人民代表大会代表应当出席会议。 -/
def norm_5c39907991c8_22 : Norm := ⟨"省人民代表大会代表", "出席会议", .require⟩
theorem cases_5c39907991c8_22 : Cases norm_5c39907991c8_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　报告机关应当根据代表的审议意见对工作报告进行修改。 -/
def norm_5c39907991c8_35 : Norm := ⟨"报告机关", "根据代表的审议意见对工作报告进行修改", .require⟩
theorem cases_5c39907991c8_35 : Cases norm_5c39907991c8_35 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　调查委员会应当向省人民代表大会提出调查报告。 -/
def norm_5c39907991c8_60 : Norm := ⟨"调查委员会", "向省人民代表大会提出调查报告", .require⟩
theorem cases_5c39907991c8_60 : Cases norm_5c39907991c8_60 .aligned .opposed := obligation _ _

/- 《福建省企业职工合法权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286280f8218d
-/
/- 原文节选　第九条　企业不得以任何借口限制职工的人身自由。 -/
def norm_f623fb229e98_9 : Norm := ⟨"企业", "以任何借口限制职工的人身自由", .forbid⟩
theorem cases_f623fb229e98_9 : Cases norm_f623fb229e98_9 .opposed .aligned := prohibition _ _

/- 原文节选　第十一条　企业必须严格执行有关劳动保护、劳动安全卫生、消防安全等法律、法规和规定，依法保障职工的生命安全和身体健康。 -/
def norm_f623fb229e98_11 : Norm := ⟨"企业", "严格执行有关劳动保护、劳动安全卫生、消防安全等法律、法规和规定，依法保障职工的生命安全和身体健康", .require⟩
theorem cases_f623fb229e98_11 : Cases norm_f623fb229e98_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　企业必须执行国家和地方有关女职工劳动保护的规定，对女职工实行特殊保护。 -/
def norm_f623fb229e98_14 : Norm := ⟨"企业", "执行国家和地方有关女职工劳动保护的规定，对女职工实行特殊保护", .require⟩
theorem cases_f623fb229e98_14 : Cases norm_f623fb229e98_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　企业应当执行国家和地方有关保护离、退休职工的规定，关心离、退休职工生活，保障离、退休职工合法权益。 -/
def norm_f623fb229e98_16 : Norm := ⟨"企业", "执行国家和地方有关保护离、退休职工的规定，关心离、退休职工生活，保障离、退休职工合法权益", .require⟩
theorem cases_f623fb229e98_16 : Cases norm_f623fb229e98_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　企业应当明确规定每月发放职工工资的日期，并按劳动合同规定以货币形式发放足额工资。 -/
def norm_f623fb229e98_18 : Norm := ⟨"企业", "明确规定每月发放职工工资的日期，并按劳动合同规定以货币形式发放足额工资", .require⟩
theorem cases_f623fb229e98_18 : Cases norm_f623fb229e98_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　企业必须严格执行国家的社会保险政策、法规，并按国家和当地政府的有关规定为职工缴纳养老、失业、医疗、工伤、生育等项社会保险费，支付职工福利待遇、文化、教育、卫生保健等方面的补贴。 -/
def norm_f623fb229e98_19 : Norm := ⟨"企业", "严格执行国家的社会保险政策、法规，并按国家和当地政府的有关规定为职工缴纳养老、失业、医疗、工伤、生育等项社会保险费，支付职工福利待遇、文化、教育、卫生保健等方面的补贴", .require⟩
theorem cases_f623fb229e98_19 : Cases norm_f623fb229e98_19 .aligned .opposed := obligation _ _

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
-/
/- 原文节选　第三条　县级以上地方人民政府应当加强对促进中小企业发展工作的领导，将中小企业发展纳入国民经济和社会发展规划，根据当地产业发展方向确定扶持的重点行业和领域，加大扶持力度，为促进中小企业发展创造有利环境。 -/
def norm_26a4d8af53d9_3 : Norm := ⟨"县级以上地方人民政府", "加强对促进中小企业发展工作的领导，将中小企业发展纳入国民经济和社会发展规划，根据当地产业发展方向确定扶持的重点行业和领域，加大扶持力度，为促进中小企业发展创造有利环境", .require⟩
theorem cases_26a4d8af53d9_3 : Cases norm_26a4d8af53d9_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　省人民政府应当建立健全中小企业统计指标体系。 -/
def norm_26a4d8af53d9_5 : Norm := ⟨"省人民政府", "建立健全中小企业统计指标体系", .require⟩
theorem cases_26a4d8af53d9_5 : Cases norm_26a4d8af53d9_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上地方人民政府应当制定鼓励创业的政策措施，重点扶持初创的、具有成长性的生态型、科技型、资源节约型等中小企业。 -/
def norm_26a4d8af53d9_8 : Norm := ⟨"县级以上地方人民政府", "制定鼓励创业的政策措施，重点扶持初创的、具有成长性的生态型、科技型、资源节约型等中小企业", .require⟩
theorem cases_26a4d8af53d9_8 : Cases norm_26a4d8af53d9_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上地方人民政府应当统筹规划中小企业投资项目用地需求，合理安排用地指标，支持创办中小企业。 -/
def norm_26a4d8af53d9_9 : Norm := ⟨"县级以上地方人民政府", "统筹规划中小企业投资项目用地需求，合理安排用地指标，支持创办中小企业", .require⟩
theorem cases_26a4d8af53d9_9 : Cases norm_26a4d8af53d9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上地方人民政府应当制定和完善相关政策，鼓励民间资本依法设立创业投资企业、股权投资企业。 -/
def norm_26a4d8af53d9_11 : Norm := ⟨"县级以上地方人民政府", "制定和完善相关政策，鼓励民间资本依法设立创业投资企业、股权投资企业", .require⟩
theorem cases_26a4d8af53d9_11 : Cases norm_26a4d8af53d9_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上地方人民政府应当支持中小企业到境内外资本市场上市融资、股权融资，支持已上市企业通过增发、配股等形式扩大融资规模。 -/
def norm_26a4d8af53d9_16 : Norm := ⟨"县级以上地方人民政府", "支持中小企业到境内外资本市场上市融资、股权融资，支持已上市企业通过增发、配股等形式扩大融资规模", .require⟩
theorem cases_26a4d8af53d9_16 : Cases norm_26a4d8af53d9_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上地方人民政府应当建立健全政府、金融机构、中小企业三方会商机制，建立中小企业信贷激励机制，为中小企业提供融资支持。 -/
def norm_26a4d8af53d9_17 : Norm := ⟨"县级以上地方人民政府", "建立健全政府、金融机构、中小企业三方会商机制，建立中小企业信贷激励机制，为中小企业提供融资支持", .require⟩
theorem cases_26a4d8af53d9_17 : Cases norm_26a4d8af53d9_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上地方人民政府应当建立完善中小企业的财产抵押物登记、权属变更等制度。 -/
def norm_26a4d8af53d9_20 : Norm := ⟨"县级以上地方人民政府", "建立完善中小企业的财产抵押物登记、权属变更等制度", .require⟩
theorem cases_26a4d8af53d9_20 : Cases norm_26a4d8af53d9_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上地方人民政府应当推进中小企业融资担保体系建设。 -/
def norm_26a4d8af53d9_21 : Norm := ⟨"县级以上地方人民政府", "推进中小企业融资担保体系建设", .require⟩
theorem cases_26a4d8af53d9_21 : Cases norm_26a4d8af53d9_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上地方人民政府及有关行政管理部门应当在企业用地、政府采购、投融资、招投标等方面保障中小企业参与市场公平竞争的权利。 -/
def norm_26a4d8af53d9_32 : Norm := ⟨"县级以上地方人民政府及有关行政管理部门", "在企业用地、政府采购、投融资、招投标等方面保障中小企业参与市场公平竞争的权利", .require⟩
theorem cases_26a4d8af53d9_32 : Cases norm_26a4d8af53d9_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上地方人民政府及有关行政管理部门应当加强信息、物流等服务平台建设，为中小企业开拓境内外市场提供指导和服务。 -/
def norm_26a4d8af53d9_33 : Norm := ⟨"县级以上地方人民政府及有关行政管理部门", "加强信息、物流等服务平台建设，为中小企业开拓境内外市场提供指导和服务", .require⟩
theorem cases_26a4d8af53d9_33 : Cases norm_26a4d8af53d9_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　省人民政府财政部门应当指定采购信息发布媒体，提供便于中小企业获取政府采购信息的稳定渠道。 -/
def norm_26a4d8af53d9_34 : Norm := ⟨"省人民政府财政部门", "指定采购信息发布媒体，提供便于中小企业获取政府采购信息的稳定渠道", .require⟩
theorem cases_26a4d8af53d9_34 : Cases norm_26a4d8af53d9_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上地方人民政府及有关行政管理部门应当鼓励和支持符合条件的中小企业到境外投资，扩大生产规模。 -/
def norm_26a4d8af53d9_38 : Norm := ⟨"县级以上地方人民政府及有关行政管理部门", "鼓励和支持符合条件的中小企业到境外投资，扩大生产规模", .require⟩
theorem cases_26a4d8af53d9_38 : Cases norm_26a4d8af53d9_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上地方人民政府外贸行政管理部门应当建立和完善外贸信息收集与预警机制，监测、分析国际贸易异常情况，为中小企业参加国际投资、商务谈判以及应对贸易纠纷等提供服务。 -/
def norm_26a4d8af53d9_40 : Norm := ⟨"县级以上地方人民政府外贸行政管理部门", "建立和完善外贸信息收集与预警机制，监测、分析国际贸易异常情况，为中小企业参加国际投资、商务谈判以及应对贸易纠纷等提供服务", .require⟩
theorem cases_26a4d8af53d9_40 : Cases norm_26a4d8af53d9_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上地方人民政府及有关行政管理部门应当优化行政程序，简化审批环节，提高行政管理效率和服务水平。 -/
def norm_26a4d8af53d9_41 : Norm := ⟨"县级以上地方人民政府及有关行政管理部门", "优化行政程序，简化审批环节，提高行政管理效率和服务水平", .require⟩
theorem cases_26a4d8af53d9_41 : Cases norm_26a4d8af53d9_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上地方人民政府应当推进中小企业信用体系建设，建立健全中小企业信用信息归集、共享和公开机制，完善信用评级、守信激励和失信惩戒制度。 -/
def norm_26a4d8af53d9_43 : Norm := ⟨"县级以上地方人民政府", "推进中小企业信用体系建设，建立健全中小企业信用信息归集、共享和公开机制，完善信用评级、守信激励和失信惩戒制度", .require⟩
theorem cases_26a4d8af53d9_43 : Cases norm_26a4d8af53d9_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上地方人民政府及有关行政管理部门应当成立创业辅导专家团队，为中小企业创业者提供创业辅导服务。 -/
def norm_26a4d8af53d9_45 : Norm := ⟨"县级以上地方人民政府及有关行政管理部门", "成立创业辅导专家团队，为中小企业创业者提供创业辅导服务", .require⟩
theorem cases_26a4d8af53d9_45 : Cases norm_26a4d8af53d9_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上地方人民政府及有关行政管理部门应当根据产业发展需要，制定面向中小企业的人才培训规划。 -/
def norm_26a4d8af53d9_46 : Norm := ⟨"县级以上地方人民政府及有关行政管理部门", "根据产业发展需要，制定面向中小企业的人才培训规划", .require⟩
theorem cases_26a4d8af53d9_46 : Cases norm_26a4d8af53d9_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上地方人民政府及有关行政管理部门应当建立投诉、举报和责任追究制度，公布投诉、举报电话和信箱。 -/
def norm_26a4d8af53d9_50 : Norm := ⟨"县级以上地方人民政府及有关行政管理部门", "建立投诉、举报和责任追究制度，公布投诉、举报电话和信箱", .require⟩
theorem cases_26a4d8af53d9_50 : Cases norm_26a4d8af53d9_50 .aligned .opposed := obligation _ _

/- 《福建省促进现代物流业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f910b239bc
-/
/- 原文节选　第四条　县级以上地方人民政府应当加强对现代物流业促进工作的领导，将现代物流业发展纳入本地区国民经济和社会发展规划及年度计划，建立健全相关协调机制，协调解决现代物流业发展的重大问题。 -/
def norm_63bd457f2811_4 : Norm := ⟨"县级以上地方人民政府", "加强对现代物流业促进工作的领导，将现代物流业发展纳入本地区国民经济和社会发展规划及年度计划，建立健全相关协调机制，协调解决现代物流业发展的重大问题", .require⟩
theorem cases_63bd457f2811_4 : Cases norm_63bd457f2811_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府应当安排现代物流业发展专项资金，并对涉及物流业发展的各项资金进行统筹使用。 -/
def norm_63bd457f2811_10 : Norm := ⟨"省人民政府", "安排现代物流业发展专项资金，并对涉及物流业发展的各项资金进行统筹使用", .require⟩
theorem cases_63bd457f2811_10 : Cases norm_63bd457f2811_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　科技主管部门及有关部门应当加强对物流技术、物流管理研究开发的投入，支持高等院校、科研机构和物流企业开展先进的物流技术、物流设施设备、物流管理的研究和开发，推进物联网技术的运用，促进物流科研成果的产业化。 -/
def norm_63bd457f2811_14 : Norm := ⟨"科技主管部门及有关部门", "加强对物流技术、物流管理研究开发的投入，支持高等院校、科研机构和物流企业开展先进的物流技术、物流设施设备、物流管理的研究和开发，推进物联网技术的运用，促进物流科研成果的产业化", .require⟩
theorem cases_63bd457f2811_14 : Cases norm_63bd457f2811_14 .aligned .opposed := obligation _ _

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
-/
/- 原文节选　第七条　县级以上地方人民政府科学技术行政部门应当会同其他有关部门根据国家和本省产业政策以及本地国民经济与社会发展规划，组织协调实施有关科技成果的转化。 -/
def norm_36b1793e431f_7 : Norm := ⟨"县级以上地方人民政府科学技术行政部门", "会同其他有关部门根据国家和本省产业政策以及本地国民经济与社会发展规划，组织协调实施有关科技成果的转化", .require⟩
theorem cases_36b1793e431f_7 : Cases norm_36b1793e431f_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省人民政府科学技术行政部门应当会同其他有关部门建立统一的科技报告制度和科技成果信息系统，规范科技成果信息采集、加工与服务活动，除涉及国家秘密和商业秘密外，依法向社会提供科技成果信息查询、筛选等公益服务。 -/
def norm_36b1793e431f_8 : Norm := ⟨"省人民政府科学技术行政部门", "会同其他有关部门建立统一的科技报告制度和科技成果信息系统，规范科技成果信息采集、加工与服务活动，除涉及国家秘密和商业秘密外，依法向社会提供科技成果信息查询、筛选等公益服务", .require⟩
theorem cases_36b1793e431f_8 : Cases norm_36b1793e431f_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上地方人民政府及其有关部门应当鼓励和支持研究开发机构、高等院校和企业参与军民融合的科技创新活动，对其合作项目、技术转移平台或者机构给予补助，加快军用与民用技术相互转化。 -/
def norm_36b1793e431f_24 : Norm := ⟨"县级以上地方人民政府及其有关部门", "鼓励和支持研究开发机构、高等院校和企业参与军民融合的科技创新活动，对其合作项目、技术转移平台或者机构给予补助，加快军用与民用技术相互转化", .require⟩
theorem cases_36b1793e431f_24 : Cases norm_36b1793e431f_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上地方人民政府及其有关部门应当制定措施，引进与培养高层次科技人才和优秀科技成果转化人才。 -/
def norm_36b1793e431f_26 : Norm := ⟨"县级以上地方人民政府及其有关部门", "制定措施，引进与培养高层次科技人才和优秀科技成果转化人才", .require⟩
theorem cases_36b1793e431f_26 : Cases norm_36b1793e431f_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上地方人民政府科学技术行政部门应当完善政府科技信息网络等公共服务平台，无偿为企业获取或者发布科技成果信息提供支持和帮助。 -/
def norm_36b1793e431f_28 : Norm := ⟨"县级以上地方人民政府科学技术行政部门", "完善政府科技信息网络等公共服务平台，无偿为企业获取或者发布科技成果信息提供支持和帮助", .require⟩
theorem cases_36b1793e431f_28 : Cases norm_36b1793e431f_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上地方人民政府及其有关部门应当在规划、用地、资金、项目等方面支持创办科技企业孵化器、大学科技园、留学人员创业园、众创空间、生产力促进中心和技术转移机构等科技创新服务机构，为初创期科技企业和科技成果转化项目提供孵化场地、创业辅导、投融资对接、技术对接、研究开发与管理咨询等服务。 -/
def norm_36b1793e431f_29 : Norm := ⟨"县级以上地方人民政府及其有关部门", "在规划、用地、资金、项目等方面支持创办科技企业孵化器、大学科技园、留学人员创业园、众创空间、生产力促进中心和技术转移机构等科技创新服务机构，为初创期科技企业和科技成果转化项目提供孵化场地、创业辅导、投融资对接、技术对接、研究开发与管理咨询等服务", .require⟩
theorem cases_36b1793e431f_29 : Cases norm_36b1793e431f_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上地方人民政府应当培育和发展技术市场，鼓励和支持开展技术交易以及其他相关活动。 -/
def norm_36b1793e431f_30 : Norm := ⟨"县级以上地方人民政府", "培育和发展技术市场，鼓励和支持开展技术交易以及其他相关活动", .require⟩
theorem cases_36b1793e431f_30 : Cases norm_36b1793e431f_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上地方人民政府应当统筹安排、优先保障科技成果转化资金，加大科技成果转化的财政性投入。 -/
def norm_36b1793e431f_32 : Norm := ⟨"县级以上地方人民政府", "统筹安排、优先保障科技成果转化资金，加大科技成果转化的财政性投入", .require⟩
theorem cases_36b1793e431f_32 : Cases norm_36b1793e431f_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　省和设区的市人民政府应当投入一定的资本金，引导创业投资机构、风险投资机构的创立和运行。 -/
def norm_36b1793e431f_33 : Norm := ⟨"省和设区的市人民政府", "投入一定的资本金，引导创业投资机构、风险投资机构的创立和运行", .require⟩
theorem cases_36b1793e431f_33 : Cases norm_36b1793e431f_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上地方人民政府及其有关部门应当落实研究开发费用税前加计扣除、仪器设备加速折旧、技术合同认定、高新技术企业所得税优惠等政策，支持和引导企业增加研发投入，开展科技成果转化活动。 -/
def norm_36b1793e431f_38 : Norm := ⟨"县级以上地方人民政府及其有关部门", "落实研究开发费用税前加计扣除、仪器设备加速折旧、技术合同认定、高新技术企业所得税优惠等政策，支持和引导企业增加研发投入，开展科技成果转化活动", .require⟩
theorem cases_36b1793e431f_38 : Cases norm_36b1793e431f_38 .aligned .opposed := obligation _ _

/- 《福建省促进闽台职业教育合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff842b40be
-/
/- 原文节选　第五条　县级以上地方人民政府应当将闽台职业教育合作纳入国民经济和社会发展规划，统筹协调闽台职业教育合作中的相关问题，所需经费纳入同级财政预算。 -/
def norm_52a10519b3e4_5 : Norm := ⟨"县级以上地方人民政府", "将闽台职业教育合作纳入国民经济和社会发展规划，统筹协调闽台职业教育合作中的相关问题，所需经费纳入同级财政预算", .require⟩
theorem cases_52a10519b3e4_5 : Cases norm_52a10519b3e4_5 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上地方人民政府有关部门应当在住房、医疗、子女就学、养老等方面为从事闽台职业教育合作的台湾同胞提供服务。 -/
def norm_52a10519b3e4_19 : Norm := ⟨"县级以上地方人民政府有关部门", "在住房、医疗、子女就学、养老等方面为从事闽台职业教育合作的台湾同胞提供服务", .require⟩
theorem cases_52a10519b3e4_19 : Cases norm_52a10519b3e4_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上地方人民政府及有关部门应当安排资金，用于闽台职业教育合作的实训基地建设、技术研发、师资培训和人才引进等方面。 -/
def norm_52a10519b3e4_20 : Norm := ⟨"县级以上地方人民政府及有关部门", "安排资金，用于闽台职业教育合作的实训基地建设、技术研发、师资培训和人才引进等方面", .require⟩
theorem cases_52a10519b3e4_20 : Cases norm_52a10519b3e4_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上地方人民政府及有关部门应当为闽台职业教育合作提供政策咨询和信息服务，建立闽台职业教育师资人才数据库，依法及时公开相关信息。 -/
def norm_52a10519b3e4_21 : Norm := ⟨"县级以上地方人民政府及有关部门", "为闽台职业教育合作提供政策咨询和信息服务，建立闽台职业教育师资人才数据库，依法及时公开相关信息", .require⟩
theorem cases_52a10519b3e4_21 : Cases norm_52a10519b3e4_21 .aligned .opposed := obligation _ _

/- 《福建省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702c68b19146dc
-/
/- 原文节选　第七条　省人民政府应当制定革命老区发展规划。 -/
def norm_c2f246ebaae2_7 : Norm := ⟨"省人民政府", "制定革命老区发展规划", .require⟩
theorem cases_c2f246ebaae2_7 : Cases norm_c2f246ebaae2_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上地方人民政府应当支持革命老区因地制宜发展特色优势产业，从产业布局、规划引导、项目安排、技术改造和财税扶持等方面对革命老区产业发展给予重点支持。 -/
def norm_c2f246ebaae2_8 : Norm := ⟨"县级以上地方人民政府", "支持革命老区因地制宜发展特色优势产业，从产业布局、规划引导、项目安排、技术改造和财税扶持等方面对革命老区产业发展给予重点支持", .require⟩
theorem cases_c2f246ebaae2_8 : Cases norm_c2f246ebaae2_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民政府应当加强革命老区交通基础设施建设，形成综合交通运输体系。 -/
def norm_c2f246ebaae2_9 : Norm := ⟨"省人民政府", "加强革命老区交通基础设施建设，形成综合交通运输体系", .require⟩
theorem cases_c2f246ebaae2_9 : Cases norm_c2f246ebaae2_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上地方人民政府应当加强革命老区生态环境保护，全面推进生态文明建设，建立和完善生态补偿机制，促进革命老区的生态优势转化为发展优势。 -/
def norm_c2f246ebaae2_10 : Norm := ⟨"县级以上地方人民政府", "加强革命老区生态环境保护，全面推进生态文明建设，建立和完善生态补偿机制，促进革命老区的生态优势转化为发展优势", .require⟩
theorem cases_c2f246ebaae2_10 : Cases norm_c2f246ebaae2_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府应当支持革命老区村庄优先开展人居环境整治，给予省级资金扶持，加强技术指导和服务，推进革命老区乡村振兴。 -/
def norm_c2f246ebaae2_11 : Norm := ⟨"省人民政府", "支持革命老区村庄优先开展人居环境整治，给予省级资金扶持，加强技术指导和服务，推进革命老区乡村振兴", .require⟩
theorem cases_c2f246ebaae2_11 : Cases norm_c2f246ebaae2_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上地方人民政府应当加强革命老区医疗卫生服务体系建设，支持革命老区建设三级医院，实施城乡医院对口帮扶，完善革命老区县（市、区）、乡（镇）、村（居）医疗卫生服务网络。 -/
def norm_c2f246ebaae2_13 : Norm := ⟨"县级以上地方人民政府", "加强革命老区医疗卫生服务体系建设，支持革命老区建设三级医院，实施城乡医院对口帮扶，完善革命老区县（市、区）、乡（镇）、村（居）医疗卫生服务网络", .require⟩
theorem cases_c2f246ebaae2_13 : Cases norm_c2f246ebaae2_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上地方人民政府应当加强革命老区公共文化体育设施建设，优先支持革命老区公共图书馆、文化馆（站）、博物馆、纪念馆、美术馆和体育场馆等公共设施建设与维护，推进新时代文明实践中心建设，开展群众文化活动和全民健身活动。 -/
def norm_c2f246ebaae2_14 : Norm := ⟨"县级以上地方人民政府", "加强革命老区公共文化体育设施建设，优先支持革命老区公共图书馆、文化馆（站）、博物馆、纪念馆、美术馆和体育场馆等公共设施建设与维护，推进新时代文明实践中心建设，开展群众文化活动和全民健身活动", .require⟩
theorem cases_c2f246ebaae2_14 : Cases norm_c2f246ebaae2_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上地方人民政府应当建立革命遗址基础数据库，修订完善革命遗址名录和保护档案，加强革命遗址的维护保护工作。 -/
def norm_c2f246ebaae2_15 : Norm := ⟨"县级以上地方人民政府", "建立革命遗址基础数据库，修订完善革命遗址名录和保护档案，加强革命遗址的维护保护工作", .require⟩
theorem cases_c2f246ebaae2_15 : Cases norm_c2f246ebaae2_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上地方人民政府应当加强革命老区社会保障体系建设，加快完善革命老区社会救助体系，推进革命老区就业困难人员、农村转移劳动力等重点群体就业，提供公共就业创业服务。 -/
def norm_c2f246ebaae2_16 : Norm := ⟨"县级以上地方人民政府", "加强革命老区社会保障体系建设，加快完善革命老区社会救助体系，推进革命老区就业困难人员、农村转移劳动力等重点群体就业，提供公共就业创业服务", .require⟩
theorem cases_c2f246ebaae2_16 : Cases norm_c2f246ebaae2_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上地方人民政府应当在本级财政预算中安排一定资金用于扶持革命老区经济社会发展，建立促进革命老区发展的财政稳定投入机制。 -/
def norm_c2f246ebaae2_19 : Norm := ⟨"县级以上地方人民政府", "在本级财政预算中安排一定资金用于扶持革命老区经济社会发展，建立促进革命老区发展的财政稳定投入机制", .require⟩
theorem cases_c2f246ebaae2_19 : Cases norm_c2f246ebaae2_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省人民政府应当引导教育、科技、医疗卫生、法律服务等方面人才向革命老区流动，推进重大人才工程和引智项目向革命老区倾斜，改进公务员和事业单位人员的考录和招聘工作。 -/
def norm_c2f246ebaae2_20 : Norm := ⟨"省人民政府", "引导教育、科技、医疗卫生、法律服务等方面人才向革命老区流动，推进重大人才工程和引智项目向革命老区倾斜，改进公务员和事业单位人员的考录和招聘工作", .require⟩
theorem cases_c2f246ebaae2_20 : Cases norm_c2f246ebaae2_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上地方人民政府应当充分发挥老区建设促进会、扶贫开发协会和老科技工作者协会等社会团体在促进革命老区发展方面的作用。 -/
def norm_c2f246ebaae2_21 : Norm := ⟨"县级以上地方人民政府", "充分发挥老区建设促进会、扶贫开发协会和老科技工作者协会等社会团体在促进革命老区发展方面的作用", .require⟩
theorem cases_c2f246ebaae2_21 : Cases norm_c2f246ebaae2_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　省人民政府革命老区工作主管部门应当建立促进革命老区发展的评估机制，定期评估本省促进革命老区发展政策、规划的实施情况。 -/
def norm_c2f246ebaae2_24 : Norm := ⟨"省人民政府革命老区工作主管部门", "建立促进革命老区发展的评估机制，定期评估本省促进革命老区发展政策、规划的实施情况", .require⟩
theorem cases_c2f246ebaae2_24 : Cases norm_c2f246ebaae2_24 .aligned .opposed := obligation _ _

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
-/
/- 原文节选　第五条　县级以上地方人民政府应当加强对全民健身工作的组织领导，建立健全全民健身工作协调机制，将全民健身事业纳入国民经济和社会发展规划，将全民健身工作所需经费列入本级财政预算，并随着国民经济的发展逐步增加对全民健身的投入。 -/
def norm_5c63d7728e3c_5 : Norm := ⟨"县级以上地方人民政府", "加强对全民健身工作的组织领导，建立健全全民健身工作协调机制，将全民健身事业纳入国民经济和社会发展规划，将全民健身工作所需经费列入本级财政预算，并随着国民经济的发展逐步增加对全民健身的投入", .require⟩
theorem cases_5c63d7728e3c_5 : Cases norm_5c63d7728e3c_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　地方各级人民政府应当定期举办本行政区域的全民健身运动会、运动健身进万家、社区运动会等全民健身赛事活动，依托当地自然人文资源，培育、打造和引进全民健身品牌赛事活动，并结合实际开展居家健身和网络赛事活动。 -/
def norm_5c63d7728e3c_11 : Norm := ⟨"地方各级人民政府", "定期举办本行政区域的全民健身运动会、运动健身进万家、社区运动会等全民健身赛事活动，依托当地自然人文资源，培育、打造和引进全民健身品牌赛事活动，并结合实际开展居家健身和网络赛事活动", .require⟩
theorem cases_5c63d7728e3c_11 : Cases norm_5c63d7728e3c_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上地方人民政府教育行政部门和学校应当组织青少年开展健康有益的健身活动，培养终身体育锻炼的习惯。 -/
def norm_5c63d7728e3c_13 : Norm := ⟨"县级以上地方人民政府教育行政部门和学校", "组织青少年开展健康有益的健身活动，培养终身体育锻炼的习惯", .require⟩
theorem cases_5c63d7728e3c_13 : Cases norm_5c63d7728e3c_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上地方人民政府应当建立健全全民健身赛事活动安全防范与应急保障机制。 -/
def norm_5c63d7728e3c_17 : Norm := ⟨"县级以上地方人民政府", "建立健全全民健身赛事活动安全防范与应急保障机制", .require⟩
theorem cases_5c63d7728e3c_17 : Cases norm_5c63d7728e3c_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上地方人民政府应当加强全民健身设施的规划、建设和管理，优先建设贴近社区、方便可达的全民健身设施，并统筹考虑应急避难（险）功能设置。 -/
def norm_5c63d7728e3c_20 : Norm := ⟨"县级以上地方人民政府", "加强全民健身设施的规划、建设和管理，优先建设贴近社区、方便可达的全民健身设施，并统筹考虑应急避难（险）功能设置", .require⟩
theorem cases_5c63d7728e3c_20 : Cases norm_5c63d7728e3c_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上地方人民政府体育主管部门应当会同自然资源主管部门编制公共体育设施规划，报本级人民政府批准后实施。 -/
def norm_5c63d7728e3c_21 : Norm := ⟨"县级以上地方人民政府体育主管部门", "会同自然资源主管部门编制公共体育设施规划，报本级人民政府批准后实施", .require⟩
theorem cases_5c63d7728e3c_21 : Cases norm_5c63d7728e3c_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上地方人民政府应当将公共体育设施用地纳入国土空间规划和年度土地利用计划，合理安排用地。 -/
def norm_5c63d7728e3c_22 : Norm := ⟨"县级以上地方人民政府", "将公共体育设施用地纳入国土空间规划和年度土地利用计划，合理安排用地", .require⟩
theorem cases_5c63d7728e3c_22 : Cases norm_5c63d7728e3c_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　公共体育设施管理责任单位应当自公共体育设施竣工验收合格后，及时办理权属登记，并将设施的名称、地址、服务项目等报所在地人民政府体育主管部门备案。 -/
def norm_5c63d7728e3c_31 : Norm := ⟨"公共体育设施管理责任单位", "自公共体育设施竣工验收合格后，及时办理权属登记，并将设施的名称、地址、服务项目等报所在地人民政府体育主管部门备案", .require⟩
theorem cases_5c63d7728e3c_31 : Cases norm_5c63d7728e3c_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　学校应当在课余时间和节假日向学生开放体育设施。 -/
def norm_5c63d7728e3c_34 : Norm := ⟨"学校", "在课余时间和节假日向学生开放体育设施", .require⟩
theorem cases_5c63d7728e3c_34 : Cases norm_5c63d7728e3c_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上地方人民政府体育主管部门应当会同有关部门加强对公共体育设施开放使用的评估督导，对不符合相关要求的，督促其限期整改。 -/
def norm_5c63d7728e3c_36 : Norm := ⟨"县级以上地方人民政府体育主管部门", "会同有关部门加强对公共体育设施开放使用的评估督导，对不符合相关要求的，督促其限期整改", .require⟩
theorem cases_5c63d7728e3c_36 : Cases norm_5c63d7728e3c_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上地方人民政府体育主管部门应当会同财政主管部门建立本级人民政府购买全民健身公共服务的机制，制定购买服务目录，确定购买服务的种类、性质和内容，向公民提供体育健身服务。 -/
def norm_5c63d7728e3c_37 : Norm := ⟨"县级以上地方人民政府体育主管部门", "会同财政主管部门建立本级人民政府购买全民健身公共服务的机制，制定购买服务目录，确定购买服务的种类、性质和内容，向公民提供体育健身服务", .require⟩
theorem cases_5c63d7728e3c_37 : Cases norm_5c63d7728e3c_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上地方人民政府教育行政部门应当指导学校组建体育兴趣小组、社团和俱乐部，推动学生积极参与学校体育活动。 -/
def norm_5c63d7728e3c_39 : Norm := ⟨"县级以上地方人民政府教育行政部门", "指导学校组建体育兴趣小组、社团和俱乐部，推动学生积极参与学校体育活动", .require⟩
theorem cases_5c63d7728e3c_39 : Cases norm_5c63d7728e3c_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上地方人民政府体育主管部门应当加强社会体育指导员队伍建设，优化社会体育指导员等级制度，支持社会体育指导员在开展志愿服务、组织基层体育活动、指导科学健身等方面发挥作用。 -/
def norm_5c63d7728e3c_40 : Norm := ⟨"县级以上地方人民政府体育主管部门", "加强社会体育指导员队伍建设，优化社会体育指导员等级制度，支持社会体育指导员在开展志愿服务、组织基层体育活动、指导科学健身等方面发挥作用", .require⟩
theorem cases_5c63d7728e3c_40 : Cases norm_5c63d7728e3c_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上地方人民政府及其有关部门应当促进全民健身相关产业发展，加大优质产品和服务供给，规范全民健身市场，推动与公众生活水平相适应的全民健身消费。 -/
def norm_5c63d7728e3c_41 : Norm := ⟨"县级以上地方人民政府及其有关部门", "促进全民健身相关产业发展，加大优质产品和服务供给，规范全民健身市场，推动与公众生活水平相适应的全民健身消费", .require⟩
theorem cases_5c63d7728e3c_41 : Cases norm_5c63d7728e3c_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上地方人民政府应当推动全民健身与全民健康融合发展，推行体医结合的健康服务与疾病管理，支持在社区医疗机构中设立科学健身门诊，提高运动伤病防治能力，发挥全民健身在健康促进、治未病、慢性病预防和康复等方面的作用。 -/
def norm_5c63d7728e3c_42 : Norm := ⟨"县级以上地方人民政府", "推动全民健身与全民健康融合发展，推行体医结合的健康服务与疾病管理，支持在社区医疗机构中设立科学健身门诊，提高运动伤病防治能力，发挥全民健身在健康促进、治未病、慢性病预防和康复等方面的作用", .require⟩
theorem cases_5c63d7728e3c_42 : Cases norm_5c63d7728e3c_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上地方人民政府及其有关部门应当加强全民健身文化建设，挖掘、保护、传承民族民俗民间传统体育文化，鼓励开展龙舟、武术、健身气功、龙狮等传统健身项目，扶持优秀传统健身项目列入非物质文化遗产代表性项目名录。 -/
def norm_5c63d7728e3c_43 : Norm := ⟨"县级以上地方人民政府及其有关部门", "加强全民健身文化建设，挖掘、保护、传承民族民俗民间传统体育文化，鼓励开展龙舟、武术、健身气功、龙狮等传统健身项目，扶持优秀传统健身项目列入非物质文化遗产代表性项目名录", .require⟩
theorem cases_5c63d7728e3c_43 : Cases norm_5c63d7728e3c_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上地方人民政府应当建立全民健身公共服务平台，运用互联网等现代信息技术提供场地预约、健身指导、体质测定、赛事活动参与等综合服务，提高全民健身公共服务的智能化、信息化、数字化水平。 -/
def norm_5c63d7728e3c_44 : Norm := ⟨"县级以上地方人民政府", "建立全民健身公共服务平台，运用互联网等现代信息技术提供场地预约、健身指导、体质测定、赛事活动参与等综合服务，提高全民健身公共服务的智能化、信息化、数字化水平", .require⟩
theorem cases_5c63d7728e3c_44 : Cases norm_5c63d7728e3c_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上地方人民政府体育主管部门应当加强体质测定与运动健身指导站的建设与管理，会同统计、教育、卫生健康等主管部门开展公民体质监测和全民健身活动状况调查，定期向社会公布监测和调查结果，推动体质测定与医疗健康体检实现数据共享。 -/
def norm_5c63d7728e3c_45 : Norm := ⟨"县级以上地方人民政府体育主管部门", "加强体质测定与运动健身指导站的建设与管理，会同统计、教育、卫生健康等主管部门开展公民体质监测和全民健身活动状况调查，定期向社会公布监测和调查结果，推动体质测定与医疗健康体检实现数据共享", .require⟩
theorem cases_5c63d7728e3c_45 : Cases norm_5c63d7728e3c_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上地方人民政府应当通过政府购买服务、补助等形式，对免费或者低收费开放的公共体育设施给予支持。 -/
def norm_5c63d7728e3c_47 : Norm := ⟨"县级以上地方人民政府", "通过政府购买服务、补助等形式，对免费或者低收费开放的公共体育设施给予支持", .require⟩
theorem cases_5c63d7728e3c_47 : Cases norm_5c63d7728e3c_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上地方人民政府体育主管部门应当会同有关部门对本级全民健身实施计划落实情况进行专项评估，并将结果报告本级人民政府后向社会公布。 -/
def norm_5c63d7728e3c_49 : Norm := ⟨"县级以上地方人民政府体育主管部门", "会同有关部门对本级全民健身实施计划落实情况进行专项评估，并将结果报告本级人民政府后向社会公布", .require⟩
theorem cases_5c63d7728e3c_49 : Cases norm_5c63d7728e3c_49 .aligned .opposed := obligation _ _

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
-/
/- 原文节选　第三条　各级人民政府应当采取措施，稳定并提高农业投资的总体水平，确保财政预算内每年对农业总投入的增长幅度高于财政经常性收入的增长幅度。 -/
def norm_f9c95c2d7e41_3 : Norm := ⟨"各级人民政府", "采取措施，稳定并提高农业投资的总体水平，确保财政预算内每年对农业总投入的增长幅度高于财政经常性收入的增长幅度", .require⟩
theorem cases_f9c95c2d7e41_3 : Cases norm_f9c95c2d7e41_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府及有关部门应当按照预算和计划安排，保证农业资金及时、足额到位。 -/
def norm_f9c95c2d7e41_6 : Norm := ⟨"各级人民政府及有关部门", "按照预算和计划安排，保证农业资金及时、足额到位", .require⟩
theorem cases_f9c95c2d7e41_6 : Cases norm_f9c95c2d7e41_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上各级人民政府必须建立、健全农业发展基金。 -/
def norm_f9c95c2d7e41_9 : Norm := ⟨"县级以上各级人民政府", "建立、健全农业发展基金", .require⟩
theorem cases_f9c95c2d7e41_9 : Cases norm_f9c95c2d7e41_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　村集体经济组织应当按照国家有关规定，有计划地组织村民一事一议筹资筹劳，开展当地农田水利、村庄道路、安全饮水、村庄整治等公益性项目建设。 -/
def norm_f9c95c2d7e41_11 : Norm := ⟨"村集体经济组织", "按照国家有关规定，有计划地组织村民一事一议筹资筹劳，开展当地农田水利、村庄道路、安全饮水、村庄整治等公益性项目建设", .require⟩
theorem cases_f9c95c2d7e41_11 : Cases norm_f9c95c2d7e41_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当积极利用国际金融组织和政府间的优惠贷款发展农业生产，并按照签约的项目规定，安排配套资金，专款专用。 -/
def norm_f9c95c2d7e41_12 : Norm := ⟨"各级人民政府", "积极利用国际金融组织和政府间的优惠贷款发展农业生产，并按照签约的项目规定，安排配套资金，专款专用", .require⟩
theorem cases_f9c95c2d7e41_12 : Cases norm_f9c95c2d7e41_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府应当采取措施保证当年用于农业的资金按时足额到位。 -/
def norm_f9c95c2d7e41_26 : Norm := ⟨"各级人民政府", "采取措施保证当年用于农业的资金按时足额到位", .require⟩
theorem cases_f9c95c2d7e41_26 : Cases norm_f9c95c2d7e41_26 .aligned .opposed := obligation _ _

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
-/
/- 原文节选　第四条　县级以上地方人民政府应当制定引导、支持农民专业合作社发展的政策措施，建立和完善工作协调机制，加强服务机构和队伍建设，并将促进农民专业合作社发展的经费列入同级财政预算。 -/
def norm_a8884e08eb54_4 : Norm := ⟨"县级以上地方人民政府", "制定引导、支持农民专业合作社发展的政策措施，建立和完善工作协调机制，加强服务机构和队伍建设，并将促进农民专业合作社发展的经费列入同级财政预算", .require⟩
theorem cases_a8884e08eb54_4 : Cases norm_a8884e08eb54_4 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级工商行政管理部门应当为农民专业合作社办理工商登记提供便捷服务。 -/
def norm_a8884e08eb54_16 : Norm := ⟨"县级工商行政管理部门", "为农民专业合作社办理工商登记提供便捷服务", .require⟩
theorem cases_a8884e08eb54_16 : Cases norm_a8884e08eb54_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上地方人民政府农业行政主管部门及其他有关部门应当建立健全农产品质量安全管理制度和控制体系，引导农民专业合作社开展农业标准化生产，并为农民专业合作社申请农产品质量安全认证提供咨询、指导和服务。 -/
def norm_a8884e08eb54_17 : Norm := ⟨"县级以上地方人民政府农业行政主管部门及其他有关部门", "建立健全农产品质量安全管理制度和控制体系，引导农民专业合作社开展农业标准化生产，并为农民专业合作社申请农产品质量安全认证提供咨询、指导和服务", .require⟩
theorem cases_a8884e08eb54_17 : Cases norm_a8884e08eb54_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上地方人民政府及其有关部门应当将给予农民专业合作社的财政专项资金、财政补助及其他项目扶持资金形成的资产交由合作社持有和管护，并指导合作社建立健全资产管护机制。 -/
def norm_a8884e08eb54_21 : Norm := ⟨"县级以上地方人民政府及其有关部门", "将给予农民专业合作社的财政专项资金、财政补助及其他项目扶持资金形成的资产交由合作社持有和管护，并指导合作社建立健全资产管护机制", .require⟩
theorem cases_a8884e08eb54_21 : Cases norm_a8884e08eb54_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　金融机构应当加大对农民专业合作社及其成员的贷款支持力度，灵活确定贷款担保方式，根据农民专业合作社生产经营活动周期和贷款用途合理确定贷款期限，并提供各种服务便利。 -/
def norm_a8884e08eb54_22 : Norm := ⟨"金融机构", "加大对农民专业合作社及其成员的贷款支持力度，灵活确定贷款担保方式，根据农民专业合作社生产经营活动周期和贷款用途合理确定贷款期限，并提供各种服务便利", .require⟩
theorem cases_a8884e08eb54_22 : Cases norm_a8884e08eb54_22 .aligned .opposed := obligation _ _

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
-/
/- 原文节选　第四条　县级以上地方人民政府应当加强对华侨权益保护工作的领导，组织和督促有关部门做好华侨权益保护工作，所需经费列入本级财政预算。 -/
def norm_adcfa1acd905_4 : Norm := ⟨"县级以上地方人民政府", "加强对华侨权益保护工作的领导，组织和督促有关部门做好华侨权益保护工作，所需经费列入本级财政预算", .require⟩
theorem cases_adcfa1acd905_4 : Cases norm_adcfa1acd905_4 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　地方各级人民政府应当加强具有重要纪念意义、教育意义以及历史价值的重要史迹、实物、代表性建筑、手稿、文献资料等华侨历史文化遗产的保护、利用。 -/
def norm_adcfa1acd905_15 : Norm := ⟨"地方各级人民政府", "加强具有重要纪念意义、教育意义以及历史价值的重要史迹、实物、代表性建筑、手稿、文献资料等华侨历史文化遗产的保护、利用", .require⟩
theorem cases_adcfa1acd905_15 : Cases norm_adcfa1acd905_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　接受华侨捐赠的单位应当妥善保管、使用、维护捐赠款物，收集和保存华侨捐赠资料并登记造册管理，定期将捐赠款物管理使用情况告知捐赠华侨，并报县级以上地方人民政府侨务主管部门备案。 -/
def norm_adcfa1acd905_30 : Norm := ⟨"接受华侨捐赠的单位", "妥善保管、使用、维护捐赠款物，收集和保存华侨捐赠资料并登记造册管理，定期将捐赠款物管理使用情况告知捐赠华侨，并报县级以上地方人民政府侨务主管部门备案", .require⟩
theorem cases_adcfa1acd905_30 : Cases norm_adcfa1acd905_30 .aligned .opposed := obligation _ _

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
-/
/- 原文节选　第二十一条　企业应当将国防教育列入职工教育计划，结合企业管理、企业文化建设等，采取多种形式对职工开展国防教育。 -/
def norm_05f9d2d1a38a_21 : Norm := ⟨"企业", "将国防教育列入职工教育计划，结合企业管理、企业文化建设等，采取多种形式对职工开展国防教育", .require⟩
theorem cases_05f9d2d1a38a_21 : Cases norm_05f9d2d1a38a_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上地方人民政府应当将国防教育纳入国民经济和社会发展规划，并对开展国防教育所需经费在财政预算中予以保障。 -/
def norm_05f9d2d1a38a_23 : Norm := ⟨"县级以上地方人民政府", "将国防教育纳入国民经济和社会发展规划，并对开展国防教育所需经费在财政预算中予以保障", .require⟩
theorem cases_05f9d2d1a38a_23 : Cases norm_05f9d2d1a38a_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　地方各级人民政府应当加强对国防教育场所的规划、建设和管理，给予政策和资金支持，并为其发挥作用提供必要的保障。 -/
def norm_05f9d2d1a38a_25 : Norm := ⟨"地方各级人民政府", "加强对国防教育场所的规划、建设和管理，给予政策和资金支持，并为其发挥作用提供必要的保障", .require⟩
theorem cases_05f9d2d1a38a_25 : Cases norm_05f9d2d1a38a_25 .aligned .opposed := obligation _ _

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
-/
/- 原文节选　第五条　政府有关部门和企事业单位应当协同市容环境卫生行政主管部门做好市容和环境卫生管理工作。 -/
def norm_a67a2579b4a4_5 : Norm := ⟨"政府有关部门和企事业单位", "协同市容环境卫生行政主管部门做好市容和环境卫生管理工作", .require⟩
theorem cases_a67a2579b4a4_5 : Cases norm_a67a2579b4a4_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当加强城市市容和环境卫生科学知识宣传工作，提高公民的城市环境卫生意识，养成良好的城市环境卫生习惯。 -/
def norm_a67a2579b4a4_6 : Norm := ⟨"各级人民政府", "加强城市市容和环境卫生科学知识宣传工作，提高公民的城市环境卫生意识，养成良好的城市环境卫生习惯", .require⟩
theorem cases_a67a2579b4a4_6 : Cases norm_a67a2579b4a4_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　任何单位和个人不得擅自在建筑物、构筑物、其他设施和树干上涂写、刻画、张贴。 -/
def norm_a67a2579b4a4_9 : Norm := ⟨"任何单位和个人", "擅自在建筑物、构筑物、其他设施和树干上涂写、刻画、张贴", .forbid⟩
theorem cases_a67a2579b4a4_9 : Cases norm_a67a2579b4a4_9 .opposed .aligned := prohibition _ _

/- 原文节选　第十四条　任何单位或个人必须按市容环境卫生行政主管部门指定的时间、地点和方式倾倒垃圾、粪便，并及时清运。 -/
def norm_a67a2579b4a4_14 : Norm := ⟨"任何单位或个人", "按市容环境卫生行政主管部门指定的时间、地点和方式倾倒垃圾、粪便，并及时清运", .require⟩
theorem cases_a67a2579b4a4_14 : Cases norm_a67a2579b4a4_14 .aligned .opposed := obligation _ _

/- 《福建省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128631cca2229
-/
/- 原文节选　第十七条　外商投资企业应当支持工会依法开展工作，为工会提供必要的办公设施和活动场所。 -/
def norm_397580c0f0a6_17 : Norm := ⟨"外商投资企业", "支持工会依法开展工作，为工会提供必要的办公设施和活动场所", .require⟩
theorem cases_397580c0f0a6_17 : Cases norm_397580c0f0a6_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　外商投资企业应当依法每月按企业全部职工实际工资总额的百分之二拨缴工会经费。 -/
def norm_397580c0f0a6_18 : Norm := ⟨"外商投资企业", "依法每月按企业全部职工实际工资总额的百分之二拨缴工会经费", .require⟩
theorem cases_397580c0f0a6_18 : Cases norm_397580c0f0a6_18 .aligned .opposed := obligation _ _

/- 《福建省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718711c594629a
-/
/- 原文节选　第三条　县级以上地方人民政府应当加强对女职工劳动保护工作的领导，采取措施保护女职工的合法权益。 -/
def norm_6c1afcf18f76_3 : Norm := ⟨"县级以上地方人民政府", "加强对女职工劳动保护工作的领导，采取措施保护女职工的合法权益", .require⟩
theorem cases_6c1afcf18f76_3 : Cases norm_6c1afcf18f76_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　用人单位应当依法保障女职工的劳动权利，改善女职工的劳动条件，并根据本单位实际，建立相应的女职工劳动保护制度。 -/
def norm_6c1afcf18f76_5 : Norm := ⟨"用人单位", "依法保障女职工的劳动权利，改善女职工的劳动条件，并根据本单位实际，建立相应的女职工劳动保护制度", .require⟩
theorem cases_6c1afcf18f76_5 : Cases norm_6c1afcf18f76_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　用人单位应当为女职工提供符合国家规定的劳动条件、劳动保护措施，依法做好职业病防治工作。 -/
def norm_6c1afcf18f76_6 : Norm := ⟨"用人单位", "为女职工提供符合国家规定的劳动条件、劳动保护措施，依法做好职业病防治工作", .require⟩
theorem cases_6c1afcf18f76_6 : Cases norm_6c1afcf18f76_6 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　用人单位应当依法如实申报本单位职工人数、工资总额，按月足额缴纳生育保险费。 -/
def norm_6c1afcf18f76_15 : Norm := ⟨"用人单位", "依法如实申报本单位职工人数、工资总额，按月足额缴纳生育保险费", .require⟩
theorem cases_6c1afcf18f76_15 : Cases norm_6c1afcf18f76_15 .aligned .opposed := obligation _ _

/- 《福建省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801bc834340
-/
/- 原文节选　第五条　各级人民政府和有关部门应当按照有关规定，核定、落实农业技术推广机构的人员编制，并确保农业技术人员有足够的时间从事技术推广工作。 -/
def norm_80597f834cfb_5 : Norm := ⟨"各级人民政府和有关部门", "按照有关规定，核定、落实农业技术推广机构的人员编制，并确保农业技术人员有足够的时间从事技术推广工作", .require⟩
theorem cases_80597f834cfb_5 : Cases norm_80597f834cfb_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当制定农业科技发展规划，大力培育农业技术市场。 -/
def norm_80597f834cfb_6 : Norm := ⟨"各级人民政府", "制定农业科技发展规划，大力培育农业技术市场", .require⟩
theorem cases_80597f834cfb_6 : Cases norm_80597f834cfb_6 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府应当通过财政支农资金、农业发展基金等渠道筹集农业技术推广专项资金，用于农业技术的推广。 -/
def norm_80597f834cfb_14 : Norm := ⟨"各级人民政府", "通过财政支农资金、农业发展基金等渠道筹集农业技术推广专项资金，用于农业技术的推广", .require⟩
theorem cases_80597f834cfb_14 : Cases norm_80597f834cfb_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　任何单位和个人不得侵占、毁坏农业技术推广机构的房屋、仪器设备、试验示范基地和农业生产资料。 -/
def norm_80597f834cfb_16 : Norm := ⟨"任何单位和个人", "侵占、毁坏农业技术推广机构的房屋、仪器设备、试验示范基地和农业生产资料", .forbid⟩
theorem cases_80597f834cfb_16 : Cases norm_80597f834cfb_16 .opposed .aligned := prohibition _ _

/- 《福建省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288027c439ff
-/
/- 原文节选　第七条　各级人民政府应当保证和监督学校的举办者为教师提供必备的教育教学条件。 -/
def norm_cff8c7c62e58_7 : Norm := ⟨"各级人民政府", "保证和监督学校的举办者为教师提供必备的教育教学条件", .require⟩
theorem cases_cff8c7c62e58_7 : Cases norm_cff8c7c62e58_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　学校和其他教育机构应当逐步实行教师聘任制。 -/
def norm_cff8c7c62e58_10 : Norm := ⟨"学校和其他教育机构", "逐步实行教师聘任制", .require⟩
theorem cases_cff8c7c62e58_10 : Cases norm_cff8c7c62e58_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府和教育行政部门应当加强教师培训机构的建设，完善培训体系，保障教师参加多种形式的思想政治学习、业务培训和进修。 -/
def norm_cff8c7c62e58_13 : Norm := ⟨"各级人民政府和教育行政部门", "加强教师培训机构的建设，完善培训体系，保障教师参加多种形式的思想政治学习、业务培训和进修", .require⟩
theorem cases_cff8c7c62e58_13 : Cases norm_cff8c7c62e58_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　学校和其他教育机构应当建立教师考核制度，并把考核结果记入考绩档案，作为教师评定职务、受聘任教、晋升工资、实施奖惩的依据。 -/
def norm_cff8c7c62e58_15 : Norm := ⟨"学校和其他教育机构", "建立教师考核制度，并把考核结果记入考绩档案，作为教师评定职务、受聘任教、晋升工资、实施奖惩的依据", .require⟩
theorem cases_cff8c7c62e58_15 : Cases norm_cff8c7c62e58_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当建立教师工资保障机制。 -/
def norm_cff8c7c62e58_17 : Norm := ⟨"各级人民政府", "建立教师工资保障机制", .require⟩
theorem cases_cff8c7c62e58_17 : Cases norm_cff8c7c62e58_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当把教师住房建设纳入城镇住宅建设规划和年度投资计划，多渠道优先优惠解决教师住房，使城镇教师的家庭人均居住面积及成套率略高于全省城镇居民的人均水平。 -/
def norm_cff8c7c62e58_18 : Norm := ⟨"各级人民政府", "把教师住房建设纳入城镇住宅建设规划和年度投资计划，多渠道优先优惠解决教师住房，使城镇教师的家庭人均居住面积及成套率略高于全省城镇居民的人均水平", .require⟩
theorem cases_cff8c7c62e58_18 : Cases norm_cff8c7c62e58_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　社会力量举办的学校应当按照《教师法》的规定，在取得相应教师资格的人员中聘用教师。 -/
def norm_cff8c7c62e58_22 : Norm := ⟨"社会力量举办的学校", "按照《教师法》的规定，在取得相应教师资格的人员中聘用教师", .require⟩
theorem cases_cff8c7c62e58_22 : Cases norm_cff8c7c62e58_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府和有关部门应当建立教师表彰、奖励制度，对做出显著成绩和突出贡献的教师定期进行表彰、奖励。 -/
def norm_cff8c7c62e58_23 : Norm := ⟨"各级人民政府和有关部门", "建立教师表彰、奖励制度，对做出显著成绩和突出贡献的教师定期进行表彰、奖励", .require⟩
theorem cases_cff8c7c62e58_23 : Cases norm_cff8c7c62e58_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当鼓励教师终身从教。 -/
def norm_cff8c7c62e58_24 : Norm := ⟨"各级人民政府", "鼓励教师终身从教", .require⟩
theorem cases_cff8c7c62e58_24 : Cases norm_cff8c7c62e58_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府和司法机关应当及时依法查处扰乱校园秩序，侵犯教师合法权益的案件，维护教师的权益和《教师法》规定享有的权利。 -/
def norm_cff8c7c62e58_26 : Norm := ⟨"各级人民政府和司法机关", "及时依法查处扰乱校园秩序，侵犯教师合法权益的案件，维护教师的权益和《教师法》规定享有的权利", .require⟩
theorem cases_cff8c7c62e58_26 : Cases norm_cff8c7c62e58_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府和教育行政部门应当定期对执行《教师法》及有关法律、法规的情况进行检查，并向同级人民代表大会或其常务委员会报告。 -/
def norm_cff8c7c62e58_27 : Norm := ⟨"各级人民政府和教育行政部门", "定期对执行《教师法》及有关法律、法规的情况进行检查，并向同级人民代表大会或其常务委员会报告", .require⟩
theorem cases_cff8c7c62e58_27 : Cases norm_cff8c7c62e58_27 .aligned .opposed := obligation _ _

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
-/
/- 原文节选　第二条　县级以上地方人民政府应当加强对残疾人事业的领导，将残疾人事业纳入国民经济和社会发展总体规划、相关专项规划和年度计划，及时研究解决残疾人事业发展中的重大问题，促进残疾人事业与经济、社会协调发展。 -/
def norm_1b7ae0a399a8_2 : Norm := ⟨"县级以上地方人民政府", "加强对残疾人事业的领导，将残疾人事业纳入国民经济和社会发展总体规划、相关专项规划和年度计划，及时研究解决残疾人事业发展中的重大问题，促进残疾人事业与经济、社会协调发展", .require⟩
theorem cases_1b7ae0a399a8_2 : Cases norm_1b7ae0a399a8_2 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上地方人民政府应当将残疾人社会服务纳入政府基本公共服务范围，建立健全残疾人康复、教育、就业、辅助器具、托养等服务体系。 -/
def norm_1b7ae0a399a8_10 : Norm := ⟨"县级以上地方人民政府", "将残疾人社会服务纳入政府基本公共服务范围，建立健全残疾人康复、教育、就业、辅助器具、托养等服务体系", .require⟩
theorem cases_1b7ae0a399a8_10 : Cases norm_1b7ae0a399a8_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　地方各级人民政府应当将扶残助残内容纳入精神文明创建工作规划，加强对残疾人保障法律、法规的宣传，营造尊重、关心、帮助残疾人的社会氛围。 -/
def norm_1b7ae0a399a8_12 : Norm := ⟨"地方各级人民政府", "将扶残助残内容纳入精神文明创建工作规划，加强对残疾人保障法律、法规的宣传，营造尊重、关心、帮助残疾人的社会氛围", .require⟩
theorem cases_1b7ae0a399a8_12 : Cases norm_1b7ae0a399a8_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上地方人民政府和有关部门应当对做出显著成绩的残疾人、为残疾人工作做出突出贡献的单位和个人给予表彰、奖励。 -/
def norm_1b7ae0a399a8_14 : Norm := ⟨"县级以上地方人民政府和有关部门", "对做出显著成绩的残疾人、为残疾人工作做出突出贡献的单位和个人给予表彰、奖励", .require⟩
theorem cases_1b7ae0a399a8_14 : Cases norm_1b7ae0a399a8_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上地方人民政府应当按照规定将残疾人医疗康复项目纳入城镇职工基本医疗保险、城镇居民基本医疗保险和新型农村合作医疗保险范围，并逐步扩大残疾人医疗康复项目的医疗保险支付范围。 -/
def norm_1b7ae0a399a8_16 : Norm := ⟨"县级以上地方人民政府", "按照规定将残疾人医疗康复项目纳入城镇职工基本医疗保险、城镇居民基本医疗保险和新型农村合作医疗保险范围，并逐步扩大残疾人医疗康复项目的医疗保险支付范围", .require⟩
theorem cases_1b7ae0a399a8_16 : Cases norm_1b7ae0a399a8_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　卫生部门应当会同同级残疾人联合会开展残疾人康复需求调查。 -/
def norm_1b7ae0a399a8_17 : Norm := ⟨"卫生部门", "会同同级残疾人联合会开展残疾人康复需求调查", .require⟩
theorem cases_1b7ae0a399a8_17 : Cases norm_1b7ae0a399a8_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　二级以上公立医疗机构应当建立康复科(室)，配置相关专业人员和设备。 -/
def norm_1b7ae0a399a8_18 : Norm := ⟨"二级以上公立医疗机构", "建立康复科(室)，配置相关专业人员和设备", .require⟩
theorem cases_1b7ae0a399a8_18 : Cases norm_1b7ae0a399a8_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上地方人民政府应当建立残疾儿童抢救性康复救助制度，并逐步扩大康复救助范围。 -/
def norm_1b7ae0a399a8_19 : Norm := ⟨"县级以上地方人民政府", "建立残疾儿童抢救性康复救助制度，并逐步扩大康复救助范围", .require⟩
theorem cases_1b7ae0a399a8_19 : Cases norm_1b7ae0a399a8_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上地方人民政府及其教育部门应当完善以特殊教育学校为骨干、随班就读和特教班为主体的残疾儿童少年义务教育体系，普及残疾儿童少年义务教育。 -/
def norm_1b7ae0a399a8_21 : Norm := ⟨"县级以上地方人民政府及其教育部门", "完善以特殊教育学校为骨干、随班就读和特教班为主体的残疾儿童少年义务教育体系，普及残疾儿童少年义务教育", .require⟩
theorem cases_1b7ae0a399a8_21 : Cases norm_1b7ae0a399a8_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　地方各级人民政府和有关部门应当积极发展残疾儿童学前教育。 -/
def norm_1b7ae0a399a8_22 : Norm := ⟨"地方各级人民政府和有关部门", "积极发展残疾儿童学前教育", .require⟩
theorem cases_1b7ae0a399a8_22 : Cases norm_1b7ae0a399a8_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上地方人民政府及其教育部门应当加强特殊教育师资人才队伍建设，强化特殊教育教学研究，不断提高特殊教育质量和水平。 -/
def norm_1b7ae0a399a8_23 : Norm := ⟨"县级以上地方人民政府及其教育部门", "加强特殊教育师资人才队伍建设，强化特殊教育教学研究，不断提高特殊教育质量和水平", .require⟩
theorem cases_1b7ae0a399a8_23 : Cases norm_1b7ae0a399a8_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　地方各级人民政府和有关部门应当采取措施，开发适合残疾人就业的公益性岗位，促进残疾人就业。 -/
def norm_1b7ae0a399a8_27 : Norm := ⟨"地方各级人民政府和有关部门", "采取措施，开发适合残疾人就业的公益性岗位，促进残疾人就业", .require⟩
theorem cases_1b7ae0a399a8_27 : Cases norm_1b7ae0a399a8_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　地方各级人民政府应当举办或者鼓励社会力量兴办福利企业、盲人按摩机构、庇护工场、工(农)疗机构等集中安置残疾人就业的福利性单位，并按照规定给予减免税费。 -/
def norm_1b7ae0a399a8_28 : Norm := ⟨"地方各级人民政府", "举办或者鼓励社会力量兴办福利企业、盲人按摩机构、庇护工场、工(农)疗机构等集中安置残疾人就业的福利性单位，并按照规定给予减免税费", .require⟩
theorem cases_1b7ae0a399a8_28 : Cases norm_1b7ae0a399a8_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　地方各级人民政府和有关部门应当有计划地新建、改建、扩建方便残疾人参加的文化、体育、娱乐等公共活动场所。 -/
def norm_1b7ae0a399a8_32 : Norm := ⟨"地方各级人民政府和有关部门", "有计划地新建、改建、扩建方便残疾人参加的文化、体育、娱乐等公共活动场所", .require⟩
theorem cases_1b7ae0a399a8_32 : Cases norm_1b7ae0a399a8_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　用人单位应当按照规定为残疾人职工办理基本养老保险、基本医疗保险、工伤保险、失业保险、生育保险等社会保险。 -/
def norm_1b7ae0a399a8_36 : Norm := ⟨"用人单位", "按照规定为残疾人职工办理基本养老保险、基本医疗保险、工伤保险、失业保险、生育保险等社会保险", .require⟩
theorem cases_1b7ae0a399a8_36 : Cases norm_1b7ae0a399a8_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　地方各级人民政府应当建立和完善重度残疾人生活补助制度、生活不能自理的残疾人护理补贴制度。 -/
def norm_1b7ae0a399a8_38 : Norm := ⟨"地方各级人民政府", "建立和完善重度残疾人生活补助制度、生活不能自理的残疾人护理补贴制度", .require⟩
theorem cases_1b7ae0a399a8_38 : Cases norm_1b7ae0a399a8_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　地方各级人民政府和有关部门应当加快推进住宅、社区无障碍设施建设和改造，对贫困残疾人家庭的住宅无障碍改造提供资助。 -/
def norm_1b7ae0a399a8_41 : Norm := ⟨"地方各级人民政府和有关部门", "加快推进住宅、社区无障碍设施建设和改造，对贫困残疾人家庭的住宅无障碍改造提供资助", .require⟩
theorem cases_1b7ae0a399a8_41 : Cases norm_1b7ae0a399a8_41 .aligned .opposed := obligation _ _

/- 《福建省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198df5ee39c00d8
-/
/- 原文节选　第五条　县级以上地方人民政府应当加强对平安建设工作的领导，将平安建设纳入国民经济和社会发展规划与年度工作计划，完善基础保障，将平安建设工作经费列入本级财政预算。 -/
def norm_55dd285e32aa_5 : Norm := ⟨"县级以上地方人民政府", "加强对平安建设工作的领导，将平安建设纳入国民经济和社会发展规划与年度工作计划，完善基础保障，将平安建设工作经费列入本级财政预算", .require⟩
theorem cases_55dd285e32aa_5 : Cases norm_55dd285e32aa_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　平安建设主管机构应当加强社会治安综合治理机构规范化建设。 -/
def norm_55dd285e32aa_8 : Norm := ⟨"平安建设主管机构", "加强社会治安综合治理机构规范化建设", .require⟩
theorem cases_55dd285e32aa_8 : Cases norm_55dd285e32aa_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　平安建设主管机构应当在党委领导下，健全政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的城乡基层社会治理体系。 -/
def norm_55dd285e32aa_10 : Norm := ⟨"平安建设主管机构", "在党委领导下，健全政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的城乡基层社会治理体系", .require⟩
theorem cases_55dd285e32aa_10 : Cases norm_55dd285e32aa_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　地方各级人民政府应当完善社会治安整体防控体系，加强公共安全视频监控系统建设、联网应用和安全管理，健全社会治安防控运行机制。 -/
def norm_55dd285e32aa_11 : Norm := ⟨"地方各级人民政府", "完善社会治安整体防控体系，加强公共安全视频监控系统建设、联网应用和安全管理，健全社会治安防控运行机制", .require⟩
theorem cases_55dd285e32aa_11 : Cases norm_55dd285e32aa_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　平安建设主管机构应当建立健全平安建设信息共享机制，推进大数据、云计算、人工智能等现代信息技术与平安建设深度融合，推动平安建设的相关信息平台互联互通，促进信息资源及时、完整、准确、安全共享。 -/
def norm_55dd285e32aa_12 : Norm := ⟨"平安建设主管机构", "建立健全平安建设信息共享机制，推进大数据、云计算、人工智能等现代信息技术与平安建设深度融合，推动平安建设的相关信息平台互联互通，促进信息资源及时、完整、准确、安全共享", .require⟩
theorem cases_55dd285e32aa_12 : Cases norm_55dd285e32aa_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　地方各级人民政府应当建立健全网格化服务管理机制，科学合理设置网格，建立网格事项清单制度和准入退出机制。 -/
def norm_55dd285e32aa_13 : Norm := ⟨"地方各级人民政府", "建立健全网格化服务管理机制，科学合理设置网格，建立网格事项清单制度和准入退出机制", .require⟩
theorem cases_55dd285e32aa_13 : Cases norm_55dd285e32aa_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　地方各级人民政府应当推进信访工作法治化，落实诉访分离制度和信访依法终结制度，依法分类处理信访诉求，分析研究信访情况，跟踪督促和协调信访事项的办理，建立健全上级下访、基层接访制度，畅通和规范群众诉求表达、利益协调、权益保障通道。 -/
def norm_55dd285e32aa_15 : Norm := ⟨"地方各级人民政府", "推进信访工作法治化，落实诉访分离制度和信访依法终结制度，依法分类处理信访诉求，分析研究信访情况，跟踪督促和协调信访事项的办理，建立健全上级下访、基层接访制度，畅通和规范群众诉求表达、利益协调、权益保障通道", .require⟩
theorem cases_55dd285e32aa_15 : Cases norm_55dd285e32aa_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　地方各级人民政府及有关部门应当建立健全重大决策社会风险评估机制，根据有关规定开展风险可控性评估，并将评估结果作为重大决策的重要依据。 -/
def norm_55dd285e32aa_17 : Norm := ⟨"地方各级人民政府及有关部门", "建立健全重大决策社会风险评估机制，根据有关规定开展风险可控性评估，并将评估结果作为重大决策的重要依据", .require⟩
theorem cases_55dd285e32aa_17 : Cases norm_55dd285e32aa_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　地方各级人民政府应当建立健全社会风险信息收集和隐患排查制度，定期排查风险隐患，加强风险隐患排查监督检查。 -/
def norm_55dd285e32aa_18 : Norm := ⟨"地方各级人民政府", "建立健全社会风险信息收集和隐患排查制度，定期排查风险隐患，加强风险隐患排查监督检查", .require⟩
theorem cases_55dd285e32aa_18 : Cases norm_55dd285e32aa_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　地方各级人民政府应当建立健全社会风险监测体系，落实社会风险研判制度，定期分析形势，提出对策建议和防范措施，并督促有关部门和单位落实。 -/
def norm_55dd285e32aa_19 : Norm := ⟨"地方各级人民政府", "建立健全社会风险监测体系，落实社会风险研判制度，定期分析形势，提出对策建议和防范措施，并督促有关部门和单位落实", .require⟩
theorem cases_55dd285e32aa_19 : Cases norm_55dd285e32aa_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　地方各级人民政府应当完善社会风险处置制度，建立健全自然灾害、事故灾难、公共卫生、社会安全等突发事件应急处置机制，做好各类突发事件的应急处置准备。 -/
def norm_55dd285e32aa_20 : Norm := ⟨"地方各级人民政府", "完善社会风险处置制度，建立健全自然灾害、事故灾难、公共卫生、社会安全等突发事件应急处置机制，做好各类突发事件的应急处置准备", .require⟩
theorem cases_55dd285e32aa_20 : Cases norm_55dd285e32aa_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　地方各级人民政府及有关部门应当建立健全本地区、本系统社会风险防控协同制度，明确职责分工，完善协调工作机制，做好社会风险防控协同的培训、演练。 -/
def norm_55dd285e32aa_21 : Norm := ⟨"地方各级人民政府及有关部门", "建立健全本地区、本系统社会风险防控协同制度，明确职责分工，完善协调工作机制，做好社会风险防控协同的培训、演练", .require⟩
theorem cases_55dd285e32aa_21 : Cases norm_55dd285e32aa_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　平安建设主管机构应当组织平安建设成员单位制定专项领域突出问题整治年度工作要点和工作计划，围绕优化发展环境、影响平安建设深入推进的基层基础短板、影响安全稳定的突出问题，开展平安建设重点防治和专项治理。 -/
def norm_55dd285e32aa_24 : Norm := ⟨"平安建设主管机构", "组织平安建设成员单位制定专项领域突出问题整治年度工作要点和工作计划，围绕优化发展环境、影响平安建设深入推进的基层基础短板、影响安全稳定的突出问题，开展平安建设重点防治和专项治理", .require⟩
theorem cases_55dd285e32aa_24 : Cases norm_55dd285e32aa_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　地方各级人民政府及有关部门应当加强维护国家政治安全工作体系和能力建设，严密防范和依法打击各种渗透颠覆破坏活动、暴力恐怖活动、民族分裂活动、宗教极端活动、非法宗教活动、邪教活动以及其他危害国家政治安全的违法犯罪行为。 -/
def norm_55dd285e32aa_25 : Norm := ⟨"地方各级人民政府及有关部门", "加强维护国家政治安全工作体系和能力建设，严密防范和依法打击各种渗透颠覆破坏活动、暴力恐怖活动、民族分裂活动、宗教极端活动、非法宗教活动、邪教活动以及其他危害国家政治安全的违法犯罪行为", .require⟩
theorem cases_55dd285e32aa_25 : Cases norm_55dd285e32aa_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　平安建设主管机构应当组织有关部门建立健全常态化扫黑除恶工作机制，依法预防和打击有组织犯罪，完善涉黑涉恶案件和线索移送、办理机制。 -/
def norm_55dd285e32aa_26 : Norm := ⟨"平安建设主管机构", "组织有关部门建立健全常态化扫黑除恶工作机制，依法预防和打击有组织犯罪，完善涉黑涉恶案件和线索移送、办理机制", .require⟩
theorem cases_55dd285e32aa_26 : Cases norm_55dd285e32aa_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上地方人民政府应当建立健全打击治理电信网络诈骗工作协调机制，确定反电信网络诈骗目标任务，加强涉诈人员打击管控，支持、督促有关部门依法履行反诈职责，开展属地综合治理、反诈宣传教育、涉诈人员帮扶转化。 -/
def norm_55dd285e32aa_27 : Norm := ⟨"县级以上地方人民政府", "建立健全打击治理电信网络诈骗工作协调机制，确定反电信网络诈骗目标任务，加强涉诈人员打击管控，支持、督促有关部门依法履行反诈职责，开展属地综合治理、反诈宣传教育、涉诈人员帮扶转化", .require⟩
theorem cases_55dd285e32aa_27 : Cases norm_55dd285e32aa_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　地方各级人民政府应当加强对安全生产工作的领导，建立健全安全生产工作协调机制，支持、督促各有关部门依法履行安全生产监督管理职责，及时协调、解决安全生产监督管理中存在的重大问题。 -/
def norm_55dd285e32aa_28 : Norm := ⟨"地方各级人民政府", "加强对安全生产工作的领导，建立健全安全生产工作协调机制，支持、督促各有关部门依法履行安全生产监督管理职责，及时协调、解决安全生产监督管理中存在的重大问题", .require⟩
theorem cases_55dd285e32aa_28 : Cases norm_55dd285e32aa_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上地方人民政府应当建立健全金融风险防范和处置工作机制，制定金融风险突发事件应急预案，防范和化解各类金融风险，依法处置各类非法金融活动，开展金融法律、法规以及相关知识的宣传教育。 -/
def norm_55dd285e32aa_30 : Norm := ⟨"县级以上地方人民政府", "建立健全金融风险防范和处置工作机制，制定金融风险突发事件应急预案，防范和化解各类金融风险，依法处置各类非法金融活动，开展金融法律、法规以及相关知识的宣传教育", .require⟩
theorem cases_55dd285e32aa_30 : Cases norm_55dd285e32aa_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　地方各级人民政府及有关部门应当根据各自职责，加强对吸毒人员，刑满释放人员，社区矫正对象，流浪乞讨人员，严重不良行为未成年人和严重精神障碍患者等特殊人群的管理与服务，加强对刑满释放人员关心帮扶、教育疏导工作，加强专门学校建设和专门教育工作，健全落实严重精神障碍患者衔接管理工作机制。 -/
def norm_55dd285e32aa_31 : Norm := ⟨"地方各级人民政府及有关部门", "根据各自职责，加强对吸毒人员，刑满释放人员，社区矫正对象，流浪乞讨人员，严重不良行为未成年人和严重精神障碍患者等特殊人群的管理与服务，加强对刑满释放人员关心帮扶、教育疏导工作，加强专门学校建设和专门教育工作，健全落实严重精神障碍患者衔接管理工作机制", .require⟩
theorem cases_55dd285e32aa_31 : Cases norm_55dd285e32aa_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　公安机关和有关部门应当按照职责分工，做好出租房屋治安管理和流动人口服务管理工作，依法采集、登记、核查相关信息并保护个人信息安全。 -/
def norm_55dd285e32aa_32 : Norm := ⟨"公安机关和有关部门", "按照职责分工，做好出租房屋治安管理和流动人口服务管理工作，依法采集、登记、核查相关信息并保护个人信息安全", .require⟩
theorem cases_55dd285e32aa_32 : Cases norm_55dd285e32aa_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　地方各级人民政府及有关部门应当依法保障校园及周边安全，监督、指导学校、幼儿园、托育机构等单位落实安全责任，建立突发事件的报告、处置和协调机制。 -/
def norm_55dd285e32aa_33 : Norm := ⟨"地方各级人民政府及有关部门", "依法保障校园及周边安全，监督、指导学校、幼儿园、托育机构等单位落实安全责任，建立突发事件的报告、处置和协调机制", .require⟩
theorem cases_55dd285e32aa_33 : Cases norm_55dd285e32aa_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　沿海县级以上地方人民政府应当坚持陆海统筹、预防为主、防治结合的原则，建立健全近岸海域管控协调机制和综合行政执法体制，加强与有关部门、机构的协作配合，共同维护近岸海域安全和国家海洋权益。 -/
def norm_55dd285e32aa_34 : Norm := ⟨"沿海县级以上地方人民政府", "坚持陆海统筹、预防为主、防治结合的原则，建立健全近岸海域管控协调机制和综合行政执法体制，加强与有关部门、机构的协作配合，共同维护近岸海域安全和国家海洋权益", .require⟩
theorem cases_55dd285e32aa_34 : Cases norm_55dd285e32aa_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　铁路沿线地方各级人民政府应当组织开展铁路护路联防工作，建立健全护路联防责任制，加强铁路护路联防队伍建设，开展铁路沿线安全隐患排查和治安整治，防范和制止危害铁路安全的行为。 -/
def norm_55dd285e32aa_35 : Norm := ⟨"铁路沿线地方各级人民政府", "组织开展铁路护路联防工作，建立健全护路联防责任制，加强铁路护路联防队伍建设，开展铁路沿线安全隐患排查和治安整治，防范和制止危害铁路安全的行为", .require⟩
theorem cases_55dd285e32aa_35 : Cases norm_55dd285e32aa_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　地方各级人民政府应当鼓励、支持和引导企业事业单位、基层群众性自治组织、社会组织、社会工作人才、志愿者等依法参与平安建设工作，发展壮大群防群治力量，创新治理方式方法，提升共建共治共享的社会治理水平。 -/
def norm_55dd285e32aa_36 : Norm := ⟨"地方各级人民政府", "鼓励、支持和引导企业事业单位、基层群众性自治组织、社会组织、社会工作人才、志愿者等依法参与平安建设工作，发展壮大群防群治力量，创新治理方式方法，提升共建共治共享的社会治理水平", .require⟩
theorem cases_55dd285e32aa_36 : Cases norm_55dd285e32aa_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　村（居）民委员会应当依法协助乡镇人民政府、街道办事处开展平安建设工作，推动平安建设相关内容纳入村规民约、居民公约，组织引导村（居）民参与平安建设活动。 -/
def norm_55dd285e32aa_38 : Norm := ⟨"村（居）民委员会", "依法协助乡镇人民政府、街道办事处开展平安建设工作，推动平安建设相关内容纳入村规民约、居民公约，组织引导村（居）民参与平安建设活动", .require⟩
theorem cases_55dd285e32aa_38 : Cases norm_55dd285e32aa_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　平安建设主管机构和有关部门应当发挥行业协会、促进会、商会等社会组织作用，创新社会协同机制，健全平安建设共建共治共享体系。 -/
def norm_55dd285e32aa_39 : Norm := ⟨"平安建设主管机构和有关部门", "发挥行业协会、促进会、商会等社会组织作用，创新社会协同机制，健全平安建设共建共治共享体系", .require⟩
theorem cases_55dd285e32aa_39 : Cases norm_55dd285e32aa_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　各级平安建设主管机构应当建立健全平安建设考核评价机制，制定考核评价标准和指标体系，明确考核评价的对象、内容、方法和程序，会同有关部门统一开展平安建设考核评价。 -/
def norm_55dd285e32aa_47 : Norm := ⟨"各级平安建设主管机构", "建立健全平安建设考核评价机制，制定考核评价标准和指标体系，明确考核评价的对象、内容、方法和程序，会同有关部门统一开展平安建设考核评价", .require⟩
theorem cases_55dd285e32aa_47 : Cases norm_55dd285e32aa_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上平安建设主管机构应当按照平安建设考核评价结果对平安建设取得突出成绩的单位和个人进行表扬，对因工作不到位造成不良后果的单位和个人进行批评教育。 -/
def norm_55dd285e32aa_48 : Norm := ⟨"县级以上平安建设主管机构", "按照平安建设考核评价结果对平安建设取得突出成绩的单位和个人进行表扬，对因工作不到位造成不良后果的单位和个人进行批评教育", .require⟩
theorem cases_55dd285e32aa_48 : Cases norm_55dd285e32aa_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　地方各级人民政府应当与下一级人民政府签订年度平安建设目标管理责任书。 -/
def norm_55dd285e32aa_49 : Norm := ⟨"地方各级人民政府", "与下一级人民政府签订年度平安建设目标管理责任书", .require⟩
theorem cases_55dd285e32aa_49 : Cases norm_55dd285e32aa_49 .aligned .opposed := obligation _ _

/- 《福建省扫除文盲工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d16e446f
-/
/- 原文节选　第四条　各级人民政府应当加强对扫除文盲工作的领导，制定本地区的规划和措施，组织有关方面分工协作，具体实施，按规划的要求完成扫除文盲任务。 -/
def norm_7db38cd1d778_4 : Norm := ⟨"各级人民政府", "加强对扫除文盲工作的领导，制定本地区的规划和措施，组织有关方面分工协作，具体实施，按规划的要求完成扫除文盲任务", .require⟩
theorem cases_7db38cd1d778_4 : Cases norm_7db38cd1d778_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当制定措施，督促基本扫除文盲的单位制定规划，继续扫除剩余文盲和做好扫盲后巩固、提高工作。 -/
def norm_7db38cd1d778_8 : Norm := ⟨"各级人民政府", "制定措施，督促基本扫除文盲的单位制定规划，继续扫除剩余文盲和做好扫盲后巩固、提高工作", .require⟩
theorem cases_7db38cd1d778_8 : Cases norm_7db38cd1d778_8 .aligned .opposed := obligation _ _

/- 《福建省招收台湾学生若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287119122f2f
-/
/- 原文节选　第四条　各级教育行政主管部门应当做好对台湾学生的指导、咨询和服务工作。 -/
def norm_51b8f05c8d4d_4 : Norm := ⟨"各级教育行政主管部门", "做好对台湾学生的指导、咨询和服务工作", .require⟩
theorem cases_51b8f05c8d4d_4 : Cases norm_51b8f05c8d4d_4 .aligned .opposed := obligation _ _

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
-/
/- 原文节选　第十八条　建设单位和个人必须在取得建设许可证之日起一年内开工建设。 -/
def norm_75a7ddc08d4e_18 : Norm := ⟨"建设单位和个人", "在取得建设许可证之日起一年内开工建设", .require⟩
theorem cases_75a7ddc08d4e_18 : Cases norm_75a7ddc08d4e_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当把乡（镇）域总体规划和村镇规划确定的村镇基础设施建设纳入国民经济和社会发展计划，分步实施。 -/
def norm_75a7ddc08d4e_24 : Norm := ⟨"各级人民政府", "把乡（镇）域总体规划和村镇规划确定的村镇基础设施建设纳入国民经济和社会发展计划，分步实施", .require⟩
theorem cases_75a7ddc08d4e_24 : Cases norm_75a7ddc08d4e_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当采取措施，保护村镇饮用水源不受污染，改善村镇居民饮水条件。 -/
def norm_75a7ddc08d4e_27 : Norm := ⟨"各级人民政府", "采取措施，保护村镇饮用水源不受污染，改善村镇居民饮水条件", .require⟩
theorem cases_75a7ddc08d4e_27 : Cases norm_75a7ddc08d4e_27 .aligned .opposed := obligation _ _

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
-/
/- 原文节选　第六条　各级人民政府应当将公益林建设纳入国民经济和社会发展计划，并组织实施。 -/
def norm_16e65e9f344c_6 : Norm := ⟨"各级人民政府", "将公益林建设纳入国民经济和社会发展计划，并组织实施", .require⟩
theorem cases_16e65e9f344c_6 : Cases norm_16e65e9f344c_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　乡（镇）人民政府应当根据实际需要，建立健全护林组织，负责森林防火、制止盗伐滥伐等护林工作，并组织村民开展森林病虫害防治工作。 -/
def norm_16e65e9f344c_13 : Norm := ⟨"乡（镇）人民政府", "根据实际需要，建立健全护林组织，负责森林防火、制止盗伐滥伐等护林工作，并组织村民开展森林病虫害防治工作", .require⟩
theorem cases_16e65e9f344c_13 : Cases norm_16e65e9f344c_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府应当组织实施植树造林规划，开展全民义务植树活动，采取多种形式培育森林资源，提高森林覆盖率。 -/
def norm_16e65e9f344c_16 : Norm := ⟨"各级人民政府", "组织实施植树造林规划，开展全民义务植树活动，采取多种形式培育森林资源，提高森林覆盖率", .require⟩
theorem cases_16e65e9f344c_16 : Cases norm_16e65e9f344c_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　各级人民政府应当维护自留山经营者的合法权益，稳定自留山政策。 -/
def norm_16e65e9f344c_32 : Norm := ⟨"各级人民政府", "维护自留山经营者的合法权益，稳定自留山政策", .require⟩
theorem cases_16e65e9f344c_32 : Cases norm_16e65e9f344c_32 .aligned .opposed := obligation _ _

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
-/
/- 原文节选　第四条　沿海县级以上地方人民政府应当将防护林规划纳入同级国民经济和社会发展规划以及国土空间规划，并将防护林的建设、保护和管理纳入森林资源保护发展目标责任制和考核评价制度。 -/
def norm_dadd7591e1dd_4 : Norm := ⟨"沿海县级以上地方人民政府", "将防护林规划纳入同级国民经济和社会发展规划以及国土空间规划，并将防护林的建设、保护和管理纳入森林资源保护发展目标责任制和考核评价制度", .require⟩
theorem cases_dadd7591e1dd_4 : Cases norm_dadd7591e1dd_4 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　任何单位和个人不得擅自占用或者征收、征用防护林地或者改变防护林地用途。 -/
def norm_dadd7591e1dd_17 : Norm := ⟨"任何单位和个人", "擅自占用或者征收、征用防护林地或者改变防护林地用途", .forbid⟩
theorem cases_dadd7591e1dd_17 : Cases norm_dadd7591e1dd_17 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　沿海地方各级人民政府应当组织有关部门做好防护林的火灾预防和扑救工作。 -/
def norm_dadd7591e1dd_22 : Norm := ⟨"沿海地方各级人民政府", "组织有关部门做好防护林的火灾预防和扑救工作", .require⟩
theorem cases_dadd7591e1dd_22 : Cases norm_dadd7591e1dd_22 .aligned .opposed := obligation _ _

/- 《福建省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803a8c64552
-/
/- 原文节选　第四条　各级人民政府应当加强对爱国卫生工作的领导，把爱国卫生工作纳入国民经济和社会发展规划，加大卫生基础设施的资金投入，提高社会卫生管理和总体卫生水平。 -/
def norm_25d68d00f837_4 : Norm := ⟨"各级人民政府", "加强对爱国卫生工作的领导，把爱国卫生工作纳入国民经济和社会发展规划，加大卫生基础设施的资金投入，提高社会卫生管理和总体卫生水平", .require⟩
theorem cases_25d68d00f837_4 : Cases norm_25d68d00f837_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当积极开展创建卫生城市、卫生县城活动，按期达到创建目标。 -/
def norm_25d68d00f837_11 : Norm := ⟨"县级以上人民政府", "积极开展创建卫生城市、卫生县城活动，按期达到创建目标", .require⟩
theorem cases_25d68d00f837_11 : Cases norm_25d68d00f837_11 .aligned .opposed := obligation _ _

/- 《福建省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21764d2e0c4c
-/
/- 原文节选　第三条　县级以上地方人民政府应当加强对献血工作的领导，将献血工作经费纳入本级财政预算，根据采供血服务规模合理配备人员、设施和设备，建立献血工作联席会议制度，统一规划并组织、协调有关部门共同做好献血工作。 -/
def norm_87af5dab2e76_3 : Norm := ⟨"县级以上地方人民政府", "加强对献血工作的领导，将献血工作经费纳入本级财政预算，根据采供血服务规模合理配备人员、设施和设备，建立献血工作联席会议制度，统一规划并组织、协调有关部门共同做好献血工作", .require⟩
theorem cases_87af5dab2e76_3 : Cases norm_87af5dab2e76_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　省人民政府应当根据用血需求，按照各设区的市常住人口数，制定省年度献血计划，并定期通报各设区的市完成情况。 -/
def norm_87af5dab2e76_5 : Norm := ⟨"省人民政府", "根据用血需求，按照各设区的市常住人口数，制定省年度献血计划，并定期通报各设区的市完成情况", .require⟩
theorem cases_87af5dab2e76_5 : Cases norm_87af5dab2e76_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　地方各级人民政府应当加强献血宣传教育工作，营造献血的良好社会氛围。 -/
def norm_87af5dab2e76_6 : Norm := ⟨"地方各级人民政府", "加强献血宣传教育工作，营造献血的良好社会氛围", .require⟩
theorem cases_87af5dab2e76_6 : Cases norm_87af5dab2e76_6 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省人民政府卫生健康主管部门应当建立全省联网的血液管理信息系统，实现献血者名库、采供血信息和稀有血型献血者资料库等血液管理相关信息的共享，推行电子无偿献血证。 -/
def norm_87af5dab2e76_15 : Norm := ⟨"省人民政府卫生健康主管部门", "建立全省联网的血液管理信息系统，实现献血者名库、采供血信息和稀有血型献血者资料库等血液管理相关信息的共享，推行电子无偿献血证", .require⟩
theorem cases_87af5dab2e76_15 : Cases norm_87af5dab2e76_15 .aligned .opposed := obligation _ _

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
-/
/- 原文节选　第六条　县级以上地方人民政府有关部门应当积极组织开展生态文明宣传，普及生态文明知识，将重大生态环保宣传活动列入生态文明宣传教育计划。 -/
def norm_a6d04900bfbf_6 : Norm := ⟨"县级以上地方人民政府有关部门", "积极组织开展生态文明宣传，普及生态文明知识，将重大生态环保宣传活动列入生态文明宣传教育计划", .require⟩
theorem cases_a6d04900bfbf_6 : Cases norm_a6d04900bfbf_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上地方人民政府应当将生态文明建设纳入国民经济和社会发展规划，编制本行政区域生态文明建设规划及其年度实施计划，确定年度目标和责任。 -/
def norm_a6d04900bfbf_7 : Norm := ⟨"县级以上地方人民政府", "将生态文明建设纳入国民经济和社会发展规划，编制本行政区域生态文明建设规划及其年度实施计划，确定年度目标和责任", .require⟩
theorem cases_a6d04900bfbf_7 : Cases norm_a6d04900bfbf_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上地方人民政府应当按照省主体功能区规划，根据不同主体功能定位，优化城乡空间结构和管理格局，合理开发和综合利用地面空间和地下空间，提高空间资源利用效率和综合承载能力。 -/
def norm_a6d04900bfbf_8 : Norm := ⟨"县级以上地方人民政府", "按照省主体功能区规划，根据不同主体功能定位，优化城乡空间结构和管理格局，合理开发和综合利用地面空间和地下空间，提高空间资源利用效率和综合承载能力", .require⟩
theorem cases_a6d04900bfbf_8 : Cases norm_a6d04900bfbf_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上地方人民政府应当统筹山水林田湖草系统治理，加强自然生态系统保护和修复，建立资源环境承载能力监测长效机制，完善环境治理和生态修复制度，提高生态环境质量。 -/
def norm_a6d04900bfbf_11 : Norm := ⟨"县级以上地方人民政府", "统筹山水林田湖草系统治理，加强自然生态系统保护和修复，建立资源环境承载能力监测长效机制，完善环境治理和生态修复制度，提高生态环境质量", .require⟩
theorem cases_a6d04900bfbf_11 : Cases norm_a6d04900bfbf_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　地方各级人民政府应当对本行政区域的大气环境质量负责，控制或者逐步削减大气污染物排放量，使大气环境质量达到规定的标准并逐步改善。 -/
def norm_a6d04900bfbf_12 : Norm := ⟨"地方各级人民政府", "对本行政区域的大气环境质量负责，控制或者逐步削减大气污染物排放量，使大气环境质量达到规定的标准并逐步改善", .require⟩
theorem cases_a6d04900bfbf_12 : Cases norm_a6d04900bfbf_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上地方人民政府应当实行最严格水资源管理制度，落实水资源开发利用控制、用水效率控制和水功能区限制纳污的红线控制指标，推进节水型社会建设。 -/
def norm_a6d04900bfbf_13 : Norm := ⟨"县级以上地方人民政府", "实行最严格水资源管理制度，落实水资源开发利用控制、用水效率控制和水功能区限制纳污的红线控制指标，推进节水型社会建设", .require⟩
theorem cases_a6d04900bfbf_13 : Cases norm_a6d04900bfbf_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　地方各级人民政府应当全面推行河长制和湖长制，落实河湖管护主体、责任和经费，完善河湖管护标准体系和监督考核机制。 -/
def norm_a6d04900bfbf_14 : Norm := ⟨"地方各级人民政府", "全面推行河长制和湖长制，落实河湖管护主体、责任和经费，完善河湖管护标准体系和监督考核机制", .require⟩
theorem cases_a6d04900bfbf_14 : Cases norm_a6d04900bfbf_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上地方人民政府应当定期开展土壤污染状况详查，编制土壤污染防治规划，并加强监督管理，做好土壤污染防治工作，防止重金属和其他有毒有害物质污染土壤，保护和改善土壤环境质量。 -/
def norm_a6d04900bfbf_15 : Norm := ⟨"县级以上地方人民政府", "定期开展土壤污染状况详查，编制土壤污染防治规划，并加强监督管理，做好土壤污染防治工作，防止重金属和其他有毒有害物质污染土壤，保护和改善土壤环境质量", .require⟩
theorem cases_a6d04900bfbf_15 : Cases norm_a6d04900bfbf_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上地方人民政府应当加强对水土保持工作的统一领导，依据水土流失调查结果划定水土流失重点预防区和治理区，组织有关部门制定年度水土流失综合治理计划，加强自然生态系统保护和修复工作，开展以小流域、坡耕地、崩岗为重点的水土流失治理工作。 -/
def norm_a6d04900bfbf_16 : Norm := ⟨"县级以上地方人民政府", "加强对水土保持工作的统一领导，依据水土流失调查结果划定水土流失重点预防区和治理区，组织有关部门制定年度水土流失综合治理计划，加强自然生态系统保护和修复工作，开展以小流域、坡耕地、崩岗为重点的水土流失治理工作", .require⟩
theorem cases_a6d04900bfbf_16 : Cases norm_a6d04900bfbf_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　地方各级人民政府应当加强永久基本农田的保护和管理，严守耕地保护红线，从严控制建设用地，清理闲置土地，节约集约利用土地资源。 -/
def norm_a6d04900bfbf_17 : Norm := ⟨"地方各级人民政府", "加强永久基本农田的保护和管理，严守耕地保护红线，从严控制建设用地，清理闲置土地，节约集约利用土地资源", .require⟩
theorem cases_a6d04900bfbf_17 : Cases norm_a6d04900bfbf_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上地方人民政府及其林业主管部门应当开展植树造林，加强森林抚育，优化树种、林分结构，加强古树名木保护，科学发展森林生态产业，增加森林蓄积，增强森林生态功能，开展森林生态系统服务功能价值评估。 -/
def norm_a6d04900bfbf_18 : Norm := ⟨"县级以上地方人民政府及其林业主管部门", "开展植树造林，加强森林抚育，优化树种、林分结构，加强古树名木保护，科学发展森林生态产业，增加森林蓄积，增强森林生态功能，开展森林生态系统服务功能价值评估", .require⟩
theorem cases_a6d04900bfbf_18 : Cases norm_a6d04900bfbf_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上地方人民政府湿地保护主管部门应当加强湿地保护，实行湿地名录管理和面积总量管控制度，严格湿地用途监管，建立湿地生态修复机制。 -/
def norm_a6d04900bfbf_19 : Norm := ⟨"县级以上地方人民政府湿地保护主管部门", "加强湿地保护，实行湿地名录管理和面积总量管控制度，严格湿地用途监管，建立湿地生态修复机制", .require⟩
theorem cases_a6d04900bfbf_19 : Cases norm_a6d04900bfbf_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　沿海地区县级以上地方人民政府应当统筹协调开展污染海域综合治理和海岸带生态修复，加强临港区域环境保护，建立流域污染治理与河口及海岸带污染防治的海陆联动机制。 -/
def norm_a6d04900bfbf_20 : Norm := ⟨"沿海地区县级以上地方人民政府", "统筹协调开展污染海域综合治理和海岸带生态修复，加强临港区域环境保护，建立流域污染治理与河口及海岸带污染防治的海陆联动机制", .require⟩
theorem cases_a6d04900bfbf_20 : Cases norm_a6d04900bfbf_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上地方人民政府生态环境主管部门及有关部门应当加强对本行政区域内固体废物污染防治工作的监督管理，按照职责分工，做好固体废物分类收集、综合利用和无害化处理等工作。 -/
def norm_a6d04900bfbf_21 : Norm := ⟨"县级以上地方人民政府生态环境主管部门及有关部门", "加强对本行政区域内固体废物污染防治工作的监督管理，按照职责分工，做好固体废物分类收集、综合利用和无害化处理等工作", .require⟩
theorem cases_a6d04900bfbf_21 : Cases norm_a6d04900bfbf_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上地方人民政府应当建立噪声污染和光污染防治体系，最大限度消除噪声污染和光污染源，创建宜居环境。 -/
def norm_a6d04900bfbf_23 : Norm := ⟨"县级以上地方人民政府", "建立噪声污染和光污染防治体系，最大限度消除噪声污染和光污染源，创建宜居环境", .require⟩
theorem cases_a6d04900bfbf_23 : Cases norm_a6d04900bfbf_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上地方人民政府应当加强跨区域、跨部门的环境信息沟通，建立水污染、大气污染等跨界污染联防联控机制，共同维护区域生态环境安全。 -/
def norm_a6d04900bfbf_24 : Norm := ⟨"县级以上地方人民政府", "加强跨区域、跨部门的环境信息沟通，建立水污染、大气污染等跨界污染联防联控机制，共同维护区域生态环境安全", .require⟩
theorem cases_a6d04900bfbf_24 : Cases norm_a6d04900bfbf_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上地方人民政府应当依据资源环境承载能力，适度控制生产建设，严格保护自然生态、地质遗迹和历史文化遗产。 -/
def norm_a6d04900bfbf_25 : Norm := ⟨"县级以上地方人民政府", "依据资源环境承载能力，适度控制生产建设，严格保护自然生态、地质遗迹和历史文化遗产", .require⟩
theorem cases_a6d04900bfbf_25 : Cases norm_a6d04900bfbf_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上地方人民政府应当加强城乡人居环境综合治理，完善污水、垃圾处理等环境卫生设施，加强城市内河整治，消灭黑臭水体，促进相关设施标准化建设和规范化管理，提高城乡人居环境质量。 -/
def norm_a6d04900bfbf_26 : Norm := ⟨"县级以上地方人民政府", "加强城乡人居环境综合治理，完善污水、垃圾处理等环境卫生设施，加强城市内河整治，消灭黑臭水体，促进相关设施标准化建设和规范化管理，提高城乡人居环境质量", .require⟩
theorem cases_a6d04900bfbf_26 : Cases norm_a6d04900bfbf_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　省人民政府应当健全完善权责明确的自然资源产权体系，保护各类自然资源产权主体的合法权益，建立产权明晰、权能丰富、规则完善、监管有效、权益落实的自然资源资产有偿使用制度。 -/
def norm_a6d04900bfbf_29 : Norm := ⟨"省人民政府", "健全完善权责明确的自然资源产权体系，保护各类自然资源产权主体的合法权益，建立产权明晰、权能丰富、规则完善、监管有效、权益落实的自然资源资产有偿使用制度", .require⟩
theorem cases_a6d04900bfbf_29 : Cases norm_a6d04900bfbf_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　省人民政府及其有关部门应当积极探索环境权益交易制度，探索建立水权、排污权、用能权、碳排放权等重要综合性资源环境生态产品的交易市场，逐步推广水权、排污权、用能权及碳排放权交易。 -/
def norm_a6d04900bfbf_30 : Norm := ⟨"省人民政府及其有关部门", "积极探索环境权益交易制度，探索建立水权、排污权、用能权、碳排放权等重要综合性资源环境生态产品的交易市场，逐步推广水权、排污权、用能权及碳排放权交易", .require⟩
theorem cases_a6d04900bfbf_30 : Cases norm_a6d04900bfbf_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上地方人民政府农业主管部门应当组织开展农业绿色发展行动，推动发展生态农业，推行生态循环种养模式，推广科学合理使用农业投入品，推进化肥、农药、农膜减量化和畜禽养殖饲料污染管控及废弃物资源化利用。 -/
def norm_a6d04900bfbf_33 : Norm := ⟨"县级以上地方人民政府农业主管部门", "组织开展农业绿色发展行动，推动发展生态农业，推行生态循环种养模式，推广科学合理使用农业投入品，推进化肥、农药、农膜减量化和畜禽养殖饲料污染管控及废弃物资源化利用", .require⟩
theorem cases_a6d04900bfbf_33 : Cases norm_a6d04900bfbf_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上地方人民政府林业主管部门应当以森林生态环境和林地资源为依托，发展生态林业经济。 -/
def norm_a6d04900bfbf_34 : Norm := ⟨"县级以上地方人民政府林业主管部门", "以森林生态环境和林地资源为依托，发展生态林业经济", .require⟩
theorem cases_a6d04900bfbf_34 : Cases norm_a6d04900bfbf_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上地方人民政府应当逐步建立覆盖全社会的资源循环利用体系，积极推进循环经济发展。 -/
def norm_a6d04900bfbf_37 : Norm := ⟨"县级以上地方人民政府", "逐步建立覆盖全社会的资源循环利用体系，积极推进循环经济发展", .require⟩
theorem cases_a6d04900bfbf_37 : Cases norm_a6d04900bfbf_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上地方人民政府商务主管部门及有关部门应当加强本行政区域内再生资源回收管理工作，促进再生资源回收，规范再生资源回收行业发展，推进废弃资源再生利用规模化、产业化发展。 -/
def norm_a6d04900bfbf_38 : Norm := ⟨"县级以上地方人民政府商务主管部门及有关部门", "加强本行政区域内再生资源回收管理工作，促进再生资源回收，规范再生资源回收行业发展，推进废弃资源再生利用规模化、产业化发展", .require⟩
theorem cases_a6d04900bfbf_38 : Cases norm_a6d04900bfbf_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　沿海地区县级以上地方人民政府海洋渔业行政主管部门应当深化海洋综合管理改革，推进生态海洋经济发展。 -/
def norm_a6d04900bfbf_39 : Norm := ⟨"沿海地区县级以上地方人民政府海洋渔业行政主管部门", "深化海洋综合管理改革，推进生态海洋经济发展", .require⟩
theorem cases_a6d04900bfbf_39 : Cases norm_a6d04900bfbf_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上地方人民政府旅游主管部门应当合理规划生态旅游资源，注重保护自然资源和生态环境，鼓励有条件的地区发展生态旅游，推进生态旅游与扶贫开发、美丽乡村建设相融合。 -/
def norm_a6d04900bfbf_40 : Norm := ⟨"县级以上地方人民政府旅游主管部门", "合理规划生态旅游资源，注重保护自然资源和生态环境，鼓励有条件的地区发展生态旅游，推进生态旅游与扶贫开发、美丽乡村建设相融合", .require⟩
theorem cases_a6d04900bfbf_40 : Cases norm_a6d04900bfbf_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　地方各级人民政府应当积极引导生态文化建设，推动全民生态文化精神的培育，推动生态文化理念的树立，普及生态文明知识，倡导生态文明行为，提高全民生态文化素质。 -/
def norm_a6d04900bfbf_44 : Norm := ⟨"地方各级人民政府", "积极引导生态文化建设，推动全民生态文化精神的培育，推动生态文化理念的树立，普及生态文明知识，倡导生态文明行为，提高全民生态文化素质", .require⟩
theorem cases_a6d04900bfbf_44 : Cases norm_a6d04900bfbf_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　省人民政府教育主管部门应当把生态文明有关知识内容纳入国民教育体系。 -/
def norm_a6d04900bfbf_45 : Norm := ⟨"省人民政府教育主管部门", "把生态文明有关知识内容纳入国民教育体系", .require⟩
theorem cases_a6d04900bfbf_45 : Cases norm_a6d04900bfbf_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上地方人民政府应当把生态文明创建内容纳入精神文明创建活动，广泛开展生态文明建设示范市县、园林城市、卫生城市、森林城市等创建工作，提升城市园林绿化水平，促进节约型机关、绿色家庭、绿色学校、绿色社区、绿色企业等建设。 -/
def norm_a6d04900bfbf_46 : Norm := ⟨"县级以上地方人民政府", "把生态文明创建内容纳入精神文明创建活动，广泛开展生态文明建设示范市县、园林城市、卫生城市、森林城市等创建工作，提升城市园林绿化水平，促进节约型机关、绿色家庭、绿色学校、绿色社区、绿色企业等建设", .require⟩
theorem cases_a6d04900bfbf_46 : Cases norm_a6d04900bfbf_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　地方各级人民政府应当建立健全生态文明建设资金保障机制，增加生态文明建设的资金投入，在年度财政预算中统筹安排，综合运用财政贴息、投资补助、政策性贷款等方式支持公益性生态文明建设项目。 -/
def norm_a6d04900bfbf_50 : Norm := ⟨"地方各级人民政府", "建立健全生态文明建设资金保障机制，增加生态文明建设的资金投入，在年度财政预算中统筹安排，综合运用财政贴息、投资补助、政策性贷款等方式支持公益性生态文明建设项目", .require⟩
theorem cases_a6d04900bfbf_50 : Cases norm_a6d04900bfbf_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上地方人民政府应当推动互联网与生态文明建设深度融合，发挥大数据在生态文明建设中的监测、保护、服务、预测等作用，提升政府环保服务水平和监管能力。 -/
def norm_a6d04900bfbf_52 : Norm := ⟨"县级以上地方人民政府", "推动互联网与生态文明建设深度融合，发挥大数据在生态文明建设中的监测、保护、服务、预测等作用，提升政府环保服务水平和监管能力", .require⟩
theorem cases_a6d04900bfbf_52 : Cases norm_a6d04900bfbf_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　省人民政府应当建立市场化、多元化的生态保护补偿机制，完善森林、流域、海洋、湿地、耕地、草原、水土保持等生态保护补偿机制，科学制定补偿标准。 -/
def norm_a6d04900bfbf_55 : Norm := ⟨"省人民政府", "建立市场化、多元化的生态保护补偿机制，完善森林、流域、海洋、湿地、耕地、草原、水土保持等生态保护补偿机制，科学制定补偿标准", .require⟩
theorem cases_a6d04900bfbf_55 : Cases norm_a6d04900bfbf_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　省人民政府应当建立科学有效的生态环境风险防范体系和突发环境事件应急机制。 -/
def norm_a6d04900bfbf_56 : Norm := ⟨"省人民政府", "建立科学有效的生态环境风险防范体系和突发环境事件应急机制", .require⟩
theorem cases_a6d04900bfbf_56 : Cases norm_a6d04900bfbf_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　地方各级人民政府及有关机关应当建立完善生态环境资源多元化纠纷解决机制，通过和解、调解、仲裁、行政裁决、行政复议和诉讼等途径，运用人民调解、行政调解和司法调解等纠纷化解方式，妥善预防和化解生态环境纠纷。 -/
def norm_a6d04900bfbf_58 : Norm := ⟨"地方各级人民政府及有关机关", "建立完善生态环境资源多元化纠纷解决机制，通过和解、调解、仲裁、行政裁决、行政复议和诉讼等途径，运用人民调解、行政调解和司法调解等纠纷化解方式，妥善预防和化解生态环境纠纷", .require⟩
theorem cases_a6d04900bfbf_58 : Cases norm_a6d04900bfbf_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　县级以上地方人民政府应当根据主体功能定位差异，建立健全政绩差别化考核机制，将生态文明建设目标完成情况纳入地方各级人民政府及有关部门的绩效考核，作为对负有生态文明建设监督管理职责的部门及其负责人、下级人民政府及其负责人考核评价的重要依据。 -/
def norm_a6d04900bfbf_60 : Norm := ⟨"县级以上地方人民政府", "根据主体功能定位差异，建立健全政绩差别化考核机制，将生态文明建设目标完成情况纳入地方各级人民政府及有关部门的绩效考核，作为对负有生态文明建设监督管理职责的部门及其负责人、下级人民政府及其负责人考核评价的重要依据", .require⟩
theorem cases_a6d04900bfbf_60 : Cases norm_a6d04900bfbf_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　县级以上地方人民政府应当推动建立健全科学规范的自然资源统计调查制度，构建科学、规范、管用的自然资源资产负债表编制制度。 -/
def norm_a6d04900bfbf_61 : Norm := ⟨"县级以上地方人民政府", "推动建立健全科学规范的自然资源统计调查制度，构建科学、规范、管用的自然资源资产负债表编制制度", .require⟩
theorem cases_a6d04900bfbf_61 : Cases norm_a6d04900bfbf_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　县级以上地方人民代表大会常务委员会应当加强对生态文明建设的监督，听取和审议同级人民政府关于生态环境保护的报告，检查生态文明建设实施情况，并对生态文明建设中的重大问题，适时作出决议决定。 -/
def norm_a6d04900bfbf_63 : Norm := ⟨"县级以上地方人民代表大会常务委员会", "加强对生态文明建设的监督，听取和审议同级人民政府关于生态环境保护的报告，检查生态文明建设实施情况，并对生态文明建设中的重大问题，适时作出决议决定", .require⟩
theorem cases_a6d04900bfbf_63 : Cases norm_a6d04900bfbf_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　县级以上地方人民政府应当加强对所属部门和下级人民政府开展生态文明建设工作的监督检查，督促有关部门和地区履行生态文明建设职责，完成生态文明建设目标。 -/
def norm_a6d04900bfbf_64 : Norm := ⟨"县级以上地方人民政府", "加强对所属部门和下级人民政府开展生态文明建设工作的监督检查，督促有关部门和地区履行生态文明建设职责，完成生态文明建设目标", .require⟩
theorem cases_a6d04900bfbf_64 : Cases norm_a6d04900bfbf_64 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　县级以上地方人民政府生态环境主管部门和其他负有生态环境保护监督管理职责的部门应当将企业事业单位和其他生产经营者的环境违法信息记入社会诚信档案，对其环境信用等级进行评价，及时公开环境信用信息。 -/
def norm_a6d04900bfbf_68 : Norm := ⟨"县级以上地方人民政府生态环境主管部门和其他负有生态环境保护监督管理职责的部门", "将企业事业单位和其他生产经营者的环境违法信息记入社会诚信档案，对其环境信用等级进行评价，及时公开环境信用信息", .require⟩
theorem cases_a6d04900bfbf_68 : Cases norm_a6d04900bfbf_68 .aligned .opposed := obligation _ _

/- 《福建省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f954203a03
-/
/- 原文节选　第四条　地方各级人民政府应当加强对社会科学普及工作的领导，将社会科学普及工作纳入国民经济与社会发展规划和年度计划，纳入公共文化服务体系和精神文明建设考评体系，制定促进社会科学普及工作的具体措施。 -/
def norm_aa9f8bfcad5f_4 : Norm := ⟨"地方各级人民政府", "加强对社会科学普及工作的领导，将社会科学普及工作纳入国民经济与社会发展规划和年度计划，纳入公共文化服务体系和精神文明建设考评体系，制定促进社会科学普及工作的具体措施", .require⟩
theorem cases_aa9f8bfcad5f_4 : Cases norm_aa9f8bfcad5f_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上地方人民政府应当建立社会科学普及工作联席会议制度，加强对社会科学普及工作的组织协调和督促检查。 -/
def norm_aa9f8bfcad5f_5 : Norm := ⟨"县级以上地方人民政府", "建立社会科学普及工作联席会议制度，加强对社会科学普及工作的组织协调和督促检查", .require⟩
theorem cases_aa9f8bfcad5f_5 : Cases norm_aa9f8bfcad5f_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级干部教育培训机构应当将社会科学普及教育纳入教育培训计划，开设社会科学知识课程或者举办社会科学知识专题讲座。 -/
def norm_aa9f8bfcad5f_11 : Norm := ⟨"各级干部教育培训机构", "将社会科学普及教育纳入教育培训计划，开设社会科学知识课程或者举办社会科学知识专题讲座", .require⟩
theorem cases_aa9f8bfcad5f_11 : Cases norm_aa9f8bfcad5f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各类学校应当把社会科学普及作为全面实施素质教育的重要内容，纳入教育工作规划，组织开展适合青少年身心特点的社会科学普及活动。 -/
def norm_aa9f8bfcad5f_12 : Norm := ⟨"各类学校", "把社会科学普及作为全面实施素质教育的重要内容，纳入教育工作规划，组织开展适合青少年身心特点的社会科学普及活动", .require⟩
theorem cases_aa9f8bfcad5f_12 : Cases norm_aa9f8bfcad5f_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上地方人民政府应当建立社会科学普及人才库，支持依法建立社会科学普及志愿者组织，开展社会科学普及人才和志愿者的培训工作，鼓励热心公益事业的人员参加社会科学普及志愿活动。 -/
def norm_aa9f8bfcad5f_18 : Norm := ⟨"县级以上地方人民政府", "建立社会科学普及人才库，支持依法建立社会科学普及志愿者组织，开展社会科学普及人才和志愿者的培训工作，鼓励热心公益事业的人员参加社会科学普及志愿活动", .require⟩
theorem cases_aa9f8bfcad5f_18 : Cases norm_aa9f8bfcad5f_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　地方各级人民政府应当将社会科学普及事业所需经费列入本级财政预算，逐步提高社会科学普及投入水平。 -/
def norm_aa9f8bfcad5f_19 : Norm := ⟨"地方各级人民政府", "将社会科学普及事业所需经费列入本级财政预算，逐步提高社会科学普及投入水平", .require⟩
theorem cases_aa9f8bfcad5f_19 : Cases norm_aa9f8bfcad5f_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　地方各级人民政府应当加强区域合作，推动社会科学普及资源的整合共享。 -/
def norm_aa9f8bfcad5f_25 : Norm := ⟨"地方各级人民政府", "加强区域合作，推动社会科学普及资源的整合共享", .require⟩
theorem cases_aa9f8bfcad5f_25 : Cases norm_aa9f8bfcad5f_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上地方人民政府应当对在社会科学普及工作中做出重要贡献的单位和个人，予以表彰和奖励。 -/
def norm_aa9f8bfcad5f_27 : Norm := ⟨"县级以上地方人民政府", "对在社会科学普及工作中做出重要贡献的单位和个人，予以表彰和奖励", .require⟩
theorem cases_aa9f8bfcad5f_27 : Cases norm_aa9f8bfcad5f_27 .aligned .opposed := obligation _ _

/- 《福建省私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853b3a21349
-/
/- 原文节选　第十二条　私营企业应当在开业投产一年之内组建工会，并依法每月按企业全部职工实际工资总额的百分之二拨缴工会经费。 -/
def norm_1c002fee1a01_12 : Norm := ⟨"私营企业", "在开业投产一年之内组建工会，并依法每月按企业全部职工实际工资总额的百分之二拨缴工会经费", .require⟩
theorem cases_1c002fee1a01_12 : Cases norm_1c002fee1a01_12 .aligned .opposed := obligation _ _

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
-/
/- 原文节选　第七条　县级以上地方人民政府应当建立由政府分管领导负责，科学技术行政部门、科学技术协会和其他有关部门、有关社会团体参加的科普工作协调制度，定期召开会议，研究本行政区域科普工作重大事项，协调解决科普工作重要问题。 -/
def norm_d253e906b541_7 : Norm := ⟨"县级以上地方人民政府", "建立由政府分管领导负责，科学技术行政部门、科学技术协会和其他有关部门、有关社会团体参加的科普工作协调制度，定期召开会议，研究本行政区域科普工作重大事项，协调解决科普工作重要问题", .require⟩
theorem cases_d253e906b541_7 : Cases norm_d253e906b541_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各类学校及其他教育机构应当把科普作为素质教育的重要内容，开展校园科普活动，积极组织学生参加科技发明、科技制作、科技论文撰写、科技考察等科普活动，培养学生学科学、爱科学的兴趣和科技创新精神。 -/
def norm_d253e906b541_13 : Norm := ⟨"各类学校及其他教育机构", "把科普作为素质教育的重要内容，开展校园科普活动，积极组织学生参加科技发明、科技制作、科技论文撰写、科技考察等科普活动，培养学生学科学、爱科学的兴趣和科技创新精神", .require⟩
theorem cases_d253e906b541_13 : Cases norm_d253e906b541_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　农村基层组织应当发挥农村科普组织的作用，推动农村科普活动站、科普宣传栏和科普队伍的建设，提高科普服务能力。 -/
def norm_d253e906b541_15 : Norm := ⟨"农村基层组织", "发挥农村科普组织的作用，推动农村科普活动站、科普宣传栏和科普队伍的建设，提高科普服务能力", .require⟩
theorem cases_d253e906b541_15 : Cases norm_d253e906b541_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　企业应当在组织职工开展岗位技能竞赛、技能培训等活动中，宣传、普及与生产经营、职业卫生、安全防护等有关的科技知识。 -/
def norm_d253e906b541_16 : Norm := ⟨"企业", "在组织职工开展岗位技能竞赛、技能培训等活动中，宣传、普及与生产经营、职业卫生、安全防护等有关的科技知识", .require⟩
theorem cases_d253e906b541_16 : Cases norm_d253e906b541_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上地方人民政府应当支持科普产业发展，鼓励社会力量兴办科普企业，投资兴建科普场所、提供科普展品和教具、维护场所运行，促进科普与文化、旅游、体育、卫生健康、农业、生态环保等产业融合发展。 -/
def norm_d253e906b541_23 : Norm := ⟨"县级以上地方人民政府", "支持科普产业发展，鼓励社会力量兴办科普企业，投资兴建科普场所、提供科普展品和教具、维护场所运行，促进科普与文化、旅游、体育、卫生健康、农业、生态环保等产业融合发展", .require⟩
theorem cases_d253e906b541_23 : Cases norm_d253e906b541_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上地方人民政府应当将科普经费纳入本级财政年度预算，逐步提高科普投入水平，增加对农村和民族地区、经济欠发达地区的科普资金扶持，保障科普工作顺利开展。 -/
def norm_d253e906b541_26 : Norm := ⟨"县级以上地方人民政府", "将科普经费纳入本级财政年度预算，逐步提高科普投入水平，增加对农村和民族地区、经济欠发达地区的科普资金扶持，保障科普工作顺利开展", .require⟩
theorem cases_d253e906b541_26 : Cases norm_d253e906b541_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上地方人民政府应当将科普场馆及设施的建设纳入国土空间规划和投资计划。 -/
def norm_d253e906b541_27 : Norm := ⟨"县级以上地方人民政府", "将科普场馆及设施的建设纳入国土空间规划和投资计划", .require⟩
theorem cases_d253e906b541_27 : Cases norm_d253e906b541_27 .aligned .opposed := obligation _ _

end LocalLaw.Duty
