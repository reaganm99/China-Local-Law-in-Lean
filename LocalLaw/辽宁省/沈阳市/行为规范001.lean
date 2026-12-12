import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
-/
/- 原文节选　第七条　市人民政府应当合理配置义务教育资源，对农村地区、财力薄弱地区给予重点扶持，促进城乡之间、区域之间义务教育均衡发展。 -/
def norm_2f77d31f0e78_7 : Norm := ⟨"市人民政府", "合理配置义务教育资源，对农村地区、财力薄弱地区给予重点扶持，促进城乡之间、区域之间义务教育均衡发展", .require⟩
theorem cases_2f77d31f0e78_7 : Cases norm_2f77d31f0e78_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　学校应当根据学生的身心特点和成长规律，组织学生开展各项体育锻炼活动和文化、科技、社会公益等社会实践活动，保证学生的课外活动时间，加强学校课外活动基地建设。 -/
def norm_2f77d31f0e78_20 : Norm := ⟨"学校", "根据学生的身心特点和成长规律，组织学生开展各项体育锻炼活动和文化、科技、社会公益等社会实践活动，保证学生的课外活动时间，加强学校课外活动基地建设", .require⟩
theorem cases_2f77d31f0e78_20 : Cases norm_2f77d31f0e78_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　学校应当进行人身安全、自救和公共卫生等教育，根据学生成长的不同阶段开展多种专题教育，使学生具备交通、治安、火灾、地震、食物中毒等方面的安全防范意识和自我保护常识，并组织进行逃生自救、互救和紧急疏散避险等应急演练。 -/
def norm_2f77d31f0e78_27 : Norm := ⟨"学校", "进行人身安全、自救和公共卫生等教育，根据学生成长的不同阶段开展多种专题教育，使学生具备交通、治安、火灾、地震、食物中毒等方面的安全防范意识和自我保护常识，并组织进行逃生自救、互救和紧急疏散避险等应急演练", .require⟩
theorem cases_2f77d31f0e78_27 : Cases norm_2f77d31f0e78_27 .aligned .opposed := obligation _ _

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
-/
/- 原文节选　第五条　市中小企业主管部门应当会同有关部门定期提出扶持重点，报市人民政府确定。 -/
def norm_47043b4c55d2_5 : Norm := ⟨"市中小企业主管部门", "会同有关部门定期提出扶持重点，报市人民政府确定", .require⟩
theorem cases_47043b4c55d2_5 : Cases norm_47043b4c55d2_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　中小企业主管部门应当会同统计部门、工商行政管理部门建立和健全中小企业统计指标体系，制定中小企业统计制度。 -/
def norm_47043b4c55d2_6 : Norm := ⟨"中小企业主管部门", "会同统计部门、工商行政管理部门建立和健全中小企业统计指标体系，制定中小企业统计制度", .require⟩
theorem cases_47043b4c55d2_6 : Cases norm_47043b4c55d2_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当引导与中小企业发展有关的各类资金的使用。 -/
def norm_47043b4c55d2_11 : Norm := ⟨"市人民政府", "引导与中小企业发展有关的各类资金的使用", .require⟩
theorem cases_47043b4c55d2_11 : Cases norm_47043b4c55d2_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　中小企业主管部门应当根据实际情况组织创业辅导专家团队和各类社会服务机构为创业者提供各种层次的、多种形式的创业辅导服务。 -/
def norm_47043b4c55d2_19 : Norm := ⟨"中小企业主管部门", "根据实际情况组织创业辅导专家团队和各类社会服务机构为创业者提供各种层次的、多种形式的创业辅导服务", .require⟩
theorem cases_47043b4c55d2_19 : Cases norm_47043b4c55d2_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府及其有关部门应当鼓励商会、行业协会组织中小企业参加国内外展览展销活动，举办本市中小企业产品展览、推介、促销活动，帮助中小企业开拓市场。 -/
def norm_47043b4c55d2_29 : Norm := ⟨"市人民政府及其有关部门", "鼓励商会、行业协会组织中小企业参加国内外展览展销活动，举办本市中小企业产品展览、推介、促销活动，帮助中小企业开拓市场", .require⟩
theorem cases_47043b4c55d2_29 : Cases norm_47043b4c55d2_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府及其有关部门应当引导和鼓励中小企业开展质量管理体系认证、环境管理体系认证和产品认证等国际标准认证，参与制定相关技术标准，为中小企业开拓市场创造条件。 -/
def norm_47043b4c55d2_30 : Norm := ⟨"市人民政府及其有关部门", "引导和鼓励中小企业开展质量管理体系认证、环境管理体系认证和产品认证等国际标准认证，参与制定相关技术标准，为中小企业开拓市场创造条件", .require⟩
theorem cases_47043b4c55d2_30 : Cases norm_47043b4c55d2_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府及其有关部门应当加强对中小企业进出口业务的指导和服务，引导中小企业通过公平竞争，提高在国际市场的整体竞争力。 -/
def norm_47043b4c55d2_31 : Norm := ⟨"市人民政府及其有关部门", "加强对中小企业进出口业务的指导和服务，引导中小企业通过公平竞争，提高在国际市场的整体竞争力", .require⟩
theorem cases_47043b4c55d2_31 : Cases norm_47043b4c55d2_31 .aligned .opposed := obligation _ _

/- 《沈阳市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd
-/
/- 原文节选　第十四条　公共体育设施管理单位应当坚持为民、便民、惠民的服务方向，充分利用公共体育设施，向社会和公众提供有益于身体健康、有益于社会文明的体育健身服务。 -/
def norm_e2642e249346_14 : Norm := ⟨"公共体育设施管理单位", "坚持为民、便民、惠民的服务方向，充分利用公共体育设施，向社会和公众提供有益于身体健康、有益于社会文明的体育健身服务", .require⟩
theorem cases_e2642e249346_14 : Cases norm_e2642e249346_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市体育主管部门应当通过新闻媒体或者其他方式，定期向公众公布本市行政区域内公共体育设施的名录。 -/
def norm_e2642e249346_18 : Norm := ⟨"市体育主管部门", "通过新闻媒体或者其他方式，定期向公众公布本市行政区域内公共体育设施的名录", .require⟩
theorem cases_e2642e249346_18 : Cases norm_e2642e249346_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　公共体育设施管理单位应当在建立公共体育设施管理关系之日起，对公共体育设施进行登记，并将公共体育设施的名称、地址和服务项目等内容报市和所在地的区、县（市）体育主管部门备案。 -/
def norm_e2642e249346_19 : Norm := ⟨"公共体育设施管理单位", "在建立公共体育设施管理关系之日起，对公共体育设施进行登记，并将公共体育设施的名称、地址和服务项目等内容报市和所在地的区、县（市）体育主管部门备案", .require⟩
theorem cases_e2642e249346_19 : Cases norm_e2642e249346_19 .aligned .opposed := obligation _ _

/- 《沈阳市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edb0da2d6f
-/
/- 原文节选　第十四条　被督导单位应当接受教育督导机构的督导，并按其要求做好相应准备工作。 -/
def norm_93e1e9685eff_14 : Norm := ⟨"被督导单位", "接受教育督导机构的督导，并按其要求做好相应准备工作", .require⟩
theorem cases_93e1e9685eff_14 : Cases norm_93e1e9685eff_14 .aligned .opposed := obligation _ _

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
-/
/- 原文节选　第八条　市人民政府应当加强沈阳都市圈知识产权一体化保护和促进工作的联动协作，强化知识产权创造、运用、保护、管理、服务的协同配合，推动信息共享、执法互助、监管互动。 -/
def norm_e39de1ad2ede_8 : Norm := ⟨"市人民政府", "加强沈阳都市圈知识产权一体化保护和促进工作的联动协作，强化知识产权创造、运用、保护、管理、服务的协同配合，推动信息共享、执法互助、监管互动", .require⟩
theorem cases_e39de1ad2ede_8 : Cases norm_e39de1ad2ede_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当每年向社会公开发布知识产权保护与发展状况。 -/
def norm_e39de1ad2ede_10 : Norm := ⟨"市人民政府", "每年向社会公开发布知识产权保护与发展状况", .require⟩
theorem cases_e39de1ad2ede_10 : Cases norm_e39de1ad2ede_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市知识产权主管部门应当加强知识产权保护中心建设，开展快速审查、快速确权、快速维权。 -/
def norm_e39de1ad2ede_14 : Norm := ⟨"市知识产权主管部门", "加强知识产权保护中心建设，开展快速审查、快速确权、快速维权", .require⟩
theorem cases_e39de1ad2ede_14 : Cases norm_e39de1ad2ede_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市知识产权主管部门应当会同有关部门建立海外知识产权维权援助体系，加强海外知识产权纠纷应对指导分中心建设，开展海外知识产权纠纷应对指导、风险预警、风险防控培训和宣传。 -/
def norm_e39de1ad2ede_15 : Norm := ⟨"市知识产权主管部门", "会同有关部门建立海外知识产权维权援助体系，加强海外知识产权纠纷应对指导分中心建设，开展海外知识产权纠纷应对指导、风险预警、风险防控培训和宣传", .require⟩
theorem cases_e39de1ad2ede_15 : Cases norm_e39de1ad2ede_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市知识产权主管部门应当加强专利侵权纠纷行政裁决的规范化建设，建立行政裁决指导机制。 -/
def norm_e39de1ad2ede_16 : Norm := ⟨"市知识产权主管部门", "加强专利侵权纠纷行政裁决的规范化建设，建立行政裁决指导机制", .require⟩
theorem cases_e39de1ad2ede_16 : Cases norm_e39de1ad2ede_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　司法机关应当加强对知识产权的司法保护，依法及时受理知识产权纠纷案件，惩处侵犯知识产权的违法犯罪行为，保护知识产权权利人的合法权益。 -/
def norm_e39de1ad2ede_17 : Norm := ⟨"司法机关", "加强对知识产权的司法保护，依法及时受理知识产权纠纷案件，惩处侵犯知识产权的违法犯罪行为，保护知识产权权利人的合法权益", .require⟩
theorem cases_e39de1ad2ede_17 : Cases norm_e39de1ad2ede_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市人民政府应当设立知识产权专家咨询委员会和专家库，为知识产权工作提供咨询、论证等服务。 -/
def norm_e39de1ad2ede_34 : Norm := ⟨"市人民政府", "设立知识产权专家咨询委员会和专家库，为知识产权工作提供咨询、论证等服务", .require⟩
theorem cases_e39de1ad2ede_34 : Cases norm_e39de1ad2ede_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府应当对本市获得中国专利奖的单位或者个人给予资金奖励。 -/
def norm_e39de1ad2ede_35 : Norm := ⟨"市人民政府", "对本市获得中国专利奖的单位或者个人给予资金奖励", .require⟩
theorem cases_e39de1ad2ede_35 : Cases norm_e39de1ad2ede_35 .aligned .opposed := obligation _ _

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
-/
/- 原文节选　第十六条　城乡基层社会自治组织应当结合各自的特点，开展科普宣传，组织多种形式的科普活动。 -/
def norm_8911e70accc4_16 : Norm := ⟨"城乡基层社会自治组织", "结合各自的特点，开展科普宣传，组织多种形式的科普活动", .require⟩
theorem cases_8911e70accc4_16 : Cases norm_8911e70accc4_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各类学校应当结合学生特点，开展多种形式的科普活动，提高学生的科学兴趣，培养学生的创新精神和实践能力。 -/
def norm_8911e70accc4_17 : Norm := ⟨"各类学校", "结合学生特点，开展多种形式的科普活动，提高学生的科学兴趣，培养学生的创新精神和实践能力", .require⟩
theorem cases_8911e70accc4_17 : Cases norm_8911e70accc4_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　厂矿企业应当向职工普及与生产有关的科学技术、职业卫生、安全防护等方面的知识，提高职工的科学文化素质和生产技能。 -/
def norm_8911e70accc4_19 : Norm := ⟨"厂矿企业", "向职工普及与生产有关的科学技术、职业卫生、安全防护等方面的知识，提高职工的科学文化素质和生产技能", .require⟩
theorem cases_8911e70accc4_19 : Cases norm_8911e70accc4_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　各级人民政府应当保证科普经费的投入，科普经费应列入同级财政支出预算，及时拨付，专款专用。 -/
def norm_8911e70accc4_31 : Norm := ⟨"各级人民政府", "保证科普经费的投入，科普经费应列入同级财政支出预算，及时拨付，专款专用", .require⟩
theorem cases_8911e70accc4_31 : Cases norm_8911e70accc4_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　各级人民政府应当将科普设施建设纳入城市建设规划，加速科普设施建设。 -/
def norm_8911e70accc4_33 : Norm := ⟨"各级人民政府", "将科普设施建设纳入城市建设规划，加速科普设施建设", .require⟩
theorem cases_8911e70accc4_33 : Cases norm_8911e70accc4_33 .aligned .opposed := obligation _ _

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
-/
/- 原文节选　第九条　市人民政府应当依法组织编制历史文化名城保护规划，并纳入城市总体规划。 -/
def norm_cdd50cb917f6_9 : Norm := ⟨"市人民政府", "依法组织编制历史文化名城保护规划，并纳入城市总体规划", .require⟩
theorem cases_cdd50cb917f6_9 : Cases norm_cdd50cb917f6_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市规划行政部门应当会同市文物行政部门，根据历史文化名城保护规划的要求，组织编制专项保护规划和控制性详细规划，报市人民政府批准后公布施行。 -/
def norm_cdd50cb917f6_10 : Norm := ⟨"市规划行政部门", "会同市文物行政部门，根据历史文化名城保护规划的要求，组织编制专项保护规划和控制性详细规划，报市人民政府批准后公布施行", .require⟩
theorem cases_cdd50cb917f6_10 : Cases norm_cdd50cb917f6_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市规划行政部门应当会同市文物行政部门对历史文化街区、历史建筑和重要历史遗址等设置保护标志或者纪念标志。 -/
def norm_cdd50cb917f6_26 : Norm := ⟨"市规划行政部门", "会同市文物行政部门对历史文化街区、历史建筑和重要历史遗址等设置保护标志或者纪念标志", .require⟩
theorem cases_cdd50cb917f6_26 : Cases norm_cdd50cb917f6_26 .aligned .opposed := obligation _ _

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
-/
/- 原文节选　第三十一条　市人民政府应当加强政务服务热线建设与管理，提升“12345”政务服务便民热线咨询解答能力和服务水平。 -/
def norm_1374f146715e_31 : Norm := ⟨"市人民政府", "加强政务服务热线建设与管理，提升“12345”政务服务便民热线咨询解答能力和服务水平", .require⟩
theorem cases_1374f146715e_31 : Cases norm_1374f146715e_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　税务机关应当优化税务服务，推进智慧税务建设，推动“多税合一”申报及缴纳，利用已有的信息共享资源，精简办税资料和流程，压减办税时间，拓宽办税渠道，推行涉税事项清单化管理，推广使用电子发票，逐步实现全程网上办税，符合条件的纳税事项实行一次办结。 -/
def norm_1374f146715e_41 : Norm := ⟨"税务机关", "优化税务服务，推进智慧税务建设，推动“多税合一”申报及缴纳，利用已有的信息共享资源，精简办税资料和流程，压减办税时间，拓宽办税渠道，推行涉税事项清单化管理，推广使用电子发票，逐步实现全程网上办税，符合条件的纳税事项实行一次办结", .require⟩
theorem cases_1374f146715e_41 : Cases norm_1374f146715e_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　金融发展主管部门应当鼓励、引导金融机构开发、推广惠及中小微企业的金融产品，合理增加中长期贷款和信用贷款支持，建立中小微企业服务绿色通道，促进中小微企业降低融资成本，提高融资便利度。 -/
def norm_1374f146715e_43 : Norm := ⟨"金融发展主管部门", "鼓励、引导金融机构开发、推广惠及中小微企业的金融产品，合理增加中长期贷款和信用贷款支持，建立中小微企业服务绿色通道，促进中小微企业降低融资成本，提高融资便利度", .require⟩
theorem cases_1374f146715e_43 : Cases norm_1374f146715e_43 .aligned .opposed := obligation _ _

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
-/
/- 原文节选　第二十九条　市财政部门应当加强对住房公积金归集、提取和使用情况的监督，并向管委会通报。 -/
def norm_6ea5e7686920_29 : Norm := ⟨"市财政部门", "加强对住房公积金归集、提取和使用情况的监督，并向管委会通报", .require⟩
theorem cases_6ea5e7686920_29 : Cases norm_6ea5e7686920_29 .aligned .opposed := obligation _ _

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
-/
/- 原文节选　第六条　任何单位和个人应当遵守公路路政管理的法律、法规，有爱护公路、公路用地和公路附属设施的义务，有权检举和控告破坏、损坏公路、公路用地、公路附属设施和影响公路安全的行为。 -/
def norm_1dd93ce1ee1b_6 : Norm := ⟨"任何单位和个人", "遵守公路路政管理的法律、法规，有爱护公路、公路用地和公路附属设施的义务，有权检举和控告破坏、损坏公路、公路用地、公路附属设施和影响公路安全的行为", .require⟩
theorem cases_1dd93ce1ee1b_6 : Cases norm_1dd93ce1ee1b_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　任何单位和个人不得擅自占用、挖掘公路。 -/
def norm_1dd93ce1ee1b_10 : Norm := ⟨"任何单位和个人", "擅自占用、挖掘公路", .forbid⟩
theorem cases_1dd93ce1ee1b_10 : Cases norm_1dd93ce1ee1b_10 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　任何单位和个人不得损坏、擅自移动、涂改公路附属设施。 -/
def norm_1dd93ce1ee1b_20 : Norm := ⟨"任何单位和个人", "损坏、擅自移动、涂改公路附属设施", .forbid⟩
theorem cases_1dd93ce1ee1b_20 : Cases norm_1dd93ce1ee1b_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　任何单位和个人不得损坏、滥砍、盗伐公路用地上的树木。 -/
def norm_1dd93ce1ee1b_21 : Norm := ⟨"任何单位和个人", "损坏、滥砍、盗伐公路用地上的树木", .forbid⟩
theorem cases_1dd93ce1ee1b_21 : Cases norm_1dd93ce1ee1b_21 .opposed .aligned := prohibition _ _

