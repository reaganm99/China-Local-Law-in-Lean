import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
-/
/- 原文节选　第六条　学校应当履行校园安全管理主体责任，落实校园安全书记、校长（园长）负责制。 -/
def norm_f3cca04da104_6 : Norm := ⟨"学校", "履行校园安全管理主体责任，落实校园安全书记、校长（园长）负责制", .require⟩
theorem cases_f3cca04da104_6 : Cases norm_f3cca04da104_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　消防救援机构应当对学校遵守消防法律、法规的情况进行监督检查，定期到学校宣传消防安全知识，指导学校开展应急演练，落实消防安全责任，消除消防隐患。 -/
def norm_f3cca04da104_13 : Norm := ⟨"消防救援机构", "对学校遵守消防法律、法规的情况进行监督检查，定期到学校宣传消防安全知识，指导学校开展应急演练，落实消防安全责任，消除消防隐患", .require⟩
theorem cases_f3cca04da104_13 : Cases norm_f3cca04da104_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　学校应当对学生和教职工进行安全教育，将防范诈骗、溺水、欺凌、暴力、毒品、性侵害、网络沉迷，以及食品药品安全、交通安全、网络安全等纳入校本培训和教育教学计划。 -/
def norm_f3cca04da104_18 : Norm := ⟨"学校", "对学生和教职工进行安全教育，将防范诈骗、溺水、欺凌、暴力、毒品、性侵害、网络沉迷，以及食品药品安全、交通安全、网络安全等纳入校本培训和教育教学计划", .require⟩
theorem cases_f3cca04da104_18 : Cases norm_f3cca04da104_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　学校应当按照规定在校园主要区域和重点场所安装视频监控和一键式报警装置。 -/
def norm_f3cca04da104_20 : Norm := ⟨"学校", "按照规定在校园主要区域和重点场所安装视频监控和一键式报警装置", .require⟩
theorem cases_f3cca04da104_20 : Cases norm_f3cca04da104_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　学校应当合理确定学生日常入校、离校时段。 -/
def norm_f3cca04da104_23 : Norm := ⟨"学校", "合理确定学生日常入校、离校时段", .require⟩
theorem cases_f3cca04da104_23 : Cases norm_f3cca04da104_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　学校应当建立学生考勤制度，及时将学生未按时到校、擅自离校、失去联系等异常情况告知学生监护人，并采取处置措施，必要时向公安机关请求帮助。 -/
def norm_f3cca04da104_25 : Norm := ⟨"学校", "建立学生考勤制度，及时将学生未按时到校、擅自离校、失去联系等异常情况告知学生监护人，并采取处置措施，必要时向公安机关请求帮助", .require⟩
theorem cases_f3cca04da104_25 : Cases norm_f3cca04da104_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　学校应当加强食品安全管理，实行餐具消毒，执行物资定点采购和索证、查验、登记、留样等制度，保证可追溯。 -/
def norm_f3cca04da104_26 : Norm := ⟨"学校", "加强食品安全管理，实行餐具消毒，执行物资定点采购和索证、查验、登记、留样等制度，保证可追溯", .require⟩
theorem cases_f3cca04da104_26 : Cases norm_f3cca04da104_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　学校应当合理确定准许机动车、电动自行车行使的时间、限速、路线和停车、装卸货区域等，并设置明显标志和减速带。 -/
def norm_f3cca04da104_27 : Norm := ⟨"学校", "合理确定准许机动车、电动自行车行使的时间、限速、路线和停车、装卸货区域等，并设置明显标志和减速带", .require⟩
theorem cases_f3cca04da104_27 : Cases norm_f3cca04da104_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　学校应当建立健全宿舍安全管理制度，明确专人负责住宿学生的生活管理，落实值班、巡查等安全保卫责任。 -/
def norm_f3cca04da104_29 : Norm := ⟨"学校", "建立健全宿舍安全管理制度，明确专人负责住宿学生的生活管理，落实值班、巡查等安全保卫责任", .require⟩
theorem cases_f3cca04da104_29 : Cases norm_f3cca04da104_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　学校应当制定公共卫生事件应急预案，开展公共卫生安全教育，做好学生免疫、通风消毒、因病缺勤登记、病因追踪等工作。 -/
def norm_f3cca04da104_30 : Norm := ⟨"学校", "制定公共卫生事件应急预案，开展公共卫生安全教育，做好学生免疫、通风消毒、因病缺勤登记、病因追踪等工作", .require⟩
theorem cases_f3cca04da104_30 : Cases norm_f3cca04da104_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　学校应当建立健全防治学生欺凌和暴力行为工作制度，及时排查化解矛盾纠纷，防范学生欺凌和暴力行为的发生。 -/
def norm_f3cca04da104_32 : Norm := ⟨"学校", "建立健全防治学生欺凌和暴力行为工作制度，及时排查化解矛盾纠纷，防范学生欺凌和暴力行为的发生", .require⟩
theorem cases_f3cca04da104_32 : Cases norm_f3cca04da104_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　学校应当建立家校联系制度，及时向学生监护人告知学校安全制度和学生遵守情况，定期听取学生监护人对学校安全工作的意见建议。 -/
def norm_f3cca04da104_34 : Norm := ⟨"学校", "建立家校联系制度，及时向学生监护人告知学校安全制度和学生遵守情况，定期听取学生监护人对学校安全工作的意见建议", .require⟩
theorem cases_f3cca04da104_34 : Cases norm_f3cca04da104_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　学校应当投保校方责任保险。 -/
def norm_f3cca04da104_35 : Norm := ⟨"学校", "投保校方责任保险", .require⟩
theorem cases_f3cca04da104_35 : Cases norm_f3cca04da104_35 .aligned .opposed := obligation _ _

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
-/
/- 原文节选　第十条　任何单位和个人不得擅自改变中小学校、幼儿园专项规划。 -/
def norm_ac034c418a84_10 : Norm := ⟨"任何单位和个人", "擅自改变中小学校、幼儿园专项规划", .forbid⟩
theorem cases_ac034c418a84_10 : Cases norm_ac034c418a84_10 .opposed .aligned := prohibition _ _

