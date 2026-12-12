import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
-/
/- 原文节选　第八条　自治州人民代表大会常务委员会应当设立基层立法联系点，广泛听取人大代表、政协委员、基层群众和有关方面对法规草案和立法工作的意见建议。 -/
def norm_5618bb46c001_8 : Norm := ⟨"自治州人民代表大会常务委员会", "设立基层立法联系点，广泛听取人大代表、政协委员、基层群众和有关方面对法规草案和立法工作的意见建议", .require⟩
theorem cases_5618bb46c001_8 : Cases norm_5618bb46c001_8 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　自治州人民代表大会及其常务委员会应当在法规的立项、起草、审议等过程中开展立法工作协商，广泛听取各方面意见，根据需要征求政协委员、民主党派、工商联、无党派人士、社会组织的意见建议。 -/
def norm_5618bb46c001_63 : Norm := ⟨"自治州人民代表大会及其常务委员会", "在法规的立项、起草、审议等过程中开展立法工作协商，广泛听取各方面意见，根据需要征求政协委员、民主党派、工商联、无党派人士、社会组织的意见建议", .require⟩
theorem cases_5618bb46c001_63 : Cases norm_5618bb46c001_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　常务委员会有关工作机构应当加强地方立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_5618bb46c001_65 : Norm := ⟨"常务委员会有关工作机构", "加强地方立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_5618bb46c001_65 : Cases norm_5618bb46c001_65 .aligned .opposed := obligation _ _

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
-/
/- 原文节选　第五条　自治州人民代表大会代表应当勤勉尽责，认真参与各项审议、表决和选举等活动，严格遵守会议纪律。 -/
def norm_6c7a4130b23d_5 : Norm := ⟨"自治州人民代表大会代表", "勤勉尽责，认真参与各项审议、表决和选举等活动，严格遵守会议纪律", .require⟩
theorem cases_6c7a4130b23d_5 : Cases norm_6c7a4130b23d_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　自治州人民代表大会代表应当按时出席会议，依法行使职权。 -/
def norm_6c7a4130b23d_24 : Norm := ⟨"自治州人民代表大会代表", "按时出席会议，依法行使职权", .require⟩
theorem cases_6c7a4130b23d_24 : Cases norm_6c7a4130b23d_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　大会秘书处的相关工作机构应当对代表提出的议案进行整理、分类和分析。 -/
def norm_6c7a4130b23d_31 : Norm := ⟨"大会秘书处的相关工作机构", "对代表提出的议案进行整理、分类和分析", .require⟩
theorem cases_6c7a4130b23d_31 : Cases norm_6c7a4130b23d_31 .aligned .opposed := obligation _ _

/- 原文节选　第七十条　调查委员会应当向自治州人民代表大会提出调查报告。 -/
def norm_6c7a4130b23d_70 : Norm := ⟨"调查委员会", "向自治州人民代表大会提出调查报告", .require⟩
theorem cases_6c7a4130b23d_70 : Cases norm_6c7a4130b23d_70 .aligned .opposed := obligation _ _

/- 《昌吉回族自治州全民参与公益活动条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5
-/
/- 原文节选　第九条　自治州各级人民政府应当将公益活动纳入本级国民经济和社会发展规划，建立和完善公益活动的长效机制，合理安排公益活动资金。 -/
def norm_503b1aa3c4d5_9 : Norm := ⟨"自治州各级人民政府", "将公益活动纳入本级国民经济和社会发展规划，建立和完善公益活动的长效机制，合理安排公益活动资金", .require⟩
theorem cases_503b1aa3c4d5_9 : Cases norm_503b1aa3c4d5_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　自治州县级以上人民政府应当对在公益活动中做出显著成绩和突出贡献的组织和个人给予表彰奖励。 -/
def norm_503b1aa3c4d5_22 : Norm := ⟨"自治州县级以上人民政府", "对在公益活动中做出显著成绩和突出贡献的组织和个人给予表彰奖励", .require⟩
theorem cases_503b1aa3c4d5_22 : Cases norm_503b1aa3c4d5_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　自治州各级精神文明建设指导机构应当建立健全工作机制，协调指导公益活动组织者和受益者建立需求对接、资格审核、服务记录、嘉许回馈等制度，提高公益活动效果。 -/
def norm_503b1aa3c4d5_23 : Norm := ⟨"自治州各级精神文明建设指导机构", "建立健全工作机制，协调指导公益活动组织者和受益者建立需求对接、资格审核、服务记录、嘉许回馈等制度，提高公益活动效果", .require⟩
theorem cases_503b1aa3c4d5_23 : Cases norm_503b1aa3c4d5_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　自治州各级精神文明建设指导机构应当将公益活动纳入精神文明建设目标考核评价体系，建立公益活动考评机制。 -/
def norm_503b1aa3c4d5_24 : Norm := ⟨"自治州各级精神文明建设指导机构", "将公益活动纳入精神文明建设目标考核评价体系，建立公益活动考评机制", .require⟩
theorem cases_503b1aa3c4d5_24 : Cases norm_503b1aa3c4d5_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　教育行政主管部门应当组织、引导辖区内的学校等教育机构开展公益活动的宣传，鼓励将培养青少年公益意识纳入思想品德教育内容。 -/
def norm_503b1aa3c4d5_26 : Norm := ⟨"教育行政主管部门", "组织、引导辖区内的学校等教育机构开展公益活动的宣传，鼓励将培养青少年公益意识纳入思想品德教育内容", .require⟩
theorem cases_503b1aa3c4d5_26 : Cases norm_503b1aa3c4d5_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　国家机关工作人员应当在公益活动中发挥带头示范作用。 -/
def norm_503b1aa3c4d5_28 : Norm := ⟨"国家机关工作人员", "在公益活动中发挥带头示范作用", .require⟩
theorem cases_503b1aa3c4d5_28 : Cases norm_503b1aa3c4d5_28 .aligned .opposed := obligation _ _

