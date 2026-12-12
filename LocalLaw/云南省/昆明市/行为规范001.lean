import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《昆明市人民代表大会代表议案处理程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a58e26d40
-/
/- 原文节选　第十七条　责任单位应当向提出议案的代表通报相关情况，听取意见。 -/
def norm_d6e0292b4402_17 : Norm := ⟨"责任单位", "向提出议案的代表通报相关情况，听取意见", .require⟩
theorem cases_d6e0292b4402_17 : Cases norm_d6e0292b4402_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　责任单位应当在下一次市人民代表大会会议召开前，将实施的情况向常委会报告。 -/
def norm_d6e0292b4402_18 : Norm := ⟨"责任单位", "在下一次市人民代表大会会议召开前，将实施的情况向常委会报告", .require⟩
theorem cases_d6e0292b4402_18 : Cases norm_d6e0292b4402_18 .aligned .opposed := obligation _ _

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
-/
/- 原文节选　第五条　市人民代表大会代表应当依法履行代表职责，积极负责地参与大会审议、审查、选举和表决等活动。 -/
def norm_2a43a59234a9_5 : Norm := ⟨"市人民代表大会代表", "依法履行代表职责，积极负责地参与大会审议、审查、选举和表决等活动", .require⟩
theorem cases_2a43a59234a9_5 : Cases norm_2a43a59234a9_5 .aligned .opposed := obligation _ _

/- 原文节选　第七十一条　调查委员会应当向市人民代表大会提出书面调查报告。 -/
def norm_2a43a59234a9_71 : Norm := ⟨"调查委员会", "向市人民代表大会提出书面调查报告", .require⟩
theorem cases_2a43a59234a9_71 : Cases norm_2a43a59234a9_71 .aligned .opposed := obligation _ _

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
-/
/- 原文节选　第五条　市人民政府应当加强对区域性国际中心城市建设的领导，建立工作推进机制，设立工作机构，负责组织协调有关工作，研究决定重大事项。 -/
def norm_fde551179e24_5 : Norm := ⟨"市人民政府", "加强对区域性国际中心城市建设的领导，建立工作推进机制，设立工作机构，负责组织协调有关工作，研究决定重大事项", .require⟩
theorem cases_fde551179e24_5 : Cases norm_fde551179e24_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当深化改革创新，建立完善适应区域性国际中心城市建设需要的管理体制机制。 -/
def norm_fde551179e24_24 : Norm := ⟨"市人民政府", "深化改革创新，建立完善适应区域性国际中心城市建设需要的管理体制机制", .require⟩
theorem cases_fde551179e24_24 : Cases norm_fde551179e24_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当建立区域性国际中心城市建设评价指标体系和专家咨询、论证、评估机制，定期开展工作评估，对建设区域性国际中心城市过程中的重大问题提出意见。 -/
def norm_fde551179e24_26 : Norm := ⟨"市人民政府", "建立区域性国际中心城市建设评价指标体系和专家咨询、论证、评估机制，定期开展工作评估，对建设区域性国际中心城市过程中的重大问题提出意见", .require⟩
theorem cases_fde551179e24_26 : Cases norm_fde551179e24_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府应当确定区域性国际中心城市建设工作的责任单位，明确考核办法，加强督查。 -/
def norm_fde551179e24_27 : Norm := ⟨"市人民政府", "确定区域性国际中心城市建设工作的责任单位，明确考核办法，加强督查", .require⟩
theorem cases_fde551179e24_27 : Cases norm_fde551179e24_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府应当每年向市人民代表大会及其常务委员会报告推进区域性国际中心城市建设工作情况，接受工作监督。 -/
def norm_fde551179e24_28 : Norm := ⟨"市人民政府", "每年向市人民代表大会及其常务委员会报告推进区域性国际中心城市建设工作情况，接受工作监督", .require⟩
theorem cases_fde551179e24_28 : Cases norm_fde551179e24_28 .aligned .opposed := obligation _ _

/- 《昆明市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da52e2193a
-/
/- 原文节选　第八条　市人民政府应当将符合国家规定的残疾人医疗康复项目纳入城乡居民基本医疗保险范围。 -/
def norm_dce70bc5af7f_8 : Norm := ⟨"市人民政府", "将符合国家规定的残疾人医疗康复项目纳入城乡居民基本医疗保险范围", .require⟩
theorem cases_dce70bc5af7f_8 : Cases norm_dce70bc5af7f_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　公安机关应当建立流浪乞讨残疾人身份查询长效机制，依法查处组织、利用、假冒残疾人进行乞讨、行骗等违法犯罪行为。 -/
def norm_dce70bc5af7f_20 : Norm := ⟨"公安机关", "建立流浪乞讨残疾人身份查询长效机制，依法查处组织、利用、假冒残疾人进行乞讨、行骗等违法犯罪行为", .require⟩
theorem cases_dce70bc5af7f_20 : Cases norm_dce70bc5af7f_20 .aligned .opposed := obligation _ _

/- 《昆明滇池国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c799ab0873
-/
/- 原文节选　第九条　昆明市人民政府应当制定优惠政策，扶持度假区的发展。 -/
def norm_673143c14a88_9 : Norm := ⟨"昆明市人民政府", "制定优惠政策，扶持度假区的发展", .require⟩
theorem cases_673143c14a88_9 : Cases norm_673143c14a88_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　昆明市人民政府应当保障度假区建设和发展用地。 -/
def norm_673143c14a88_12 : Norm := ⟨"昆明市人民政府", "保障度假区建设和发展用地", .require⟩
theorem cases_673143c14a88_12 : Cases norm_673143c14a88_12 .aligned .opposed := obligation _ _

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
-/
/- 原文节选　第九条　市人民政府有关职能部门在经开区设立派出机构应当征求管委会意见，并报市人民政府批准。 -/
def norm_757eb7f43d28_9 : Norm := ⟨"市人民政府有关职能部门在经开区设立派出机构", "征求管委会意见，并报市人民政府批准", .require⟩
theorem cases_757eb7f43d28_9 : Cases norm_757eb7f43d28_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当保障经开区的建设和发展用地。 -/
def norm_757eb7f43d28_13 : Norm := ⟨"市人民政府", "保障经开区的建设和发展用地", .require⟩
theorem cases_757eb7f43d28_13 : Cases norm_757eb7f43d28_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　管委会及其工作人员应当遵循公平、公正、公开、廉洁、高效的原则依法开展工作，提供优质服务。 -/
def norm_757eb7f43d28_20 : Norm := ⟨"管委会及其工作人员", "遵循公平、公正、公开、廉洁、高效的原则依法开展工作，提供优质服务", .require⟩
theorem cases_757eb7f43d28_20 : Cases norm_757eb7f43d28_20 .aligned .opposed := obligation _ _

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
-/
/- 原文节选　第十八条　任何单位和个人不得在中小学、幼儿园围墙外倚建各种建筑物、构筑物及其他设施。 -/
def norm_2bcc2f292a39_18 : Norm := ⟨"任何单位和个人", "在中小学、幼儿园围墙外倚建各种建筑物、构筑物及其他设施", .forbid⟩
theorem cases_2bcc2f292a39_18 : Cases norm_2bcc2f292a39_18 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　各级人民政府应当定期检查督促中小学、幼儿园建设布点、布局专项规划的实施。 -/
def norm_2bcc2f292a39_21 : Norm := ⟨"各级人民政府", "定期检查督促中小学、幼儿园建设布点、布局专项规划的实施", .require⟩
theorem cases_2bcc2f292a39_21 : Cases norm_2bcc2f292a39_21 .aligned .opposed := obligation _ _

/- 《昆明市中小学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81
-/
/- 原文节选　第十条　学校应当根据学生的年龄、性别和体质状况，采取适合青少年特点的体育教学与活动形式，指导学生开展体育锻炼，达到国家学生体质健康标准。 -/
def norm_72f7661f52a4_10 : Norm := ⟨"学校", "根据学生的年龄、性别和体质状况，采取适合青少年特点的体育教学与活动形式，指导学生开展体育锻炼，达到国家学生体质健康标准", .require⟩
theorem cases_72f7661f52a4_10 : Cases norm_72f7661f52a4_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　学校应当注重培养学生的体育运动兴趣和特长，使每个学生掌握两项以上体育运动的基本技能。 -/
def norm_72f7661f52a4_11 : Norm := ⟨"学校", "注重培养学生的体育运动兴趣和特长，使每个学生掌握两项以上体育运动的基本技能", .require⟩
theorem cases_72f7661f52a4_11 : Cases norm_72f7661f52a4_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　学校应当保证学生每天在校体育活动时间不少于1小时，包括30分钟的大课间体育活动。 -/
def norm_72f7661f52a4_13 : Norm := ⟨"学校", "保证学生每天在校体育活动时间不少于1小时，包括30分钟的大课间体育活动", .require⟩
theorem cases_72f7661f52a4_13 : Cases norm_72f7661f52a4_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　学校应当将学生体育成绩、参与体育活动的表现等作为综合素质评价的重要内容，记入学生档案，作为毕业、升学的重要依据。 -/
def norm_72f7661f52a4_14 : Norm := ⟨"学校", "将学生体育成绩、参与体育活动的表现等作为综合素质评价的重要内容，记入学生档案，作为毕业、升学的重要依据", .require⟩
theorem cases_72f7661f52a4_14 : Cases norm_72f7661f52a4_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　学校应当在核定的教师编制内，按照规定配备专职体育教师。 -/
def norm_72f7661f52a4_17 : Norm := ⟨"学校", "在核定的教师编制内，按照规定配备专职体育教师", .require⟩
theorem cases_72f7661f52a4_17 : Cases norm_72f7661f52a4_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　教育行政管理部门应当每年举办体育教师培训，开展体育教学研究，提高体育教师的教学理论水平和实践能力。 -/
def norm_72f7661f52a4_18 : Norm := ⟨"教育行政管理部门", "每年举办体育教师培训，开展体育教学研究，提高体育教师的教学理论水平和实践能力", .require⟩
theorem cases_72f7661f52a4_18 : Cases norm_72f7661f52a4_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　学校应当开设健康教育课，开展疾病预防、科学营养、卫生安全、禁毒防艾等健康教育，培养学生良好的健康行为、卫生习惯和劳动观念。 -/
def norm_72f7661f52a4_20 : Norm := ⟨"学校", "开设健康教育课，开展疾病预防、科学营养、卫生安全、禁毒防艾等健康教育，培养学生良好的健康行为、卫生习惯和劳动观念", .require⟩
theorem cases_72f7661f52a4_20 : Cases norm_72f7661f52a4_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　学校应当配备专（兼）职心理健康教师，开设心理健康教育课，对学生进行心理健康辅导、咨询，对出现心理问题的学生及时给予关心、帮助和指导。 -/
def norm_72f7661f52a4_21 : Norm := ⟨"学校", "配备专（兼）职心理健康教师，开设心理健康教育课，对学生进行心理健康辅导、咨询，对出现心理问题的学生及时给予关心、帮助和指导", .require⟩
theorem cases_72f7661f52a4_21 : Cases norm_72f7661f52a4_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　学校应当配备卫生专业技术人员，在校生600人以上或者寄宿制学校设立卫生室。 -/
def norm_72f7661f52a4_22 : Norm := ⟨"学校", "配备卫生专业技术人员，在校生600人以上或者寄宿制学校设立卫生室", .require⟩
theorem cases_72f7661f52a4_22 : Cases norm_72f7661f52a4_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　学校应当做好传染病疫情、群体性食物中毒等突发公共卫生事件的相关预防控制工作，建立健全相应的报告和应急处置机制。 -/
def norm_72f7661f52a4_24 : Norm := ⟨"学校", "做好传染病疫情、群体性食物中毒等突发公共卫生事件的相关预防控制工作，建立健全相应的报告和应急处置机制", .require⟩
theorem cases_72f7661f52a4_24 : Cases norm_72f7661f52a4_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　学校应当合理安排学生在校集中学习时间和课外作业，减轻学生课业负担，确保学生课余休息、睡眠时间。 -/
def norm_72f7661f52a4_25 : Norm := ⟨"学校", "合理安排学生在校集中学习时间和课外作业，减轻学生课业负担，确保学生课余休息、睡眠时间", .require⟩
theorem cases_72f7661f52a4_25 : Cases norm_72f7661f52a4_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　学校应当建立食品安全管理制度，校长是学校食品安全管理的第一责任人。 -/
def norm_72f7661f52a4_26 : Norm := ⟨"学校", "建立食品安全管理制度，校长是学校食品安全管理的第一责任人", .require⟩
theorem cases_72f7661f52a4_26 : Cases norm_72f7661f52a4_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　有关部门和单位应当加强对学生营养知识的研究和宣传工作，指导学校和家长为学生提供科学合理的营养膳食。 -/
def norm_72f7661f52a4_27 : Norm := ⟨"有关部门和单位", "加强对学生营养知识的研究和宣传工作，指导学校和家长为学生提供科学合理的营养膳食", .require⟩
theorem cases_72f7661f52a4_27 : Cases norm_72f7661f52a4_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　学校应当建立和完善学生健康体检制度，组织学生每年进行一次健康体检，并建立学生健康档案。 -/
def norm_72f7661f52a4_28 : Norm := ⟨"学校", "建立和完善学生健康体检制度，组织学生每年进行一次健康体检，并建立学生健康档案", .require⟩
theorem cases_72f7661f52a4_28 : Cases norm_72f7661f52a4_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　学校应当每年从公用经费中安排学生健康体检等促进学生体质健康的费用。 -/
def norm_72f7661f52a4_35 : Norm := ⟨"学校", "每年从公用经费中安排学生健康体检等促进学生体质健康的费用", .require⟩
theorem cases_72f7661f52a4_35 : Cases norm_72f7661f52a4_35 .aligned .opposed := obligation _ _

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
-/
/- 原文节选　第六条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_ad2f08168a05_6 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_ad2f08168a05_6 : Cases norm_ad2f08168a05_6 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　常务委员会应当建立立法意见采纳情况的反馈机制。 -/
def norm_ad2f08168a05_51 : Norm := ⟨"常务委员会", "建立立法意见采纳情况的反馈机制", .require⟩
theorem cases_ad2f08168a05_51 : Cases norm_ad2f08168a05_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　法制工作委员会应当根据维护法制统一的原则和改革发展的需要，对有效施行的地方性法规自行组织或者委托第三方定期进行清理，提出处理的意见。 -/
def norm_ad2f08168a05_55 : Norm := ⟨"法制工作委员会", "根据维护法制统一的原则和改革发展的需要，对有效施行的地方性法规自行组织或者委托第三方定期进行清理，提出处理的意见", .require⟩
theorem cases_ad2f08168a05_55 : Cases norm_ad2f08168a05_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　常务委员会应当加强地方立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_ad2f08168a05_57 : Norm := ⟨"常务委员会", "加强地方立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_ad2f08168a05_57 : Cases norm_ad2f08168a05_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　常务委员会应当加强立法工作队伍建设，配备专业人员，加强人员培训，着力提高立法能力。 -/
def norm_ad2f08168a05_58 : Norm := ⟨"常务委员会", "加强立法工作队伍建设，配备专业人员，加强人员培训，着力提高立法能力", .require⟩
theorem cases_ad2f08168a05_58 : Cases norm_ad2f08168a05_58 .aligned .opposed := obligation _ _