/- 《沈阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e
-/
/- 原文节选　第五条　养犬行业协会应当加强行业自律，协助有关行政管理部门做好养犬管理工作。 -/
def norm_c11c48ceb4c5_5 : Norm := ⟨"养犬行业协会", "加强行业自律，协助有关行政管理部门做好养犬管理工作", .require⟩
theorem cases_c11c48ceb4c5_5 : Cases norm_c11c48ceb4c5_5 .aligned .opposed := obligation _ _

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
-/
/- 原文节选　第七条　再生资源行业协会应当按照章程的规定实行自律性管理，为会员提供有关信息和培训服务，依法制定并督促会员遵守行业规范，维护行业利益和会员合法权益，并接受有关主管部门的监督和指导。 -/
def norm_66861cdfde92_7 : Norm := ⟨"再生资源行业协会", "按照章程的规定实行自律性管理，为会员提供有关信息和培训服务，依法制定并督促会员遵守行业规范，维护行业利益和会员合法权益，并接受有关主管部门的监督和指导", .require⟩
theorem cases_66861cdfde92_7 : Cases norm_66861cdfde92_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市再生资源回收利用主管部门应当会同发展改革、环保、城管、规划、服务业等部门编制再生资源回收利用发展规划，报市人民政府批准后实施。 -/
def norm_66861cdfde92_9 : Norm := ⟨"市再生资源回收利用主管部门", "会同发展改革、环保、城管、规划、服务业等部门编制再生资源回收利用发展规划，报市人民政府批准后实施", .require⟩
theorem cases_66861cdfde92_9 : Cases norm_66861cdfde92_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　再生资源利用企业应当推行清洁生产，减少污染。 -/
def norm_66861cdfde92_26 : Norm := ⟨"再生资源利用企业", "推行清洁生产，减少污染", .require⟩
theorem cases_66861cdfde92_26 : Cases norm_66861cdfde92_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　企业应当在可回收利用的产品、产品零部件及包装物上标注可回收利用标识，便于识别其材料的性质和种类。 -/
def norm_66861cdfde92_30 : Norm := ⟨"企业", "在可回收利用的产品、产品零部件及包装物上标注可回收利用标识，便于识别其材料的性质和种类", .require⟩
theorem cases_66861cdfde92_30 : Cases norm_66861cdfde92_30 .aligned .opposed := obligation _ _

/- 《沈阳市农田水利设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b
-/
/- 原文节选　第十三条　负责农田水利设施运行与维护的单位和个人应当建立健全运行维护制度，按照有关规范和规程进行维修养护，保障农田水利设施正常运行。 -/
def norm_3bf5821a4a0a_13 : Norm := ⟨"负责农田水利设施运行与维护的单位和个人", "建立健全运行维护制度，按照有关规范和规程进行维修养护，保障农田水利设施正常运行", .require⟩
theorem cases_3bf5821a4a0a_13 : Cases norm_3bf5821a4a0a_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　任何单位和个人不得擅自占用农田水利设施。 -/
def norm_3bf5821a4a0a_17 : Norm := ⟨"任何单位和个人", "擅自占用农田水利设施", .forbid⟩
theorem cases_3bf5821a4a0a_17 : Cases norm_3bf5821a4a0a_17 .opposed .aligned := prohibition _ _

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
-/
/- 原文节选　第七十三条　市人民代表大会及其常务委员会应当根据法律、行政法规、省地方性法规的制定或者修改情况，以及本市地方性法规实施的具体情况，根据维护法制统一的原则和改革发展的需要，及时对地方性法规进行清理。 -/
def norm_cbc36c1f145c_73 : Norm := ⟨"市人民代表大会及其常务委员会", "根据法律、行政法规、省地方性法规的制定或者修改情况，以及本市地方性法规实施的具体情况，根据维护法制统一的原则和改革发展的需要，及时对地方性法规进行清理", .require⟩
theorem cases_cbc36c1f145c_73 : Cases norm_cbc36c1f145c_73 .aligned .opposed := obligation _ _

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
-/
/- 原文节选　第八条　大中型企业应当依法设立劳动争议调解委员会，并为其开展工作创造必要的条件。 -/
def norm_e4657d5ccd5d_8 : Norm := ⟨"大中型企业", "依法设立劳动争议调解委员会，并为其开展工作创造必要的条件", .require⟩
theorem cases_e4657d5ccd5d_8 : Cases norm_e4657d5ccd5d_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　基层人民调解委员会应当依法将劳动争议纳入调解范围，积极开展劳动争议调解工作。 -/
def norm_e4657d5ccd5d_11 : Norm := ⟨"基层人民调解委员会", "依法将劳动争议纳入调解范围，积极开展劳动争议调解工作", .require⟩
theorem cases_e4657d5ccd5d_11 : Cases norm_e4657d5ccd5d_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各类调解组织应当建立必要的工作制度，加强劳动争议调解档案管理，做好劳动争议调解分析统计工作。 -/
def norm_e4657d5ccd5d_30 : Norm := ⟨"各类调解组织", "建立必要的工作制度，加强劳动争议调解档案管理，做好劳动争议调解分析统计工作", .require⟩
theorem cases_e4657d5ccd5d_30 : Cases norm_e4657d5ccd5d_30 .aligned .opposed := obligation _ _

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
-/
/- 原文节选　第三条　市人民政府应当将地铁建设纳入国民经济和社会发展规划，统筹协调地铁规划、建设、运营中的重大事项。 -/
def norm_7cf88e5d32b3_3 : Norm := ⟨"市人民政府", "将地铁建设纳入国民经济和社会发展规划，统筹协调地铁规划、建设、运营中的重大事项", .require⟩
theorem cases_7cf88e5d32b3_3 : Cases norm_7cf88e5d32b3_3 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　地铁建设单位应当在地铁工程开工前，对地铁沿线已有管线以及其他相关设施和建（构）筑物进行调查、记录，并在建设期间进行动态监测，采取措施保障其安全。 -/
def norm_7cf88e5d32b3_18 : Norm := ⟨"地铁建设单位", "在地铁工程开工前，对地铁沿线已有管线以及其他相关设施和建（构）筑物进行调查、记录，并在建设期间进行动态监测，采取措施保障其安全", .require⟩
theorem cases_7cf88e5d32b3_18 : Cases norm_7cf88e5d32b3_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　地铁运营单位应当建立健全运营管理制度，保障地铁正常、安全运营。 -/
def norm_7cf88e5d32b3_25 : Norm := ⟨"地铁运营单位", "建立健全运营管理制度，保障地铁正常、安全运营", .require⟩
theorem cases_7cf88e5d32b3_25 : Cases norm_7cf88e5d32b3_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　地铁运营单位应当根据乘客出行规律及网络化运输组织要求，科学编制运营计划，报地铁运营管理机构备案。 -/
def norm_7cf88e5d32b3_26 : Norm := ⟨"地铁运营单位", "根据乘客出行规律及网络化运输组织要求，科学编制运营计划，报地铁运营管理机构备案", .require⟩
theorem cases_7cf88e5d32b3_26 : Cases norm_7cf88e5d32b3_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　地铁运营单位应当制定地铁运营服务规则、乘客守则，报地铁运营管理机构审定后向社会公布。 -/
def norm_7cf88e5d32b3_27 : Norm := ⟨"地铁运营单位", "制定地铁运营服务规则、乘客守则，报地铁运营管理机构审定后向社会公布", .require⟩
theorem cases_7cf88e5d32b3_27 : Cases norm_7cf88e5d32b3_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　地铁运营单位应当按照国家有关标准和本市有关规定，在地铁车站周边、地铁车站出入口以及地铁车站内设置导向标志和安全、消防、疏散等运营服务标志，并做好运营服务标志的日常管理和维护工作。 -/
def norm_7cf88e5d32b3_28 : Norm := ⟨"地铁运营单位", "按照国家有关标准和本市有关规定，在地铁车站周边、地铁车站出入口以及地铁车站内设置导向标志和安全、消防、疏散等运营服务标志，并做好运营服务标志的日常管理和维护工作", .require⟩
theorem cases_7cf88e5d32b3_28 : Cases norm_7cf88e5d32b3_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　地铁运营单位应当保持地铁设施内的环境卫生，在车站设置垃圾箱等卫生设施。 -/
def norm_7cf88e5d32b3_30 : Norm := ⟨"地铁运营单位", "保持地铁设施内的环境卫生，在车站设置垃圾箱等卫生设施", .require⟩
theorem cases_7cf88e5d32b3_30 : Cases norm_7cf88e5d32b3_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　地铁运营单位应当做好地铁客运量、客运周转量、运营里程、运营班次、运营收入、运营成本等运营数据的统计和分析，并定期向地铁运营管理机构报告。 -/
def norm_7cf88e5d32b3_34 : Norm := ⟨"地铁运营单位", "做好地铁客运量、客运周转量、运营里程、运营班次、运营收入、运营成本等运营数据的统计和分析，并定期向地铁运营管理机构报告", .require⟩
theorem cases_7cf88e5d32b3_34 : Cases norm_7cf88e5d32b3_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　地铁运营单位应当按照有关标准和规范配置防护监视、疏散照明、报警、灭火、逃生、防汛、防爆、救援等安全保障器材设备，并保证其完好有效。 -/
def norm_7cf88e5d32b3_40 : Norm := ⟨"地铁运营单位", "按照有关标准和规范配置防护监视、疏散照明、报警、灭火、逃生、防汛、防爆、救援等安全保障器材设备，并保证其完好有效", .require⟩
theorem cases_7cf88e5d32b3_40 : Cases norm_7cf88e5d32b3_40 .aligned .opposed := obligation _ _

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
-/
/- 原文节选　第八条　城乡规划组织编制机关应当委托具有相应资质等级的单位承担城乡规划的具体编制任务。 -/
def norm_3b41a35a9a30_8 : Norm := ⟨"城乡规划组织编制机关", "委托具有相应资质等级的单位承担城乡规划的具体编制任务", .require⟩
theorem cases_3b41a35a9a30_8 : Cases norm_3b41a35a9a30_8 .aligned .opposed := obligation _ _

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
-/
/- 原文节选　第八条　市城市供水主管部门应当会同其他有关部门按照城市总体规划，合理编制城市供水、节约用水规划，经市人民政府批准后实施。 -/
def norm_f2d8f4d6441a_8 : Norm := ⟨"市城市供水主管部门", "会同其他有关部门按照城市总体规划，合理编制城市供水、节约用水规划，经市人民政府批准后实施", .require⟩
theorem cases_f2d8f4d6441a_8 : Cases norm_f2d8f4d6441a_8 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　生态环境主管部门应当加强饮用水水源地的环境质量监测和监督检查，并及时通报水环境相关信息。 -/
def norm_f2d8f4d6441a_17 : Norm := ⟨"生态环境主管部门", "加强饮用水水源地的环境质量监测和监督检查，并及时通报水环境相关信息", .require⟩
theorem cases_f2d8f4d6441a_17 : Cases norm_f2d8f4d6441a_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　任何单位和个人不得擅自启用公共消防供水设施。 -/
def norm_f2d8f4d6441a_37 : Norm := ⟨"任何单位和个人", "擅自启用公共消防供水设施", .forbid⟩
theorem cases_f2d8f4d6441a_37 : Cases norm_f2d8f4d6441a_37 .opposed .aligned := prohibition _ _