/- 原文节选　第十一条　自然资源和规划主管部门应当将中小学校、幼儿园专项规划的有关内容纳入控制性详细规划，保障中小学校、幼儿园建设用地。 -/
def norm_ac034c418a84_11 : Norm := ⟨"自然资源和规划主管部门", "将中小学校、幼儿园专项规划的有关内容纳入控制性详细规划，保障中小学校、幼儿园建设用地", .require⟩
theorem cases_ac034c418a84_11 : Cases norm_ac034c418a84_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　自然资源和规划主管部门应当根据用地需求，及时将规划预留的中小学校、幼儿园建设用地进行储备、供应。 -/
def norm_ac034c418a84_13 : Norm := ⟨"自然资源和规划主管部门", "根据用地需求，及时将规划预留的中小学校、幼儿园建设用地进行储备、供应", .require⟩
theorem cases_ac034c418a84_13 : Cases norm_ac034c418a84_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　开发建设单位应当按照建设工程规划许可证的规定配建中小学校、幼儿园，并在施工现场和房屋销售现场公示配建中小学校、幼儿园的总平面图、建设时序、产权归属及无偿移交等内容。 -/
def norm_ac034c418a84_29 : Norm := ⟨"开发建设单位", "按照建设工程规划许可证的规定配建中小学校、幼儿园，并在施工现场和房屋销售现场公示配建中小学校、幼儿园的总平面图、建设时序、产权归属及无偿移交等内容", .require⟩
theorem cases_ac034c418a84_29 : Cases norm_ac034c418a84_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　自然资源和规划主管部门应当对开发建设单位配建的中小学校、幼儿园是否符合规划条件、许可内容和建设时序进行核实。 -/
def norm_ac034c418a84_30 : Norm := ⟨"自然资源和规划主管部门", "对开发建设单位配建的中小学校、幼儿园是否符合规划条件、许可内容和建设时序进行核实", .require⟩
theorem cases_ac034c418a84_30 : Cases norm_ac034c418a84_30 .aligned .opposed := obligation _ _

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
-/
/- 原文节选　第四条　市人民政府应当加强统筹协调，将旅游业培育为战略性支柱产业。 -/
def norm_0c77b42616b3_4 : Norm := ⟨"市人民政府", "加强统筹协调，将旅游业培育为战略性支柱产业", .require⟩
theorem cases_0c77b42616b3_4 : Cases norm_0c77b42616b3_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当推进本行政区域内旅游协作，加快南太行自然生态旅游区、黄河文化旅游产业带等精品旅游区（带）建设，实现信息互通、资源共享与优势互补，构建市场共建、品牌共育、利益共享机制，促进区域旅游一体化发展。 -/
def norm_0c77b42616b3_6 : Norm := ⟨"市人民政府", "推进本行政区域内旅游协作，加快南太行自然生态旅游区、黄河文化旅游产业带等精品旅游区（带）建设，实现信息互通、资源共享与优势互补，构建市场共建、品牌共育、利益共享机制，促进区域旅游一体化发展", .require⟩
theorem cases_0c77b42616b3_6 : Cases norm_0c77b42616b3_6 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　市文化和旅游主管部门应当会同市统计部门完善旅游统计指标体系和调查方法，建立健全全域旅游发展考核评价体系，开展全域旅游产业监测。 -/
def norm_0c77b42616b3_58 : Norm := ⟨"市文化和旅游主管部门", "会同市统计部门完善旅游统计指标体系和调查方法，建立健全全域旅游发展考核评价体系，开展全域旅游产业监测", .require⟩
theorem cases_0c77b42616b3_58 : Cases norm_0c77b42616b3_58 .aligned .opposed := obligation _ _

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
-/
/- 原文节选　第二十六条　公园管理机构应当制定应急预案，并定期组织演练。 -/
def norm_d5c8356ed507_26 : Norm := ⟨"公园管理机构", "制定应急预案，并定期组织演练", .require⟩
theorem cases_d5c8356ed507_26 : Cases norm_d5c8356ed507_26 .aligned .opposed := obligation _ _

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
-/
/- 原文节选　第十九条　医疗卫生机构应当为老年人设置预约就诊、转诊、挂号、缴费、取药等绿色通道，优化就医流程，为老年人就医提供便利服务。 -/
def norm_fcbba564cc12_19 : Norm := ⟨"医疗卫生机构", "为老年人设置预约就诊、转诊、挂号、缴费、取药等绿色通道，优化就医流程，为老年人就医提供便利服务", .require⟩
theorem cases_fcbba564cc12_19 : Cases norm_fcbba564cc12_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当统筹建立智慧养老服务平台，健全养老服务信息互通共享机制，推进养老服务与管理的智慧化应用，为老年人提供高效、便捷的养老服务。 -/
def norm_fcbba564cc12_22 : Norm := ⟨"市人民政府", "统筹建立智慧养老服务平台，健全养老服务信息互通共享机制，推进养老服务与管理的智慧化应用，为老年人提供高效、便捷的养老服务", .require⟩
theorem cases_fcbba564cc12_22 : Cases norm_fcbba564cc12_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府应当在国家、省基本养老服务清单基础上，根据本地经济发展水平、财政保障能力、服务供给能力、养老服务需求等因素，制定并公布本市基本养老服务清单，明确具体服务内容、服务标准、支出责任、实施程序等。 -/
def norm_fcbba564cc12_28 : Norm := ⟨"市人民政府", "在国家、省基本养老服务清单基础上，根据本地经济发展水平、财政保障能力、服务供给能力、养老服务需求等因素，制定并公布本市基本养老服务清单，明确具体服务内容、服务标准、支出责任、实施程序等", .require⟩
theorem cases_fcbba564cc12_28 : Cases norm_fcbba564cc12_28 .aligned .opposed := obligation _ _