/- 《昆明市人民防空工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c909689477dbf
-/
/- 原文节选　第十五条　建设单位应当在工程竣工验收之前，完成人民防空工程设施设备的安装，同时按照有关规定制定平战转换预案。 -/
def norm_f9dae1a85e8b_15 : Norm := ⟨"建设单位", "在工程竣工验收之前，完成人民防空工程设施设备的安装，同时按照有关规定制定平战转换预案", .require⟩
theorem cases_f9dae1a85e8b_15 : Cases norm_f9dae1a85e8b_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　建设单位应当按照规范设置人民防空标识标牌。 -/
def norm_f9dae1a85e8b_16 : Norm := ⟨"建设单位", "按照规范设置人民防空标识标牌", .require⟩
theorem cases_f9dae1a85e8b_16 : Cases norm_f9dae1a85e8b_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　任何单位和个人不得擅自改造、拆除和报废人民防空工程。 -/
def norm_f9dae1a85e8b_24 : Norm := ⟨"任何单位和个人", "擅自改造、拆除和报废人民防空工程", .forbid⟩
theorem cases_f9dae1a85e8b_24 : Cases norm_f9dae1a85e8b_24 .opposed .aligned := prohibition _ _

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
-/
/- 原文节选　第八条　交通运输行政管理部门应当会同住建、规划、国土、公安等部门，根据城乡总体规划组织编制公共汽车客运发展专项规划，按照程序报批后组织实施。 -/
def norm_d63762267307_8 : Norm := ⟨"交通运输行政管理部门", "会同住建、规划、国土、公安等部门，根据城乡总体规划组织编制公共汽车客运发展专项规划，按照程序报批后组织实施", .require⟩
theorem cases_d63762267307_8 : Cases norm_d63762267307_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　公共汽车客运管理机构应当根据公共汽车客运发展专项规划和城乡发展的实际，定期组织客流调查和线路普查，合理调整和适时开辟公共汽车客运线路。 -/
def norm_d63762267307_9 : Norm := ⟨"公共汽车客运管理机构", "根据公共汽车客运发展专项规划和城乡发展的实际，定期组织客流调查和线路普查，合理调整和适时开辟公共汽车客运线路", .require⟩
theorem cases_d63762267307_9 : Cases norm_d63762267307_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　公安机关交通管理部门应当会同交通运输行政管理部门设置公共汽车客运车辆专用标识。 -/
def norm_d63762267307_23 : Norm := ⟨"公安机关交通管理部门", "会同交通运输行政管理部门设置公共汽车客运车辆专用标识", .require⟩
theorem cases_d63762267307_23 : Cases norm_d63762267307_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　公共汽车客运服务设施的管理者应当加强服务设施的管理和维护。 -/
def norm_d63762267307_32 : Norm := ⟨"公共汽车客运服务设施的管理者", "加强服务设施的管理和维护", .require⟩
theorem cases_d63762267307_32 : Cases norm_d63762267307_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　公共汽车客运管理机构应当建立公共汽车客运服务及信用评价机制。 -/
def norm_d63762267307_34 : Norm := ⟨"公共汽车客运管理机构", "建立公共汽车客运服务及信用评价机制", .require⟩
theorem cases_d63762267307_34 : Cases norm_d63762267307_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　公共汽车客运经营者应当建立健全安全生产责任制、岗位责任制和安全生产管理各项制度，严格执行各项安全生产操作规程，加强车辆技术管理和驾驶员等从业人员管理，保障公共汽车客运运营安全。 -/
def norm_d63762267307_37 : Norm := ⟨"公共汽车客运经营者", "建立健全安全生产责任制、岗位责任制和安全生产管理各项制度，严格执行各项安全生产操作规程，加强车辆技术管理和驾驶员等从业人员管理，保障公共汽车客运运营安全", .require⟩
theorem cases_d63762267307_37 : Cases norm_d63762267307_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　交通运输行政管理部门应当加强对公共汽车客运管理机构的监督指导。 -/
def norm_d63762267307_38 : Norm := ⟨"交通运输行政管理部门", "加强对公共汽车客运管理机构的监督指导", .require⟩
theorem cases_d63762267307_38 : Cases norm_d63762267307_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　交通运输行政管理部门应当会同有关部门制定公共汽车客运应急预案，报本级人民政府批准后实施。 -/
def norm_d63762267307_42 : Norm := ⟨"交通运输行政管理部门", "会同有关部门制定公共汽车客运应急预案，报本级人民政府批准后实施", .require⟩
theorem cases_d63762267307_42 : Cases norm_d63762267307_42 .aligned .opposed := obligation _ _

/- 《昆明市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2
-/
/- 原文节选　第九条　城乡规划行政管理部门应当会同园林绿化行政管理部门划定公园保护范围。 -/
def norm_e033b96895f6_9 : Norm := ⟨"城乡规划行政管理部门", "会同园林绿化行政管理部门划定公园保护范围", .require⟩
theorem cases_e033b96895f6_9 : Cases norm_e033b96895f6_9 .aligned .opposed := obligation _ _

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
-/
/- 原文节选　第六条　市人民政府应当设立犬只留检所。 -/
def norm_989a2c6474d8_6 : Norm := ⟨"市人民政府", "设立犬只留检所", .require⟩
theorem cases_989a2c6474d8_6 : Cases norm_989a2c6474d8_6 .aligned .opposed := obligation _ _

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
-/
/- 原文节选　第八条　市民政部门应当会同市发展改革、自然资源规划、财政等部门，根据本市经济社会发展水平、人口老龄化发展趋势、老年人口分布和养老服务需求等状况，按照人均用地不少于0.2平方米的标准，编制市养老服务设施专项规划，报市人民政府批准后组织实施。 -/
def norm_314241a8136c_8 : Norm := ⟨"市民政部门", "会同市发展改革、自然资源规划、财政等部门，根据本市经济社会发展水平、人口老龄化发展趋势、老年人口分布和养老服务需求等状况，按照人均用地不少于0.2平方米的标准，编制市养老服务设施专项规划，报市人民政府批准后组织实施", .require⟩
theorem cases_314241a8136c_8 : Cases norm_314241a8136c_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　自然资源规划部门应当根据国土空间规划和养老服务设施专项规划，保障养老服务设施建设用地并按照有关规定供地。 -/
def norm_314241a8136c_9 : Norm := ⟨"自然资源规划部门", "根据国土空间规划和养老服务设施专项规划，保障养老服务设施建设用地并按照有关规定供地", .require⟩
theorem cases_314241a8136c_9 : Cases norm_314241a8136c_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　养老机构应当根据老年人照料护理等级评估标准，对收住老年人的身体状况进行评估，确定照料护理等级，经老年人本人或者其近亲属、代理人确认后，在服务合同中予以载明。 -/
def norm_314241a8136c_25 : Norm := ⟨"养老机构", "根据老年人照料护理等级评估标准，对收住老年人的身体状况进行评估，确定照料护理等级，经老年人本人或者其近亲属、代理人确认后，在服务合同中予以载明", .require⟩
theorem cases_314241a8136c_25 : Cases norm_314241a8136c_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　养老机构应当按照规定与入住的老年人本人或者其近亲属、代理人依法订立养老服务合同，并按照有关标准和服务合同为入住老年人提供相应服务。 -/
def norm_314241a8136c_26 : Norm := ⟨"养老机构", "按照规定与入住的老年人本人或者其近亲属、代理人依法订立养老服务合同，并按照有关标准和服务合同为入住老年人提供相应服务", .require⟩
theorem cases_314241a8136c_26 : Cases norm_314241a8136c_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　卫生健康部门应当会同民政部门整合医疗、康复护理和养老资源，引导和支持医疗机构与养老服务机构、组织建立医养康养联合体，在医疗和照护服务、医养学科研究、人才培养等方面开展交流合作，为老年人提供住院治疗、康复护理、生活照料以及安宁疗护等服务。 -/
def norm_314241a8136c_31 : Norm := ⟨"卫生健康部门", "会同民政部门整合医疗、康复护理和养老资源，引导和支持医疗机构与养老服务机构、组织建立医养康养联合体，在医疗和照护服务、医养学科研究、人才培养等方面开展交流合作，为老年人提供住院治疗、康复护理、生活照料以及安宁疗护等服务", .require⟩
theorem cases_314241a8136c_31 : Cases norm_314241a8136c_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　民政部门应当会同人力资源社会保障部门开发养老服务社会工作岗位，广泛吸纳养老服务专业人才、专业社会工作者和符合条件的城镇失业人员、农村转移劳动力和外来务工人员从事养老服务工作。 -/
def norm_314241a8136c_36 : Norm := ⟨"民政部门", "会同人力资源社会保障部门开发养老服务社会工作岗位，广泛吸纳养老服务专业人才、专业社会工作者和符合条件的城镇失业人员、农村转移劳动力和外来务工人员从事养老服务工作", .require⟩
theorem cases_314241a8136c_36 : Cases norm_314241a8136c_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　民政部门应当建立健全对养老服务机构、组织的质量考核和综合评价制度，定期组织第三方专业机构对养老服务机构、组织的人员配备、设施设备条件、管理水平、服务质量、社会信誉等事项进行综合评价。 -/
def norm_314241a8136c_48 : Norm := ⟨"民政部门", "建立健全对养老服务机构、组织的质量考核和综合评价制度，定期组织第三方专业机构对养老服务机构、组织的人员配备、设施设备条件、管理水平、服务质量、社会信誉等事项进行综合评价", .require⟩
theorem cases_314241a8136c_48 : Cases norm_314241a8136c_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　民政部门应当建立健全养老服务投诉举报机制，公布举报电话、邮箱，受理养老服务举报、投诉，并依法予以核实处理。 -/
def norm_314241a8136c_51 : Norm := ⟨"民政部门", "建立健全养老服务投诉举报机制，公布举报电话、邮箱，受理养老服务举报、投诉，并依法予以核实处理", .require⟩
theorem cases_314241a8136c_51 : Cases norm_314241a8136c_51 .aligned .opposed := obligation _ _

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
-/
/- 原文节选　第十五条　再生资源行业协会应当接受有关行政管理部门的监督和指导，依法制定并督促会员遵守行业规范，做好再生资源回收行业统计工作，加强对从业人员的培训，维护会员的合法权益。 -/
def norm_95439ec4bd5f_15 : Norm := ⟨"再生资源行业协会", "接受有关行政管理部门的监督和指导，依法制定并督促会员遵守行业规范，做好再生资源回收行业统计工作，加强对从业人员的培训，维护会员的合法权益", .require⟩
theorem cases_95439ec4bd5f_15 : Cases norm_95439ec4bd5f_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市商务行政管理部门应当会同市发展与改革、自然资源规划等行政管理部门编制全市再生资源回收行业发展规划，报市人民政府批准后向社会公布实施。 -/
def norm_95439ec4bd5f_17 : Norm := ⟨"市商务行政管理部门", "会同市发展与改革、自然资源规划等行政管理部门编制全市再生资源回收行业发展规划，报市人民政府批准后向社会公布实施", .require⟩
theorem cases_95439ec4bd5f_17 : Cases norm_95439ec4bd5f_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　村（居）民委员会应当参与和指导村（居）民分类处置生活垃圾，积攒、交售可再生的废弃物。 -/
def norm_95439ec4bd5f_21 : Norm := ⟨"村（居）民委员会", "参与和指导村（居）民分类处置生活垃圾，积攒、交售可再生的废弃物", .require⟩
theorem cases_95439ec4bd5f_21 : Cases norm_95439ec4bd5f_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　再生资源回收经营者应当按照所在地商务行政管理部门的规定，按期上报再生资源回收统计情况。 -/
def norm_95439ec4bd5f_28 : Norm := ⟨"再生资源回收经营者", "按照所在地商务行政管理部门的规定，按期上报再生资源回收统计情况", .require⟩
theorem cases_95439ec4bd5f_28 : Cases norm_95439ec4bd5f_28 .aligned .opposed := obligation _ _

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
-/
/- 原文节选　第七条　取用地下水的单位和个人应当加强地下水取水工程管理，节约、保护地下水，防止地下水污染。 -/
def norm_f8648c4fb3c6_7 : Norm := ⟨"取用地下水的单位和个人", "加强地下水取水工程管理，节约、保护地下水，防止地下水污染", .require⟩
theorem cases_f8648c4fb3c6_7 : Cases norm_f8648c4fb3c6_7 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　取水单位和个人应当对取用水数据真实性、准确性、完整性和及时性负责。 -/
def norm_f8648c4fb3c6_19 : Norm := ⟨"取水单位和个人", "对取用水数据真实性、准确性、完整性和及时性负责", .require⟩
theorem cases_f8648c4fb3c6_19 : Cases norm_f8648c4fb3c6_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　取用地下水的单位和个人应当遵守取水总量控制和定额管理要求，使用先进节约用水技术、工艺和设备，采取循环用水、综合利用及废水处理回用等措施，实施技术改造，降低用水消耗。 -/
def norm_f8648c4fb3c6_24 : Norm := ⟨"取用地下水的单位和个人", "遵守取水总量控制和定额管理要求，使用先进节约用水技术、工艺和设备，采取循环用水、综合利用及废水处理回用等措施，实施技术改造，降低用水消耗", .require⟩
theorem cases_f8648c4fb3c6_24 : Cases norm_f8648c4fb3c6_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　任何单位和个人不得侵占、毁坏或者擅自移动地下水监测设施设备及其标志。 -/
def norm_f8648c4fb3c6_35 : Norm := ⟨"任何单位和个人", "侵占、毁坏或者擅自移动地下水监测设施设备及其标志", .forbid⟩
theorem cases_f8648c4fb3c6_35 : Cases norm_f8648c4fb3c6_35 .opposed .aligned := prohibition _ _

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
-/
/- 原文节选　第八条　各级人民政府应当将城乡规划的编制和管理经费纳入本级财政预算。 -/
def norm_56aa018d56cd_8 : Norm := ⟨"各级人民政府", "将城乡规划的编制和管理经费纳入本级财政预算", .require⟩
theorem cases_56aa018d56cd_8 : Cases norm_56aa018d56cd_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　城乡规划的组织编制机关应当对城乡规划的实施情况进行定期评估，根据评估结果和经济、社会发展需要，提出对城乡规划的修改意见。 -/
def norm_56aa018d56cd_20 : Norm := ⟨"城乡规划的组织编制机关", "对城乡规划的实施情况进行定期评估，根据评估结果和经济、社会发展需要，提出对城乡规划的修改意见", .require⟩
theorem cases_56aa018d56cd_20 : Cases norm_56aa018d56cd_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　建设单位应当在建设用地规划许可证有效期内取得国土资源管理部门的用地批准文件或者国有建设用地使用权证，逾期未取得的，建设用地规划许可证无效。 -/
def norm_56aa018d56cd_34 : Norm := ⟨"建设单位", "在建设用地规划许可证有效期内取得国土资源管理部门的用地批准文件或者国有建设用地使用权证，逾期未取得的，建设用地规划许可证无效", .require⟩
theorem cases_56aa018d56cd_34 : Cases norm_56aa018d56cd_34 .aligned .opposed := obligation _ _

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
-/
/- 原文节选　第十二条　城市供水单位应当定期向当地城市供水用水行政主管部门报送生产经营、设施设备运行状况报告及相关统计资料，按照国家有关技术标准和规范向用水单位和个人提供合格的生产、生活用水，并接受城市供水用水、卫生健康、市场监管等相关行政管理部门和公众的监督。 -/
def norm_bc9b53592022_12 : Norm := ⟨"城市供水单位", "定期向当地城市供水用水行政主管部门报送生产经营、设施设备运行状况报告及相关统计资料，按照国家有关技术标准和规范向用水单位和个人提供合格的生产、生活用水，并接受城市供水用水、卫生健康、市场监管等相关行政管理部门和公众的监督", .require⟩
theorem cases_bc9b53592022_12 : Cases norm_bc9b53592022_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　城市供水单位应当按照国家规定设置供水管网测压点，做好水压监测，保障供水管网压力符合国家规定标准。 -/
def norm_bc9b53592022_13 : Norm := ⟨"城市供水单位", "按照国家规定设置供水管网测压点，做好水压监测，保障供水管网压力符合国家规定标准", .require⟩
theorem cases_bc9b53592022_13 : Cases norm_bc9b53592022_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　城市供水用水行政主管部门应当编制城市供水突发事件应急预案报本级人民政府批准，并报送同级应急管理部门和上一级城市供水用水行政主管部门备案。 -/
def norm_bc9b53592022_15 : Norm := ⟨"城市供水用水行政主管部门", "编制城市供水突发事件应急预案报本级人民政府批准，并报送同级应急管理部门和上一级城市供水用水行政主管部门备案", .require⟩
theorem cases_bc9b53592022_15 : Cases norm_bc9b53592022_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城市供水单位应当按照合同约定逐户查抄水表，收取水费。 -/
def norm_bc9b53592022_22 : Norm := ⟨"城市供水单位", "按照合同约定逐户查抄水表，收取水费", .require⟩
theorem cases_bc9b53592022_22 : Cases norm_bc9b53592022_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　用水单位和个人不得擅自改变用水性质。 -/
def norm_bc9b53592022_24 : Norm := ⟨"用水单位和个人", "擅自改变用水性质", .forbid⟩
theorem cases_bc9b53592022_24 : Cases norm_bc9b53592022_24 .opposed .aligned := prohibition _ _