/- 原文节选　第四十一条　市城市供水主管部门应当加强对计划用水单位的用水监控管理，在计划用水单位中确定本市行政区域内工业企业、自建设施供水单位、服务业及公共机构等计划用水重点监控单位并制作名录。 -/
def norm_f2d8f4d6441a_41 : Norm := ⟨"市城市供水主管部门", "加强对计划用水单位的用水监控管理，在计划用水单位中确定本市行政区域内工业企业、自建设施供水单位、服务业及公共机构等计划用水重点监控单位并制作名录", .require⟩
theorem cases_f2d8f4d6441a_41 : Cases norm_f2d8f4d6441a_41 .aligned .opposed := obligation _ _

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
-/
/- 原文节选　第四十条　市公共交通管理机构应当依照本条例制定公共汽车客运服务规范和乘车规则，规范服务、乘车行为。 -/
def norm_d2495461dbe2_40 : Norm := ⟨"市公共交通管理机构", "依照本条例制定公共汽车客运服务规范和乘车规则，规范服务、乘车行为", .require⟩
theorem cases_d2495461dbe2_40 : Cases norm_d2495461dbe2_40 .aligned .opposed := obligation _ _

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
-/
/- 原文节选　第九条　市和县（市）自然资源主管部门应当会同本级建设等主管部门依据国土空间总体规划编制城市地下空间开发利用专项规划。 -/
def norm_bb6f50f8b131_9 : Norm := ⟨"市和县（市）自然资源主管部门", "会同本级建设等主管部门依据国土空间总体规划编制城市地下空间开发利用专项规划", .require⟩
theorem cases_bb6f50f8b131_9 : Cases norm_bb6f50f8b131_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　建设单位应当在城市地下空间建设项目竣工验收后三个月内，向市城建档案馆或者区、县（市）城建档案馆（室）移交符合国家、省相关标准的城市地下空间建设项目档案资料，并对档案的真实性、准确性和完整性负责。 -/
def norm_bb6f50f8b131_29 : Norm := ⟨"建设单位", "在城市地下空间建设项目竣工验收后三个月内，向市城建档案馆或者区、县（市）城建档案馆（室）移交符合国家、省相关标准的城市地下空间建设项目档案资料，并对档案的真实性、准确性和完整性负责", .require⟩
theorem cases_bb6f50f8b131_29 : Cases norm_bb6f50f8b131_29 .aligned .opposed := obligation _ _

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
-/
/- 原文节选　第十五条　城市人民政府应当严格控制占用城市道路作为集贸市场。 -/
def norm_2f130a0cf90e_15 : Norm := ⟨"城市人民政府", "严格控制占用城市道路作为集贸市场", .require⟩
theorem cases_2f130a0cf90e_15 : Cases norm_2f130a0cf90e_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　任何单位和个人不得擅自在道路和公共场地借助护栏、电杆悬挂物品。 -/
def norm_2f130a0cf90e_16 : Norm := ⟨"任何单位和个人", "擅自在道路和公共场地借助护栏、电杆悬挂物品", .forbid⟩
theorem cases_2f130a0cf90e_16 : Cases norm_2f130a0cf90e_16 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　环境卫生作业单位应当及时清运生活垃圾，做到日产日清。 -/
def norm_2f130a0cf90e_30 : Norm := ⟨"环境卫生作业单位", "及时清运生活垃圾，做到日产日清", .require⟩
theorem cases_2f130a0cf90e_30 : Cases norm_2f130a0cf90e_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　责任单位应当及时清掏和疏通公厕、化粪池，防止堵塞、粪便外溢。 -/
def norm_2f130a0cf90e_32 : Norm := ⟨"责任单位", "及时清掏和疏通公厕、化粪池，防止堵塞、粪便外溢", .require⟩
theorem cases_2f130a0cf90e_32 : Cases norm_2f130a0cf90e_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市和县（市）市容和环境卫生主管部门应当统一规划生活垃圾、餐饮垃圾、建筑垃圾处理厂（场），并组织实施。 -/
def norm_2f130a0cf90e_41 : Norm := ⟨"市和县（市）市容和环境卫生主管部门", "统一规划生活垃圾、餐饮垃圾、建筑垃圾处理厂（场），并组织实施", .require⟩
theorem cases_2f130a0cf90e_41 : Cases norm_2f130a0cf90e_41 .aligned .opposed := obligation _ _

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
-/
/- 原文节选　第十一条　建设单位应当严格按照国家有关档案管理的规定，与勘察、设计、施工、监理等单位约定建设工程档案的编制、收集、整理和移交事项，及时收集、整理建设项目各环节的文件资料，建立、健全建设项目档案。 -/
def norm_0567c9cbefc0_11 : Norm := ⟨"建设单位", "严格按照国家有关档案管理的规定，与勘察、设计、施工、监理等单位约定建设工程档案的编制、收集、整理和移交事项，及时收集、整理建设项目各环节的文件资料，建立、健全建设项目档案", .require⟩
theorem cases_0567c9cbefc0_11 : Cases norm_0567c9cbefc0_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各地下管线有关管理部门和权属单位应当按照各自职责，做好地下管线工程档案的收集与整理工作。 -/
def norm_0567c9cbefc0_12 : Norm := ⟨"各地下管线有关管理部门和权属单位", "按照各自职责，做好地下管线工程档案的收集与整理工作", .require⟩
theorem cases_0567c9cbefc0_12 : Cases norm_0567c9cbefc0_12 .aligned .opposed := obligation _ _

/- 《沈阳市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9025239aa
-/
/- 原文节选　第十一条　城市房屋租赁行政主管部门应当按照管理权限，本着便民的原则，指定房屋租赁登记备案的部门和地点，设置咨询电话，并向社会公布。 -/
def norm_60221131462e_11 : Norm := ⟨"城市房屋租赁行政主管部门", "按照管理权限，本着便民的原则，指定房屋租赁登记备案的部门和地点，设置咨询电话，并向社会公布", .require⟩
theorem cases_60221131462e_11 : Cases norm_60221131462e_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　城市房屋租赁行政主管部门应当对当事人提交的材料进行核实。 -/
def norm_60221131462e_12 : Norm := ⟨"城市房屋租赁行政主管部门", "对当事人提交的材料进行核实", .require⟩
theorem cases_60221131462e_12 : Cases norm_60221131462e_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　城市房屋租赁行政主管部门应当建立房屋租赁信息网络，开辟信息发布渠道，定期为当事人提供信息服务，对房屋租赁信息实行动态管理。 -/
def norm_60221131462e_18 : Norm := ⟨"城市房屋租赁行政主管部门", "建立房屋租赁信息网络，开辟信息发布渠道，定期为当事人提供信息服务，对房屋租赁信息实行动态管理", .require⟩
theorem cases_60221131462e_18 : Cases norm_60221131462e_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　城市房屋租赁行政主管部门应当对从事房屋租赁业务的经纪机构加强管理，并建立其从业信用档案。 -/
def norm_60221131462e_19 : Norm := ⟨"城市房屋租赁行政主管部门", "对从事房屋租赁业务的经纪机构加强管理，并建立其从业信用档案", .require⟩
theorem cases_60221131462e_19 : Cases norm_60221131462e_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　城市房屋租赁行政主管部门应当与公安、税务、工商等部门建立信息共享制度，互通房屋租赁信息。 -/
def norm_60221131462e_21 : Norm := ⟨"城市房屋租赁行政主管部门", "与公安、税务、工商等部门建立信息共享制度，互通房屋租赁信息", .require⟩
theorem cases_60221131462e_21 : Cases norm_60221131462e_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　居民（社区）委员会应当协助城市房屋租赁行政主管部门和公安、税务、工商等部门做好出租房屋的管理工作。 -/
def norm_60221131462e_22 : Norm := ⟨"居民（社区）委员会", "协助城市房屋租赁行政主管部门和公安、税务、工商等部门做好出租房屋的管理工作", .require⟩
theorem cases_60221131462e_22 : Cases norm_60221131462e_22 .aligned .opposed := obligation _ _

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
-/
/- 原文节选　第五条　市和区人民政府应当按照国家有关规定，将城市排水设施的建设、改造、维护、运行资金，列入年度城市建设投资计划。 -/
def norm_e391dbe112de_5 : Norm := ⟨"市和区人民政府", "按照国家有关规定，将城市排水设施的建设、改造、维护、运行资金，列入年度城市建设投资计划", .require⟩
theorem cases_e391dbe112de_5 : Cases norm_e391dbe112de_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当组织有关部门，依据城市总体规划和国民经济发展计划编制城市排水规划，合理安排排水管网、排水泵站、污水处理厂等排水设施。 -/
def norm_e391dbe112de_9 : Norm := ⟨"市人民政府", "组织有关部门，依据城市总体规划和国民经济发展计划编制城市排水规划，合理安排排水管网、排水泵站、污水处理厂等排水设施", .require⟩
theorem cases_e391dbe112de_9 : Cases norm_e391dbe112de_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市城市建设管理部门应当委托具有计量认证资格的排水监测机构，定期对排水户排放污水的水质进行检测，并向社会公开检测结果。 -/
def norm_e391dbe112de_21 : Norm := ⟨"市城市建设管理部门", "委托具有计量认证资格的排水监测机构，定期对排水户排放污水的水质进行检测，并向社会公开检测结果", .require⟩
theorem cases_e391dbe112de_21 : Cases norm_e391dbe112de_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市和区城市建设管理部门应当设置并公开排水设施事故报告电话。 -/
def norm_e391dbe112de_28 : Norm := ⟨"市和区城市建设管理部门", "设置并公开排水设施事故报告电话", .require⟩
theorem cases_e391dbe112de_28 : Cases norm_e391dbe112de_28 .aligned .opposed := obligation _ _

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
-/
/- 原文节选　第四条　市人民政府应当加强对机动车停放工作的领导，保障资金投入，建立综合协调机制，推进和引导停车场建设，规范和完善停车收费，对静态交通秩序实行综合治理。 -/
def norm_2429ea763ce3_4 : Norm := ⟨"市人民政府", "加强对机动车停放工作的领导，保障资金投入，建立综合协调机制，推进和引导停车场建设，规范和完善停车收费，对静态交通秩序实行综合治理", .require⟩
theorem cases_2429ea763ce3_4 : Cases norm_2429ea763ce3_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　机动车停车行业组织应当依照章程，建立健全自律制度，认真履行社会责任，宣传贯彻法规、行业标准、管理规范，指导成员规范经营、诚信经营，提高停车服务质量。 -/
def norm_2429ea763ce3_6 : Norm := ⟨"机动车停车行业组织", "依照章程，建立健全自律制度，认真履行社会责任，宣传贯彻法规、行业标准、管理规范，指导成员规范经营、诚信经营，提高停车服务质量", .require⟩
theorem cases_2429ea763ce3_6 : Cases norm_2429ea763ce3_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当制定优惠政策，鼓励社会资本投资建设、经营停车场。 -/
def norm_2429ea763ce3_8 : Norm := ⟨"市人民政府", "制定优惠政策，鼓励社会资本投资建设、经营停车场", .require⟩
theorem cases_2429ea763ce3_8 : Cases norm_2429ea763ce3_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市建设主管部门应当会同市规划和国土、公安、交通等有关主管部门，依据土地利用总体规划、城市总体规划和城市综合交通体系规划，结合城市建设发展和城市道路交通发展的需要，统筹动态交通与静态交通，组织编制停车场专项规划。 -/
def norm_2429ea763ce3_9 : Norm := ⟨"市建设主管部门", "会同市规划和国土、公安、交通等有关主管部门，依据土地利用总体规划、城市总体规划和城市综合交通体系规划，结合城市建设发展和城市道路交通发展的需要，统筹动态交通与静态交通，组织编制停车场专项规划", .require⟩
theorem cases_2429ea763ce3_9 : Cases norm_2429ea763ce3_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市规划和国土主管部门应当根据各类建设项目的性质和机动车停放需求，以及城市机动车停放总体发展趋势，科学合理确定建筑物停车位配建标准，并根据城市发展和城市交通变化情况，对停车位配建标准适时进行调整。 -/
def norm_2429ea763ce3_10 : Norm := ⟨"市规划和国土主管部门", "根据各类建设项目的性质和机动车停放需求，以及城市机动车停放总体发展趋势，科学合理确定建筑物停车位配建标准，并根据城市发展和城市交通变化情况，对停车位配建标准适时进行调整", .require⟩
theorem cases_2429ea763ce3_10 : Cases norm_2429ea763ce3_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市公安机关交通管理部门应当会同市建设、价格等主管部门，将道路停车泊位的数量、设置地点、使用时间、停车种类、收费标准、监督电话等事项向社会公布。 -/
def norm_2429ea763ce3_28 : Norm := ⟨"市公安机关交通管理部门", "会同市建设、价格等主管部门，将道路停车泊位的数量、设置地点、使用时间、停车种类、收费标准、监督电话等事项向社会公布", .require⟩
theorem cases_2429ea763ce3_28 : Cases norm_2429ea763ce3_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　任何单位和个人不得擅自在道路和其他公共区域设置地桩、地锁或者其他障碍物，影响机动车停放和行人通行。 -/
def norm_2429ea763ce3_29 : Norm := ⟨"任何单位和个人", "擅自在道路和其他公共区域设置地桩、地锁或者其他障碍物，影响机动车停放和行人通行", .forbid⟩
theorem cases_2429ea763ce3_29 : Cases norm_2429ea763ce3_29 .opposed .aligned := prohibition _ _