/- 《焦作市农村公路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b5fbd376455
-/
/- 原文节选　第四条　市人民政府应当加强对农村公路交通安全设施建设管理工作的领导。 -/
def norm_80e786fd73f1_4 : Norm := ⟨"市人民政府", "加强对农村公路交通安全设施建设管理工作的领导", .require⟩
theorem cases_80e786fd73f1_4 : Cases norm_80e786fd73f1_4 .aligned .opposed := obligation _ _

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
-/
/- 原文节选　第四条　市人民政府应当加强对北山生态环境保护工作的领导，建立健全协调机制，研究解决北山生态环境保护管理中的重大问题。 -/
def norm_1083206f7556_4 : Norm := ⟨"市人民政府", "加强对北山生态环境保护工作的领导，建立健全协调机制，研究解决北山生态环境保护管理中的重大问题", .require⟩
theorem cases_1083206f7556_4 : Cases norm_1083206f7556_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市自然资源和规划等主管部门应当编制北山生态环境保护和利用规划，经市人民政府批准后公布实施。 -/
def norm_1083206f7556_11 : Norm := ⟨"市自然资源和规划等主管部门", "编制北山生态环境保护和利用规划，经市人民政府批准后公布实施", .require⟩
theorem cases_1083206f7556_11 : Cases norm_1083206f7556_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当依据国土空间总体规划、北山生态环境保护和利用规划、浅山区规划建设管控要求以及区域生态环境承载能力，划定一类保护区、二类保护区和三类保护区，并向社会公布。 -/
def norm_1083206f7556_14 : Norm := ⟨"市人民政府", "依据国土空间总体规划、北山生态环境保护和利用规划、浅山区规划建设管控要求以及区域生态环境承载能力，划定一类保护区、二类保护区和三类保护区，并向社会公布", .require⟩
theorem cases_1083206f7556_14 : Cases norm_1083206f7556_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当统一设置保护区域标志、标识和保护设施。 -/
def norm_1083206f7556_16 : Norm := ⟨"市人民政府", "统一设置保护区域标志、标识和保护设施", .require⟩
theorem cases_1083206f7556_16 : Cases norm_1083206f7556_16 .aligned .opposed := obligation _ _