/- 原文节选　第三十九条　二次供水管理单位应当建立水质管理制度和检测档案，确保水质符合国家生活饮用水标准。 -/
def norm_bc9b53592022_39 : Norm := ⟨"二次供水管理单位", "建立水质管理制度和检测档案，确保水质符合国家生活饮用水标准", .require⟩
theorem cases_bc9b53592022_39 : Cases norm_bc9b53592022_39 .aligned .opposed := obligation _ _

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
-/
/- 原文节选　第五条　管线权属和使用单位应当按照地下管线保护的有关规定，加强城市地下管线维护管理，保障城市地下管线安全运行。 -/
def norm_7ada2b8e38d2_5 : Norm := ⟨"管线权属和使用单位", "按照地下管线保护的有关规定，加强城市地下管线维护管理，保障城市地下管线安全运行", .require⟩
theorem cases_7ada2b8e38d2_5 : Cases norm_7ada2b8e38d2_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　城市地下管线的行政管理部门应当依据城市总体规划组织编制城市地下管线专项规划，经城乡规划行政管理部门审查同意后，报同级人民政府批准实施。 -/
def norm_7ada2b8e38d2_7 : Norm := ⟨"城市地下管线的行政管理部门", "依据城市总体规划组织编制城市地下管线专项规划，经城乡规划行政管理部门审查同意后，报同级人民政府批准实施", .require⟩
theorem cases_7ada2b8e38d2_7 : Cases norm_7ada2b8e38d2_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　城市地下管线的行政管理部门应当依据城市地下管线专项规划组织制定各类管线年度建设计划。 -/
def norm_7ada2b8e38d2_14 : Norm := ⟨"城市地下管线的行政管理部门", "依据城市地下管线专项规划组织制定各类管线年度建设计划", .require⟩
theorem cases_7ada2b8e38d2_14 : Cases norm_7ada2b8e38d2_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　城市地下管线的行政管理部门应当组织对地下管线维护管理的专项检查并加强日常的督查工作。 -/
def norm_7ada2b8e38d2_23 : Norm := ⟨"城市地下管线的行政管理部门", "组织对地下管线维护管理的专项检查并加强日常的督查工作", .require⟩
theorem cases_7ada2b8e38d2_23 : Cases norm_7ada2b8e38d2_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　城乡规划行政管理部门应当加强城市地下管线的信息采集和资源整合，建立综合地下管线信息库。 -/
def norm_7ada2b8e38d2_27 : Norm := ⟨"城乡规划行政管理部门", "加强城市地下管线的信息采集和资源整合，建立综合地下管线信息库", .require⟩
theorem cases_7ada2b8e38d2_27 : Cases norm_7ada2b8e38d2_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　城乡规划行政管理部门应当建立城市地下管线信息动态更新和共享机制。 -/
def norm_7ada2b8e38d2_28 : Norm := ⟨"城乡规划行政管理部门", "建立城市地下管线信息动态更新和共享机制", .require⟩
theorem cases_7ada2b8e38d2_28 : Cases norm_7ada2b8e38d2_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　建设单位应当在地下管线工程竣工后6个月内向城乡规划行政管理部门提交合格的竣工测量信息资料。 -/
def norm_7ada2b8e38d2_32 : Norm := ⟨"建设单位", "在地下管线工程竣工后6个月内向城乡规划行政管理部门提交合格的竣工测量信息资料", .require⟩
theorem cases_7ada2b8e38d2_32 : Cases norm_7ada2b8e38d2_32 .aligned .opposed := obligation _ _

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
-/
/- 原文节选　第二十六条　清扫保洁单位应当做好责任区内的清扫保洁工作，城市道路和公共场所设专人负责，全日保洁。 -/
def norm_b2c1eed80d09_26 : Norm := ⟨"清扫保洁单位", "做好责任区内的清扫保洁工作，城市道路和公共场所设专人负责，全日保洁", .require⟩
theorem cases_b2c1eed80d09_26 : Cases norm_b2c1eed80d09_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　建设单位应当严格按照规划施工，并确保城市市容和环境卫生配套设施与主体工程同时设计、同时施工、同时交付使用。 -/
def norm_b2c1eed80d09_37 : Norm := ⟨"建设单位", "严格按照规划施工，并确保城市市容和环境卫生配套设施与主体工程同时设计、同时施工、同时交付使用", .require⟩
theorem cases_b2c1eed80d09_37 : Cases norm_b2c1eed80d09_37 .aligned .opposed := obligation _ _

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
-/
/- 原文节选　第五条　城市管理综合行政执法部门及其工作人员应当坚持公正、文明执法，坚持执法与教育、疏导、服务相结合，注重对违法行为的纠正和对违法行为人的教育。 -/
def norm_e0b7f11ad147_5 : Norm := ⟨"城市管理综合行政执法部门及其工作人员", "坚持公正、文明执法，坚持执法与教育、疏导、服务相结合，注重对违法行为的纠正和对违法行为人的教育", .require⟩
theorem cases_e0b7f11ad147_5 : Cases norm_e0b7f11ad147_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　城市管理综合行政执法部门应当向社会公布受理举报的电话、信箱、电子邮箱。 -/
def norm_e0b7f11ad147_24 : Norm := ⟨"城市管理综合行政执法部门", "向社会公布受理举报的电话、信箱、电子邮箱", .require⟩
theorem cases_e0b7f11ad147_24 : Cases norm_e0b7f11ad147_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城市管理综合行政执法部门与有关行政管理部门应当建立健全信息共享和执法联动机制。 -/
def norm_e0b7f11ad147_26 : Norm := ⟨"城市管理综合行政执法部门与有关行政管理部门", "建立健全信息共享和执法联动机制", .require⟩
theorem cases_e0b7f11ad147_26 : Cases norm_e0b7f11ad147_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城市管理综合行政执法部门应当建立监督检查、评议考核、督办督察、责任追究等制度，完善行政执法监督机制。 -/
def norm_e0b7f11ad147_30 : Norm := ⟨"城市管理综合行政执法部门", "建立监督检查、评议考核、督办督察、责任追究等制度，完善行政执法监督机制", .require⟩
theorem cases_e0b7f11ad147_30 : Cases norm_e0b7f11ad147_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　城市管理综合行政执法部门应当将行政执法的职责范围、执法依据、处罚标准、执法程序向社会公开，接受监督。 -/
def norm_e0b7f11ad147_31 : Norm := ⟨"城市管理综合行政执法部门", "将行政执法的职责范围、执法依据、处罚标准、执法程序向社会公开，接受监督", .require⟩
theorem cases_e0b7f11ad147_31 : Cases norm_e0b7f11ad147_31 .aligned .opposed := obligation _ _

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
-/
/- 原文节选　第六条　各级政府应当广泛开展城市节约用水的宣传教育，提高全民节约用水意识。 -/
def norm_07a174633bef_6 : Norm := ⟨"各级政府", "广泛开展城市节约用水的宣传教育，提高全民节约用水意识", .require⟩
theorem cases_07a174633bef_6 : Cases norm_07a174633bef_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　非居民用水单位应当向市节约用水管理机构办理计划用水指标，签订计划用水管理责任书，并按照下达的计划用水指标用水。 -/
def norm_07a174633bef_11 : Norm := ⟨"非居民用水单位", "向市节约用水管理机构办理计划用水指标，签订计划用水管理责任书，并按照下达的计划用水指标用水", .require⟩
theorem cases_07a174633bef_11 : Cases norm_07a174633bef_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市节约用水管理机构应当建立健全用水和节约用水统计制度。 -/
def norm_07a174633bef_17 : Norm := ⟨"市节约用水管理机构", "建立健全用水和节约用水统计制度", .require⟩
theorem cases_07a174633bef_17 : Cases norm_07a174633bef_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　供水企业应当加强对供水设施、设备的维护和管理，防止漏水损失。 -/
def norm_07a174633bef_24 : Norm := ⟨"供水企业", "加强对供水设施、设备的维护和管理，防止漏水损失", .require⟩
theorem cases_07a174633bef_24 : Cases norm_07a174633bef_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　非居民用水单位应当建立健全节约用水规章制度，并指定部门或者专人具体负责节约用水工作。 -/
def norm_07a174633bef_25 : Norm := ⟨"非居民用水单位", "建立健全节约用水规章制度，并指定部门或者专人具体负责节约用水工作", .require⟩
theorem cases_07a174633bef_25 : Cases norm_07a174633bef_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　非居民用水单位应当加强对用水及节水设施、设备、器具的管理和维护，保持完好和正常运行，避免漏水损失。 -/
def norm_07a174633bef_26 : Norm := ⟨"非居民用水单位", "加强对用水及节水设施、设备、器具的管理和维护，保持完好和正常运行，避免漏水损失", .require⟩
theorem cases_07a174633bef_26 : Cases norm_07a174633bef_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　非居民用水单位应当每三年进行一次水量平衡测试，并根据测试结果及时改正用水浪费问题，提高合理用水水平。 -/
def norm_07a174633bef_33 : Norm := ⟨"非居民用水单位", "每三年进行一次水量平衡测试，并根据测试结果及时改正用水浪费问题，提高合理用水水平", .require⟩
theorem cases_07a174633bef_33 : Cases norm_07a174633bef_33 .aligned .opposed := obligation _ _

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
-/
/- 原文节选　第五条　市人民政府应当加强城市轨道交通工作的领导，建立城市轨道交通综合管理协调机制，设立城市轨道交通建设发展专项资金，并将运营补贴和公共安全防范经费纳入财政预算。 -/
def norm_9fe057337e06_5 : Norm := ⟨"市人民政府", "加强城市轨道交通工作的领导，建立城市轨道交通综合管理协调机制，设立城市轨道交通建设发展专项资金，并将运营补贴和公共安全防范经费纳入财政预算", .require⟩
theorem cases_9fe057337e06_5 : Cases norm_9fe057337e06_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当将城市轨道交通及其配套设施用地纳入城市轨道交通建设用地的土地征收（用）范围。 -/
def norm_9fe057337e06_11 : Norm := ⟨"市人民政府", "将城市轨道交通及其配套设施用地纳入城市轨道交通建设用地的土地征收（用）范围", .require⟩
theorem cases_9fe057337e06_11 : Cases norm_9fe057337e06_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市交通运输行政管理部门应当制定城市轨道交通运营服务规范。 -/
def norm_9fe057337e06_22 : Norm := ⟨"市交通运输行政管理部门", "制定城市轨道交通运营服务规范", .require⟩
theorem cases_9fe057337e06_22 : Cases norm_9fe057337e06_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当统筹考虑城市轨道交通可持续安全运营的需要，制定城市轨道交通运营服务绩效评价办法，建立与运营安全和服务质量联动的财政补贴机制。 -/
def norm_9fe057337e06_24 : Norm := ⟨"市人民政府", "统筹考虑城市轨道交通可持续安全运营的需要，制定城市轨道交通运营服务绩效评价办法，建立与运营安全和服务质量联动的财政补贴机制", .require⟩
theorem cases_9fe057337e06_24 : Cases norm_9fe057337e06_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城市轨道交通建设经营单位应当按照有关标准规范，统一设置安全、消防、疏散、人防等各类导向标志，保持通道、出入口的畅通。 -/
def norm_9fe057337e06_25 : Norm := ⟨"城市轨道交通建设经营单位", "按照有关标准规范，统一设置安全、消防、疏散、人防等各类导向标志，保持通道、出入口的畅通", .require⟩
theorem cases_9fe057337e06_25 : Cases norm_9fe057337e06_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　城市轨道交通建设经营单位应当对其工作人员进行职业技能教育和培训，对从事城市轨道交通驾驶、调度等重要岗位的工作人员进行定期考核，考核合格后持证上岗。 -/
def norm_9fe057337e06_28 : Norm := ⟨"城市轨道交通建设经营单位", "对其工作人员进行职业技能教育和培训，对从事城市轨道交通驾驶、调度等重要岗位的工作人员进行定期考核，考核合格后持证上岗", .require⟩
theorem cases_9fe057337e06_28 : Cases norm_9fe057337e06_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　城市轨道交通建设经营单位应当制定乘客遗失物品公告招领制度。 -/
def norm_9fe057337e06_32 : Norm := ⟨"城市轨道交通建设经营单位", "制定乘客遗失物品公告招领制度", .require⟩
theorem cases_9fe057337e06_32 : Cases norm_9fe057337e06_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　城市轨道交通建设经营单位应当加强对已建线路控制保护区的日常巡查。 -/
def norm_9fe057337e06_44 : Norm := ⟨"城市轨道交通建设经营单位", "加强对已建线路控制保护区的日常巡查", .require⟩
theorem cases_9fe057337e06_44 : Cases norm_9fe057337e06_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　城市轨道交通建设经营单位应当在城市轨道交通车站、车厢等设施内，按照国家有关标准设置消防、防汛、防护、报警、救援等器材和设备，并定期进行检查、维护、更新，保持其完好和有效。 -/
def norm_9fe057337e06_46 : Norm := ⟨"城市轨道交通建设经营单位", "在城市轨道交通车站、车厢等设施内，按照国家有关标准设置消防、防汛、防护、报警、救援等器材和设备，并定期进行检查、维护、更新，保持其完好和有效", .require⟩
theorem cases_9fe057337e06_46 : Cases norm_9fe057337e06_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　城市轨道交通建设经营单位应当在城市轨道交通沿线采取技术保护和监测措施，定期对城市轨道交通设施进行安全性检查和评价，及时发现和消除隐患。 -/
def norm_9fe057337e06_47 : Norm := ⟨"城市轨道交通建设经营单位", "在城市轨道交通沿线采取技术保护和监测措施，定期对城市轨道交通设施进行安全性检查和评价，及时发现和消除隐患", .require⟩
theorem cases_9fe057337e06_47 : Cases norm_9fe057337e06_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　公安机关应当加强城市轨道交通区域的巡逻查控工作，制定城市轨道交通安全检查规范和治安防范标准，并指导城市轨道交通建设经营单位做好进站安全检查和治安防范工作。 -/
def norm_9fe057337e06_48 : Norm := ⟨"公安机关", "加强城市轨道交通区域的巡逻查控工作，制定城市轨道交通安全检查规范和治安防范标准，并指导城市轨道交通建设经营单位做好进站安全检查和治安防范工作", .require⟩
theorem cases_9fe057337e06_48 : Cases norm_9fe057337e06_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市交通运输行政管理部门应当定期组织第三方评估机构对城市轨道交通运营安全情况进行评估。 -/
def norm_9fe057337e06_49 : Norm := ⟨"市交通运输行政管理部门", "定期组织第三方评估机构对城市轨道交通运营安全情况进行评估", .require⟩
theorem cases_9fe057337e06_49 : Cases norm_9fe057337e06_49 .aligned .opposed := obligation _ _

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
-/
/- 原文节选　第七条　规划行政管理部门应当制定城市道路建设年度计划，报同级人民政府批准后实施。 -/
def norm_683f3652a228_7 : Norm := ⟨"规划行政管理部门", "制定城市道路建设年度计划，报同级人民政府批准后实施", .require⟩
theorem cases_683f3652a228_7 : Cases norm_683f3652a228_7 .aligned .opposed := obligation _ _

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
-/
/- 原文节选　第七条　城镇排水主管部门应当会同自然资源规划、水务、生态环境等有关部门编制城镇排水与污水处理专项规划。 -/
def norm_b731d81dfe0d_7 : Norm := ⟨"城镇排水主管部门", "会同自然资源规划、水务、生态环境等有关部门编制城镇排水与污水处理专项规划", .require⟩
theorem cases_b731d81dfe0d_7 : Cases norm_b731d81dfe0d_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　有管辖权的人民政府防汛指挥机构应当建立内涝预警、会商、联动机制，在汛期加强对易涝点的巡查，发现险情，立即采取措施。 -/
def norm_b731d81dfe0d_16 : Norm := ⟨"有管辖权的人民政府防汛指挥机构", "建立内涝预警、会商、联动机制，在汛期加强对易涝点的巡查，发现险情，立即采取措施", .require⟩
theorem cases_b731d81dfe0d_16 : Cases norm_b731d81dfe0d_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城镇排水主管部门应当因地制宜，按照排水行为影响城镇排水与污水处理设施安全运行的程度，对排水户进行分级分类管理。 -/
def norm_b731d81dfe0d_22 : Norm := ⟨"城镇排水主管部门", "因地制宜，按照排水行为影响城镇排水与污水处理设施安全运行的程度，对排水户进行分级分类管理", .require⟩
theorem cases_b731d81dfe0d_22 : Cases norm_b731d81dfe0d_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城镇排水主管部门应当将排水许可资料按户整理归档，对排水户档案实行信息化、标准化管理。 -/
def norm_b731d81dfe0d_25 : Norm := ⟨"城镇排水主管部门", "将排水许可资料按户整理归档，对排水户档案实行信息化、标准化管理", .require⟩
theorem cases_b731d81dfe0d_25 : Cases norm_b731d81dfe0d_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城镇污水处理设施维护运营单位应当按照标准做好污水处理设施的维护运行，保证出水水质符合国家和地方规定的排放标准，并接受城镇排水主管部门、生态环境主管部门的监督检查和考核。 -/
def norm_b731d81dfe0d_26 : Norm := ⟨"城镇污水处理设施维护运营单位", "按照标准做好污水处理设施的维护运行，保证出水水质符合国家和地方规定的排放标准，并接受城镇排水主管部门、生态环境主管部门的监督检查和考核", .require⟩
theorem cases_b731d81dfe0d_26 : Cases norm_b731d81dfe0d_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　城镇污水处理设施维护运营单位应当按照国家有关规定做好水质、泥质等的检测分析，定期向城镇排水主管部门、生态环境主管部门报送水质水量、泥质泥量、主要污染物削减量等信息，并按照规定向社会公开。 -/
def norm_b731d81dfe0d_27 : Norm := ⟨"城镇污水处理设施维护运营单位", "按照国家有关规定做好水质、泥质等的检测分析，定期向城镇排水主管部门、生态环境主管部门报送水质水量、泥质泥量、主要污染物削减量等信息，并按照规定向社会公开", .require⟩
theorem cases_b731d81dfe0d_27 : Cases norm_b731d81dfe0d_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　排水单位和个人应当按月足额缴纳污水处理费。 -/
def norm_b731d81dfe0d_29 : Norm := ⟨"排水单位和个人", "按月足额缴纳污水处理费", .require⟩
theorem cases_b731d81dfe0d_29 : Cases norm_b731d81dfe0d_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　城镇排水主管部门应当根据城镇排水与污水处理设施维护运营单位履行合同的情况，以及生态环境主管部门对城镇污水处理设施出水水质和水量的监督检查结果，核定相应的维护运营服务费。 -/
def norm_b731d81dfe0d_32 : Norm := ⟨"城镇排水主管部门", "根据城镇排水与污水处理设施维护运营单位履行合同的情况，以及生态环境主管部门对城镇污水处理设施出水水质和水量的监督检查结果，核定相应的维护运营服务费", .require⟩
theorem cases_b731d81dfe0d_32 : Cases norm_b731d81dfe0d_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　城镇排水主管部门应当建立污泥转移联单制度。 -/
def norm_b731d81dfe0d_34 : Norm := ⟨"城镇排水主管部门", "建立污泥转移联单制度", .require⟩
theorem cases_b731d81dfe0d_34 : Cases norm_b731d81dfe0d_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　城镇排水主管部门应当会同相关部门，建立城镇排水与污水处理设施信息系统，整合各方资源，实现信息共享。 -/
def norm_b731d81dfe0d_38 : Norm := ⟨"城镇排水主管部门", "会同相关部门，建立城镇排水与污水处理设施信息系统，整合各方资源，实现信息共享", .require⟩
theorem cases_b731d81dfe0d_38 : Cases norm_b731d81dfe0d_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　城镇排水与污水处理设施维护运营单位应当建立健全安全生产管理责任制，加强日常巡查、维护，做好工作记录，保障设施安全运行，接受城镇排水主管部门的监督、检查，并定期报送有关资料和数据。 -/
def norm_b731d81dfe0d_39 : Norm := ⟨"城镇排水与污水处理设施维护运营单位", "建立健全安全生产管理责任制，加强日常巡查、维护，做好工作记录，保障设施安全运行，接受城镇排水主管部门的监督、检查，并定期报送有关资料和数据", .require⟩
theorem cases_b731d81dfe0d_39 : Cases norm_b731d81dfe0d_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　城镇排水主管部门应当会同有关部门，按照国家有关规定划定城镇排水与污水处理设施保护范围，并向社会公布。 -/
def norm_b731d81dfe0d_42 : Norm := ⟨"城镇排水主管部门", "会同有关部门，按照国家有关规定划定城镇排水与污水处理设施保护范围，并向社会公布", .require⟩
theorem cases_b731d81dfe0d_42 : Cases norm_b731d81dfe0d_42 .aligned .opposed := obligation _ _

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
-/
/- 原文节选　第二十八条　城镇绿地的养护管理单位应当建立健全管理制度，严格执行绿化养护技术规范。 -/
def norm_9068056a7dfd_28 : Norm := ⟨"城镇绿地的养护管理单位", "建立健全管理制度，严格执行绿化养护技术规范", .require⟩
theorem cases_9068056a7dfd_28 : Cases norm_9068056a7dfd_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　任何单位和个人不得擅自占用绿地。 -/
def norm_9068056a7dfd_29 : Norm := ⟨"任何单位和个人", "擅自占用绿地", .forbid⟩
theorem cases_9068056a7dfd_29 : Cases norm_9068056a7dfd_29 .opposed .aligned := prohibition _ _