/- 原文节选　第三十八条　任何单位和个人不得将废弃的机动车在城市道路、广场、公共停车场等场所停放。 -/
def norm_2429ea763ce3_38 : Norm := ⟨"任何单位和个人", "将废弃的机动车在城市道路、广场、公共停车场等场所停放", .forbid⟩
theorem cases_2429ea763ce3_38 : Cases norm_2429ea763ce3_38 .opposed .aligned := prohibition _ _

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
-/
/- 原文节选　第十条　市人民政府应当组织编制城市社区服务体系建设规划，加强城市社区服务体系建设，满足居民生活需求，提高居民生活品质。 -/
def norm_d4a0d6f40023_10 : Norm := ⟨"市人民政府", "组织编制城市社区服务体系建设规划，加强城市社区服务体系建设，满足居民生活需求，提高居民生活品质", .require⟩
theorem cases_d4a0d6f40023_10 : Cases norm_d4a0d6f40023_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当推进智慧社区建设，集约建设智慧社区综合信息平台，逐步将部署在不同层级、不同部门的各类城市社区信息系统与智慧社区综合信息平台联网对接或者向其迁移集成，提供一体化管理和服务。 -/
def norm_d4a0d6f40023_14 : Norm := ⟨"市人民政府", "推进智慧社区建设，集约建设智慧社区综合信息平台，逐步将部署在不同层级、不同部门的各类城市社区信息系统与智慧社区综合信息平台联网对接或者向其迁移集成，提供一体化管理和服务", .require⟩
theorem cases_d4a0d6f40023_14 : Cases norm_d4a0d6f40023_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　居民委员会应当宣传“与邻为善、以邻为伴”理念，召集和主持居民会议，依法完善居民公约，并报街道办事处备案。 -/
def norm_d4a0d6f40023_20 : Norm := ⟨"居民委员会", "宣传“与邻为善、以邻为伴”理念，召集和主持居民会议，依法完善居民公约，并报街道办事处备案", .require⟩
theorem cases_d4a0d6f40023_20 : Cases norm_d4a0d6f40023_20 .aligned .opposed := obligation _ _

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
-/
/- 原文节选　第七条　单位和个人应当依法履行植树或者其他绿化义务。 -/
def norm_a1efe5e31b9a_7 : Norm := ⟨"单位和个人", "依法履行植树或者其他绿化义务", .require⟩
theorem cases_a1efe5e31b9a_7 : Cases norm_a1efe5e31b9a_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市和县（市）自然资源主管部门应当会同同级城市绿化主管部门根据绿地系统规划，确定各类绿地范围的控制线（以下简称绿线），并向社会公布。 -/
def norm_a1efe5e31b9a_12 : Norm := ⟨"市和县（市）自然资源主管部门", "会同同级城市绿化主管部门根据绿地系统规划，确定各类绿地范围的控制线（以下简称绿线），并向社会公布", .require⟩
theorem cases_a1efe5e31b9a_12 : Cases norm_a1efe5e31b9a_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　任何单位和个人不得擅自在城市公园绿地内开设商业、服务摊点。 -/
def norm_a1efe5e31b9a_29 : Norm := ⟨"任何单位和个人", "擅自在城市公园绿地内开设商业、服务摊点", .forbid⟩
theorem cases_a1efe5e31b9a_29 : Cases norm_a1efe5e31b9a_29 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　任何单位和个人不得擅自占用绿地。 -/
def norm_a1efe5e31b9a_30 : Norm := ⟨"任何单位和个人", "擅自占用绿地", .forbid⟩
theorem cases_a1efe5e31b9a_30 : Cases norm_a1efe5e31b9a_30 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　任何单位和个人不得擅自移植、砍伐城市树木。 -/
def norm_a1efe5e31b9a_31 : Norm := ⟨"任何单位和个人", "擅自移植、砍伐城市树木", .forbid⟩
theorem cases_a1efe5e31b9a_31 : Cases norm_a1efe5e31b9a_31 .opposed .aligned := prohibition _ _

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
-/
/- 原文节选　第二十三条　市政设施行政主管部门应当采用招标投标等方式，确定城市道路工程建设、养护和维修单位。 -/
def norm_986a460e49dd_23 : Norm := ⟨"市政设施行政主管部门", "采用招标投标等方式，确定城市道路工程建设、养护和维修单位", .require⟩
theorem cases_986a460e49dd_23 : Cases norm_986a460e49dd_23 .aligned .opposed := obligation _ _

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
-/
/- 原文节选　第十一条　市人民政府应当定期开展对战略规划的评估。 -/
def norm_0126f2501054_11 : Norm := ⟨"市人民政府", "定期开展对战略规划的评估", .require⟩
theorem cases_0126f2501054_11 : Cases norm_0126f2501054_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当定期向市人民代表大会常务委员会报告战略规划实施情况。 -/
def norm_0126f2501054_13 : Norm := ⟨"市人民政府", "定期向市人民代表大会常务委员会报告战略规划实施情况", .require⟩
theorem cases_0126f2501054_13 : Cases norm_0126f2501054_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市规划国土主管部门应当结合涉及空间的规划的成果，及时更新并维护一张蓝图，定期向市人民政府汇报一张蓝图的编制及更新情况。 -/
def norm_0126f2501054_20 : Norm := ⟨"市规划国土主管部门", "结合涉及空间的规划的成果，及时更新并维护一张蓝图，定期向市人民政府汇报一张蓝图的编制及更新情况", .require⟩
theorem cases_0126f2501054_20 : Cases norm_0126f2501054_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　多规合一协调管理机构应当依托综合平台，建立由发展改革、规划国土、建设等主管部门牵头，以及其他相关部门协同配合的建设项目生成工作机制。 -/
def norm_0126f2501054_21 : Norm := ⟨"多规合一协调管理机构", "依托综合平台，建立由发展改革、规划国土、建设等主管部门牵头，以及其他相关部门协同配合的建设项目生成工作机制", .require⟩
theorem cases_0126f2501054_21 : Cases norm_0126f2501054_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　审批部门应当公布审批过程中的中介服务事项，实施清单管理，规范评估、评审等各项中介服务的业务流程、服务时限及收费标准，公布办事指南和符合条件的中介机构名录，建立中介机构市场监管机制。 -/
def norm_0126f2501054_28 : Norm := ⟨"审批部门", "公布审批过程中的中介服务事项，实施清单管理，规范评估、评审等各项中介服务的业务流程、服务时限及收费标准，公布办事指南和符合条件的中介机构名录，建立中介机构市场监管机制", .require⟩
theorem cases_0126f2501054_28 : Cases norm_0126f2501054_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　多规合一协调管理机构应当组织建立统一的建设项目审批信用监管制度，对建设项目参与者实行信用监管。 -/
def norm_0126f2501054_30 : Norm := ⟨"多规合一协调管理机构", "组织建立统一的建设项目审批信用监管制度，对建设项目参与者实行信用监管", .require⟩
theorem cases_0126f2501054_30 : Cases norm_0126f2501054_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　审批部门应当加强建设项目审批的事中事后监管，对审批事项的执行情况、建设项目参与者承诺事项的实施情况进行监督检查。 -/
def norm_0126f2501054_31 : Norm := ⟨"审批部门", "加强建设项目审批的事中事后监管，对审批事项的执行情况、建设项目参与者承诺事项的实施情况进行监督检查", .require⟩
theorem cases_0126f2501054_31 : Cases norm_0126f2501054_31 .aligned .opposed := obligation _ _

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
-/
/- 原文节选　第八条　企业事业单位和其他生产经营者应当履行防治大气污染的法定义务，依法如实向社会公开大气污染物排放信息，自觉接受监督，加强清洁生产管理，采取有效措施，防止、减少大气污染，对所造成的损害依法承担责任。 -/
def norm_98dd6e7f29af_8 : Norm := ⟨"企业事业单位和其他生产经营者", "履行防治大气污染的法定义务，依法如实向社会公开大气污染物排放信息，自觉接受监督，加强清洁生产管理，采取有效措施，防止、减少大气污染，对所造成的损害依法承担责任", .require⟩
theorem cases_98dd6e7f29af_8 : Cases norm_98dd6e7f29af_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市生态环境主管部门应当按照国家、省大气环境质量要求，划定大气环境质量功能区，报市人民政府批准后实施。 -/
def norm_98dd6e7f29af_11 : Norm := ⟨"市生态环境主管部门", "按照国家、省大气环境质量要求，划定大气环境质量功能区，报市人民政府批准后实施", .require⟩
theorem cases_98dd6e7f29af_11 : Cases norm_98dd6e7f29af_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当结合经济社会发展水平、环境质量状况、产业结构，逐步削减重点大气污染物排放总量。 -/
def norm_98dd6e7f29af_12 : Norm := ⟨"市人民政府", "结合经济社会发展水平、环境质量状况、产业结构，逐步削减重点大气污染物排放总量", .require⟩
theorem cases_98dd6e7f29af_12 : Cases norm_98dd6e7f29af_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市生态环境主管部门应当建立大气环境质量和大气污染源监测网络，组织开展大气环境质量和大气污染源监测，发布大气环境质量状况信息，每年向社会公布本市行政区域内重点排污单位名录。 -/
def norm_98dd6e7f29af_16 : Norm := ⟨"市生态环境主管部门", "建立大气环境质量和大气污染源监测网络，组织开展大气环境质量和大气污染源监测，发布大气环境质量状况信息，每年向社会公布本市行政区域内重点排污单位名录", .require⟩
theorem cases_98dd6e7f29af_16 : Cases norm_98dd6e7f29af_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市生态环境主管部门和其他负有大气环境保护监督管理职责的部门应当建立健全监督检查制度，及时查处违法行为。 -/
def norm_98dd6e7f29af_19 : Norm := ⟨"市生态环境主管部门和其他负有大气环境保护监督管理职责的部门", "建立健全监督检查制度，及时查处违法行为", .require⟩
theorem cases_98dd6e7f29af_19 : Cases norm_98dd6e7f29af_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当划定和公布高污染燃料禁燃区，并报省生态环境主管部门备案。 -/
def norm_98dd6e7f29af_22 : Norm := ⟨"市人民政府", "划定和公布高污染燃料禁燃区，并报省生态环境主管部门备案", .require⟩
theorem cases_98dd6e7f29af_22 : Cases norm_98dd6e7f29af_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当依据国土空间总体规划组织编制供热专项规划或者热电发展规划，鼓励大型热电联产项目和大型区域热源项目建设，推进热电联产和集中供热。 -/
def norm_98dd6e7f29af_23 : Norm := ⟨"市人民政府", "依据国土空间总体规划组织编制供热专项规划或者热电发展规划，鼓励大型热电联产项目和大型区域热源项目建设，推进热电联产和集中供热", .require⟩
theorem cases_98dd6e7f29af_23 : Cases norm_98dd6e7f29af_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当根据国家和省的有关规定，制定燃煤锅炉（设施）整治计划，限期淘汰、拆除燃煤小锅炉、分散燃煤锅炉和不能达标排放的其他燃煤设施。 -/
def norm_98dd6e7f29af_24 : Norm := ⟨"市人民政府", "根据国家和省的有关规定，制定燃煤锅炉（设施）整治计划，限期淘汰、拆除燃煤小锅炉、分散燃煤锅炉和不能达标排放的其他燃煤设施", .require⟩
theorem cases_98dd6e7f29af_24 : Cases norm_98dd6e7f29af_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府应当优先发展以地铁、公共汽车为主的公共交通，推广智能交通管理，鼓励公民使用非机动车和以清洁能源为动力的机动车。 -/
def norm_98dd6e7f29af_28 : Norm := ⟨"市人民政府", "优先发展以地铁、公共汽车为主的公共交通，推广智能交通管理，鼓励公民使用非机动车和以清洁能源为动力的机动车", .require⟩
theorem cases_98dd6e7f29af_28 : Cases norm_98dd6e7f29af_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　建设单位应当在招标文件和施工承包合同中明确施工单位防治扬尘污染的责任，将防治扬尘污染的费用列入工程造价。 -/
def norm_98dd6e7f29af_32 : Norm := ⟨"建设单位", "在招标文件和施工承包合同中明确施工单位防治扬尘污染的责任，将防治扬尘污染的费用列入工程造价", .require⟩
theorem cases_98dd6e7f29af_32 : Cases norm_98dd6e7f29af_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　地方各级人民政府应当科学精准加强秸秆、落叶等焚烧的组织、指导和管理。 -/
def norm_98dd6e7f29af_38 : Norm := ⟨"地方各级人民政府", "科学精准加强秸秆、落叶等焚烧的组织、指导和管理", .require⟩
theorem cases_98dd6e7f29af_38 : Cases norm_98dd6e7f29af_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　排放油烟污染物的餐饮服务业经营者应当按照规定安装油烟净化等污染防治设施并保持正常使用。 -/
def norm_98dd6e7f29af_39 : Norm := ⟨"排放油烟污染物的餐饮服务业经营者", "按照规定安装油烟净化等污染防治设施并保持正常使用", .require⟩
theorem cases_98dd6e7f29af_39 : Cases norm_98dd6e7f29af_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市生态环境主管部门应当按照市人民政府的统一要求，将大气突发环境事件风险评估纳入本市行政区域突发环境事件风险评估工作体系，适时分析可能发生的大气突发环境事件，提高区域环境风险防范能力。 -/
def norm_98dd6e7f29af_46 : Norm := ⟨"市生态环境主管部门", "按照市人民政府的统一要求，将大气突发环境事件风险评估纳入本市行政区域突发环境事件风险评估工作体系，适时分析可能发生的大气突发环境事件，提高区域环境风险防范能力", .require⟩
theorem cases_98dd6e7f29af_46 : Cases norm_98dd6e7f29af_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市人民政府应当根据省人民政府的有关规定，积极推进大气污染联防联控协调机制，定期协商区域内大气污染防治重大事项，强化区域内合作，建立环境质量信息公开制度和区域内环境质量信息共享机制。 -/
def norm_98dd6e7f29af_47 : Norm := ⟨"市人民政府", "根据省人民政府的有关规定，积极推进大气污染联防联控协调机制，定期协商区域内大气污染防治重大事项，强化区域内合作，建立环境质量信息公开制度和区域内环境质量信息共享机制", .require⟩
theorem cases_98dd6e7f29af_47 : Cases norm_98dd6e7f29af_47 .aligned .opposed := obligation _ _

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
-/
/- 原文节选　第五条　市人民政府应当加强对学前教育工作的领导，统筹协调学前教育发展的重大事项，合理配置教育资源，均衡城乡之间、区域之间学前教育的发展，推进学前教育标准化建设，保障学前教育事业的发展。 -/
def norm_7cc8d1f1f843_5 : Norm := ⟨"市人民政府", "加强对学前教育工作的领导，统筹协调学前教育发展的重大事项，合理配置教育资源，均衡城乡之间、区域之间学前教育的发展，推进学前教育标准化建设，保障学前教育事业的发展", .require⟩
theorem cases_7cc8d1f1f843_5 : Cases norm_7cc8d1f1f843_5 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　幼儿园教职工应当遵守法律、法规和职业道德规范，尊重、爱护学龄前儿童。 -/
def norm_7cc8d1f1f843_15 : Norm := ⟨"幼儿园教职工", "遵守法律、法规和职业道德规范，尊重、爱护学龄前儿童", .require⟩
theorem cases_7cc8d1f1f843_15 : Cases norm_7cc8d1f1f843_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　幼儿园教职工应当经具备资质的医疗卫生机构的健康检查，取得健康合格证后，方可上岗。 -/
def norm_7cc8d1f1f843_21 : Norm := ⟨"幼儿园教职工", "经具备资质的医疗卫生机构的健康检查，取得健康合格证后，方可上岗", .require⟩
theorem cases_7cc8d1f1f843_21 : Cases norm_7cc8d1f1f843_21 .aligned .opposed := obligation _ _

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
-/
/- 原文节选　第十八条　生产经营单位应当建立健全全员安全生产责任制，明确主要负责人、分管负责人、职能部门负责人、生产车间（区队）负责人、生产班组负责人、岗位从业人员等全体从业人员的责任范围和考核标准，对全员安全生产责任制落实情况开展监督、考核、奖惩，保证全员安全生产责任制的落实。 -/
def norm_0d54bd2d8dd6_18 : Norm := ⟨"生产经营单位", "建立健全全员安全生产责任制，明确主要负责人、分管负责人、职能部门负责人、生产车间（区队）负责人、生产班组负责人、岗位从业人员等全体从业人员的责任范围和考核标准，对全员安全生产责任制落实情况开展监督、考核、奖惩，保证全员安全生产责任制的落实", .require⟩
theorem cases_0d54bd2d8dd6_18 : Cases norm_0d54bd2d8dd6_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　生产经营单位应当建立安全风险分级管控制度，按照安全风险分级采取相应的管控措施。 -/
def norm_0d54bd2d8dd6_22 : Norm := ⟨"生产经营单位", "建立安全风险分级管控制度，按照安全风险分级采取相应的管控措施", .require⟩
theorem cases_0d54bd2d8dd6_22 : Cases norm_0d54bd2d8dd6_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　生产经营单位必须依法参加工伤保险，为从业人员缴纳保险费。 -/
def norm_0d54bd2d8dd6_24 : Norm := ⟨"生产经营单位", "依法参加工伤保险，为从业人员缴纳保险费", .require⟩
theorem cases_0d54bd2d8dd6_24 : Cases norm_0d54bd2d8dd6_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　负有安全生产监督管理职责的部门应当建立健全重大事故隐患治理督办制度，督促生产经营单位消除重大事故隐患。 -/
def norm_0d54bd2d8dd6_34 : Norm := ⟨"负有安全生产监督管理职责的部门", "建立健全重大事故隐患治理督办制度，督促生产经营单位消除重大事故隐患", .require⟩
theorem cases_0d54bd2d8dd6_34 : Cases norm_0d54bd2d8dd6_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　生产经营单位应当制定本单位生产安全事故应急救援预案，与所在地市或者区、县（市）人民政府组织制定的生产安全事故应急救援预案相衔接，并依法定期开展演练。 -/
def norm_0d54bd2d8dd6_43 : Norm := ⟨"生产经营单位", "制定本单位生产安全事故应急救援预案，与所在地市或者区、县（市）人民政府组织制定的生产安全事故应急救援预案相衔接，并依法定期开展演练", .require⟩
theorem cases_0d54bd2d8dd6_43 : Cases norm_0d54bd2d8dd6_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　任何单位和个人不得阻挠和干涉对事故的依法调查处理。 -/
def norm_0d54bd2d8dd6_47 : Norm := ⟨"任何单位和个人", "阻挠和干涉对事故的依法调查处理", .forbid⟩
theorem cases_0d54bd2d8dd6_47 : Cases norm_0d54bd2d8dd6_47 .opposed .aligned := prohibition _ _

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
-/
/- 原文节选　第二十三条　居家养老服务机构应当根据市人民政府制定的居家养老服务规范制定具体的服务细则，明确服务项目、服务内容以及收费标准等，并在机构显著位置进行公示，接受社会公众的监督。 -/
def norm_cc39fc899056_23 : Norm := ⟨"居家养老服务机构", "根据市人民政府制定的居家养老服务规范制定具体的服务细则，明确服务项目、服务内容以及收费标准等，并在机构显著位置进行公示，接受社会公众的监督", .require⟩
theorem cases_cc39fc899056_23 : Cases norm_cc39fc899056_23 .aligned .opposed := obligation _ _

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
-/
/- 原文节选　第六条　市工业热力主管部门应当会同市发展改革主管部门依据城市总体规划，编制工业热力专项规划，报市人民政府批准后实施。 -/
def norm_e37fe7aefd50_6 : Norm := ⟨"市工业热力主管部门", "会同市发展改革主管部门依据城市总体规划，编制工业热力专项规划，报市人民政府批准后实施", .require⟩
theorem cases_e37fe7aefd50_6 : Cases norm_e37fe7aefd50_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　工业热力设施管理单位应当建立工业热力设施管理档案。 -/
def norm_e37fe7aefd50_12 : Norm := ⟨"工业热力设施管理单位", "建立工业热力设施管理档案", .require⟩
theorem cases_e37fe7aefd50_12 : Cases norm_e37fe7aefd50_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　工业热力经营单位应当依法申领营业执照，并取得市工业热力管理机构核发的工业供热许可证后，方可从事供热经营。 -/
def norm_e37fe7aefd50_15 : Norm := ⟨"工业热力经营单位", "依法申领营业执照，并取得市工业热力管理机构核发的工业供热许可证后，方可从事供热经营", .require⟩
theorem cases_e37fe7aefd50_15 : Cases norm_e37fe7aefd50_15 .aligned .opposed := obligation _ _