/- 《昌吉回族自治州北庭故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a
-/
/- 原文节选　第七条　吉木萨尔县人民政府应当将北庭故城遗址的保护、管理和利用纳入本级人民政府国民经济和社会发展规划。 -/
def norm_557ac8777303_7 : Norm := ⟨"吉木萨尔县人民政府", "将北庭故城遗址的保护、管理和利用纳入本级人民政府国民经济和社会发展规划", .require⟩
theorem cases_557ac8777303_7 : Cases norm_557ac8777303_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　吉木萨尔县人民政府应当根据北庭故城遗址的保护要求制定保护工作应急预案，并组织实施。 -/
def norm_557ac8777303_10 : Norm := ⟨"吉木萨尔县人民政府", "根据北庭故城遗址的保护要求制定保护工作应急预案，并组织实施", .require⟩
theorem cases_557ac8777303_10 : Cases norm_557ac8777303_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　吉木萨尔县人民政府应当加强北庭故城遗址考古研究、文物修复、展览策划、文旅创意等方面专业人才的引进和培养。 -/
def norm_557ac8777303_20 : Norm := ⟨"吉木萨尔县人民政府", "加强北庭故城遗址考古研究、文物修复、展览策划、文旅创意等方面专业人才的引进和培养", .require⟩
theorem cases_557ac8777303_20 : Cases norm_557ac8777303_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　吉木萨尔县文物行政部门应当开展北庭故城遗址历史文化价值的诠释、展示和传播工作，增强公众对文化遗产的尊重和保护意识。 -/
def norm_557ac8777303_21 : Norm := ⟨"吉木萨尔县文物行政部门", "开展北庭故城遗址历史文化价值的诠释、展示和传播工作，增强公众对文化遗产的尊重和保护意识", .require⟩
theorem cases_557ac8777303_21 : Cases norm_557ac8777303_21 .aligned .opposed := obligation _ _

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
-/
/- 原文节选　第十八条　规划编制单位应当在资质等级许可范围内，按照国家、自治区有关标准、规范、规定和城乡规划主管部门出具的规划条件或者要求，编制城乡规划。 -/
def norm_da8b8b846083_18 : Norm := ⟨"规划编制单位", "在资质等级许可范围内，按照国家、自治区有关标准、规范、规定和城乡规划主管部门出具的规划条件或者要求，编制城乡规划", .require⟩
theorem cases_da8b8b846083_18 : Cases norm_da8b8b846083_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　新建住宅小区的建设单位应当按照规划条件的要求，规划市政基础设施和公共服务设施。 -/
def norm_da8b8b846083_35 : Norm := ⟨"新建住宅小区的建设单位", "按照规划条件的要求，规划市政基础设施和公共服务设施", .require⟩
theorem cases_da8b8b846083_35 : Cases norm_da8b8b846083_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　建设单位应当在建设工程竣工验收后，6个月内向所在县（市）城乡规划主管部门报送有关竣工验收资料。 -/
def norm_da8b8b846083_40 : Norm := ⟨"建设单位", "在建设工程竣工验收后，6个月内向所在县（市）城乡规划主管部门报送有关竣工验收资料", .require⟩
theorem cases_da8b8b846083_40 : Cases norm_da8b8b846083_40 .aligned .opposed := obligation _ _

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
-/
/- 原文节选　第十四条　阜康市人民政府应当组织天池管委会和有关部门，制定并实施天山天池风景名胜区内资源保护、科研监测、旅游开发等专项计划，依法保护天山天池风景名胜区水体、林木植被、野生动物等生态资源和自然环境。 -/
def norm_0ca042374963_14 : Norm := ⟨"阜康市人民政府", "组织天池管委会和有关部门，制定并实施天山天池风景名胜区内资源保护、科研监测、旅游开发等专项计划，依法保护天山天池风景名胜区水体、林木植被、野生动物等生态资源和自然环境", .require⟩
theorem cases_0ca042374963_14 : Cases norm_0ca042374963_14 .aligned .opposed := obligation _ _

end LocalLaw.Duty