/- 原文节选　第三十九条　任何单位和个人不得擅自在公园绿地、防护绿地、风景林和道路绿地中设置与绿化无关的设施。 -/
def norm_9068056a7dfd_39 : Norm := ⟨"任何单位和个人", "擅自在公园绿地、防护绿地、风景林和道路绿地中设置与绿化无关的设施", .forbid⟩
theorem cases_9068056a7dfd_39 : Cases norm_9068056a7dfd_39 .opposed .aligned := prohibition _ _

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
-/
/- 原文节选　第五条　市人民政府生态环境主管部门应当会同其他负有大气污染防治责任的部门，编制年度大气污染防治工作目标任务，报市人民政府批准后组织实施。 -/
def norm_2de1d706e95b_5 : Norm := ⟨"市人民政府生态环境主管部门", "会同其他负有大气污染防治责任的部门，编制年度大气污染防治工作目标任务，报市人民政府批准后组织实施", .require⟩
theorem cases_2de1d706e95b_5 : Cases norm_2de1d706e95b_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　企业事业单位和其他生产经营者应当采取有效措施，防止、减少大气污染，对所造成的损害依法承担责任。 -/
def norm_2de1d706e95b_9 : Norm := ⟨"企业事业单位和其他生产经营者", "采取有效措施，防止、减少大气污染，对所造成的损害依法承担责任", .require⟩
theorem cases_2de1d706e95b_9 : Cases norm_2de1d706e95b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　排放大气污染物的企业事业单位和其他生产经营者应当加强精细化管理，严格按照有关规定，配套建设、使用和维护大气污染防治装备。 -/
def norm_2de1d706e95b_15 : Norm := ⟨"排放大气污染物的企业事业单位和其他生产经营者", "加强精细化管理，严格按照有关规定，配套建设、使用和维护大气污染防治装备", .require⟩
theorem cases_2de1d706e95b_15 : Cases norm_2de1d706e95b_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　生态环境主管部门和其他负有大气环境保护监督管理职责的部门应当公开举报电话、电子邮箱等，方便公众举报。 -/
def norm_2de1d706e95b_22 : Norm := ⟨"生态环境主管部门和其他负有大气环境保护监督管理职责的部门", "公开举报电话、电子邮箱等，方便公众举报", .require⟩
theorem cases_2de1d706e95b_22 : Cases norm_2de1d706e95b_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　生态环境主管部门应当加强与公安机关、人民检察院和人民法院的协调配合，建立完善大气污染防治线索通报、案件移送、资源共享和信息发布等工作机制。 -/
def norm_2de1d706e95b_23 : Norm := ⟨"生态环境主管部门", "加强与公安机关、人民检察院和人民法院的协调配合，建立完善大气污染防治线索通报、案件移送、资源共享和信息发布等工作机制", .require⟩
theorem cases_2de1d706e95b_23 : Cases norm_2de1d706e95b_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当按照有关规定划定并公布高污染燃料禁燃区，并根据大气环境质量改善要求，逐步扩大高污染燃料禁燃区范围。 -/
def norm_2de1d706e95b_25 : Norm := ⟨"市人民政府", "按照有关规定划定并公布高污染燃料禁燃区，并根据大气环境质量改善要求，逐步扩大高污染燃料禁燃区范围", .require⟩
theorem cases_2de1d706e95b_25 : Cases norm_2de1d706e95b_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　建设单位应当将防治扬尘污染的费用纳入工程造价，并在施工承包合同中明确施工单位扬尘污染防治责任。 -/
def norm_2de1d706e95b_34 : Norm := ⟨"建设单位", "将防治扬尘污染的费用纳入工程造价，并在施工承包合同中明确施工单位扬尘污染防治责任", .require⟩
theorem cases_2de1d706e95b_34 : Cases norm_2de1d706e95b_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　排放油烟的餐饮服务业经营者应当安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成影响。 -/
def norm_2de1d706e95b_45 : Norm := ⟨"排放油烟的餐饮服务业经营者", "安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成影响", .require⟩
theorem cases_2de1d706e95b_45 : Cases norm_2de1d706e95b_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　服装干洗和机动车维修等经营者应当按照国家有关规定设置异味和废气处理装置等污染防治设施并保持正常使用，或者采取其他净化、处理措施，防止影响周边环境。 -/
def norm_2de1d706e95b_46 : Norm := ⟨"服装干洗和机动车维修等经营者", "按照国家有关规定设置异味和废气处理装置等污染防治设施并保持正常使用，或者采取其他净化、处理措施，防止影响周边环境", .require⟩
theorem cases_2de1d706e95b_46 : Cases norm_2de1d706e95b_46 .aligned .opposed := obligation _ _