/- 《沈阳市市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6
-/
/- 原文节选　第十条　建设单位应当建立市政工程信息现场公示制度，在开工前对市政工程建设各阶段的主要信息进行现场公示，公开社会监督方式，接受社会公众对市政工程质量的监督。 -/
def norm_62c7126ac2c4_10 : Norm := ⟨"建设单位", "建立市政工程信息现场公示制度，在开工前对市政工程建设各阶段的主要信息进行现场公示，公开社会监督方式，接受社会公众对市政工程质量的监督", .require⟩
theorem cases_62c7126ac2c4_10 : Cases norm_62c7126ac2c4_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　建设单位应当委托具有相应资质的检测单位开展市政工程质量检测活动。 -/
def norm_62c7126ac2c4_11 : Norm := ⟨"建设单位", "委托具有相应资质的检测单位开展市政工程质量检测活动", .require⟩
theorem cases_62c7126ac2c4_11 : Cases norm_62c7126ac2c4_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　建设单位应当将施工图设计文件（含勘察文件）报送施工图审查机构审查。 -/
def norm_62c7126ac2c4_12 : Norm := ⟨"建设单位", "将施工图设计文件（含勘察文件）报送施工图审查机构审查", .require⟩
theorem cases_62c7126ac2c4_12 : Cases norm_62c7126ac2c4_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　工程质量检测单位应当按照相关技术标准编制现场取样检测方案，并实施检测，对其出具的检测数据和检测报告的真实性和准确性负责。 -/
def norm_62c7126ac2c4_16 : Norm := ⟨"工程质量检测单位", "按照相关技术标准编制现场取样检测方案，并实施检测，对其出具的检测数据和检测报告的真实性和准确性负责", .require⟩
theorem cases_62c7126ac2c4_16 : Cases norm_62c7126ac2c4_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　建设单位应当在竣工验收七个工作日前将验收的时间、地点以及验收组名单书面通知负责监督该市政工程的工程质量监督机构。 -/
def norm_62c7126ac2c4_20 : Norm := ⟨"建设单位", "在竣工验收七个工作日前将验收的时间、地点以及验收组名单书面通知负责监督该市政工程的工程质量监督机构", .require⟩
theorem cases_62c7126ac2c4_20 : Cases norm_62c7126ac2c4_20 .aligned .opposed := obligation _ _

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
-/
/- 原文节选　第五条　建筑市场相关行业协会应当依法建立健全行业自律和业务活动的规章制度，发挥在建筑市场诚信体系建设、建筑行业法律法规政策宣传以及从业人员业务培训工作中的作用，督促会员依法从事建筑市场活动，引导行业健康发展。 -/
def norm_8c80b917b285_5 : Norm := ⟨"建筑市场相关行业协会", "依法建立健全行业自律和业务活动的规章制度，发挥在建筑市场诚信体系建设、建筑行业法律法规政策宣传以及从业人员业务培训工作中的作用，督促会员依法从事建筑市场活动，引导行业健康发展", .require⟩
theorem cases_8c80b917b285_5 : Cases norm_8c80b917b285_5 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　建筑工程的发包单位和承包单位应当依法订立书面承包合同，明确双方的权利和义务。 -/
def norm_8c80b917b285_13 : Norm := ⟨"建筑工程的发包单位和承包单位", "依法订立书面承包合同，明确双方的权利和义务", .require⟩
theorem cases_8c80b917b285_13 : Cases norm_8c80b917b285_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　建设单位应当依法向施工单位提供工程款支付担保。 -/
def norm_8c80b917b285_15 : Norm := ⟨"建设单位", "依法向施工单位提供工程款支付担保", .require⟩
theorem cases_8c80b917b285_15 : Cases norm_8c80b917b285_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　建设单位应当按照合同约定及时拨付工程款，并将人工费用及时足额拨付至农民工工资专用账户，加强对施工总承包单位按时足额支付农民工工资的监督。 -/
def norm_8c80b917b285_16 : Norm := ⟨"建设单位", "按照合同约定及时拨付工程款，并将人工费用及时足额拨付至农民工工资专用账户，加强对施工总承包单位按时足额支付农民工工资的监督", .require⟩
theorem cases_8c80b917b285_16 : Cases norm_8c80b917b285_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　施工单位以及监理单位应当组建施工现场项目管理机构，按照有关规定配备与建筑工程规模和复杂程度相适应的管理人员。 -/
def norm_8c80b917b285_21 : Norm := ⟨"施工单位以及监理单位", "组建施工现场项目管理机构，按照有关规定配备与建筑工程规模和复杂程度相适应的管理人员", .require⟩
theorem cases_8c80b917b285_21 : Cases norm_8c80b917b285_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　建筑工程中介服务机构应当按照合同约定办理受托事务，确保提供的信息、数据、结论，出具的证明、报告或者其他文件真实、准确、可靠。 -/
def norm_8c80b917b285_23 : Norm := ⟨"建筑工程中介服务机构", "按照合同约定办理受托事务，确保提供的信息、数据、结论，出具的证明、报告或者其他文件真实、准确、可靠", .require⟩
theorem cases_8c80b917b285_23 : Cases norm_8c80b917b285_23 .aligned .opposed := obligation _ _

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
-/
/- 原文节选　第八条　志愿服务行业组织应当加强行业指导，促进行业自律，反映行业诉求，推动行业交流，维护成员合法权益，促进志愿服务事业发展。 -/
def norm_f4a13763b3db_8 : Norm := ⟨"志愿服务行业组织", "加强行业指导，促进行业自律，反映行业诉求，推动行业交流，维护成员合法权益，促进志愿服务事业发展", .require⟩
theorem cases_f4a13763b3db_8 : Cases norm_f4a13763b3db_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市民政部门应当加强对志愿服务信息系统的管理，会同市精神文明建设指导机构等部门建立健全统一的志愿服务数字化系统，整合志愿服务相关信息和数据资源，实现全市志愿服务数据统一采集、统一管理和互联互通，并提供注册登记、信息查询、项目发布、供需对接、服务记录、数据管理等服务。 -/
def norm_f4a13763b3db_24 : Norm := ⟨"市民政部门", "加强对志愿服务信息系统的管理，会同市精神文明建设指导机构等部门建立健全统一的志愿服务数字化系统，整合志愿服务相关信息和数据资源，实现全市志愿服务数据统一采集、统一管理和互联互通，并提供注册登记、信息查询、项目发布、供需对接、服务记录、数据管理等服务", .require⟩
theorem cases_f4a13763b3db_24 : Cases norm_f4a13763b3db_24 .aligned .opposed := obligation _ _

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
-/
/- 原文节选　第八条　市人民政府应当定期对市级政务部门和区、县（市）人民政府开展政务数据资源共享开放工作进行评估，评估结果和改进意见向社会公布。 -/
def norm_b0fc2a046ba2_8 : Norm := ⟨"市人民政府", "定期对市级政务部门和区、县（市）人民政府开展政务数据资源共享开放工作进行评估，评估结果和改进意见向社会公布", .require⟩
theorem cases_b0fc2a046ba2_8 : Cases norm_b0fc2a046ba2_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　政务部门应当将分散的、独立的政务信息系统整合成为互联互通、业务协同、信息共享的统一系统，对以部门内设机构名义存在的独立的政务信息系统予以整合。 -/
def norm_b0fc2a046ba2_15 : Norm := ⟨"政务部门", "将分散的、独立的政务信息系统整合成为互联互通、业务协同、信息共享的统一系统，对以部门内设机构名义存在的独立的政务信息系统予以整合", .require⟩
theorem cases_b0fc2a046ba2_15 : Cases norm_b0fc2a046ba2_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　政务部门应当建立本部门政务数据资源安全管理制度，明确安全管理负责人，制定政务数据资源安全应急预案，并定期开展安全测评、风险评估和应急演练，采取安全保护技术措施，防止政务数据资源丢失、毁损、泄露和篡改。 -/
def norm_b0fc2a046ba2_31 : Norm := ⟨"政务部门", "建立本部门政务数据资源安全管理制度，明确安全管理负责人，制定政务数据资源安全应急预案，并定期开展安全测评、风险评估和应急演练，采取安全保护技术措施，防止政务数据资源丢失、毁损、泄露和篡改", .require⟩
theorem cases_b0fc2a046ba2_31 : Cases norm_b0fc2a046ba2_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　政务部门应当建立政务数据资源共享、开放安全预警机制，对涉密数据和敏感数据泄漏等异常情况进行监测和预警。 -/
def norm_b0fc2a046ba2_32 : Norm := ⟨"政务部门", "建立政务数据资源共享、开放安全预警机制，对涉密数据和敏感数据泄漏等异常情况进行监测和预警", .require⟩
theorem cases_b0fc2a046ba2_32 : Cases norm_b0fc2a046ba2_32 .aligned .opposed := obligation _ _

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
-/
/- 原文节选　第十四条　市有关主管部门应当按照国家有关规定，探索建立公共数据、企业数据、个人数据的分类分级确权授权制度，推动建立数据资源持有权、数据加工使用权、数据产品经营权等分置的产权运行机制，保障数据生产、流通、使用过程中各参与方的合法权益。 -/
def norm_290cf068bc0e_14 : Norm := ⟨"市有关主管部门", "按照国家有关规定，探索建立公共数据、企业数据、个人数据的分类分级确权授权制度，推动建立数据资源持有权、数据加工使用权、数据产品经营权等分置的产权运行机制，保障数据生产、流通、使用过程中各参与方的合法权益", .require⟩
theorem cases_290cf068bc0e_14 : Cases norm_290cf068bc0e_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当推进产学研合作，完善科技创新体系，以数字技术创新推动产业创新，加快科技成果转化，促进数字经济发展。 -/
def norm_290cf068bc0e_29 : Norm := ⟨"市人民政府", "推进产学研合作，完善科技创新体系，以数字技术创新推动产业创新，加快科技成果转化，促进数字经济发展", .require⟩
theorem cases_290cf068bc0e_29 : Cases norm_290cf068bc0e_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市人民政府应当推进数字政府建设，完善管运分离管理体制，优化一网通办政务服务、一网统管市域治理、一网协同政府运行，提高数字政府服务效能，助推数字经济发展。 -/
def norm_290cf068bc0e_34 : Norm := ⟨"市人民政府", "推进数字政府建设，完善管运分离管理体制，优化一网通办政务服务、一网统管市域治理、一网协同政府运行，提高数字政府服务效能，助推数字经济发展", .require⟩
theorem cases_290cf068bc0e_34 : Cases norm_290cf068bc0e_34 .aligned .opposed := obligation _ _

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
-/
/- 原文节选　第七条　公民应当自觉践行社会主义核心价值观，遵守社会公德、职业道德、家庭美德，不断提升道德素质和文明素养。 -/
def norm_4d4d502c67ce_7 : Norm := ⟨"公民", "自觉践行社会主义核心价值观，遵守社会公德、职业道德、家庭美德，不断提升道德素质和文明素养", .require⟩
theorem cases_4d4d502c67ce_7 : Cases norm_4d4d502c67ce_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市精神文明建设工作机构应当定期组织市和区、县（市）公安、城管、民政、卫生健康、房产等主管部门开展不文明行为治理活动，及时发现、制止、纠正和查处不文明行为。 -/
def norm_4d4d502c67ce_21 : Norm := ⟨"市精神文明建设工作机构", "定期组织市和区、县（市）公安、城管、民政、卫生健康、房产等主管部门开展不文明行为治理活动，及时发现、制止、纠正和查处不文明行为", .require⟩
theorem cases_4d4d502c67ce_21 : Cases norm_4d4d502c67ce_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市精神文明建设工作机构应当会同有关主管部门建立文明行为记录制度和不文明行为信息共享机制。 -/
def norm_4d4d502c67ce_33 : Norm := ⟨"市精神文明建设工作机构", "会同有关主管部门建立文明行为记录制度和不文明行为信息共享机制", .require⟩
theorem cases_4d4d502c67ce_33 : Cases norm_4d4d502c67ce_33 .aligned .opposed := obligation _ _

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
-/
/- 原文节选　第十一条　档案工作人员应当具备专业知识，并接受档案管理岗位培训。 -/
def norm_f70145dd7620_11 : Norm := ⟨"档案工作人员", "具备专业知识，并接受档案管理岗位培训", .require⟩
theorem cases_f70145dd7620_11 : Cases norm_f70145dd7620_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上档案行政管理部门应当按照分工对本行政区域内各单位的档案工作实行目标管理，确定其管理等级。 -/
def norm_f70145dd7620_12 : Norm := ⟨"县级以上档案行政管理部门", "按照分工对本行政区域内各单位的档案工作实行目标管理，确定其管理等级", .require⟩
theorem cases_f70145dd7620_12 : Cases norm_f70145dd7620_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　档案馆和其他档案机构应当按照国家规定，对保管期限已满的档案进行鉴定和处理。 -/
def norm_f70145dd7620_18 : Norm := ⟨"档案馆和其他档案机构", "按照国家规定，对保管期限已满的档案进行鉴定和处理", .require⟩
theorem cases_f70145dd7620_18 : Cases norm_f70145dd7620_18 .aligned .opposed := obligation _ _

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
-/
/- 原文节选　第六条　市供热用热主管部门应当会同市规划主管部门、建设主管部门按照城乡总体规划编制供热专项规划，报市人民政府批准后实施。 -/
def norm_8bc4ec1029c8_6 : Norm := ⟨"市供热用热主管部门", "会同市规划主管部门、建设主管部门按照城乡总体规划编制供热专项规划，报市人民政府批准后实施", .require⟩
theorem cases_8bc4ec1029c8_6 : Cases norm_8bc4ec1029c8_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　供热管理机构应当建立健全供热工程档案管理制度。 -/
def norm_8bc4ec1029c8_13 : Norm := ⟨"供热管理机构", "建立健全供热工程档案管理制度", .require⟩
theorem cases_8bc4ec1029c8_13 : Cases norm_8bc4ec1029c8_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　供热单位应当加强供热设施节能减排管理，实施系统节能改造，降低污染物排放和能源消耗。 -/
def norm_8bc4ec1029c8_19 : Norm := ⟨"供热单位", "加强供热设施节能减排管理，实施系统节能改造，降低污染物排放和能源消耗", .require⟩
theorem cases_8bc4ec1029c8_19 : Cases norm_8bc4ec1029c8_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　供热单位应当制定事故抢修和应急处理预案。 -/
def norm_8bc4ec1029c8_28 : Norm := ⟨"供热单位", "制定事故抢修和应急处理预案", .require⟩
theorem cases_8bc4ec1029c8_28 : Cases norm_8bc4ec1029c8_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　供热单位应当按照国家供热技术标准提前做好供热准备，完成供热系统的检修和调试工作。 -/
def norm_8bc4ec1029c8_29 : Norm := ⟨"供热单位", "按照国家供热技术标准提前做好供热准备，完成供热系统的检修和调试工作", .require⟩
theorem cases_8bc4ec1029c8_29 : Cases norm_8bc4ec1029c8_29 .aligned .opposed := obligation _ _

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
-/
/- 原文节选　第十一条　建设单位应当在房屋施工、销售现场的显著位置将建筑的屋面隔热保温、墙体隔热保温、外门窗、暖通、电气节能和其他节能措施及其保护要求、节能工程质量保修期等民用建筑节能信息予以公示。 -/
def norm_55810b30d087_11 : Norm := ⟨"建设单位", "在房屋施工、销售现场的显著位置将建筑的屋面隔热保温、墙体隔热保温、外门窗、暖通、电气节能和其他节能措施及其保护要求、节能工程质量保修期等民用建筑节能信息予以公示", .require⟩
theorem cases_55810b30d087_11 : Cases norm_55810b30d087_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　设计单位应当按照国家和地方民用建筑节能标准进行设计，根据建筑形体、围护结构对民用建筑节能的影响，合理确定冷源、热源的形式和设备性能，选用成熟、可靠、先进、适用的节能技术、材料和产品。 -/
def norm_55810b30d087_12 : Norm := ⟨"设计单位", "按照国家和地方民用建筑节能标准进行设计，根据建筑形体、围护结构对民用建筑节能的影响，合理确定冷源、热源的形式和设备性能，选用成熟、可靠、先进、适用的节能技术、材料和产品", .require⟩
theorem cases_55810b30d087_12 : Cases norm_55810b30d087_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市节能行政主管部门应当会同市建设行政主管部门加强对采用空调采暖、制冷的公共建筑节能的监管，确定本市公共建筑重点用电单位及其年度用电限额。 -/
def norm_55810b30d087_28 : Norm := ⟨"市节能行政主管部门", "会同市建设行政主管部门加强对采用空调采暖、制冷的公共建筑节能的监管，确定本市公共建筑重点用电单位及其年度用电限额", .require⟩
theorem cases_55810b30d087_28 : Cases norm_55810b30d087_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　供热单位应当采用先进、节能的供热方式和系统装置，推进实施计量管理和按热计量收费。 -/
def norm_55810b30d087_31 : Norm := ⟨"供热单位", "采用先进、节能的供热方式和系统装置，推进实施计量管理和按热计量收费", .require⟩
theorem cases_55810b30d087_31 : Cases norm_55810b30d087_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　民用建筑用能系统运行单位应当加强对作业人员和管理人员的节能教育和岗位培训。 -/
def norm_55810b30d087_32 : Norm := ⟨"民用建筑用能系统运行单位", "加强对作业人员和管理人员的节能教育和岗位培训", .require⟩
theorem cases_55810b30d087_32 : Cases norm_55810b30d087_32 .aligned .opposed := obligation _ _

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
-/
/- 原文节选　第二十条　水务主管部门应当加强河道、水库、堤防、闸坝等重点防洪设施的巡查和洪水监测预警，及时组织疏浚河道沟渠，加固病险水库、堤坝。 -/
def norm_2fdd046dfc54_20 : Norm := ⟨"水务主管部门", "加强河道、水库、堤防、闸坝等重点防洪设施的巡查和洪水监测预警，及时组织疏浚河道沟渠，加固病险水库、堤坝", .require⟩
theorem cases_2fdd046dfc54_20 : Cases norm_2fdd046dfc54_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　旅游景区主管部门应当督促旅游景区多渠道传播预报预警信息，建立和完善气象灾害突发事件应对机制，增强气象灾害预警、防范、救援能力。 -/
def norm_2fdd046dfc54_22 : Norm := ⟨"旅游景区主管部门", "督促旅游景区多渠道传播预报预警信息，建立和完善气象灾害突发事件应对机制，增强气象灾害预警、防范、救援能力", .require⟩
theorem cases_2fdd046dfc54_22 : Cases norm_2fdd046dfc54_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　城市管理行政执法主管部门应当定期对户外广告牌、行道树和公园内树木进行日常检查，发现安全隐患及时处理，避免大风灾害造成的危害。 -/
def norm_2fdd046dfc54_24 : Norm := ⟨"城市管理行政执法主管部门", "定期对户外广告牌、行道树和公园内树木进行日常检查，发现安全隐患及时处理，避免大风灾害造成的危害", .require⟩
theorem cases_2fdd046dfc54_24 : Cases norm_2fdd046dfc54_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　学校应当把气象灾害防御知识纳入有关课程和课外教育内容，培养和提高学生的气象灾害防范意识和自救互救能力。 -/
def norm_2fdd046dfc54_37 : Norm := ⟨"学校", "把气象灾害防御知识纳入有关课程和课外教育内容，培养和提高学生的气象灾害防范意识和自救互救能力", .require⟩
theorem cases_2fdd046dfc54_37 : Cases norm_2fdd046dfc54_37 .aligned .opposed := obligation _ _

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
-/
/- 原文节选　第十一条　市生态环境主管部门应当会同市水务、农业农村等有关主管部门拟定本市水功能区划，报市人民政府批准，并报省生态环境主管部门和水行政主管部门备案。 -/
def norm_f52b376657da_11 : Norm := ⟨"市生态环境主管部门", "会同市水务、农业农村等有关主管部门拟定本市水功能区划，报市人民政府批准，并报省生态环境主管部门和水行政主管部门备案", .require⟩
theorem cases_f52b376657da_11 : Cases norm_f52b376657da_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市生态环境主管部门应当会同市发展改革、自然资源、水务、农业农村等有关主管部门和区、县（市）人民政府，依据国家、省水生态环境保护规划，编制本市水生态环境保护规划，报市人民政府批准后执行。 -/
def norm_f52b376657da_12 : Norm := ⟨"市生态环境主管部门", "会同市发展改革、自然资源、水务、农业农村等有关主管部门和区、县（市）人民政府，依据国家、省水生态环境保护规划，编制本市水生态环境保护规划，报市人民政府批准后执行", .require⟩
theorem cases_f52b376657da_12 : Cases norm_f52b376657da_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　重点排污单位应当安装水污染物排放自动监测设备，与市生态环境主管部门的监控设备联网，保证监测设备正常运行，并保存原始监测记录。 -/
def norm_f52b376657da_18 : Norm := ⟨"重点排污单位", "安装水污染物排放自动监测设备，与市生态环境主管部门的监控设备联网，保证监测设备正常运行，并保存原始监测记录", .require⟩
theorem cases_f52b376657da_18 : Cases norm_f52b376657da_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市水务主管部门应当科学规划全市地下水源井布局，合理确定保留水源井数量，结合调整供水结构和压采地下水，逐步关闭水质较差、布局不合理的水源井，改善供水水质，提高供水安全。 -/
def norm_f52b376657da_22 : Norm := ⟨"市水务主管部门", "科学规划全市地下水源井布局，合理确定保留水源井数量，结合调整供水结构和压采地下水，逐步关闭水质较差、布局不合理的水源井，改善供水水质，提高供水安全", .require⟩
theorem cases_f52b376657da_22 : Cases norm_f52b376657da_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市水务主管部门应当会同市人民政府有关主管部门，根据用水规模、水质要求、技术经济条件等因素，确定本市各行业的再生水使用指标，报市人民政府批准后施行。 -/
def norm_f52b376657da_32 : Norm := ⟨"市水务主管部门", "会同市人民政府有关主管部门，根据用水规模、水质要求、技术经济条件等因素，确定本市各行业的再生水使用指标，报市人民政府批准后施行", .require⟩
theorem cases_f52b376657da_32 : Cases norm_f52b376657da_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市生态环境主管部门应当建立健全监测制度，建立环境监控预警体系。 -/
def norm_f52b376657da_43 : Norm := ⟨"市生态环境主管部门", "建立健全监测制度，建立环境监控预警体系", .require⟩
theorem cases_f52b376657da_43 : Cases norm_f52b376657da_43 .aligned .opposed := obligation _ _