/- 《焦作市四大怀药保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3592804646c
-/
/- 原文节选　第六条　怀药行业协会应当建立健全行业规范，加强行业自律和诚信建设，引导会员依法生产经营，开展政策宣讲、品牌保护、市场推介、人才培养等活动，维护行业合法权益，推动怀药产业健康有序发展。 -/
def norm_5e700f32e097_6 : Norm := ⟨"怀药行业协会", "建立健全行业规范，加强行业自律和诚信建设，引导会员依法生产经营，开展政策宣讲、品牌保护、市场推介、人才培养等活动，维护行业合法权益，推动怀药产业健康有序发展", .require⟩
theorem cases_5e700f32e097_6 : Cases norm_5e700f32e097_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　农业农村部门应当制定完善怀药种植标准和技术规范，创新绿色生态种植模式，加强对怀药种植过程中农药、肥料等农业投入品使用的管理和指导，推广使用生物有机肥、绿色综合防控技术。 -/
def norm_5e700f32e097_8 : Norm := ⟨"农业农村部门", "制定完善怀药种植标准和技术规范，创新绿色生态种植模式，加强对怀药种植过程中农药、肥料等农业投入品使用的管理和指导，推广使用生物有机肥、绿色综合防控技术", .require⟩
theorem cases_5e700f32e097_8 : Cases norm_5e700f32e097_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　农业农村部门应当会同市场监督管理等部门建立怀药及其制品质量安全追溯协作机制，推进承诺达标合格证产地准出和市场准入衔接工作，加强怀药及其制品质量安全追溯信息管理。 -/
def norm_5e700f32e097_12 : Norm := ⟨"农业农村部门", "会同市场监督管理等部门建立怀药及其制品质量安全追溯协作机制，推进承诺达标合格证产地准出和市场准入衔接工作，加强怀药及其制品质量安全追溯信息管理", .require⟩
theorem cases_5e700f32e097_12 : Cases norm_5e700f32e097_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　农业农村部门应当建立健全怀药品牌运行管理制度，推进怀药区域公用品牌、企业品牌和产品品牌的培育、推介，加强“温县铁棍山药”、“武陟地黄”等区域公用品牌的保护和使用管理。 -/
def norm_5e700f32e097_13 : Norm := ⟨"农业农村部门", "建立健全怀药品牌运行管理制度，推进怀药区域公用品牌、企业品牌和产品品牌的培育、推介，加强“温县铁棍山药”、“武陟地黄”等区域公用品牌的保护和使用管理", .require⟩
theorem cases_5e700f32e097_13 : Cases norm_5e700f32e097_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　文化广电和旅游部门应当加强怀药相关非物质文化遗产的保护、传承和发展工作，对列入非物质文化遗产名录的项目和代表性传承人给予支持。 -/
def norm_5e700f32e097_24 : Norm := ⟨"文化广电和旅游部门", "加强怀药相关非物质文化遗产的保护、传承和发展工作，对列入非物质文化遗产名录的项目和代表性传承人给予支持", .require⟩
theorem cases_5e700f32e097_24 : Cases norm_5e700f32e097_24 .aligned .opposed := obligation _ _

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
-/
/- 原文节选　第十二条　市人民代表大会常务委员会应当编制立法规划、立法计划，加强对地方立法工作的统筹安排。 -/
def norm_2171a2ca3155_12 : Norm := ⟨"市人民代表大会常务委员会", "编制立法规划、立法计划，加强对地方立法工作的统筹安排", .require⟩
theorem cases_2171a2ca3155_12 : Cases norm_2171a2ca3155_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民代表大会常务委员会法制工作机构应当对各方面提出的立法建议项目进行汇总、研究和评估，提出初步意见，并及时征求市人民代表大会各专门委员会，常务委员会工作机构、办事机构，市人民政府及其司法行政部门，市监察委员会，市中级人民法院、市人民检察院和有关方面的意见。 -/
def norm_2171a2ca3155_14 : Norm := ⟨"市人民代表大会常务委员会法制工作机构", "对各方面提出的立法建议项目进行汇总、研究和评估，提出初步意见，并及时征求市人民代表大会各专门委员会，常务委员会工作机构、办事机构，市人民政府及其司法行政部门，市监察委员会，市中级人民法院、市人民检察院和有关方面的意见", .require⟩
theorem cases_2171a2ca3155_14 : Cases norm_2171a2ca3155_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　有关单位应当按照立法计划，做好地方性法规的起草工作。 -/
def norm_2171a2ca3155_18 : Norm := ⟨"有关单位", "按照立法计划，做好地方性法规的起草工作", .require⟩
theorem cases_2171a2ca3155_18 : Cases norm_2171a2ca3155_18 .aligned .opposed := obligation _ _

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
-/
/- 原文节选　第二十四条　任何单位和个人不得擅自改变城市绿地的性质。 -/
def norm_49d37d16ddd2_24 : Norm := ⟨"任何单位和个人", "擅自改变城市绿地的性质", .forbid⟩
theorem cases_49d37d16ddd2_24 : Cases norm_49d37d16ddd2_24 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　任何单位和个人不得擅自占用城市绿地。 -/
def norm_49d37d16ddd2_25 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地", .forbid⟩
theorem cases_49d37d16ddd2_25 : Cases norm_49d37d16ddd2_25 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　任何单位和个人不得擅自修剪行道树。 -/
def norm_49d37d16ddd2_28 : Norm := ⟨"任何单位和个人", "擅自修剪行道树", .forbid⟩
theorem cases_49d37d16ddd2_28 : Cases norm_49d37d16ddd2_28 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　城市绿化行政主管部门应当建立虫情、病情和疫情的测报、防治制度，加强绿化植物的病虫害防治，推广生物防治技术。 -/
def norm_49d37d16ddd2_32 : Norm := ⟨"城市绿化行政主管部门", "建立虫情、病情和疫情的测报、防治制度，加强绿化植物的病虫害防治，推广生物防治技术", .require⟩
theorem cases_49d37d16ddd2_32 : Cases norm_49d37d16ddd2_32 .aligned .opposed := obligation _ _

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
-/
/- 原文节选　第四条　各级人民政府应当对本行政区域内的大气环境质量负责。 -/
def norm_0abe56a7124d_4 : Norm := ⟨"各级人民政府", "对本行政区域内的大气环境质量负责", .require⟩
theorem cases_0abe56a7124d_4 : Cases norm_0abe56a7124d_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当加强智慧环保系统建设，建立健全环境空气质量、重点大气污染源监控、应急管理等为一体的大数据管理平台，实现各级各部门数据交换、联通与共享，推动大气污染防治动态化、数字化、常态化管理。 -/
def norm_0abe56a7124d_9 : Norm := ⟨"市人民政府", "加强智慧环保系统建设，建立健全环境空气质量、重点大气污染源监控、应急管理等为一体的大数据管理平台，实现各级各部门数据交换、联通与共享，推动大气污染防治动态化、数字化、常态化管理", .require⟩
theorem cases_0abe56a7124d_9 : Cases norm_0abe56a7124d_9 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　纳入重污染天气应对预案的企业应当根据市、县（市、区）人民政府制定的重污染天气应对预案，制定重污染天气应对响应操作方案，并按照规定备案和及时启动应对响应操作方案。 -/
def norm_0abe56a7124d_35 : Norm := ⟨"纳入重污染天气应对预案的企业", "根据市、县（市、区）人民政府制定的重污染天气应对预案，制定重污染天气应对响应操作方案，并按照规定备案和及时启动应对响应操作方案", .require⟩
theorem cases_0abe56a7124d_35 : Cases norm_0abe56a7124d_35 .aligned .opposed := obligation _ _

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
-/
/- 原文节选　第四条　市人民政府应当加强对大沙河保护管理的组织领导，建立大沙河保护议事协调机制，明确大沙河保护协调管理机构，研究解决大沙河保护区内规划、建设、保护和管理中的重大事项。 -/
def norm_dbc64dfbe1ad_4 : Norm := ⟨"市人民政府", "加强对大沙河保护管理的组织领导，建立大沙河保护议事协调机制，明确大沙河保护协调管理机构，研究解决大沙河保护区内规划、建设、保护和管理中的重大事项", .require⟩
theorem cases_dbc64dfbe1ad_4 : Cases norm_dbc64dfbe1ad_4 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当建立大沙河生态系统保护和修复机制，实行山水林田湖草沙系统治理，统筹推进水资源配置、水生态修复、水环境治理、水灾害防治，提高大沙河的生态环境承载能力和水体自然净化能力。 -/
def norm_dbc64dfbe1ad_19 : Norm := ⟨"市人民政府", "建立大沙河生态系统保护和修复机制，实行山水林田湖草沙系统治理，统筹推进水资源配置、水生态修复、水环境治理、水灾害防治，提高大沙河的生态环境承载能力和水体自然净化能力", .require⟩
theorem cases_dbc64dfbe1ad_19 : Cases norm_dbc64dfbe1ad_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市水行政主管部门应当会同生态环境主管部门确定大沙河生态基本流量，科学调度管理水系闸坝，保持河道生态流量。 -/
def norm_dbc64dfbe1ad_22 : Norm := ⟨"市水行政主管部门", "会同生态环境主管部门确定大沙河生态基本流量，科学调度管理水系闸坝，保持河道生态流量", .require⟩
theorem cases_dbc64dfbe1ad_22 : Cases norm_dbc64dfbe1ad_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当根据大沙河生态环境保护和经济社会发展需要，制定大沙河水质控制目标，并向社会公布。 -/
def norm_dbc64dfbe1ad_26 : Norm := ⟨"市人民政府", "根据大沙河生态环境保护和经济社会发展需要，制定大沙河水质控制目标，并向社会公布", .require⟩
theorem cases_dbc64dfbe1ad_26 : Cases norm_dbc64dfbe1ad_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市水行政主管部门应当对河道淤积、堤防毁损等情况进行定期监测，并根据监测情况制定清淤疏浚、加固堤防等计划。 -/
def norm_dbc64dfbe1ad_29 : Norm := ⟨"市水行政主管部门", "对河道淤积、堤防毁损等情况进行定期监测，并根据监测情况制定清淤疏浚、加固堤防等计划", .require⟩
theorem cases_dbc64dfbe1ad_29 : Cases norm_dbc64dfbe1ad_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府应当加强大沙河智慧管理系统建设，建立健全水量调度、远程控制、水质监测、山洪预警、安全技防等为一体的大数据管理平台，实现各级各部门数据交换、联通与共享，推动大沙河保护动态化、数字化、常态化管理。 -/
def norm_dbc64dfbe1ad_35 : Norm := ⟨"市人民政府", "加强大沙河智慧管理系统建设，建立健全水量调度、远程控制、水质监测、山洪预警、安全技防等为一体的大数据管理平台，实现各级各部门数据交换、联通与共享，推动大沙河保护动态化、数字化、常态化管理", .require⟩
theorem cases_dbc64dfbe1ad_35 : Cases norm_dbc64dfbe1ad_35 .aligned .opposed := obligation _ _

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
-/
/- 原文节选　第二十一条　市人民政府人力资源社会保障部门应当会同体育、文化和旅游部门，建立健全太极拳人才认定制度，完善人才培养和保障机制，促进太极拳人才队伍建设。 -/
def norm_39c6edf11b33_21 : Norm := ⟨"市人民政府人力资源社会保障部门", "会同体育、文化和旅游部门，建立健全太极拳人才认定制度，完善人才培养和保障机制，促进太极拳人才队伍建设", .require⟩
theorem cases_39c6edf11b33_21 : Cases norm_39c6edf11b33_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当确定本市太极拳品牌标识。 -/
def norm_39c6edf11b33_24 : Norm := ⟨"市人民政府", "确定本市太极拳品牌标识", .require⟩
theorem cases_39c6edf11b33_24 : Cases norm_39c6edf11b33_24 .aligned .opposed := obligation _ _