/- 《昆明市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a7ba0602864
-/
/- 原文节选　第七条　生产经营单位应当遵守有关安全生产的法律、法规，具备法律、法规和国家标准或者行业标准规定的安全生产条件，全面履行安全生产主体责任，确保安全生产。 -/
def norm_805215e0c397_7 : Norm := ⟨"生产经营单位", "遵守有关安全生产的法律、法规，具备法律、法规和国家标准或者行业标准规定的安全生产条件，全面履行安全生产主体责任，确保安全生产", .require⟩
theorem cases_805215e0c397_7 : Cases norm_805215e0c397_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　生产经营单位应当建立安全风险分级管控制度，全面开展安全风险辨识，科学评定安全风险等级，有效管控安全风险。 -/
def norm_805215e0c397_9 : Norm := ⟨"生产经营单位", "建立安全风险分级管控制度，全面开展安全风险辨识，科学评定安全风险等级，有效管控安全风险", .require⟩
theorem cases_805215e0c397_9 : Cases norm_805215e0c397_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　生产经营单位应当确立本单位的生产安全事故应急预案体系，依法编制综合应急救援预案、专项应急救援预案和现场处置方案，配备与应急预案相适应的应急救援器材、设备和物资，依法建立应急救援组织或者指定兼职的应急救援人员。 -/
def norm_805215e0c397_13 : Norm := ⟨"生产经营单位", "确立本单位的生产安全事故应急预案体系，依法编制综合应急救援预案、专项应急救援预案和现场处置方案，配备与应急预案相适应的应急救援器材、设备和物资，依法建立应急救援组织或者指定兼职的应急救援人员", .require⟩
theorem cases_805215e0c397_13 : Cases norm_805215e0c397_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　生产经营单位的从业人员应当服从本单位的安全生产管理，遵守安全生产规章制度和操作规程，接受安全生产教育培训和心理疏导，掌握本职工作所需的安全生产知识，及时报告发生的事故或者发现的事故隐患。 -/
def norm_805215e0c397_15 : Norm := ⟨"生产经营单位的从业人员", "服从本单位的安全生产管理，遵守安全生产规章制度和操作规程，接受安全生产教育培训和心理疏导，掌握本职工作所需的安全生产知识，及时报告发生的事故或者发现的事故隐患", .require⟩
theorem cases_805215e0c397_15 : Cases norm_805215e0c397_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市级负有安全生产监督管理职责的部门应当建立安全生产综合信息管理平台，对事故隐患排查治理、重大危险源管理、事故预警、应急救援、事故调查以及生产经营单位安全生产违法行为等相关信息进行统一管理，实现信息资源共享。 -/
def norm_805215e0c397_16 : Norm := ⟨"市级负有安全生产监督管理职责的部门", "建立安全生产综合信息管理平台，对事故隐患排查治理、重大危险源管理、事故预警、应急救援、事故调查以及生产经营单位安全生产违法行为等相关信息进行统一管理，实现信息资源共享", .require⟩
theorem cases_805215e0c397_16 : Cases norm_805215e0c397_16 .aligned .opposed := obligation _ _

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
-/
/- 原文节选　第七条　客运出租汽车行业协会应当建立客运出租汽车经营者和驾驶员信用管理制度，加强行业自律。 -/
def norm_b8e5cba23f30_7 : Norm := ⟨"客运出租汽车行业协会", "建立客运出租汽车经营者和驾驶员信用管理制度，加强行业自律", .require⟩
theorem cases_b8e5cba23f30_7 : Cases norm_b8e5cba23f30_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　客运出租汽车经营者应当依法与驾驶员签订劳动合同或者协议，明确双方的权利和义务。 -/
def norm_b8e5cba23f30_31 : Norm := ⟨"客运出租汽车经营者", "依法与驾驶员签订劳动合同或者协议，明确双方的权利和义务", .require⟩
theorem cases_b8e5cba23f30_31 : Cases norm_b8e5cba23f30_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　任何单位和个人不得在机场、车站、码头、宾馆、饭店、风景名胜区、商业网点、旅游集散点以及道路等公共场所为非法营运招揽乘客，扰乱公共秩序。 -/
def norm_b8e5cba23f30_32 : Norm := ⟨"任何单位和个人", "在机场、车站、码头、宾馆、饭店、风景名胜区、商业网点、旅游集散点以及道路等公共场所为非法营运招揽乘客，扰乱公共秩序", .forbid⟩
theorem cases_b8e5cba23f30_32 : Cases norm_b8e5cba23f30_32 .opposed .aligned := prohibition _ _

/- 原文节选　第三十六条　客运出租汽车管理机构应当会同公安机关等有关部门，在一、二级城市道路和繁华商业街道设置有明显标志的客运出租汽车上、下乘客的专用泊位及临时停靠点。 -/
def norm_b8e5cba23f30_36 : Norm := ⟨"客运出租汽车管理机构", "会同公安机关等有关部门，在一、二级城市道路和繁华商业街道设置有明显标志的客运出租汽车上、下乘客的专用泊位及临时停靠点", .require⟩
theorem cases_b8e5cba23f30_36 : Cases norm_b8e5cba23f30_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　客运出租汽车管理机构应当建立长期、动态的跟踪管理机制，建立客运出租汽车经营者和驾驶员诚信档案，制定记分管理办法等管理制度，对客运出租汽车经营者、驾驶员进行监督管理。 -/
def norm_b8e5cba23f30_37 : Norm := ⟨"客运出租汽车管理机构", "建立长期、动态的跟踪管理机制，建立客运出租汽车经营者和驾驶员诚信档案，制定记分管理办法等管理制度，对客运出租汽车经营者、驾驶员进行监督管理", .require⟩
theorem cases_b8e5cba23f30_37 : Cases norm_b8e5cba23f30_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　客运出租汽车管理机构的执法人员应当持行政执法证件上岗。 -/
def norm_b8e5cba23f30_38 : Norm := ⟨"客运出租汽车管理机构的执法人员", "持行政执法证件上岗", .require⟩
theorem cases_b8e5cba23f30_38 : Cases norm_b8e5cba23f30_38 .aligned .opposed := obligation _ _

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
-/
/- 原文节选　第十六条　用人单位应当支持工会劳动法律监督员开展工作。 -/
def norm_34dc228e38ec_16 : Norm := ⟨"用人单位", "支持工会劳动法律监督员开展工作", .require⟩
theorem cases_34dc228e38ec_16 : Cases norm_34dc228e38ec_16 .aligned .opposed := obligation _ _

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
-/
/- 原文节选　第六条　用人单位应当依法建立健全工资支付制度。 -/
def norm_3aa9a383fe68_6 : Norm := ⟨"用人单位", "依法建立健全工资支付制度", .require⟩
theorem cases_3aa9a383fe68_6 : Cases norm_3aa9a383fe68_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　用人单位应当每月至少支付一次工资。 -/
def norm_3aa9a383fe68_10 : Norm := ⟨"用人单位", "每月至少支付一次工资", .require⟩
theorem cases_3aa9a383fe68_10 : Cases norm_3aa9a383fe68_10 .aligned .opposed := obligation _ _

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
-/
/- 原文节选　第十一条　志愿者组织应当建立志愿者注册制度和志愿服务信息系统，引导志愿者长期参加志愿服务活动。 -/
def norm_1c29325dfb70_11 : Norm := ⟨"志愿者组织", "建立志愿者注册制度和志愿服务信息系统，引导志愿者长期参加志愿服务活动", .require⟩
theorem cases_1c29325dfb70_11 : Cases norm_1c29325dfb70_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　志愿者组织应当建立完善志愿服务评价和激励机制，把志愿者参加志愿服务的时间、质量作为表彰志愿者和志愿者优先获得志愿服务的依据。 -/
def norm_1c29325dfb70_12 : Norm := ⟨"志愿者组织", "建立完善志愿服务评价和激励机制，把志愿者参加志愿服务的时间、质量作为表彰志愿者和志愿者优先获得志愿服务的依据", .require⟩
theorem cases_1c29325dfb70_12 : Cases norm_1c29325dfb70_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何组织和个人不得利用或者变相利用志愿者组织、志愿者名义从事营利性或者非法活动。 -/
def norm_1c29325dfb70_26 : Norm := ⟨"任何组织和个人", "利用或者变相利用志愿者组织、志愿者名义从事营利性或者非法活动", .forbid⟩
theorem cases_1c29325dfb70_26 : Cases norm_1c29325dfb70_26 .opposed .aligned := prohibition _ _

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
-/
/- 原文节选　第二十一条　户外广告设施的经营者应当建立健全安全生产管理制度，加强户外广告设施的安全管理和日常维护。 -/
def norm_9ba129a496f0_21 : Norm := ⟨"户外广告设施的经营者", "建立健全安全生产管理制度，加强户外广告设施的安全管理和日常维护", .require⟩
theorem cases_9ba129a496f0_21 : Cases norm_9ba129a496f0_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　户外广告行政管理部门应当建立健全户外广告信用管理制度，引导企业加强信用管理。 -/
def norm_9ba129a496f0_24 : Norm := ⟨"户外广告行政管理部门", "建立健全户外广告信用管理制度，引导企业加强信用管理", .require⟩
theorem cases_9ba129a496f0_24 : Cases norm_9ba129a496f0_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何单位和个人不得伪造、涂改、出租、出借、倒卖或者以其他形式转让《户外广告登记证》和《昆明市户外广告设施设置许可证》。 -/
def norm_9ba129a496f0_26 : Norm := ⟨"任何单位和个人", "伪造、涂改、出租、出借、倒卖或者以其他形式转让《户外广告登记证》和《昆明市户外广告设施设置许可证》", .forbid⟩
theorem cases_9ba129a496f0_26 : Cases norm_9ba129a496f0_26 .opposed .aligned := prohibition _ _

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
-/
/- 原文节选　第六条　公民应当遵守法律、法规，自觉遵守市民公约、村规民约、学生守则及行业规范，尊重公序良俗。 -/
def norm_7299504fe63b_6 : Norm := ⟨"公民", "遵守法律、法规，自觉遵守市民公约、村规民约、学生守则及行业规范，尊重公序良俗", .require⟩
theorem cases_7299504fe63b_6 : Cases norm_7299504fe63b_6 .aligned .opposed := obligation _ _

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
-/
/- 原文节选　第十条　旅游业监察人员应当经过培训考核，取得行政执法证后，方可从事旅游业监察工作。 -/
def norm_16951e37d460_10 : Norm := ⟨"旅游业监察人员", "经过培训考核，取得行政执法证后，方可从事旅游业监察工作", .require⟩
theorem cases_16951e37d460_10 : Cases norm_16951e37d460_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　旅游经营者和旅游从业人员应当依照国家标准、行业标准、地方标准和行业规范提供旅游服务。 -/
def norm_16951e37d460_16 : Norm := ⟨"旅游经营者和旅游从业人员", "依照国家标准、行业标准、地方标准和行业规范提供旅游服务", .require⟩
theorem cases_16951e37d460_16 : Cases norm_16951e37d460_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　旅游经营者和旅游从业人员应当接受旅游监察机构对旅游市场、旅游安全和旅游服务质量的检查，配合对旅游案件的调查处理。 -/
def norm_16951e37d460_18 : Norm := ⟨"旅游经营者和旅游从业人员", "接受旅游监察机构对旅游市场、旅游安全和旅游服务质量的检查，配合对旅游案件的调查处理", .require⟩
theorem cases_16951e37d460_18 : Cases norm_16951e37d460_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　旅行社和导游服务公司不得以质量保证金、押金等形式向导游、领队人员收取费用。 -/
def norm_16951e37d460_20 : Norm := ⟨"旅行社和导游服务公司", "以质量保证金、押金等形式向导游、领队人员收取费用", .forbid⟩
theorem cases_16951e37d460_20 : Cases norm_16951e37d460_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　任何单位和个人不得非法销售从景区、景点团购的优惠门票或者相关凭证。 -/
def norm_16951e37d460_23 : Norm := ⟨"任何单位和个人", "非法销售从景区、景点团购的优惠门票或者相关凭证", .forbid⟩
theorem cases_16951e37d460_23 : Cases norm_16951e37d460_23 .opposed .aligned := prohibition _ _