/- 《沈阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1
-/
/- 原文节选　第九条　市人民政府应当积极推进海绵城市建设管理智慧监管系统建设，提升海绵城市建设管理信息化水平。 -/
def norm_a94f6905ce35_9 : Norm := ⟨"市人民政府", "积极推进海绵城市建设管理智慧监管系统建设，提升海绵城市建设管理信息化水平", .require⟩
theorem cases_a94f6905ce35_9 : Cases norm_a94f6905ce35_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市和县（市）自然资源主管部门应当会同同级建设、水务、绿化等主管部门依法编制海绵城市专项规划。 -/
def norm_a94f6905ce35_10 : Norm := ⟨"市和县（市）自然资源主管部门", "会同同级建设、水务、绿化等主管部门依法编制海绵城市专项规划", .require⟩
theorem cases_a94f6905ce35_10 : Cases norm_a94f6905ce35_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　建设单位应当在建设项目的规划设计方案、可行性研究报告（实施方案）、初步设计、施工图设计文件中编制海绵城市专篇，落实海绵城市建设和技术标准。 -/
def norm_a94f6905ce35_16 : Norm := ⟨"建设单位", "在建设项目的规划设计方案、可行性研究报告（实施方案）、初步设计、施工图设计文件中编制海绵城市专篇，落实海绵城市建设和技术标准", .require⟩
theorem cases_a94f6905ce35_16 : Cases norm_a94f6905ce35_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　施工图审查机构应当对施工图设计文件中的海绵城市专篇依法进行审查。 -/
def norm_a94f6905ce35_17 : Norm := ⟨"施工图审查机构", "对施工图设计文件中的海绵城市专篇依法进行审查", .require⟩
theorem cases_a94f6905ce35_17 : Cases norm_a94f6905ce35_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　任何单位和个人不得擅自挖掘、拆除、改动、占用或者损毁海绵城市设施及其配套监测设备。 -/
def norm_a94f6905ce35_22 : Norm := ⟨"任何单位和个人", "擅自挖掘、拆除、改动、占用或者损毁海绵城市设施及其配套监测设备", .forbid⟩
theorem cases_a94f6905ce35_22 : Cases norm_a94f6905ce35_22 .opposed .aligned := prohibition _ _

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
-/
/- 原文节选　第七条　市人民政府应当设立湿地保护专家委员会。 -/
def norm_72b2a6ac4a80_7 : Norm := ⟨"市人民政府", "设立湿地保护专家委员会", .require⟩
theorem cases_72b2a6ac4a80_7 : Cases norm_72b2a6ac4a80_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当依法建立湿地生态保护补偿制度。 -/
def norm_72b2a6ac4a80_14 : Norm := ⟨"市人民政府", "依法建立湿地生态保护补偿制度", .require⟩
theorem cases_72b2a6ac4a80_14 : Cases norm_72b2a6ac4a80_14 .aligned .opposed := obligation _ _

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
-/
/- 原文节选　第十六条　燃气经营者应当建立、健全燃气质量检测制度，向燃气用户持续、稳定、安全供应符合国家质量标准的燃气，指导燃气用户安全用气、节约用气，并对燃气设施定期进行安全检查。 -/
def norm_0c4013472330_16 : Norm := ⟨"燃气经营者", "建立、健全燃气质量检测制度，向燃气用户持续、稳定、安全供应符合国家质量标准的燃气，指导燃气用户安全用气、节约用气，并对燃气设施定期进行安全检查", .require⟩
theorem cases_0c4013472330_16 : Cases norm_0c4013472330_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　管道燃气经营者应当对供应范围内的市政燃气设施、建筑区划内业主专有部分以外的燃气设施承担巡查、维护、运行、抢修和更新改造的责任。 -/
def norm_0c4013472330_18 : Norm := ⟨"管道燃气经营者", "对供应范围内的市政燃气设施、建筑区划内业主专有部分以外的燃气设施承担巡查、维护、运行、抢修和更新改造的责任", .require⟩
theorem cases_0c4013472330_18 : Cases norm_0c4013472330_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　管道燃气经营者应当为燃气用户安装符合国家标准的燃气计量装置，并按照符合国家价格政策的气价和燃气计量装置显示的数量结算收费。 -/
def norm_0c4013472330_19 : Norm := ⟨"管道燃气经营者", "为燃气用户安装符合国家标准的燃气计量装置，并按照符合国家价格政策的气价和燃气计量装置显示的数量结算收费", .require⟩
theorem cases_0c4013472330_19 : Cases norm_0c4013472330_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　瓶装燃气经营者应当向燃气用户提供符合安全技术规范要求的气瓶，对燃气用户进行气瓶安全使用指导，建立充装前后的检查、记录制度，并按照特种设备相关管理规定办理气瓶使用登记、申报定期检验。 -/
def norm_0c4013472330_20 : Norm := ⟨"瓶装燃气经营者", "向燃气用户提供符合安全技术规范要求的气瓶，对燃气用户进行气瓶安全使用指导，建立充装前后的检查、记录制度，并按照特种设备相关管理规定办理气瓶使用登记、申报定期检验", .require⟩
theorem cases_0c4013472330_20 : Cases norm_0c4013472330_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　燃气经营者应当与燃气用户签订供用气合同，建立用户档案和台账，指导用户安全使用燃气。 -/
def norm_0c4013472330_27 : Norm := ⟨"燃气经营者", "与燃气用户签订供用气合同，建立用户档案和台账，指导用户安全使用燃气", .require⟩
theorem cases_0c4013472330_27 : Cases norm_0c4013472330_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　管道燃气经营者应当每二年为居民燃气用户免费提供至少一次入户安全检查，每年对非居民燃气用户免费提供至少一次入户安全检查，建立完整的检查档案，检查档案保存时间不少于二年。 -/
def norm_0c4013472330_31 : Norm := ⟨"管道燃气经营者", "每二年为居民燃气用户免费提供至少一次入户安全检查，每年对非居民燃气用户免费提供至少一次入户安全检查，建立完整的检查档案，检查档案保存时间不少于二年", .require⟩
theorem cases_0c4013472330_31 : Cases norm_0c4013472330_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　燃气经营者应当设置燃气设施安全警示标志。 -/
def norm_0c4013472330_32 : Norm := ⟨"燃气经营者", "设置燃气设施安全警示标志", .require⟩
theorem cases_0c4013472330_32 : Cases norm_0c4013472330_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　燃气经营者应当制定本单位包含组织机构、责任分工、事故分类、处置程序、事故分析及上报等内容的燃气安全事故应急预案，配备应急人员和必要的应急装备、器材，并定期开展演练。 -/
def norm_0c4013472330_36 : Norm := ⟨"燃气经营者", "制定本单位包含组织机构、责任分工、事故分类、处置程序、事故分析及上报等内容的燃气安全事故应急预案，配备应急人员和必要的应急装备、器材，并定期开展演练", .require⟩
theorem cases_0c4013472330_36 : Cases norm_0c4013472330_36 .aligned .opposed := obligation _ _

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
-/
/- 原文节选　第六条　物业服务企业行业协会应当加强行业自律管理，规范行业行为，加强从业人员培训，协调解决行业争议，推动行业健康有序发展。 -/
def norm_81d0ef21968e_6 : Norm := ⟨"物业服务企业行业协会", "加强行业自律管理，规范行业行为，加强从业人员培训，协调解决行业争议，推动行业健康有序发展", .require⟩
theorem cases_81d0ef21968e_6 : Cases norm_81d0ef21968e_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　住宅物业的建设单位应当依法以招投标的方式选聘物业服务企业。 -/
def norm_81d0ef21968e_8 : Norm := ⟨"住宅物业的建设单位", "依法以招投标的方式选聘物业服务企业", .require⟩
theorem cases_81d0ef21968e_8 : Cases norm_81d0ef21968e_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　建设单位应当按照国家规定的物业保修范围和保修期限，承担保修责任。 -/
def norm_81d0ef21968e_16 : Norm := ⟨"建设单位", "按照国家规定的物业保修范围和保修期限，承担保修责任", .require⟩
theorem cases_81d0ef21968e_16 : Cases norm_81d0ef21968e_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　业主应当遵守有关法律、法规以及管理规约的规定，按时交纳物业服务费。 -/
def norm_81d0ef21968e_18 : Norm := ⟨"业主", "遵守有关法律、法规以及管理规约的规定，按时交纳物业服务费", .require⟩
theorem cases_81d0ef21968e_18 : Cases norm_81d0ef21968e_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　物业服务企业应当按照物业服务合同的约定收取物业服务费。 -/
def norm_81d0ef21968e_37 : Norm := ⟨"物业服务企业", "按照物业服务合同的约定收取物业服务费", .require⟩
theorem cases_81d0ef21968e_37 : Cases norm_81d0ef21968e_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　物业服务企业应当于每年第一季度在物业管理区域内的显著位置公布上一年度物业服务合同履行情况和利用物业共用部位、共用设施设备开展经营活动所得收益的收支情况。 -/
def norm_81d0ef21968e_38 : Norm := ⟨"物业服务企业", "于每年第一季度在物业管理区域内的显著位置公布上一年度物业服务合同履行情况和利用物业共用部位、共用设施设备开展经营活动所得收益的收支情况", .require⟩
theorem cases_81d0ef21968e_38 : Cases norm_81d0ef21968e_38 .aligned .opposed := obligation _ _