/- 《焦作市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623
-/
/- 原文节选　第七条　公民应当遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，遵守法律法规、公序良俗以及其他文明行为规范。 -/
def norm_9d349b93e0eb_7 : Norm := ⟨"公民", "遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，遵守法律法规、公序良俗以及其他文明行为规范", .require⟩
theorem cases_9d349b93e0eb_7 : Cases norm_9d349b93e0eb_7 .aligned .opposed := obligation _ _

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
-/
/- 原文节选　第五条　市人民政府应当加强对生活垃圾分类管理工作的领导，将生活垃圾分类管理工作纳入国民经济和社会发展规划，确定生活垃圾分类管理目标，建立生活垃圾分类工作协调机制，加强和统筹生活垃圾分类管理能力建设，保障生活垃圾分类管理的资金投入和人员配置。 -/
def norm_a155eacb85eb_5 : Norm := ⟨"市人民政府", "加强对生活垃圾分类管理工作的领导，将生活垃圾分类管理工作纳入国民经济和社会发展规划，确定生活垃圾分类管理目标，建立生活垃圾分类工作协调机制，加强和统筹生活垃圾分类管理能力建设，保障生活垃圾分类管理的资金投入和人员配置", .require⟩
theorem cases_a155eacb85eb_5 : Cases norm_a155eacb85eb_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　单位和个人应当践行简约适度、绿色低碳的生活方式，减少生活垃圾产生量，履行生活垃圾源头减量和分类投放义务，并承担生活垃圾产生者责任。 -/
def norm_a155eacb85eb_7 : Norm := ⟨"单位和个人", "践行简约适度、绿色低碳的生活方式，减少生活垃圾产生量，履行生活垃圾源头减量和分类投放义务，并承担生活垃圾产生者责任", .require⟩
theorem cases_a155eacb85eb_7 : Cases norm_a155eacb85eb_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市环境卫生主管部门应当编制生活垃圾分类操作指南，明确生活垃圾分类的指导目录、标志、标识、投放规则等，并向社会公布。 -/
def norm_a155eacb85eb_20 : Norm := ⟨"市环境卫生主管部门", "编制生活垃圾分类操作指南，明确生活垃圾分类的指导目录、标志、标识、投放规则等，并向社会公布", .require⟩
theorem cases_a155eacb85eb_20 : Cases norm_a155eacb85eb_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　环境卫生主管部门应当组织对生活垃圾进行分类收集、运输。 -/
def norm_a155eacb85eb_27 : Norm := ⟨"环境卫生主管部门", "组织对生活垃圾进行分类收集、运输", .require⟩
theorem cases_a155eacb85eb_27 : Cases norm_a155eacb85eb_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　生活垃圾处理单位应当依法向公众开放设施，提高公众环境保护意识和参与程度。 -/
def norm_a155eacb85eb_34 : Norm := ⟨"生活垃圾处理单位", "依法向公众开放设施，提高公众环境保护意识和参与程度", .require⟩
theorem cases_a155eacb85eb_34 : Cases norm_a155eacb85eb_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　村（居）民委员会应当配合做好生活垃圾分类的宣传、落实工作，组织村（居）民将生活垃圾源头减量和分类投放纳入村规民约、居民公约，动员、指导、督促村（居）民开展生活垃圾源头减量和分类投放工作。 -/
def norm_a155eacb85eb_39 : Norm := ⟨"村（居）民委员会", "配合做好生活垃圾分类的宣传、落实工作，组织村（居）民将生活垃圾源头减量和分类投放纳入村规民约、居民公约，动员、指导、督促村（居）民开展生活垃圾源头减量和分类投放工作", .require⟩
theorem cases_a155eacb85eb_39 : Cases norm_a155eacb85eb_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市环境卫生主管部门应当建立生活垃圾分类管理信息系统，对生活垃圾分类投放、收集、运输和处理进行全流程监督管理，并与商务、生态环境等部门实现信息共享。 -/
def norm_a155eacb85eb_46 : Norm := ⟨"市环境卫生主管部门", "建立生活垃圾分类管理信息系统，对生活垃圾分类投放、收集、运输和处理进行全流程监督管理，并与商务、生态环境等部门实现信息共享", .require⟩
theorem cases_a155eacb85eb_46 : Cases norm_a155eacb85eb_46 .aligned .opposed := obligation _ _

end LocalLaw.Duty