/- 《昆明市机动车客运行业治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d327ed125d
-/
/- 原文节选　第五条　客运机动车相关行业协会应当加强行业自律，协助公安部门做好机动车客运行业的治安管理工作。 -/
def norm_2ef9a32d987f_5 : Norm := ⟨"客运机动车相关行业协会", "加强行业自律，协助公安部门做好机动车客运行业的治安管理工作", .require⟩
theorem cases_2ef9a32d987f_5 : Cases norm_2ef9a32d987f_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　公安部门应当与机动车客运经营者签订《治安责任书》，落实治安管理责任制。 -/
def norm_2ef9a32d987f_10 : Norm := ⟨"公安部门", "与机动车客运经营者签订《治安责任书》，落实治安管理责任制", .require⟩
theorem cases_2ef9a32d987f_10 : Cases norm_2ef9a32d987f_10 .aligned .opposed := obligation _ _

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
-/
/- 原文节选　第五条　市人民政府应当将水源保护纳入国民经济和社会发展规划，建立水源保护投入机制和补偿机制，加大对水源保护区的扶持力度，加强基础设施建设，改善人民群众的生产、生活条件。 -/
def norm_846d07661d62_5 : Norm := ⟨"市人民政府", "将水源保护纳入国民经济和社会发展规划，建立水源保护投入机制和补偿机制，加大对水源保护区的扶持力度，加强基础设施建设，改善人民群众的生产、生活条件", .require⟩
theorem cases_846d07661d62_5 : Cases norm_846d07661d62_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府应当制定水源保护专项规划,领导水源保护区保护和污染防治工作，引导二、三级保护区农户调整产业结构，有计划地组织劳动力转移，安排一级保护区农户易地安置。 -/
def norm_846d07661d62_20 : Norm := ⟨"市人民政府", "制定水源保护专项规划,领导水源保护区保护和污染防治工作，引导二、三级保护区农户调整产业结构，有计划地组织劳动力转移，安排一级保护区农户易地安置", .require⟩
theorem cases_846d07661d62_20 : Cases norm_846d07661d62_20 .aligned .opposed := obligation _ _

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
-/
/- 原文节选　第二十五条　市级档案行政主管部门应当制定全市档案信息化建设规划，并按照分级管理的要求建设统一的档案信息资源共享平台。 -/
def norm_89fe06818301_25 : Norm := ⟨"市级档案行政主管部门", "制定全市档案信息化建设规划，并按照分级管理的要求建设统一的档案信息资源共享平台", .require⟩
theorem cases_89fe06818301_25 : Cases norm_89fe06818301_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市级档案行政主管部门应当会同相关部门，按照国家、省有关规定和业务规范，统一电子公文和电子档案的有关数据标准。 -/
def norm_89fe06818301_26 : Norm := ⟨"市级档案行政主管部门", "会同相关部门，按照国家、省有关规定和业务规范，统一电子公文和电子档案的有关数据标准", .require⟩
theorem cases_89fe06818301_26 : Cases norm_89fe06818301_26 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　档案行政主管部门应当协调各档案馆（室）之间信息资源的共享和交流，并对档案、文件信息资源的开发与利用工作进行指导。 -/
def norm_89fe06818301_40 : Norm := ⟨"档案行政主管部门", "协调各档案馆（室）之间信息资源的共享和交流，并对档案、文件信息资源的开发与利用工作进行指导", .require⟩
theorem cases_89fe06818301_40 : Cases norm_89fe06818301_40 .aligned .opposed := obligation _ _

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
-/
/- 原文节选　第四条　各级人民政府应当加强对殡葬工作的领导，制定本行政区域殡葬改革发展规划，纳入城乡规划，保障对殡葬事业的财政投入。 -/
def norm_966939bbf22f_4 : Norm := ⟨"各级人民政府", "加强对殡葬工作的领导，制定本行政区域殡葬改革发展规划，纳入城乡规划，保障对殡葬事业的财政投入", .require⟩
theorem cases_966939bbf22f_4 : Cases norm_966939bbf22f_4 .aligned .opposed := obligation _ _

/- 《昆明市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e80767273e
-/
/- 原文节选　第十四条　民办学校应当建立决策、执行、监督相对独立、相互支持的法人治理结构。 -/
def norm_21dfa473474e_14 : Norm := ⟨"民办学校", "建立决策、执行、监督相对独立、相互支持的法人治理结构", .require⟩
theorem cases_21dfa473474e_14 : Cases norm_21dfa473474e_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　民办学校应当建立与其办学层次、规模和专业设置相适应的教职工队伍，并依法与教职工签订聘用或者劳动合同。 -/
def norm_21dfa473474e_15 : Norm := ⟨"民办学校", "建立与其办学层次、规模和专业设置相适应的教职工队伍，并依法与教职工签订聘用或者劳动合同", .require⟩
theorem cases_21dfa473474e_15 : Cases norm_21dfa473474e_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　民办学校应当依法为教职工办理基本养老保险、基本医疗保险、失业保险、工伤保险、生育保险等社会保险和住房公积金。 -/
def norm_21dfa473474e_16 : Norm := ⟨"民办学校", "依法为教职工办理基本养老保险、基本医疗保险、失业保险、工伤保险、生育保险等社会保险和住房公积金", .require⟩
theorem cases_21dfa473474e_16 : Cases norm_21dfa473474e_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　民办学校应当加强安全教育和校园安全管理，建立风险防范和应急处置机制，并购买校方责任险。 -/
def norm_21dfa473474e_18 : Norm := ⟨"民办学校", "加强安全教育和校园安全管理，建立风险防范和应急处置机制，并购买校方责任险", .require⟩
theorem cases_21dfa473474e_18 : Cases norm_21dfa473474e_18 .aligned .opposed := obligation _ _

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
-/
/- 原文节选　第二十一条　任何单位和个人不得伪造、变造、买卖、骗领、转让、出租、出借、冒用《云南省居住证》。 -/
def norm_3ea0235e0099_21 : Norm := ⟨"任何单位和个人", "伪造、变造、买卖、骗领、转让、出租、出借、冒用《云南省居住证》", .forbid⟩
theorem cases_3ea0235e0099_21 : Cases norm_3ea0235e0099_21 .opposed .aligned := prohibition _ _

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
-/
/- 原文节选　第十六条　火灾高危单位应当强化人防、物防、技防措施，实行严格的消防安全管理，并按照国家的有关规定参加火灾公众责任保险。 -/
def norm_30b2145e9465_16 : Norm := ⟨"火灾高危单位", "强化人防、物防、技防措施，实行严格的消防安全管理，并按照国家的有关规定参加火灾公众责任保险", .require⟩
theorem cases_30b2145e9465_16 : Cases norm_30b2145e9465_16 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　学校和其他教育机构应当确定一名熟悉消防安全知识的教师担任消防安全课教员，根据不同年龄段学生的特点，开展火灾预防、用火用电知识和火场自救、逃生常识教育，每学年至少组织师生开展一次应急疏散演练。 -/
def norm_30b2145e9465_49 : Norm := ⟨"学校和其他教育机构", "确定一名熟悉消防安全知识的教师担任消防安全课教员，根据不同年龄段学生的特点，开展火灾预防、用火用电知识和火场自救、逃生常识教育，每学年至少组织师生开展一次应急疏散演练", .require⟩
theorem cases_30b2145e9465_49 : Cases norm_30b2145e9465_49 .aligned .opposed := obligation _ _

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
-/
/- 原文节选　第十四条　生产经营清真食品的单位和个人应当在生产经营场所的醒目位置悬挂《清真食品准营证》。 -/
def norm_9134a8b2eaa8_14 : Norm := ⟨"生产经营清真食品的单位和个人", "在生产经营场所的醒目位置悬挂《清真食品准营证》", .require⟩
theorem cases_9134a8b2eaa8_14 : Cases norm_9134a8b2eaa8_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　清真食品的生产经营者应当对员工进行相关法律、法规和民族政策的宣传教育。 -/
def norm_9134a8b2eaa8_22 : Norm := ⟨"清真食品的生产经营者", "对员工进行相关法律、法规和民族政策的宣传教育", .require⟩
theorem cases_9134a8b2eaa8_22 : Cases norm_9134a8b2eaa8_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　清真食品行业协会应当加强行业自律，负责行业技能培训，引导清真食品生产经营者依法生产经营。 -/
def norm_9134a8b2eaa8_28 : Norm := ⟨"清真食品行业协会", "加强行业自律，负责行业技能培训，引导清真食品生产经营者依法生产经营", .require⟩
theorem cases_9134a8b2eaa8_28 : Cases norm_9134a8b2eaa8_28 .aligned .opposed := obligation _ _

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
-/
/- 原文节选　第七条　燃气行业协会应当加强行业自律管理，促进燃气行业提高服务质量和安全技术水平。 -/
def norm_e1db376a4822_7 : Norm := ⟨"燃气行业协会", "加强行业自律管理，促进燃气行业提高服务质量和安全技术水平", .require⟩
theorem cases_e1db376a4822_7 : Cases norm_e1db376a4822_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　燃气经营者应当向用户提供经过具有相应资质的计量检测机构检定合格的燃气计量器具。 -/
def norm_e1db376a4822_24 : Norm := ⟨"燃气经营者", "向用户提供经过具有相应资质的计量检测机构检定合格的燃气计量器具", .require⟩
theorem cases_e1db376a4822_24 : Cases norm_e1db376a4822_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　燃气经营者应当建立健全燃气安全评估和风险管理体系。 -/
def norm_e1db376a4822_32 : Norm := ⟨"燃气经营者", "建立健全燃气安全评估和风险管理体系", .require⟩
theorem cases_e1db376a4822_32 : Cases norm_e1db376a4822_32 .aligned .opposed := obligation _ _

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
-/
/- 原文节选　第二十八条　集中空调通风系统管理单位应当按照集中空调通风系统卫生规范的要求，对集中空调通风系统进行清洗。 -/
def norm_52a38d29d67c_28 : Norm := ⟨"集中空调通风系统管理单位", "按照集中空调通风系统卫生规范的要求，对集中空调通风系统进行清洗", .require⟩
theorem cases_52a38d29d67c_28 : Cases norm_52a38d29d67c_28 .aligned .opposed := obligation _ _

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
-/
/- 原文节选　第六条　市人民政府应当加强物业管理工作的领导，将物业管理纳入本市现代服务业发展规划，建立综合协调机制，部署推进和协调物业管理各项工作。 -/
def norm_d9b6de488bcc_6 : Norm := ⟨"市人民政府", "加强物业管理工作的领导，将物业管理纳入本市现代服务业发展规划，建立综合协调机制，部署推进和协调物业管理各项工作", .require⟩
theorem cases_d9b6de488bcc_6 : Cases norm_d9b6de488bcc_6 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　业主委员会应当代表业主与业主共同选聘的物业服务人签订书面合同，就物业服务事项、服务质量、服务费用的标准和收取办法、维修资金的使用、服务用房的管理和使用、服务期限、服务交接等内容进行约定。 -/
def norm_d9b6de488bcc_37 : Norm := ⟨"业主委员会", "代表业主与业主共同选聘的物业服务人签订书面合同，就物业服务事项、服务质量、服务费用的标准和收取办法、维修资金的使用、服务用房的管理和使用、服务期限、服务交接等内容进行约定", .require⟩
theorem cases_d9b6de488bcc_37 : Cases norm_d9b6de488bcc_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　住房城乡建设部门应当根据物业服务合同履行、投诉处理、日常检查等情况和有关部门意见，采集相关信用信息，实施信用综合评价，依法依规公开企业信用记录和星级评价结果，依据信用评价对应信用星级，对物业服务人实施分级分类监管，建立联合守信激励和失信惩戒机制，建立行业信用档案，加强信用管理。 -/
def norm_d9b6de488bcc_39 : Norm := ⟨"住房城乡建设部门", "根据物业服务合同履行、投诉处理、日常检查等情况和有关部门意见，采集相关信用信息，实施信用综合评价，依法依规公开企业信用记录和星级评价结果，依据信用评价对应信用星级，对物业服务人实施分级分类监管，建立联合守信激励和失信惩戒机制，建立行业信用档案，加强信用管理", .require⟩
theorem cases_d9b6de488bcc_39 : Cases norm_d9b6de488bcc_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　业主应当根据物业服务合同的约定支付物业服务费用。 -/
def norm_d9b6de488bcc_40 : Norm := ⟨"业主", "根据物业服务合同的约定支付物业服务费用", .require⟩
theorem cases_d9b6de488bcc_40 : Cases norm_d9b6de488bcc_40 .aligned .opposed := obligation _ _