/- 《沈阳市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f6b55834bb8
-/
/- 原文节选　第十二条　市人民政府应当建立用血应急预警机制，制定应急保障预案。 -/
def norm_ba83d0091929_12 : Norm := ⟨"市人民政府", "建立用血应急预警机制，制定应急保障预案", .require⟩
theorem cases_ba83d0091929_12 : Cases norm_ba83d0091929_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市卫生健康主管部门应当按照全市医疗用血需求编制年度献血计划，报市人民政府审批后下达。 -/
def norm_ba83d0091929_13 : Norm := ⟨"市卫生健康主管部门", "按照全市医疗用血需求编制年度献血计划，报市人民政府审批后下达", .require⟩
theorem cases_ba83d0091929_13 : Cases norm_ba83d0091929_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市卫生健康主管部门应当按照布局合理、安全有效、献血便利的原则，编制献血屋设置规划，报市人民政府批准后组织实施。 -/
def norm_ba83d0091929_14 : Norm := ⟨"市卫生健康主管部门", "按照布局合理、安全有效、献血便利的原则，编制献血屋设置规划，报市人民政府批准后组织实施", .require⟩
theorem cases_ba83d0091929_14 : Cases norm_ba83d0091929_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公安机关应当为流动献血车合理设置道路停放点，保障执行紧急任务的急救送血车优先通行。 -/
def norm_ba83d0091929_15 : Norm := ⟨"公安机关", "为流动献血车合理设置道路停放点，保障执行紧急任务的急救送血车优先通行", .require⟩
theorem cases_ba83d0091929_15 : Cases norm_ba83d0091929_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市卫生健康主管部门应当加强医疗机构用血质量控制管理，建立医疗机构临床用血评价制度，将临床用血情况作为对医疗机构考核、评审、评价的重要内容。 -/
def norm_ba83d0091929_23 : Norm := ⟨"市卫生健康主管部门", "加强医疗机构用血质量控制管理，建立医疗机构临床用血评价制度，将临床用血情况作为对医疗机构考核、评审、评价的重要内容", .require⟩
theorem cases_ba83d0091929_23 : Cases norm_ba83d0091929_23 .aligned .opposed := obligation _ _

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
-/
/- 原文节选　第十三条　市环境卫生主管部门应当会同发展和改革、规划、生态环境等主管部门，根据生活垃圾治理规划，设置生活垃圾焚烧处置场所，推进生活垃圾焚烧处置设施建设，提高生活垃圾焚烧处置率。 -/
def norm_06c0477e609c_13 : Norm := ⟨"市环境卫生主管部门", "会同发展和改革、规划、生态环境等主管部门，根据生活垃圾治理规划，设置生活垃圾焚烧处置场所，推进生活垃圾焚烧处置设施建设，提高生活垃圾焚烧处置率", .require⟩
theorem cases_06c0477e609c_13 : Cases norm_06c0477e609c_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当建立生活垃圾分类体系和相应管理制度，对生活垃圾逐步实行分类投放、分类收集、分类运输、分类处置。 -/
def norm_06c0477e609c_16 : Norm := ⟨"市人民政府", "建立生活垃圾分类体系和相应管理制度，对生活垃圾逐步实行分类投放、分类收集、分类运输、分类处置", .require⟩
theorem cases_06c0477e609c_16 : Cases norm_06c0477e609c_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市环境卫生主管部门应当会同有关部门制定生活垃圾管理应急预案并按照规定备案，建立生活垃圾应急处置机制，确保紧急或者特殊情况下生活垃圾投放、收集、运输、处置工作的正常进行。 -/
def norm_06c0477e609c_27 : Norm := ⟨"市环境卫生主管部门", "会同有关部门制定生活垃圾管理应急预案并按照规定备案，建立生活垃圾应急处置机制，确保紧急或者特殊情况下生活垃圾投放、收集、运输、处置工作的正常进行", .require⟩
theorem cases_06c0477e609c_27 : Cases norm_06c0477e609c_27 .aligned .opposed := obligation _ _

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
-/
/- 原文节选　第十条　电梯行业协会应当加强行业自律，推进行业诚信体系建设，提高电梯安全管理水平。 -/
def norm_14b30ad9922a_10 : Norm := ⟨"电梯行业协会", "加强行业自律，推进行业诚信体系建设，提高电梯安全管理水平", .require⟩
theorem cases_14b30ad9922a_10 : Cases norm_14b30ad9922a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　电梯生产单位应当保证电梯生产符合安全技术规范及相关标准的要求，对其生产的电梯安全性能负责。 -/
def norm_14b30ad9922a_11 : Norm := ⟨"电梯生产单位", "保证电梯生产符合安全技术规范及相关标准的要求，对其生产的电梯安全性能负责", .require⟩
theorem cases_14b30ad9922a_11 : Cases norm_14b30ad9922a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　电梯使用单位应当履行电梯安全管理责任。 -/
def norm_14b30ad9922a_16 : Norm := ⟨"电梯使用单位", "履行电梯安全管理责任", .require⟩
theorem cases_14b30ad9922a_16 : Cases norm_14b30ad9922a_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　电梯使用单位应当按照安全技术规范的要求，在检验合格有效期届满前一个月向电梯检验机构提出定期检验要求。 -/
def norm_14b30ad9922a_25 : Norm := ⟨"电梯使用单位", "按照安全技术规范的要求，在检验合格有效期届满前一个月向电梯检验机构提出定期检验要求", .require⟩
theorem cases_14b30ad9922a_25 : Cases norm_14b30ad9922a_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市市场监督管理部门应当加强对电梯安全相关企业信用的监督管理，对严重违法失信企业予以联合惩戒。 -/
def norm_14b30ad9922a_31 : Norm := ⟨"市市场监督管理部门", "加强对电梯安全相关企业信用的监督管理，对严重违法失信企业予以联合惩戒", .require⟩
theorem cases_14b30ad9922a_31 : Cases norm_14b30ad9922a_31 .aligned .opposed := obligation _ _

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
-/
/- 原文节选　第十六条　公共信用信息提供单位应当按照公共信用信息目录以及相关标准规范要求记录、存储公共信用信息，并及时、准确、完整地将其归集到公共信用信息共享平台。 -/
def norm_7964b1f8de6f_16 : Norm := ⟨"公共信用信息提供单位", "按照公共信用信息目录以及相关标准规范要求记录、存储公共信用信息，并及时、准确、完整地将其归集到公共信用信息共享平台", .require⟩
theorem cases_7964b1f8de6f_16 : Cases norm_7964b1f8de6f_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公共信用信息工作机构应当建立健全社会信用信息安全管理制度，采取必要的技术措施，确保社会信用信息安全。 -/
def norm_7964b1f8de6f_21 : Norm := ⟨"公共信用信息工作机构", "建立健全社会信用信息安全管理制度，采取必要的技术措施，确保社会信用信息安全", .require⟩
theorem cases_7964b1f8de6f_21 : Cases norm_7964b1f8de6f_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　有关部门和单位应当按照国家、省、市有关规定推行信用承诺制度，将市场主体的信用承诺及其履行情况纳入社会信用记录。 -/
def norm_7964b1f8de6f_23 : Norm := ⟨"有关部门和单位", "按照国家、省、市有关规定推行信用承诺制度，将市场主体的信用承诺及其履行情况纳入社会信用记录", .require⟩
theorem cases_7964b1f8de6f_23 : Cases norm_7964b1f8de6f_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　有关部门和单位应当建立健全本行业、本领域社会信用分级分类管理制度，根据社会信用状况确定在日常检查、专项检查中的检查比例、频次，实施差异化监管。 -/
def norm_7964b1f8de6f_26 : Norm := ⟨"有关部门和单位", "建立健全本行业、本领域社会信用分级分类管理制度，根据社会信用状况确定在日常检查、专项检查中的检查比例、频次，实施差异化监管", .require⟩
theorem cases_7964b1f8de6f_26 : Cases norm_7964b1f8de6f_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　有关部门和单位应当根据合法、客观、审慎、关联的原则，对照公共信用信息目录，依法依规对社会信用主体失信行为进行认定。 -/
def norm_7964b1f8de6f_28 : Norm := ⟨"有关部门和单位", "根据合法、客观、审慎、关联的原则，对照公共信用信息目录，依法依规对社会信用主体失信行为进行认定", .require⟩
theorem cases_7964b1f8de6f_28 : Cases norm_7964b1f8de6f_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　有关部门和单位应当在法定权限范围内，按照失信惩戒措施清单依法依规对失信主体实施惩戒措施。 -/
def norm_7964b1f8de6f_30 : Norm := ⟨"有关部门和单位", "在法定权限范围内，按照失信惩戒措施清单依法依规对失信主体实施惩戒措施", .require⟩
theorem cases_7964b1f8de6f_30 : Cases norm_7964b1f8de6f_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市发展改革主管部门应当会同有关部门和单位建立健全社会信用主体权益保护制度，完善社会信用信息异议处理、信用修复、责任追究等机制，依法保护社会信用主体合法权益。 -/
def norm_7964b1f8de6f_34 : Norm := ⟨"市发展改革主管部门", "会同有关部门和单位建立健全社会信用主体权益保护制度，完善社会信用信息异议处理、信用修复、责任追究等机制，依法保护社会信用主体合法权益", .require⟩
theorem cases_7964b1f8de6f_34 : Cases norm_7964b1f8de6f_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　有关部门和单位应当按照法律、法规和国家有关规定，支持破产重整企业开展纳税和金融等信用修复，及时终止失信惩戒，保证重整企业正常经营。 -/
def norm_7964b1f8de6f_40 : Norm := ⟨"有关部门和单位", "按照法律、法规和国家有关规定，支持破产重整企业开展纳税和金融等信用修复，及时终止失信惩戒，保证重整企业正常经营", .require⟩
theorem cases_7964b1f8de6f_40 : Cases norm_7964b1f8de6f_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　社会信用服务机构应当建立合规运营体系，建立健全包括信息安全、商业秘密和个人隐私保护等制度规范，依法独立开展业务。 -/
def norm_7964b1f8de6f_43 : Norm := ⟨"社会信用服务机构", "建立合规运营体系，建立健全包括信息安全、商业秘密和个人隐私保护等制度规范，依法独立开展业务", .require⟩
theorem cases_7964b1f8de6f_43 : Cases norm_7964b1f8de6f_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　社会信用服务行业组织应当加强行业自律管理，制定行业标准、规范，编制行业发展报告，开展宣传培训，提出政策建议，发布行业信息。 -/
def norm_7964b1f8de6f_44 : Norm := ⟨"社会信用服务行业组织", "加强行业自律管理，制定行业标准、规范，编制行业发展报告，开展宣传培训，提出政策建议，发布行业信息", .require⟩
theorem cases_7964b1f8de6f_44 : Cases norm_7964b1f8de6f_44 .aligned .opposed := obligation _ _

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
-/
/- 原文节选　第九条　市人民政府应当按照国家和省有关规定，对在科学技术进步活动中做出重要贡献的组织和个人给予表彰、奖励。 -/
def norm_c66ead70a2b7_9 : Norm := ⟨"市人民政府", "按照国家和省有关规定，对在科学技术进步活动中做出重要贡献的组织和个人给予表彰、奖励", .require⟩
theorem cases_c66ead70a2b7_9 : Cases norm_c66ead70a2b7_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当统筹重大科技基础设施布局和各类科技创新平台建设，强化关键核心技术攻关，根据重点产业领域发展需要，建立基础研究与应用研究技术创新体系。 -/
def norm_c66ead70a2b7_10 : Norm := ⟨"市人民政府", "统筹重大科技基础设施布局和各类科技创新平台建设，强化关键核心技术攻关，根据重点产业领域发展需要，建立基础研究与应用研究技术创新体系", .require⟩
theorem cases_c66ead70a2b7_10 : Cases norm_c66ead70a2b7_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当建立稳定支持基础研究的投入机制，加强对基础研究的支持。 -/
def norm_c66ead70a2b7_11 : Norm := ⟨"市人民政府", "建立稳定支持基础研究的投入机制，加强对基础研究的支持", .require⟩
theorem cases_c66ead70a2b7_11 : Cases norm_c66ead70a2b7_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当加强科技条件平台建设，聚集科技要素，整合科技资源，为高新技术研究、新兴产业发展和产业技术创新提供资源共享。 -/
def norm_c66ead70a2b7_15 : Norm := ⟨"市人民政府", "加强科技条件平台建设，聚集科技要素，整合科技资源，为高新技术研究、新兴产业发展和产业技术创新提供资源共享", .require⟩
theorem cases_c66ead70a2b7_15 : Cases norm_c66ead70a2b7_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当按照国家和省有关规定推行职务科技成果所有权、长期使用权改革，允许科技人员在科技成果转化收益分配上有更大自主权，支持科学技术研究开发机构、高等学校深化职务科技成果单列管理改革。 -/
def norm_c66ead70a2b7_19 : Norm := ⟨"市人民政府", "按照国家和省有关规定推行职务科技成果所有权、长期使用权改革，允许科技人员在科技成果转化收益分配上有更大自主权，支持科学技术研究开发机构、高等学校深化职务科技成果单列管理改革", .require⟩
theorem cases_c66ead70a2b7_19 : Cases norm_c66ead70a2b7_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当建立梯队完善的科技型企业培育体系，支持科技型企业开展关键核心技术、共性基础技术和新产品的产业技术攻关，补齐产业链供应链关键环节和领域的短板。 -/
def norm_c66ead70a2b7_23 : Norm := ⟨"市人民政府", "建立梯队完善的科技型企业培育体系，支持科技型企业开展关键核心技术、共性基础技术和新产品的产业技术攻关，补齐产业链供应链关键环节和领域的短板", .require⟩
theorem cases_c66ead70a2b7_23 : Cases norm_c66ead70a2b7_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　国有企业应当建立健全有利于技术创新的研究开发投入制度、分配制度和考核评价制度，完善激励约束机制。 -/
def norm_c66ead70a2b7_26 : Norm := ⟨"国有企业", "建立健全有利于技术创新的研究开发投入制度、分配制度和考核评价制度，完善激励约束机制", .require⟩
theorem cases_c66ead70a2b7_26 : Cases norm_c66ead70a2b7_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府应当根据创新和发展需要，统筹规划科学技术研究开发机构布局，建立和完善科学技术研究开发体系。 -/
def norm_c66ead70a2b7_28 : Norm := ⟨"市人民政府", "根据创新和发展需要，统筹规划科学技术研究开发机构布局，建立和完善科学技术研究开发体系", .require⟩
theorem cases_c66ead70a2b7_28 : Cases norm_c66ead70a2b7_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民政府应当建立全方位、多层次、多渠道的科技创新区域与开放合作体系，推动形成开放协同的创新格局。 -/
def norm_c66ead70a2b7_37 : Norm := ⟨"市人民政府", "建立全方位、多层次、多渠道的科技创新区域与开放合作体系，推动形成开放协同的创新格局", .require⟩
theorem cases_c66ead70a2b7_37 : Cases norm_c66ead70a2b7_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市人民政府应当优化创新资源配置，统筹推进各类科技园区高质量发展，创建具有全国影响力的科技创新中心。 -/
def norm_c66ead70a2b7_38 : Norm := ⟨"市人民政府", "优化创新资源配置，统筹推进各类科技园区高质量发展，创建具有全国影响力的科技创新中心", .require⟩
theorem cases_c66ead70a2b7_38 : Cases norm_c66ead70a2b7_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府应当支持沈阳都市圈建立区域科技创新合作机制和协同互助机制，统筹科技创新和产业创新，整合科技创新力量和优势资源，优化协同创新创业生态，推动形成都市圈科创共同体。 -/
def norm_c66ead70a2b7_39 : Norm := ⟨"市人民政府", "支持沈阳都市圈建立区域科技创新合作机制和协同互助机制，统筹科技创新和产业创新，整合科技创新力量和优势资源，优化协同创新创业生态，推动形成都市圈科创共同体", .require⟩
theorem cases_c66ead70a2b7_39 : Cases norm_c66ead70a2b7_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市人民政府应当支持科学技术研究开发机构、高等学校、企业发挥先进材料、智能制造、新一代信息技术、生物医药及医疗装备等研发优势，组建或者参与产业技术创新联盟，进行科技创新合作与交流。 -/
def norm_c66ead70a2b7_40 : Norm := ⟨"市人民政府", "支持科学技术研究开发机构、高等学校、企业发挥先进材料、智能制造、新一代信息技术、生物医药及医疗装备等研发优势，组建或者参与产业技术创新联盟，进行科技创新合作与交流", .require⟩
theorem cases_c66ead70a2b7_40 : Cases norm_c66ead70a2b7_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市人民政府应当设立科学技术专项基金，用于支持科学技术进步活动。 -/
def norm_c66ead70a2b7_44 : Norm := ⟨"市人民政府", "设立科学技术专项基金，用于支持科学技术进步活动", .require⟩
theorem cases_c66ead70a2b7_44 : Cases norm_c66ead70a2b7_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市人民政府应当建立国有创业投资机构业绩考核、激励约束和容错机制。 -/
def norm_c66ead70a2b7_47 : Norm := ⟨"市人民政府", "建立国有创业投资机构业绩考核、激励约束和容错机制", .require⟩
theorem cases_c66ead70a2b7_47 : Cases norm_c66ead70a2b7_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　市科学技术行政部门应当会同有关部门进行科学研究、技术开发等科学技术活动的科技伦理审查工作，健全审查、评估、监管体系。 -/
def norm_c66ead70a2b7_56 : Norm := ⟨"市科学技术行政部门", "会同有关部门进行科学研究、技术开发等科学技术活动的科技伦理审查工作，健全审查、评估、监管体系", .require⟩
theorem cases_c66ead70a2b7_56 : Cases norm_c66ead70a2b7_56 .aligned .opposed := obligation _ _

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
-/
/- 原文节选　第十六条　占用耕地的单位应当按照市和区、县（市）人民政府的要求，将所占用耕地耕作层的土壤用于新开垦耕地、劣质地或者其他耕地的土壤改良。 -/
def norm_cc8bf1ee6755_16 : Norm := ⟨"占用耕地的单位", "按照市和区、县（市）人民政府的要求，将所占用耕地耕作层的土壤用于新开垦耕地、劣质地或者其他耕地的土壤改良", .require⟩
theorem cases_cc8bf1ee6755_16 : Cases norm_cc8bf1ee6755_16 .aligned .opposed := obligation _ _

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
-/
/- 原文节选　第七条　用人单位应当建立、健全职业病防治责任制，对本单位产生的职业病危害承担责任。 -/
def norm_2510e7210ace_7 : Norm := ⟨"用人单位", "建立、健全职业病防治责任制，对本单位产生的职业病危害承担责任", .require⟩
theorem cases_2510e7210ace_7 : Cases norm_2510e7210ace_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　用人单位的主要负责人和职业卫生管理人员应当具备与本单位所从事的生产经营活动相适应的职业卫生知识和管理能力，并接受职业卫生培训。 -/
def norm_2510e7210ace_13 : Norm := ⟨"用人单位的主要负责人和职业卫生管理人员", "具备与本单位所从事的生产经营活动相适应的职业卫生知识和管理能力，并接受职业卫生培训", .require⟩
theorem cases_2510e7210ace_13 : Cases norm_2510e7210ace_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　用人单位应当落实职业病危害因素检测、职业病危害现状评价报告中提出的建议和措施，并将检测、评价报告以及整改情况存入本单位的职业卫生档案。 -/
def norm_2510e7210ace_18 : Norm := ⟨"用人单位", "落实职业病危害因素检测、职业病危害现状评价报告中提出的建议和措施，并将检测、评价报告以及整改情况存入本单位的职业卫生档案", .require⟩
theorem cases_2510e7210ace_18 : Cases norm_2510e7210ace_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　用人单位应当对劳动者进行上岗前的职业卫生培训和在岗期间的定期职业卫生培训，普及职业卫生知识，督促劳动者遵守职业病防治的法律、法规、规章和操作规程。 -/
def norm_2510e7210ace_19 : Norm := ⟨"用人单位", "对劳动者进行上岗前的职业卫生培训和在岗期间的定期职业卫生培训，普及职业卫生知识，督促劳动者遵守职业病防治的法律、法规、规章和操作规程", .require⟩
theorem cases_2510e7210ace_19 : Cases norm_2510e7210ace_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　用人单位应当根据工作场所的职业病危害因素的种类、危害程度、对人体的影响途径、现场生产条件、职业病危害因素的接触水平以及个人的生理和健康状况等特点，为劳动者配备符合国家职业卫生标准的个人职业病防护用品，并督促和指导劳动者按照使用规则正确佩戴、使用。 -/
def norm_2510e7210ace_20 : Norm := ⟨"用人单位", "根据工作场所的职业病危害因素的种类、危害程度、对人体的影响途径、现场生产条件、职业病危害因素的接触水平以及个人的生理和健康状况等特点，为劳动者配备符合国家职业卫生标准的个人职业病防护用品，并督促和指导劳动者按照使用规则正确佩戴、使用", .require⟩
theorem cases_2510e7210ace_20 : Cases norm_2510e7210ace_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　用人单位应当根据劳动者所从事的工种和工作岗位存在的职业病危害因素及其对人体健康的影响规律，对劳动者进行动态健康观察，对接触职业病危害的劳动者确定必要的检查项目和检查周期。 -/
def norm_2510e7210ace_23 : Norm := ⟨"用人单位", "根据劳动者所从事的工种和工作岗位存在的职业病危害因素及其对人体健康的影响规律，对劳动者进行动态健康观察，对接触职业病危害的劳动者确定必要的检查项目和检查周期", .require⟩
theorem cases_2510e7210ace_23 : Cases norm_2510e7210ace_23 .aligned .opposed := obligation _ _

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
-/
/- 原文节选　第六条　邮政管理部门应当会同有关部门制定邮政设施专项规划，报市人民政府批准后，纳入城乡规划。 -/
def norm_b4208d65eeef_6 : Norm := ⟨"邮政管理部门", "会同有关部门制定邮政设施专项规划，报市人民政府批准后，纳入城乡规划", .require⟩
theorem cases_b4208d65eeef_6 : Cases norm_b4208d65eeef_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　邮政企业应当按照城乡规划要求，在公共场所设置邮政报刊亭、邮筒（箱）等邮政设施，经当地人民政府批准后，免缴城市道路占用费等费用。 -/
def norm_b4208d65eeef_10 : Norm := ⟨"邮政企业", "按照城乡规划要求，在公共场所设置邮政报刊亭、邮筒（箱）等邮政设施，经当地人民政府批准后，免缴城市道路占用费等费用", .require⟩
theorem cases_b4208d65eeef_10 : Cases norm_b4208d65eeef_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　邮政企业应当采取多种方式免费为用户提供邮政编码查询服务。 -/
def norm_b4208d65eeef_13 : Norm := ⟨"邮政企业", "采取多种方式免费为用户提供邮政编码查询服务", .require⟩
theorem cases_b4208d65eeef_13 : Cases norm_b4208d65eeef_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　邮政企业应当将带有邮政专用标志的车辆向邮政管理部门备案。 -/
def norm_b4208d65eeef_20 : Norm := ⟨"邮政企业", "将带有邮政专用标志的车辆向邮政管理部门备案", .require⟩
theorem cases_b4208d65eeef_20 : Cases norm_b4208d65eeef_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　邮政管理部门应当依法进行邮政、快递服务质量监督检查，受理用户申诉和举报并依法处理。 -/
def norm_b4208d65eeef_25 : Norm := ⟨"邮政管理部门", "依法进行邮政、快递服务质量监督检查，受理用户申诉和举报并依法处理", .require⟩
theorem cases_b4208d65eeef_25 : Cases norm_b4208d65eeef_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　邮政管理部门应当按照国家规定加强对邮政企业使用邮政普遍服务补贴资金的监督管理。 -/
def norm_b4208d65eeef_26 : Norm := ⟨"邮政管理部门", "按照国家规定加强对邮政企业使用邮政普遍服务补贴资金的监督管理", .require⟩
theorem cases_b4208d65eeef_26 : Cases norm_b4208d65eeef_26 .aligned .opposed := obligation _ _

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
-/
/- 原文节选　第二十七条　气象主管机构应当及时向当地人民政府和上级气象主管机构上报本行政区域内的重大雷电灾情和年度雷电灾害情况。 -/
def norm_1a042d6476bf_27 : Norm := ⟨"气象主管机构", "及时向当地人民政府和上级气象主管机构上报本行政区域内的重大雷电灾情和年度雷电灾害情况", .require⟩
theorem cases_1a042d6476bf_27 : Cases norm_1a042d6476bf_27 .aligned .opposed := obligation _ _

/- 《沈阳市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69e68a875745
-/
/- 原文节选　第十一条　院前医疗急救人员应当在接到调度指令后迅速出发，并尽快到达急救现场，按照院前医疗急救规范对患者进行救治。 -/
def norm_12142d42b192_11 : Norm := ⟨"院前医疗急救人员", "在接到调度指令后迅速出发，并尽快到达急救现场，按照院前医疗急救规范对患者进行救治", .require⟩
theorem cases_12142d42b192_11 : Cases norm_12142d42b192_11 .aligned .opposed := obligation _ _

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
-/
/- 原文节选　第四条　职工一方与用人单位应当建立集体协商机制，就劳动关系有关事项进行平等协商。 -/
def norm_eb56fef7b0da_4 : Norm := ⟨"职工一方与用人单位", "建立集体协商机制，就劳动关系有关事项进行平等协商", .require⟩
theorem cases_eb56fef7b0da_4 : Cases norm_eb56fef7b0da_4 .aligned .opposed := obligation _ _

end LocalLaw.Duty