/- 《昆明市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ad764fc6047
-/
/- 原文节选　第五条　市人民政府应当加强血站建设，配备与卫生事业发展相适应的人员、设施、设备和试剂耗材，保障采供血工作正常运行。 -/
def norm_3ec540925055_5 : Norm := ⟨"市人民政府", "加强血站建设，配备与卫生事业发展相适应的人员、设施、设备和试剂耗材，保障采供血工作正常运行", .require⟩
theorem cases_3ec540925055_5 : Cases norm_3ec540925055_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　公安机关交通管理部门应当保障执行紧急任务的急救送血车优先通行。 -/
def norm_3ec540925055_7 : Norm := ⟨"公安机关交通管理部门", "保障执行紧急任务的急救送血车优先通行", .require⟩
theorem cases_3ec540925055_7 : Cases norm_3ec540925055_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　卫生行政管理部门应当将献血相关知识纳入公共卫生健康教育，增强城乡居民无偿献血意识。 -/
def norm_3ec540925055_8 : Norm := ⟨"卫生行政管理部门", "将献血相关知识纳入公共卫生健康教育，增强城乡居民无偿献血意识", .require⟩
theorem cases_3ec540925055_8 : Cases norm_3ec540925055_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　医疗机构应当科学、合理用血，加强临床用血管理，保障临床用血安全。 -/
def norm_3ec540925055_13 : Norm := ⟨"医疗机构", "科学、合理用血，加强临床用血管理，保障临床用血安全", .require⟩
theorem cases_3ec540925055_13 : Cases norm_3ec540925055_13 .aligned .opposed := obligation _ _

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
-/
/- 原文节选　第十二条　市城市管理部门应当根据经济社会发展和生态环境保护需要，组织编制本市生活垃圾处理相关专项规划，报市人民政府批准后组织实施。 -/
def norm_8e05d4791ce3_12 : Norm := ⟨"市城市管理部门", "根据经济社会发展和生态环境保护需要，组织编制本市生活垃圾处理相关专项规划，报市人民政府批准后组织实施", .require⟩
theorem cases_8e05d4791ce3_12 : Cases norm_8e05d4791ce3_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　生产经营者应当遵守限制商品过度包装的强制性标准，避免过度包装。 -/
def norm_8e05d4791ce3_18 : Norm := ⟨"生产经营者", "遵守限制商品过度包装的强制性标准，避免过度包装", .require⟩
theorem cases_8e05d4791ce3_18 : Cases norm_8e05d4791ce3_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　餐饮服务经营者应当在用餐场所显著位置设置提示牌，引导消费者养成节约习惯，提示适量点餐、取餐，防止餐饮浪费行为。 -/
def norm_8e05d4791ce3_20 : Norm := ⟨"餐饮服务经营者", "在用餐场所显著位置设置提示牌，引导消费者养成节约习惯，提示适量点餐、取餐，防止餐饮浪费行为", .require⟩
theorem cases_8e05d4791ce3_20 : Cases norm_8e05d4791ce3_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　城市管理部门应当会同相关部门向社会公布举报电话、信箱、网站和电子邮件地址，依法及时处理有关生活垃圾管理方面的举报，并对举报人信息保密。 -/
def norm_8e05d4791ce3_36 : Norm := ⟨"城市管理部门", "会同相关部门向社会公布举报电话、信箱、网站和电子邮件地址，依法及时处理有关生活垃圾管理方面的举报，并对举报人信息保密", .require⟩
theorem cases_8e05d4791ce3_36 : Cases norm_8e05d4791ce3_36 .aligned .opposed := obligation _ _

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
-/
/- 原文节选　第十三条　知识产权行政管理部门应当优先对促进经济转型升级有重大影响的主导优势产业和战略性新兴产业的技术创新给予重点支持。 -/
def norm_6932ab7639aa_13 : Norm := ⟨"知识产权行政管理部门", "优先对促进经济转型升级有重大影响的主导优势产业和战略性新兴产业的技术创新给予重点支持", .require⟩
theorem cases_6932ab7639aa_13 : Cases norm_6932ab7639aa_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　知识产权行政管理部门应当扶持和发展知识产权中介服务机构，规范知识产权代理、服务贸易、资产评估、信息咨询等中介服务行为，并加强指导和监督。 -/
def norm_6932ab7639aa_18 : Norm := ⟨"知识产权行政管理部门", "扶持和发展知识产权中介服务机构，规范知识产权代理、服务贸易、资产评估、信息咨询等中介服务行为，并加强指导和监督", .require⟩
theorem cases_6932ab7639aa_18 : Cases norm_6932ab7639aa_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　知识产权行政管理部门应当建立健全知识产权行政执法协作与联动机制，完善知识产权保护的信息共享和工作通报制度。 -/
def norm_6932ab7639aa_23 : Norm := ⟨"知识产权行政管理部门", "建立健全知识产权行政执法协作与联动机制，完善知识产权保护的信息共享和工作通报制度", .require⟩
theorem cases_6932ab7639aa_23 : Cases norm_6932ab7639aa_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　知识产权行政管理部门应当建立侵犯知识产权行为举报制度，受理有关举报、投诉，及时查处侵犯知识产权行为。 -/
def norm_6932ab7639aa_24 : Norm := ⟨"知识产权行政管理部门", "建立侵犯知识产权行为举报制度，受理有关举报、投诉，及时查处侵犯知识产权行为", .require⟩
theorem cases_6932ab7639aa_24 : Cases norm_6932ab7639aa_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　知识产权行政管理部门应当建立知识产权维权援助机制，受理维权援助申请，提供知识产权法律事务咨询、纠纷解决方案和调解等公共服务。 -/
def norm_6932ab7639aa_25 : Norm := ⟨"知识产权行政管理部门", "建立知识产权维权援助机制，受理维权援助申请，提供知识产权法律事务咨询、纠纷解决方案和调解等公共服务", .require⟩
theorem cases_6932ab7639aa_25 : Cases norm_6932ab7639aa_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　知识产权行政管理部门应当对知识产权国外保护工作提供指导和支持，引导权利人及时进行知识产权海关保护备案。 -/
def norm_6932ab7639aa_28 : Norm := ⟨"知识产权行政管理部门", "对知识产权国外保护工作提供指导和支持，引导权利人及时进行知识产权海关保护备案", .require⟩
theorem cases_6932ab7639aa_28 : Cases norm_6932ab7639aa_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　知识产权行政管理部门应当加强广播、电视和互联网上网服务营业场所的知识产权管理，查处在广播、电视、网络上销售侵犯知识产权商品的行为。 -/
def norm_6932ab7639aa_29 : Norm := ⟨"知识产权行政管理部门", "加强广播、电视和互联网上网服务营业场所的知识产权管理，查处在广播、电视、网络上销售侵犯知识产权商品的行为", .require⟩
theorem cases_6932ab7639aa_29 : Cases norm_6932ab7639aa_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　司法机关应当加强对知识产权的司法保护，依法惩处侵犯知识产权的违法行为，保护知识产权权利人的合法权益。 -/
def norm_6932ab7639aa_32 : Norm := ⟨"司法机关", "加强对知识产权的司法保护，依法惩处侵犯知识产权的违法行为，保护知识产权权利人的合法权益", .require⟩
theorem cases_6932ab7639aa_32 : Cases norm_6932ab7639aa_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　行业组织应当加强行业内知识产权工作的监督和引导，并接受知识产权行政管理部门的监管和指导。 -/
def norm_6932ab7639aa_33 : Norm := ⟨"行业组织", "加强行业内知识产权工作的监督和引导，并接受知识产权行政管理部门的监管和指导", .require⟩
theorem cases_6932ab7639aa_33 : Cases norm_6932ab7639aa_33 .aligned .opposed := obligation _ _

/- 《昆明市石寨山大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c
-/
/- 原文节选　第五条　昆明市人民政府应当加强对石寨山大遗址保护利用工作的领导，建立石寨山大遗址保护工作协调机制，研究、解决石寨山大遗址保护利用工作中的重大问题，将石寨山大遗址的保护利用纳入本级国民经济和社会发展、国土空间等相关规划，所需经费列入本级财政预算。 -/
def norm_f78206499c73_5 : Norm := ⟨"昆明市人民政府", "加强对石寨山大遗址保护利用工作的领导，建立石寨山大遗址保护工作协调机制，研究、解决石寨山大遗址保护利用工作中的重大问题，将石寨山大遗址的保护利用纳入本级国民经济和社会发展、国土空间等相关规划，所需经费列入本级财政预算", .require⟩
theorem cases_f78206499c73_5 : Cases norm_f78206499c73_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　昆明市和晋宁区人民政府文物行政部门应当依法做好石寨山古墓群与河泊所遗址保护规划的组织编制工作，并按照有关规定报请批准、公布。 -/
def norm_f78206499c73_10 : Norm := ⟨"昆明市和晋宁区人民政府文物行政部门", "依法做好石寨山古墓群与河泊所遗址保护规划的组织编制工作，并按照有关规定报请批准、公布", .require⟩
theorem cases_f78206499c73_10 : Cases norm_f78206499c73_10 .aligned .opposed := obligation _ _

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
-/
/- 原文节选　第二十三条　石林彝族自治县人民政府应当确定石林风景名胜区保护管理目标，并负责监督、检查本条例的实施情况，向昆明市人民政府报告。 -/
def norm_55771e4f3040_23 : Norm := ⟨"石林彝族自治县人民政府", "确定石林风景名胜区保护管理目标，并负责监督、检查本条例的实施情况，向昆明市人民政府报告", .require⟩
theorem cases_55771e4f3040_23 : Cases norm_55771e4f3040_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　石林风景名胜区管理机构应当建立健全安全管理、监测、预警制度，制定自然灾害等突发事件的具体应急预案。 -/
def norm_55771e4f3040_24 : Norm := ⟨"石林风景名胜区管理机构", "建立健全安全管理、监测、预警制度，制定自然灾害等突发事件的具体应急预案", .require⟩
theorem cases_55771e4f3040_24 : Cases norm_55771e4f3040_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　石林风景名胜区管理机构应当科学合理地确定各景区、景点的游客容量和游览路线，制定疏导游客的具体方案，设置路标路牌、公共服务、地质科普和安全警示等标志。 -/
def norm_55771e4f3040_25 : Norm := ⟨"石林风景名胜区管理机构", "科学合理地确定各景区、景点的游客容量和游览路线，制定疏导游客的具体方案，设置路标路牌、公共服务、地质科普和安全警示等标志", .require⟩
theorem cases_55771e4f3040_25 : Cases norm_55771e4f3040_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　石林风景名胜区管理机构应当组织协调各有关部门建立健全封山育林、护林防火和病虫害防治的工作机制。 -/
def norm_55771e4f3040_26 : Norm := ⟨"石林风景名胜区管理机构", "组织协调各有关部门建立健全封山育林、护林防火和病虫害防治的工作机制", .require⟩
theorem cases_55771e4f3040_26 : Cases norm_55771e4f3040_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　石林风景名胜区管理机构应当组织协调各有关部门，加强对风景名胜区内的环境卫生、饮食安全和服务质量的监督、检查。 -/
def norm_55771e4f3040_27 : Norm := ⟨"石林风景名胜区管理机构", "组织协调各有关部门，加强对风景名胜区内的环境卫生、饮食安全和服务质量的监督、检查", .require⟩
theorem cases_55771e4f3040_27 : Cases norm_55771e4f3040_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　石林风景名胜区管理机构应当协助公安部门加强石林风景名胜区的治安管理，确保游客的人身安全和国家、集体、个人的财产安全。 -/
def norm_55771e4f3040_28 : Norm := ⟨"石林风景名胜区管理机构", "协助公安部门加强石林风景名胜区的治安管理，确保游客的人身安全和国家、集体、个人的财产安全", .require⟩
theorem cases_55771e4f3040_28 : Cases norm_55771e4f3040_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　进入石林风景名胜区游览区的人员应当按照规定购买门票。 -/
def norm_55771e4f3040_31 : Norm := ⟨"进入石林风景名胜区游览区的人员", "按照规定购买门票", .require⟩
theorem cases_55771e4f3040_31 : Cases norm_55771e4f3040_31 .aligned .opposed := obligation _ _

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
-/
/- 原文节选　第二十六条　医疗保障经办机构应当定期向社会公开社会医疗保险基金的收入、支出、结余等情况，接受社会监督。 -/
def norm_b32455d340b4_26 : Norm := ⟨"医疗保障经办机构", "定期向社会公开社会医疗保险基金的收入、支出、结余等情况，接受社会监督", .require⟩
theorem cases_b32455d340b4_26 : Cases norm_b32455d340b4_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　医疗保障经办机构应当建立健全业务、财务、安全和风险管理制度，负责参保登记、个人权益记录、医疗保险关系转移接续办理、协议管理、费用监控、基金拨付、待遇审核及支付、经办稽核、异地就医和医疗费用结算管理等工作。 -/
def norm_b32455d340b4_27 : Norm := ⟨"医疗保障经办机构", "建立健全业务、财务、安全和风险管理制度，负责参保登记、个人权益记录、医疗保险关系转移接续办理、协议管理、费用监控、基金拨付、待遇审核及支付、经办稽核、异地就医和医疗费用结算管理等工作", .require⟩
theorem cases_b32455d340b4_27 : Cases norm_b32455d340b4_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　医疗保障行政部门应当加强对纳入社会医疗保险基金支付范围的医疗服务行为和医疗费用的监督，规范医疗保障经办业务，依法查处违法使用社会医疗保险基金的行为。 -/
def norm_b32455d340b4_36 : Norm := ⟨"医疗保障行政部门", "加强对纳入社会医疗保险基金支付范围的医疗服务行为和医疗费用的监督，规范医疗保障经办业务，依法查处违法使用社会医疗保险基金的行为", .require⟩
theorem cases_b32455d340b4_36 : Cases norm_b32455d340b4_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　医疗保障经办机构应当加强对定点医药机构的协议管理。 -/
def norm_b32455d340b4_39 : Norm := ⟨"医疗保障经办机构", "加强对定点医药机构的协议管理", .require⟩
theorem cases_b32455d340b4_39 : Cases norm_b32455d340b4_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　医疗保障部门应当会同发展改革、卫生健康、市场监管等有关部门，加强对参保人员、参保单位、定点医药机构及其工作人员的信用管理，完善医疗保障信息归集、信用评价机制，将信用评价结果与定点医药机构绩效考评相结合，依法实施守信联合激励和失信联合惩戒。 -/
def norm_b32455d340b4_40 : Norm := ⟨"医疗保障部门", "会同发展改革、卫生健康、市场监管等有关部门，加强对参保人员、参保单位、定点医药机构及其工作人员的信用管理，完善医疗保障信息归集、信用评价机制，将信用评价结果与定点医药机构绩效考评相结合，依法实施守信联合激励和失信联合惩戒", .require⟩
theorem cases_b32455d340b4_40 : Cases norm_b32455d340b4_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　医疗保障行政部门应当建立社会医疗保险基金社会监督员制度，聘请人大代表、政协委员、参保人员代表和新闻媒体代表等担任社会监督员，对医疗保障经办机构、定点医药机构、参保人员等进行监督。 -/
def norm_b32455d340b4_41 : Norm := ⟨"医疗保障行政部门", "建立社会医疗保险基金社会监督员制度，聘请人大代表、政协委员、参保人员代表和新闻媒体代表等担任社会监督员，对医疗保障经办机构、定点医药机构、参保人员等进行监督", .require⟩
theorem cases_b32455d340b4_41 : Cases norm_b32455d340b4_41 .aligned .opposed := obligation _ _

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
-/
/- 原文节选　第十三条　市人民政府应当加强对基础研究的支持和投入，鼓励科学技术研究开发机构、高等学校、企业和其他社会力量发挥自身优势，大力培养基础研究人才，引导社会力量多渠道、多方式投入基础研究。 -/
def norm_9a320f1e1525_13 : Norm := ⟨"市人民政府", "加强对基础研究的支持和投入，鼓励科学技术研究开发机构、高等学校、企业和其他社会力量发挥自身优势，大力培养基础研究人才，引导社会力量多渠道、多方式投入基础研究", .require⟩
theorem cases_9a320f1e1525_13 : Cases norm_9a320f1e1525_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　国有企业应当按照规定建立健全激励技术创新的研究开发投入制度、分配制度和考核评价制度，完善激励约束机制。 -/
def norm_9a320f1e1525_24 : Norm := ⟨"国有企业", "按照规定建立健全激励技术创新的研究开发投入制度、分配制度和考核评价制度，完善激励约束机制", .require⟩
theorem cases_9a320f1e1525_24 : Cases norm_9a320f1e1525_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府应当建立科技创新专家咨询制度，开展科技创新重大战略问题研究和决策咨询。 -/
def norm_9a320f1e1525_39 : Norm := ⟨"市人民政府", "建立科技创新专家咨询制度，开展科技创新重大战略问题研究和决策咨询", .require⟩
theorem cases_9a320f1e1525_39 : Cases norm_9a320f1e1525_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市人民政府应当完善科研项目组织管理方式，建立新型科研项目形成机制，通过需求征集、技术评估等方式公开发布任务，引导有能力的创新主体开展技术攻关和成果转化。 -/
def norm_9a320f1e1525_40 : Norm := ⟨"市人民政府", "完善科研项目组织管理方式，建立新型科研项目形成机制，通过需求征集、技术评估等方式公开发布任务，引导有能力的创新主体开展技术攻关和成果转化", .require⟩
theorem cases_9a320f1e1525_40 : Cases norm_9a320f1e1525_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　科学技术主管部门应当建立以结果管理为导向的科学技术计划项目管理制度，健全科学技术计划项目立项、执行、验收等制度。 -/
def norm_9a320f1e1525_41 : Norm := ⟨"科学技术主管部门", "建立以结果管理为导向的科学技术计划项目管理制度，健全科学技术计划项目立项、执行、验收等制度", .require⟩
theorem cases_9a320f1e1525_41 : Cases norm_9a320f1e1525_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　科学技术主管部门应当完善科研经费管理，简化经费预算编制，扩大科研单位经费管理使用自主权。 -/
def norm_9a320f1e1525_42 : Norm := ⟨"科学技术主管部门", "完善科研经费管理，简化经费预算编制，扩大科研单位经费管理使用自主权", .require⟩
theorem cases_9a320f1e1525_42 : Cases norm_9a320f1e1525_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　科学技术等主管部门应当加强财政性科学技术资金统筹，建立和完善绩效管理制度，提高资金配置效率和使用效益。 -/
def norm_9a320f1e1525_43 : Norm := ⟨"科学技术等主管部门", "加强财政性科学技术资金统筹，建立和完善绩效管理制度，提高资金配置效率和使用效益", .require⟩
theorem cases_9a320f1e1525_43 : Cases norm_9a320f1e1525_43 .aligned .opposed := obligation _ _

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
-/
/- 原文节选　第二十三条　民政部门应当将贫困老年人的救助纳入城乡社会救助体系，按照规定将符合条件的老年人纳入最低生活保障、特困人员救助供养等社会保障范围，对生活无着的流浪乞讨老年人进行救助。 -/
def norm_5e3c948f57b0_23 : Norm := ⟨"民政部门", "将贫困老年人的救助纳入城乡社会救助体系，按照规定将符合条件的老年人纳入最低生活保障、特困人员救助供养等社会保障范围，对生活无着的流浪乞讨老年人进行救助", .require⟩
theorem cases_5e3c948f57b0_23 : Cases norm_5e3c948f57b0_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　人民调解委员会应当优先受理老年人的调解申请并优先及时进行调解。 -/
def norm_5e3c948f57b0_33 : Norm := ⟨"人民调解委员会", "优先受理老年人的调解申请并优先及时进行调解", .require⟩
theorem cases_5e3c948f57b0_33 : Cases norm_5e3c948f57b0_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　设立养老机构应当依法进行登记，并按照规定向民政部门办理备案。 -/
def norm_5e3c948f57b0_43 : Norm := ⟨"设立养老机构", "依法进行登记，并按照规定向民政部门办理备案", .require⟩
theorem cases_5e3c948f57b0_43 : Cases norm_5e3c948f57b0_43 .aligned .opposed := obligation _ _

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
-/
/- 原文节选　第九条　任何单位和个人应当依法履行节能义务，有权举报浪费能源的行为。 -/
def norm_961704906fb9_9 : Norm := ⟨"任何单位和个人", "依法履行节能义务，有权举报浪费能源的行为", .require⟩
theorem cases_961704906fb9_9 : Cases norm_961704906fb9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　用能单位应当严格执行国家、行业的单位产品能源消耗限额标准，开展能效对标管理。 -/
def norm_961704906fb9_14 : Norm := ⟨"用能单位", "严格执行国家、行业的单位产品能源消耗限额标准，开展能效对标管理", .require⟩
theorem cases_961704906fb9_14 : Cases norm_961704906fb9_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　节能行政主管部门应当建立和完善节能服务平台，鼓励社会节能服务机构为用能单位提供节能咨询、设计、评估、检测、审计、认证、培训和推广合同能源管理等服务。 -/
def norm_961704906fb9_20 : Norm := ⟨"节能行政主管部门", "建立和完善节能服务平台，鼓励社会节能服务机构为用能单位提供节能咨询、设计、评估、检测、审计、认证、培训和推广合同能源管理等服务", .require⟩
theorem cases_961704906fb9_20 : Cases norm_961704906fb9_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　重点用能单位应当建立健全节能管理体系，设立能源管理和能源计量岗位，确定能源管理和能源计量人员，对本单位用能状况进行分析、评价，定期向当地节能行政主管部门提出本单位能源利用状况报告和改进措施。 -/
def norm_961704906fb9_21 : Norm := ⟨"重点用能单位", "建立健全节能管理体系，设立能源管理和能源计量岗位，确定能源管理和能源计量人员，对本单位用能状况进行分析、评价，定期向当地节能行政主管部门提出本单位能源利用状况报告和改进措施", .require⟩
theorem cases_961704906fb9_21 : Cases norm_961704906fb9_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　重点用能单位应当制定年度节能计划，对各类能源的消费实行分类计量和统计，完善能源统计台帐，确保能源消费统计数据真实、完整，并采取节能措施，落实节能目标责任制。 -/
def norm_961704906fb9_22 : Norm := ⟨"重点用能单位", "制定年度节能计划，对各类能源的消费实行分类计量和统计，完善能源统计台帐，确保能源消费统计数据真实、完整，并采取节能措施，落实节能目标责任制", .require⟩
theorem cases_961704906fb9_22 : Cases norm_961704906fb9_22 .aligned .opposed := obligation _ _

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
-/
/- 原文节选　第十二条　公安机关交通管理部门应当加强对摩托车的管理，控制在市区行驶的摩托车数量。 -/
def norm_fbea430a187b_12 : Norm := ⟨"公安机关交通管理部门", "加强对摩托车的管理，控制在市区行驶的摩托车数量", .require⟩
theorem cases_fbea430a187b_12 : Cases norm_fbea430a187b_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　公安机关交通管理部门应当逐步推行电子行驶证、电子驾驶证管理，建立电子档案及电子签名。 -/
def norm_fbea430a187b_13 : Norm := ⟨"公安机关交通管理部门", "逐步推行电子行驶证、电子驾驶证管理，建立电子档案及电子签名", .require⟩
theorem cases_fbea430a187b_13 : Cases norm_fbea430a187b_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市工商行政管理部门应当加强电动自行车及其蓄电池等有关产品销售市场和售后服务的监督管理工作。 -/
def norm_fbea430a187b_18 : Norm := ⟨"市工商行政管理部门", "加强电动自行车及其蓄电池等有关产品销售市场和售后服务的监督管理工作", .require⟩
theorem cases_fbea430a187b_18 : Cases norm_fbea430a187b_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　高速公路经营单位应当维护高速公路上的交通设施，保持设施完好并正常运行，及时发布施工路况信息。 -/
def norm_fbea430a187b_24 : Norm := ⟨"高速公路经营单位", "维护高速公路上的交通设施，保持设施完好并正常运行，及时发布施工路况信息", .require⟩
theorem cases_fbea430a187b_24 : Cases norm_fbea430a187b_24 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　公安机关交通管理部门应当建立道路交通通行状况实时监测机制，利用互联网、移动终端应用软件、交通引导显示屏等媒介，及时发布实时路况、交通拥堵指数、停车泊位使用等情况，为社会公众提供信息引导服务。 -/
def norm_fbea430a187b_51 : Norm := ⟨"公安机关交通管理部门", "建立道路交通通行状况实时监测机制，利用互联网、移动终端应用软件、交通引导显示屏等媒介，及时发布实时路况、交通拥堵指数、停车泊位使用等情况，为社会公众提供信息引导服务", .require⟩
theorem cases_fbea430a187b_51 : Cases norm_fbea430a187b_51 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　公安机关交通管理部门应当严格、规范、公正、文明执法，加强交通警察的管理、教育和培训、考核。 -/
def norm_fbea430a187b_64 : Norm := ⟨"公安机关交通管理部门", "严格、规范、公正、文明执法，加强交通警察的管理、教育和培训、考核", .require⟩
theorem cases_fbea430a187b_64 : Cases norm_fbea430a187b_64 .aligned .opposed := obligation _ _

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
-/
/- 原文节选　第十四条　国家工作人员应当遵守法律、法规和其他相关规定，加强自我防范，接受预防职务犯罪教育、监督和管理。 -/
def norm_42ecadf79dfa_14 : Norm := ⟨"国家工作人员", "遵守法律、法规和其他相关规定，加强自我防范，接受预防职务犯罪教育、监督和管理", .require⟩
theorem cases_42ecadf79dfa_14 : Cases norm_42ecadf79dfa_14 .aligned .opposed := obligation _ _

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
-/
/- 原文节选　第五条　市人民政府应当制定促进高新区发展的各项优惠政策，鼓励和支持高新区的体制机制创新，督促和协调高新区所在地的人民政府和市人民政府各相关行政管理部门为高新区的发展创造良好的投资与经营环境。 -/
def norm_6603e1f86389_5 : Norm := ⟨"市人民政府", "制定促进高新区发展的各项优惠政策，鼓励和支持高新区的体制机制创新，督促和协调高新区所在地的人民政府和市人民政府各相关行政管理部门为高新区的发展创造良好的投资与经营环境", .require⟩
theorem cases_6603e1f86389_5 : Cases norm_6603e1f86389_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　管委会及设在高新区内的分支机构和派出机构应当向社会公开并及时更新相关优惠政策、行政管理事项、收费项目与标准、办事程序、服务承诺等信息，优化审批流程，提高行政效率。 -/
def norm_6603e1f86389_9 : Norm := ⟨"管委会及设在高新区内的分支机构和派出机构", "向社会公开并及时更新相关优惠政策、行政管理事项、收费项目与标准、办事程序、服务承诺等信息，优化审批流程，提高行政效率", .require⟩
theorem cases_6603e1f86389_9 : Cases norm_6603e1f86389_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　高新区的企业应当按照国家有关规定，向管委会报送统计报表。 -/
def norm_6603e1f86389_18 : Norm := ⟨"高新区的企业", "按照国家有关规定，向管委会报送统计报表", .require⟩
theorem cases_6603e1f86389_18 : Cases norm_6603e1f86389_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　高新区的企业应当增强原始创新能力和核心竞争力、促进产品升级换代和知名品牌的形成。 -/
def norm_6603e1f86389_19 : Norm := ⟨"高新区的企业", "增强原始创新能力和核心竞争力、促进产品升级换代和知名品牌的形成", .require⟩
theorem cases_6603e1f86389_19 : Cases norm_6603e1f86389_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　高新区的企业应当依法参加社会保险统筹，执行国家有关劳动用工、劳资福利的规定，实行安全生产和劳动保护，保障劳动者的合法权益。 -/
def norm_6603e1f86389_21 : Norm := ⟨"高新区的企业", "依法参加社会保险统筹，执行国家有关劳动用工、劳资福利的规定，实行安全生产和劳动保护，保障劳动者的合法权益", .require⟩
theorem cases_6603e1f86389_21 : Cases norm_6603e1f86389_21 .aligned .opposed := obligation _ _

end LocalLaw.Duty
