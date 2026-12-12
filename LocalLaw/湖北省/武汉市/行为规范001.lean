import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
-/
/- 原文节选　第二十三条　发展改革主管部门应当统筹协调、规范指导信用信息异议处理和信用修复工作。 -/
def norm_eea03cf3f952_23 : Norm := ⟨"发展改革主管部门", "统筹协调、规范指导信用信息异议处理和信用修复工作", .require⟩
theorem cases_eea03cf3f952_23 : Cases norm_eea03cf3f952_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　行政机关应当推广运用说服教育、劝导示范、行政指导等方式纠正企业和企业经营者的违法经营行为。 -/
def norm_eea03cf3f952_24 : Norm := ⟨"行政机关", "推广运用说服教育、劝导示范、行政指导等方式纠正企业和企业经营者的违法经营行为", .require⟩
theorem cases_eea03cf3f952_24 : Cases norm_eea03cf3f952_24 .aligned .opposed := obligation _ _

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
-/
/- 原文节选　第十一条　公安机关应当建立健全治安案件调解、道路交通事故损害赔偿争议调解等工作机制，加强与人民检察院、人民法院在刑事案件和解工作上的协调配合。 -/
def norm_a15f76180be2_11 : Norm := ⟨"公安机关", "建立健全治安案件调解、道路交通事故损害赔偿争议调解等工作机制，加强与人民检察院、人民法院在刑事案件和解工作上的协调配合", .require⟩
theorem cases_a15f76180be2_11 : Cases norm_a15f76180be2_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　行业调解组织应当制定和完善调解规则，依法调解成员之间以及成员与其他主体之间的民商事纠纷。 -/
def norm_a15f76180be2_24 : Norm := ⟨"行业调解组织", "制定和完善调解规则，依法调解成员之间以及成员与其他主体之间的民商事纠纷", .require⟩
theorem cases_a15f76180be2_24 : Cases norm_a15f76180be2_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　商事调解组织应当制定和完善调解规则，依法调解商事纠纷。 -/
def norm_a15f76180be2_25 : Norm := ⟨"商事调解组织", "制定和完善调解规则，依法调解商事纠纷", .require⟩
theorem cases_a15f76180be2_25 : Cases norm_a15f76180be2_25 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　司法行政部门和有关行业主管部门应当加强对调解组织和调解员的监督管理，建立健全调解员准入、培训、奖惩制度和调解工作室设立、调解组织名册管理等制度，依法接受社会监督。 -/
def norm_a15f76180be2_47 : Norm := ⟨"司法行政部门和有关行业主管部门", "加强对调解组织和调解员的监督管理，建立健全调解员准入、培训、奖惩制度和调解工作室设立、调解组织名册管理等制度，依法接受社会监督", .require⟩
theorem cases_a15f76180be2_47 : Cases norm_a15f76180be2_47 .aligned .opposed := obligation _ _

/- 《武汉市实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84
-/
/- 原文节选　第三条　市人民政府负责中小企业工作的行政管理部门应当根据国家产业政策及中小企业发展产业指导目录，结合本市实际，确定并公布本市中小企业重点发展的产业指导目录，制定支持中小企业发展的相关措施，重点扶持与本市支柱产业、优势行业分工协作、专业配套的中小企业。 -/
def norm_c73a0e131120_3 : Norm := ⟨"市人民政府负责中小企业工作的行政管理部门", "根据国家产业政策及中小企业发展产业指导目录，结合本市实际，确定并公布本市中小企业重点发展的产业指导目录，制定支持中小企业发展的相关措施，重点扶持与本市支柱产业、优势行业分工协作、专业配套的中小企业", .require⟩
theorem cases_c73a0e131120_3 : Cases norm_c73a0e131120_3 .aligned .opposed := obligation _ _

/- 原文节选　第九条　金融机构应当按照国家规定采用多种形式为中小企业提供金融服务，并在发放信用贷款方面给予支持。 -/
def norm_c73a0e131120_9 : Norm := ⟨"金融机构", "按照国家规定采用多种形式为中小企业提供金融服务，并在发放信用贷款方面给予支持", .require⟩
theorem cases_c73a0e131120_9 : Cases norm_c73a0e131120_9 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府负责中小企业工作的行政管理部门应当指导和帮助中小企业建立各类行业协会，协助行业协会实现其社会功能，实行行业自律，维护中小企业的合法权益，为中小企业在经贸洽谈、解决贸易争端、专业培训、建立与政府的沟通渠道等方面提供服务。 -/
def norm_c73a0e131120_19 : Norm := ⟨"市人民政府负责中小企业工作的行政管理部门", "指导和帮助中小企业建立各类行业协会，协助行业协会实现其社会功能，实行行业自律，维护中小企业的合法权益，为中小企业在经贸洽谈、解决贸易争端、专业培训、建立与政府的沟通渠道等方面提供服务", .require⟩
theorem cases_c73a0e131120_19 : Cases norm_c73a0e131120_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府应当组织和推进本市中小企业信用制度、信用信息征集与评价体系建设，通过经济行政管理、司法、金融等相关部门提供的企业经营信用、资本信用、质量信用和纳税信用等情况,建立企业信用档案库，实现中小企业信用信息查询、服务的社会化。 -/
def norm_c73a0e131120_20 : Norm := ⟨"市人民政府", "组织和推进本市中小企业信用制度、信用信息征集与评价体系建设，通过经济行政管理、司法、金融等相关部门提供的企业经营信用、资本信用、质量信用和纳税信用等情况,建立企业信用档案库，实现中小企业信用信息查询、服务的社会化", .require⟩
theorem cases_c73a0e131120_20 : Cases norm_c73a0e131120_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府应当根据国家和本办法的有关规定，制定促进中小企业发展的实施细则。 -/
def norm_c73a0e131120_28 : Norm := ⟨"市人民政府", "根据国家和本办法的有关规定，制定促进中小企业发展的实施细则", .require⟩
theorem cases_c73a0e131120_28 : Cases norm_c73a0e131120_28 .aligned .opposed := obligation _ _

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
-/
/- 原文节选　第十六条　有关部门应当研究制定为残疾人服务的相关行业标准，完善行业管理政策，加强对残疾人服务的支持引导和监督，推进残疾人服务体系的规范化和专业化。 -/
def norm_088f7da97324_16 : Norm := ⟨"有关部门", "研究制定为残疾人服务的相关行业标准，完善行业管理政策，加强对残疾人服务的支持引导和监督，推进残疾人服务体系的规范化和专业化", .require⟩
theorem cases_088f7da97324_16 : Cases norm_088f7da97324_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　人力资源主管部门应当将残疾人就业纳入劳动监察范围，对残疾人劳动就业情况进行监督检查。 -/
def norm_088f7da97324_34 : Norm := ⟨"人力资源主管部门", "将残疾人就业纳入劳动监察范围，对残疾人劳动就业情况进行监督检查", .require⟩
theorem cases_088f7da97324_34 : Cases norm_088f7da97324_34 .aligned .opposed := obligation _ _

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
-/
/- 原文节选　第五条　市建设主管部门应当及时公开建筑节能与新型墙体材料的政策法规、技术标准、执法依据、执法程序等信息，简化办事程序，提高办事效率，做好服务工作。 -/
def norm_72b048b017f6_5 : Norm := ⟨"市建设主管部门", "及时公开建筑节能与新型墙体材料的政策法规、技术标准、执法依据、执法程序等信息，简化办事程序，提高办事效率，做好服务工作", .require⟩
theorem cases_72b048b017f6_5 : Cases norm_72b048b017f6_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市建设主管部门应当根据国家建筑节能标准，组织编制相应的建筑节能技术规程和应用标准图集，并编制建筑节能工程补充定额。 -/
def norm_72b048b017f6_8 : Norm := ⟨"市建设主管部门", "根据国家建筑节能标准，组织编制相应的建筑节能技术规程和应用标准图集，并编制建筑节能工程补充定额", .require⟩
theorem cases_72b048b017f6_8 : Cases norm_72b048b017f6_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　设计单位应当依据建筑节能设计标准进行设计，严格执行建筑节能强制性标准，保证建筑节能设计质量。 -/
def norm_72b048b017f6_16 : Norm := ⟨"设计单位", "依据建筑节能设计标准进行设计，严格执行建筑节能强制性标准，保证建筑节能设计质量", .require⟩
theorem cases_72b048b017f6_16 : Cases norm_72b048b017f6_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　监理单位应当按照建筑节能标准、设计文件的规定和要求实施监理。 -/
def norm_72b048b017f6_20 : Norm := ⟨"监理单位", "按照建筑节能标准、设计文件的规定和要求实施监理", .require⟩
theorem cases_72b048b017f6_20 : Cases norm_72b048b017f6_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　建设主管部门应当对在建工程的围护结构（包括墙体、屋面、门窗、玻璃幕墙、底层架空楼板等）、供热采暖和制冷系统、照明和通风等电器设备是否符合节能要求进行监督检查。 -/
def norm_72b048b017f6_21 : Norm := ⟨"建设主管部门", "对在建工程的围护结构（包括墙体、屋面、门窗、玻璃幕墙、底层架空楼板等）、供热采暖和制冷系统、照明和通风等电器设备是否符合节能要求进行监督检查", .require⟩
theorem cases_72b048b017f6_21 : Cases norm_72b048b017f6_21 .aligned .opposed := obligation _ _

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
-/
/- 原文节选　第十条　单位和个人应当节约能源、循环使用自然资源，主动减少废气、废水、废物等污染物排放，分类投放垃圾。 -/
def norm_5d0326d43d71_10 : Norm := ⟨"单位和个人", "节约能源、循环使用自然资源，主动减少废气、废水、废物等污染物排放，分类投放垃圾", .require⟩
theorem cases_5d0326d43d71_10 : Cases norm_5d0326d43d71_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　社区居民应当自觉遵守居民公约和相关规定，爱惜和合理使用公共设施、设备，保持环境整齐、卫生，不乱停放车辆，不乱丢、乱堆垃圾，不高空抛物，不侵占公共通道。 -/
def norm_5d0326d43d71_14 : Norm := ⟨"社区居民", "自觉遵守居民公约和相关规定，爱惜和合理使用公共设施、设备，保持环境整齐、卫生，不乱停放车辆，不乱丢、乱堆垃圾，不高空抛物，不侵占公共通道", .require⟩
theorem cases_5d0326d43d71_14 : Cases norm_5d0326d43d71_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　教育主管部门和各类教育机构应当将文明行为教育纳入教育内容，培养师生的文明习惯和文明风气。 -/
def norm_5d0326d43d71_29 : Norm := ⟨"教育主管部门和各类教育机构", "将文明行为教育纳入教育内容，培养师生的文明习惯和文明风气", .require⟩
theorem cases_5d0326d43d71_29 : Cases norm_5d0326d43d71_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　卫生主管部门应当将文明行医纳入医疗管理工作规范，引导文明就医，制订相应的工作计划，促进医疗文明。 -/
def norm_5d0326d43d71_33 : Norm := ⟨"卫生主管部门", "将文明行医纳入医疗管理工作规范，引导文明就医，制订相应的工作计划，促进医疗文明", .require⟩
theorem cases_5d0326d43d71_33 : Cases norm_5d0326d43d71_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市精神文明建设工作机构应当建立城市文明指数测评体系，定期开展文明行为情况社会调查，做好民意征集和测评等工作，并向社会公布测评结果。 -/
def norm_5d0326d43d71_40 : Norm := ⟨"市精神文明建设工作机构", "建立城市文明指数测评体系，定期开展文明行为情况社会调查，做好民意征集和测评等工作，并向社会公布测评结果", .require⟩
theorem cases_5d0326d43d71_40 : Cases norm_5d0326d43d71_40 .aligned .opposed := obligation _ _

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
-/
/- 原文节选　第四条　市人民政府应当加强对风景区工作的领导，协调解决工作中的重大问题，将风景区规划、保护、利用、服务和管理工作纳入本市国民经济和社会发展规划，保护风景名胜资源和设施。 -/
def norm_423e666bec29_4 : Norm := ⟨"市人民政府", "加强对风景区工作的领导，协调解决工作中的重大问题，将风景区规划、保护、利用、服务和管理工作纳入本市国民经济和社会发展规划，保护风景名胜资源和设施", .require⟩
theorem cases_423e666bec29_4 : Cases norm_423e666bec29_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何单位和个人不得擅自挖掘东湖绿道或者占用东湖绿道施工。 -/
def norm_423e666bec29_21 : Norm := ⟨"任何单位和个人", "擅自挖掘东湖绿道或者占用东湖绿道施工", .forbid⟩
theorem cases_423e666bec29_21 : Cases norm_423e666bec29_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　市人民政府应当根据风景区总体规划，对风景区外围协调区的景观特色、生态环境和污染防治等作出规定，由有关区人民政府负责实施。 -/
def norm_423e666bec29_23 : Norm := ⟨"市人民政府", "根据风景区总体规划，对风景区外围协调区的景观特色、生态环境和污染防治等作出规定，由有关区人民政府负责实施", .require⟩
theorem cases_423e666bec29_23 : Cases norm_423e666bec29_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当组织相关部门和风景区管委会编制东湖水域综合整治方案，采取完善管网设施、清淤、生态修复等措施，改善东湖水域水质。 -/
def norm_423e666bec29_26 : Norm := ⟨"市人民政府", "组织相关部门和风景区管委会编制东湖水域综合整治方案，采取完善管网设施、清淤、生态修复等措施，改善东湖水域水质", .require⟩
theorem cases_423e666bec29_26 : Cases norm_423e666bec29_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市生态环境主管部门应当定期对东湖水域水质进行监测，并将监测结果及时予以公布。 -/
def norm_423e666bec29_27 : Norm := ⟨"市生态环境主管部门", "定期对东湖水域水质进行监测，并将监测结果及时予以公布", .require⟩
theorem cases_423e666bec29_27 : Cases norm_423e666bec29_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　任何单位和个人不得在风景区内擅自采挖、砍伐林木或者猎捕野生动物、捕捞水生动植物。 -/
def norm_423e666bec29_32 : Norm := ⟨"任何单位和个人", "在风景区内擅自采挖、砍伐林木或者猎捕野生动物、捕捞水生动植物", .forbid⟩
theorem cases_423e666bec29_32 : Cases norm_423e666bec29_32 .opposed .aligned := prohibition _ _

/- 原文节选　第四十二条　市人民政府应当组织有关部门完善风景区路网和停车场建设，合理分流风景区内的过境车辆。 -/
def norm_423e666bec29_42 : Norm := ⟨"市人民政府", "组织有关部门完善风景区路网和停车场建设，合理分流风景区内的过境车辆", .require⟩
theorem cases_423e666bec29_42 : Cases norm_423e666bec29_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　东湖绿道运营单位应当建立东湖绿道信息查询系统，制订游览指南和宣传手册，完善游览标志，方便公众获取相关信息。 -/
def norm_423e666bec29_44 : Norm := ⟨"东湖绿道运营单位", "建立东湖绿道信息查询系统，制订游览指南和宣传手册，完善游览标志，方便公众获取相关信息", .require⟩
theorem cases_423e666bec29_44 : Cases norm_423e666bec29_44 .aligned .opposed := obligation _ _

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
-/
/- 原文节选　第六条　单位和在职职工个人应当按照规定缴存住房公积金。 -/
def norm_e181b4e11718_6 : Norm := ⟨"单位和在职职工个人", "按照规定缴存住房公积金", .require⟩
theorem cases_e181b4e11718_6 : Cases norm_e181b4e11718_6 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市财政部门应当开展对住房公积金归集、提取和使用情况的监督，并向公积金管委会通报。 -/
def norm_e181b4e11718_31 : Norm := ⟨"市财政部门", "开展对住房公积金归集、提取和使用情况的监督，并向公积金管委会通报", .require⟩
theorem cases_e181b4e11718_31 : Cases norm_e181b4e11718_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市审计部门应当定期对住房公积金的归集、使用和公积金管理中心的财务收支、管理费用支出情况进行审计监督。 -/
def norm_e181b4e11718_33 : Norm := ⟨"市审计部门", "定期对住房公积金的归集、使用和公积金管理中心的财务收支、管理费用支出情况进行审计监督", .require⟩
theorem cases_e181b4e11718_33 : Cases norm_e181b4e11718_33 .aligned .opposed := obligation _ _

/- 《武汉市专利管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd
-/
/- 原文节选　第七条　管理专利工作的部门应当加强对企业事业单位专利工作的指导，协助企业事业单位建立专利管理制度。 -/
def norm_fdfd0380d46d_7 : Norm := ⟨"管理专利工作的部门", "加强对企业事业单位专利工作的指导，协助企业事业单位建立专利管理制度", .require⟩
theorem cases_fdfd0380d46d_7 : Cases norm_fdfd0380d46d_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　单位应当鼓励和支持员工进行发明创造并申请专利，尊重员工非职务发明创造。 -/
def norm_fdfd0380d46d_10 : Norm := ⟨"单位", "鼓励和支持员工进行发明创造并申请专利，尊重员工非职务发明创造", .require⟩
theorem cases_fdfd0380d46d_10 : Cases norm_fdfd0380d46d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　管理专利工作的部门应当加强专利信息管理，规范专利信息服务，加快专利信息传播、开发和利用，促进专利实施。 -/
def norm_fdfd0380d46d_17 : Norm := ⟨"管理专利工作的部门", "加强专利信息管理，规范专利信息服务，加快专利信息传播、开发和利用，促进专利实施", .require⟩
theorem cases_fdfd0380d46d_17 : Cases norm_fdfd0380d46d_17 .aligned .opposed := obligation _ _

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
-/
/- 原文节选　第十一条　公安机关应当加强学校周边的治安、交通巡逻，在学校周边设置学校标志牌和相应的交通标志标线。 -/
def norm_7833e3d77cd0_11 : Norm := ⟨"公安机关", "加强学校周边的治安、交通巡逻，在学校周边设置学校标志牌和相应的交通标志标线", .require⟩
theorem cases_7833e3d77cd0_11 : Cases norm_7833e3d77cd0_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　学校应当按照规定设立安全保卫机构或者配备相应的安全保卫人员。 -/
def norm_7833e3d77cd0_16 : Norm := ⟨"学校", "按照规定设立安全保卫机构或者配备相应的安全保卫人员", .require⟩
theorem cases_7833e3d77cd0_16 : Cases norm_7833e3d77cd0_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　公安机关应当在学校门口安装安全视频设施，并实施联网监控。 -/
def norm_7833e3d77cd0_19 : Norm := ⟨"公安机关", "在学校门口安装安全视频设施，并实施联网监控", .require⟩
theorem cases_7833e3d77cd0_19 : Cases norm_7833e3d77cd0_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　学校应当按照消防法律、法规的规定履行消防安全职责，实行消防安全责任制，配备符合国家标准的消防设施和器材并定期检验、维修，确保消防设施和器材完好、有效。 -/
def norm_7833e3d77cd0_21 : Norm := ⟨"学校", "按照消防法律、法规的规定履行消防安全职责，实行消防安全责任制，配备符合国家标准的消防设施和器材并定期检验、维修，确保消防设施和器材完好、有效", .require⟩
theorem cases_7833e3d77cd0_21 : Cases norm_7833e3d77cd0_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　学校应当每学期对教育教学设施设备进行检查、维护，并记录检查、维护情况。 -/
def norm_7833e3d77cd0_22 : Norm := ⟨"学校", "每学期对教育教学设施设备进行检查、维护，并记录检查、维护情况", .require⟩
theorem cases_7833e3d77cd0_22 : Cases norm_7833e3d77cd0_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　学校应当为学生提供合法经营者生产、销售的符合国家标准的食品、饮用水、药品和用品。 -/
def norm_7833e3d77cd0_25 : Norm := ⟨"学校", "为学生提供合法经营者生产、销售的符合国家标准的食品、饮用水、药品和用品", .require⟩
theorem cases_7833e3d77cd0_25 : Cases norm_7833e3d77cd0_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　学校应当按照规定配备卫生专业人员或者保健教师、医疗用品。 -/
def norm_7833e3d77cd0_26 : Norm := ⟨"学校", "按照规定配备卫生专业人员或者保健教师、医疗用品", .require⟩
theorem cases_7833e3d77cd0_26 : Cases norm_7833e3d77cd0_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　学校应当建立学生健康档案，实行学生定期健康体检制度。 -/
def norm_7833e3d77cd0_31 : Norm := ⟨"学校", "建立学生健康档案，实行学生定期健康体检制度", .require⟩
theorem cases_7833e3d77cd0_31 : Cases norm_7833e3d77cd0_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　教育部门应当将安全教育列入教育教学计划，指导学校对学生进行安全教育。 -/
def norm_7833e3d77cd0_33 : Norm := ⟨"教育部门", "将安全教育列入教育教学计划，指导学校对学生进行安全教育", .require⟩
theorem cases_7833e3d77cd0_33 : Cases norm_7833e3d77cd0_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　学校应当按照安全教育计划的要求，根据学生的不同年龄和认知水平，有针对性地集中开展安全防范和安全保护教育，提高学生的自我保护能力。 -/
def norm_7833e3d77cd0_34 : Norm := ⟨"学校", "按照安全教育计划的要求，根据学生的不同年龄和认知水平，有针对性地集中开展安全防范和安全保护教育，提高学生的自我保护能力", .require⟩
theorem cases_7833e3d77cd0_34 : Cases norm_7833e3d77cd0_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市教育部门应当建立统一的学校突发事件应急处置机制。 -/
def norm_7833e3d77cd0_36 : Norm := ⟨"市教育部门", "建立统一的学校突发事件应急处置机制", .require⟩
theorem cases_7833e3d77cd0_36 : Cases norm_7833e3d77cd0_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　学校应当为学生办理人身伤害保险，所需经费纳入教育经费预算予以保障。 -/
def norm_7833e3d77cd0_44 : Norm := ⟨"学校", "为学生办理人身伤害保险，所需经费纳入教育经费预算予以保障", .require⟩
theorem cases_7833e3d77cd0_44 : Cases norm_7833e3d77cd0_44 .aligned .opposed := obligation _ _

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
-/
/- 原文节选　第八条　人力资源服务行业协会应当依照法律、法规、规章和章程，制定行业自律规范，推进行业诚信建设，指导和监督会员的人力资源服务活动，维护会员合法权益，促进行业公平竞争、健康发展。 -/
def norm_c217686a9158_8 : Norm := ⟨"人力资源服务行业协会", "依照法律、法规、规章和章程，制定行业自律规范，推进行业诚信建设，指导和监督会员的人力资源服务活动，维护会员合法权益，促进行业公平竞争、健康发展", .require⟩
theorem cases_c217686a9158_8 : Cases norm_c217686a9158_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人力资源主管部门应当会同市市场监督管理部门加强人力资源服务标准化建设。 -/
def norm_c217686a9158_20 : Norm := ⟨"市人力资源主管部门", "会同市市场监督管理部门加强人力资源服务标准化建设", .require⟩
theorem cases_c217686a9158_20 : Cases norm_c217686a9158_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公共人力资源服务机构应当根据政府确定的就业创业和人才工作目标任务，制定公共人力资源服务计划，执行就业创业和人才政策，支持多渠道灵活就业，组织实施就业创业和人才服务相关项目，办理就业创业和人才服务的相关事务。 -/
def norm_c217686a9158_21 : Norm := ⟨"公共人力资源服务机构", "根据政府确定的就业创业和人才工作目标任务，制定公共人力资源服务计划，执行就业创业和人才政策，支持多渠道灵活就业，组织实施就业创业和人才服务相关项目，办理就业创业和人才服务的相关事务", .require⟩
theorem cases_c217686a9158_21 : Cases norm_c217686a9158_21 .aligned .opposed := obligation _ _

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
-/
/- 原文节选　第五条　代表应当与原选举单位和人民群众保持密切联系，注重调查研究，听取、反映人民群众的意见和要求，依法提出议案和建议。 -/
def norm_17f5b6d06518_5 : Norm := ⟨"代表", "与原选举单位和人民群众保持密切联系，注重调查研究，听取、反映人民群众的意见和要求，依法提出议案和建议", .require⟩
theorem cases_17f5b6d06518_5 : Cases norm_17f5b6d06518_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　承办单位应当建立健全代表议案和建议办理工作制度，规范办理程序，确保办理质量。 -/
def norm_17f5b6d06518_20 : Norm := ⟨"承办单位", "建立健全代表议案和建议办理工作制度，规范办理程序，确保办理质量", .require⟩
theorem cases_17f5b6d06518_20 : Cases norm_17f5b6d06518_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　承办单位应当制定议案办理方案，并将办理方案向市人民代表大会常务委员会报告。 -/
def norm_17f5b6d06518_23 : Norm := ⟨"承办单位", "制定议案办理方案，并将办理方案向市人民代表大会常务委员会报告", .require⟩
theorem cases_17f5b6d06518_23 : Cases norm_17f5b6d06518_23 .aligned .opposed := obligation _ _

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
-/
/- 原文节选　第十条　村（居）民委员会应当依法设立人民调解委员会。 -/
def norm_48547aa4c076_10 : Norm := ⟨"村（居）民委员会", "依法设立人民调解委员会", .require⟩
theorem cases_48547aa4c076_10 : Cases norm_48547aa4c076_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　人民调解委员会应当对调解协议的履行情况适时进行回访，并就履行情况做好记录。 -/
def norm_48547aa4c076_33 : Norm := ⟨"人民调解委员会", "对调解协议的履行情况适时进行回访，并就履行情况做好记录", .require⟩
theorem cases_48547aa4c076_33 : Cases norm_48547aa4c076_33 .aligned .opposed := obligation _ _

/- 《武汉市人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fffed6e6a36
-/
/- 原文节选　第十八条　有关部门和单位应当按照规定，对人民防空工程进行经常性维护管理，使其保持良好使用状态。 -/
def norm_5ddc593e2fa8_18 : Norm := ⟨"有关部门和单位", "按照规定，对人民防空工程进行经常性维护管理，使其保持良好使用状态", .require⟩
theorem cases_5ddc593e2fa8_18 : Cases norm_5ddc593e2fa8_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　人民防空工程维护管理单位应当建立规章制度，明确维护管理职责，确定维护管理人员，加强人民防空工程的维修养护和设备设施的更新工作。 -/
def norm_5ddc593e2fa8_19 : Norm := ⟨"人民防空工程维护管理单位", "建立规章制度，明确维护管理职责，确定维护管理人员，加强人民防空工程的维修养护和设备设施的更新工作", .require⟩
theorem cases_5ddc593e2fa8_19 : Cases norm_5ddc593e2fa8_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　规划主管部门应当根据人民防空警报建设规划，会同人民防空主管部门确定设置人民防空警报设施的具体位置。 -/
def norm_5ddc593e2fa8_26 : Norm := ⟨"规划主管部门", "根据人民防空警报建设规划，会同人民防空主管部门确定设置人民防空警报设施的具体位置", .require⟩
theorem cases_5ddc593e2fa8_26 : Cases norm_5ddc593e2fa8_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　人民防空警报设施设点单位应当按照国家规定，负责对人民防空警报设施进行维护管理，使其保持良好使用状态。 -/
def norm_5ddc593e2fa8_27 : Norm := ⟨"人民防空警报设施设点单位", "按照国家规定，负责对人民防空警报设施进行维护管理，使其保持良好使用状态", .require⟩
theorem cases_5ddc593e2fa8_27 : Cases norm_5ddc593e2fa8_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民防空主管部门应当根据国家颁布的训练大纲，制定群众防空组织训练计划并组织实施。 -/
def norm_5ddc593e2fa8_30 : Norm := ⟨"市人民防空主管部门", "根据国家颁布的训练大纲，制定群众防空组织训练计划并组织实施", .require⟩
theorem cases_5ddc593e2fa8_30 : Cases norm_5ddc593e2fa8_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　各级教育部门应当将人民防空教育纳入学校教学计划并组织实施。 -/
def norm_5ddc593e2fa8_34 : Norm := ⟨"各级教育部门", "将人民防空教育纳入学校教学计划并组织实施", .require⟩
theorem cases_5ddc593e2fa8_34 : Cases norm_5ddc593e2fa8_34 .aligned .opposed := obligation _ _

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
-/
/- 原文节选　第四条　市人民政府应当加强对住房租赁管理工作的领导，统筹协调住房租赁管理工作，研究决定住房租赁管理工作重大事项。 -/
def norm_6d3113ccfabc_4 : Norm := ⟨"市人民政府", "加强对住房租赁管理工作的领导，统筹协调住房租赁管理工作，研究决定住房租赁管理工作重大事项", .require⟩
theorem cases_6d3113ccfabc_4 : Cases norm_6d3113ccfabc_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市房屋主管部门应当运用大数据、物联网、云计算等先进技术提升住房租赁管理和服务信息化、智能化水平，建立健全住房租赁管理服务平台和房地产经纪服务平台，提供房源核验、信息发布、网上签约、合同备案、统计监测等管理和服务。 -/
def norm_6d3113ccfabc_7 : Norm := ⟨"市房屋主管部门", "运用大数据、物联网、云计算等先进技术提升住房租赁管理和服务信息化、智能化水平，建立健全住房租赁管理服务平台和房地产经纪服务平台，提供房源核验、信息发布、网上签约、合同备案、统计监测等管理和服务", .require⟩
theorem cases_6d3113ccfabc_7 : Cases norm_6d3113ccfabc_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市住房租赁和房地产经纪行业组织应当加强行业自律，建立健全住房租赁服务标准、行为规范和自律准则，开展从业人员实名登记、行业服务质量评价和职业培训，推进行业诚信建设，促进行业公平竞争、健康发展。 -/
def norm_6d3113ccfabc_8 : Norm := ⟨"市住房租赁和房地产经纪行业组织", "加强行业自律，建立健全住房租赁服务标准、行为规范和自律准则，开展从业人员实名登记、行业服务质量评价和职业培训，推进行业诚信建设，促进行业公平竞争、健康发展", .require⟩
theorem cases_6d3113ccfabc_8 : Cases norm_6d3113ccfabc_8 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　住房租赁企业应当在其经营场所、网络服务端醒目位置公示营业执照、办公地址、服务内容和标准、收费事项和标准、从业人员信息、投诉电话等。 -/
def norm_6d3113ccfabc_17 : Norm := ⟨"住房租赁企业", "在其经营场所、网络服务端醒目位置公示营业执照、办公地址、服务内容和标准、收费事项和标准、从业人员信息、投诉电话等", .require⟩
theorem cases_6d3113ccfabc_17 : Cases norm_6d3113ccfabc_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　住房租赁企业应当具备与其经营规模相适应的自有资金、从业人员和管理服务能力。 -/
def norm_6d3113ccfabc_18 : Norm := ⟨"住房租赁企业", "具备与其经营规模相适应的自有资金、从业人员和管理服务能力", .require⟩
theorem cases_6d3113ccfabc_18 : Cases norm_6d3113ccfabc_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　房地产经纪机构应当在经营场所、网络服务端醒目位置公示营业执照、办公地址、服务内容和标准、收费项目和标准、从业人员信息、投诉电话等。 -/
def norm_6d3113ccfabc_28 : Norm := ⟨"房地产经纪机构", "在经营场所、网络服务端醒目位置公示营业执照、办公地址、服务内容和标准、收费项目和标准、从业人员信息、投诉电话等", .require⟩
theorem cases_6d3113ccfabc_28 : Cases norm_6d3113ccfabc_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　互联网信息服务平台经营者不得为未报送开业信息或者未备案、经营异常、被依法列入严重失信主体名单的住房租赁企业、房地产经纪机构及其从业人员发布房源信息、推荐房源提供服务。 -/
def norm_6d3113ccfabc_33 : Norm := ⟨"互联网信息服务平台经营者", "为未报送开业信息或者未备案、经营异常、被依法列入严重失信主体名单的住房租赁企业、房地产经纪机构及其从业人员发布房源信息、推荐房源提供服务", .forbid⟩
theorem cases_6d3113ccfabc_33 : Cases norm_6d3113ccfabc_33 .opposed .aligned := prohibition _ _

/- 原文节选　第三十五条　互联网信息服务平台经营者应当按照有关规定向市房屋主管部门报送本平台发布房源信息的相关记录。 -/
def norm_6d3113ccfabc_35 : Norm := ⟨"互联网信息服务平台经营者", "按照有关规定向市房屋主管部门报送本平台发布房源信息的相关记录", .require⟩
theorem cases_6d3113ccfabc_35 : Cases norm_6d3113ccfabc_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市房屋主管部门应当会同市市场监督管理部门制定并公布住房租赁合同示范文本和房地产经纪服务合同示范文本。 -/
def norm_6d3113ccfabc_39 : Norm := ⟨"市房屋主管部门", "会同市市场监督管理部门制定并公布住房租赁合同示范文本和房地产经纪服务合同示范文本", .require⟩
theorem cases_6d3113ccfabc_39 : Cases norm_6d3113ccfabc_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　房屋主管部门应当加强住房租赁价格监测，建立健全价格信息发布和预警机制。 -/
def norm_6d3113ccfabc_40 : Norm := ⟨"房屋主管部门", "加强住房租赁价格监测，建立健全价格信息发布和预警机制", .require⟩
theorem cases_6d3113ccfabc_40 : Cases norm_6d3113ccfabc_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　房屋主管部门应当会同有关部门、行业组织加强行业诚信管理，建立住房租赁企业、房地产经纪机构及其从业人员的信用评价制度，实施分级分类监管。 -/
def norm_6d3113ccfabc_42 : Norm := ⟨"房屋主管部门", "会同有关部门、行业组织加强行业诚信管理，建立住房租赁企业、房地产经纪机构及其从业人员的信用评价制度，实施分级分类监管", .require⟩
theorem cases_6d3113ccfabc_42 : Cases norm_6d3113ccfabc_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　房屋主管部门应当会同有关部门采取随机抽取住房租赁企业和房地产经纪机构、随机选派执法人员的方式，对住房租赁市场进行监督检查。 -/
def norm_6d3113ccfabc_43 : Norm := ⟨"房屋主管部门", "会同有关部门采取随机抽取住房租赁企业和房地产经纪机构、随机选派执法人员的方式，对住房租赁市场进行监督检查", .require⟩
theorem cases_6d3113ccfabc_43 : Cases norm_6d3113ccfabc_43 .aligned .opposed := obligation _ _

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
-/
/- 原文节选　第十一条　自然资源和规划主管部门应当在土地出让或者核发建设工程规划许可证阶段将工程项目的规划条件等信息数据推送给水行政主管部门和供水单位。 -/
def norm_91bbf04d9f30_11 : Norm := ⟨"自然资源和规划主管部门", "在土地出让或者核发建设工程规划许可证阶段将工程项目的规划条件等信息数据推送给水行政主管部门和供水单位", .require⟩
theorem cases_91bbf04d9f30_11 : Cases norm_91bbf04d9f30_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　供水单位应当按照消防规划和消防规范设置公共消火栓并负责维护和管理，所需费用列入本级人民政府财政预算。 -/
def norm_91bbf04d9f30_16 : Norm := ⟨"供水单位", "按照消防规划和消防规范设置公共消火栓并负责维护和管理，所需费用列入本级人民政府财政预算", .require⟩
theorem cases_91bbf04d9f30_16 : Cases norm_91bbf04d9f30_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　供水单位应当根据公共事业用水的需要设置公共取水栓，并设置醒目标志。 -/
def norm_91bbf04d9f30_17 : Norm := ⟨"供水单位", "根据公共事业用水的需要设置公共取水栓，并设置醒目标志", .require⟩
theorem cases_91bbf04d9f30_17 : Cases norm_91bbf04d9f30_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　供水单位应当建立健全水质检测制度，完善水质检测设施，按照国家规定的检测项目、频次、方法，对水源水、出厂水、管网水、管网末梢水等进行水质检测，建立检测档案，按规定如实向水行政主管部门、卫生健康主管部门报送水质检测资料，并向社会公开检测信息。 -/
def norm_91bbf04d9f30_21 : Norm := ⟨"供水单位", "建立健全水质检测制度，完善水质检测设施，按照国家规定的检测项目、频次、方法，对水源水、出厂水、管网水、管网末梢水等进行水质检测，建立检测档案，按规定如实向水行政主管部门、卫生健康主管部门报送水质检测资料，并向社会公开检测信息", .require⟩
theorem cases_91bbf04d9f30_21 : Cases norm_91bbf04d9f30_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　水行政主管部门应当对供水单位执行国家供水水质标准和技术规范、公开水质自检信息等情况进行监督检查。 -/
def norm_91bbf04d9f30_23 : Norm := ⟨"水行政主管部门", "对供水单位执行国家供水水质标准和技术规范、公开水质自检信息等情况进行监督检查", .require⟩
theorem cases_91bbf04d9f30_23 : Cases norm_91bbf04d9f30_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　相关区人民政府应当设立农村供水设施维修养护专项资金。 -/
def norm_91bbf04d9f30_28 : Norm := ⟨"相关区人民政府", "设立农村供水设施维修养护专项资金", .require⟩
theorem cases_91bbf04d9f30_28 : Cases norm_91bbf04d9f30_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　任何单位和个人不得擅自占压、改装、迁移、拆除公共供水设施。 -/
def norm_91bbf04d9f30_30 : Norm := ⟨"任何单位和个人", "擅自占压、改装、迁移、拆除公共供水设施", .forbid⟩
theorem cases_91bbf04d9f30_30 : Cases norm_91bbf04d9f30_30 .opposed .aligned := prohibition _ _

/- 原文节选　第四十条　供水单位应当建立供水设施、水质、水压以及用户用水等供水、用水信息库，通过科学布置防控点、智慧化管理和大数据分析等措施，及时掌握供水管网运行、水质、水量、水压等动态信息。 -/
def norm_91bbf04d9f30_40 : Norm := ⟨"供水单位", "建立供水设施、水质、水压以及用户用水等供水、用水信息库，通过科学布置防控点、智慧化管理和大数据分析等措施，及时掌握供水管网运行、水质、水量、水压等动态信息", .require⟩
theorem cases_91bbf04d9f30_40 : Cases norm_91bbf04d9f30_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　供水单位应当按照不同用水性质为用户安装结算水表。 -/
def norm_91bbf04d9f30_46 : Norm := ⟨"供水单位", "按照不同用水性质为用户安装结算水表", .require⟩
theorem cases_91bbf04d9f30_46 : Cases norm_91bbf04d9f30_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　消防救援机构应当每月将公共消火栓的启用位置、用水时间、用水量等信息通报供水单位。 -/
def norm_91bbf04d9f30_49 : Norm := ⟨"消防救援机构", "每月将公共消火栓的启用位置、用水时间、用水量等信息通报供水单位", .require⟩
theorem cases_91bbf04d9f30_49 : Cases norm_91bbf04d9f30_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　二次供水设施管理单位应当建立健全管理制度和操作规程，保证二次供水设施完好，按照国家、省有关规定对水质进行检测、对储水设施进行清洗消毒，确保用户用水点水质、水压符合国家标准。 -/
def norm_91bbf04d9f30_53 : Norm := ⟨"二次供水设施管理单位", "建立健全管理制度和操作规程，保证二次供水设施完好，按照国家、省有关规定对水质进行检测、对储水设施进行清洗消毒，确保用户用水点水质、水压符合国家标准", .require⟩
theorem cases_91bbf04d9f30_53 : Cases norm_91bbf04d9f30_53 .aligned .opposed := obligation _ _

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
-/
/- 原文节选　第十七条　各级人民政府应当逐年增加用于科技成果转化的经费投入。 -/
def norm_ce65f8a77d3f_17 : Norm := ⟨"各级人民政府", "逐年增加用于科技成果转化的经费投入", .require⟩
theorem cases_ce65f8a77d3f_17 : Cases norm_ce65f8a77d3f_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　金融机构应当根据国家有关规定，在信贷方面积极支持科技成果转化，逐步增加用于科技成果转化的贷款。 -/
def norm_ce65f8a77d3f_25 : Norm := ⟨"金融机构", "根据国家有关规定，在信贷方面积极支持科技成果转化，逐步增加用于科技成果转化的贷款", .require⟩
theorem cases_ce65f8a77d3f_25 : Cases norm_ce65f8a77d3f_25 .aligned .opposed := obligation _ _

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
-/
/- 原文节选　第十条　市教育主管部门应当会同市体育主管部门编制全市中小学生体育健身计划，实施学生体质健康标准，加强对学生体质的测定工作，每年评估并公布一次学生体质健康标准测试结果，根据学生体质状况，采取措施提高中小学生的身体素质。 -/
def norm_bb68b8c52b37_10 : Norm := ⟨"市教育主管部门", "会同市体育主管部门编制全市中小学生体育健身计划，实施学生体质健康标准，加强对学生体质的测定工作，每年评估并公布一次学生体质健康标准测试结果，根据学生体质状况，采取措施提高中小学生的身体素质", .require⟩
theorem cases_bb68b8c52b37_10 : Cases norm_bb68b8c52b37_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当将中小学校执行本条例第十条第二款的情况作为教育督导的重要内容。 -/
def norm_bb68b8c52b37_11 : Norm := ⟨"市人民政府", "将中小学校执行本条例第十条第二款的情况作为教育督导的重要内容", .require⟩
theorem cases_bb68b8c52b37_11 : Cases norm_bb68b8c52b37_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市体育主管部门应当会同市规划主管部门，按照国家对体育场地设施的建设标准、规模、功能、用地定额指标、建设选址等规定和市城市总体规划，编制本市体育场地设施空间布局专项规划，报市人民政府批准后实施。 -/
def norm_bb68b8c52b37_15 : Norm := ⟨"市体育主管部门", "会同市规划主管部门，按照国家对体育场地设施的建设标准、规模、功能、用地定额指标、建设选址等规定和市城市总体规划，编制本市体育场地设施空间布局专项规划，报市人民政府批准后实施", .require⟩
theorem cases_bb68b8c52b37_15 : Cases norm_bb68b8c52b37_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市体育主管部门应当建立市民体质监测制度，定期组织对市民体质进行抽样测定，并将市民体质状况定期向社会公布。 -/
def norm_bb68b8c52b37_28 : Norm := ⟨"市体育主管部门", "建立市民体质监测制度，定期组织对市民体质进行抽样测定，并将市民体质状况定期向社会公布", .require⟩
theorem cases_bb68b8c52b37_28 : Cases norm_bb68b8c52b37_28 .aligned .opposed := obligation _ _

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
-/
/- 原文节选　第十条　养犬相关行业协会应当加强行业自律，制定行业规范，推进行业诚信建设，促进行业健康发展。 -/
def norm_c6901a439bd2_10 : Norm := ⟨"养犬相关行业协会", "加强行业自律，制定行业规范，推进行业诚信建设，促进行业健康发展", .require⟩
theorem cases_c6901a439bd2_10 : Cases norm_c6901a439bd2_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当组织市公安、农业农村、城市管理等部门建立全市统一的养犬管理信息系统。 -/
def norm_c6901a439bd2_15 : Norm := ⟨"市人民政府", "组织市公安、农业农村、城市管理等部门建立全市统一的养犬管理信息系统", .require⟩
theorem cases_c6901a439bd2_15 : Cases norm_c6901a439bd2_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市公安机关应当会同市农业农村主管部门定期公布犬只免疫、登记的便民服务点，实现犬只免疫、登记在同一场所办理。 -/
def norm_c6901a439bd2_18 : Norm := ⟨"市公安机关", "会同市农业农村主管部门定期公布犬只免疫、登记的便民服务点，实现犬只免疫、登记在同一场所办理", .require⟩
theorem cases_c6901a439bd2_18 : Cases norm_c6901a439bd2_18 .aligned .opposed := obligation _ _

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
-/
/- 原文节选　第九条　市人民政府应当按照人均用地不少于零点一平方米的标准，分区分级规划设置养老服务设施。 -/
def norm_44df46b30abd_9 : Norm := ⟨"市人民政府", "按照人均用地不少于零点一平方米的标准，分区分级规划设置养老服务设施", .require⟩
theorem cases_44df46b30abd_9 : Cases norm_44df46b30abd_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当建立特殊困难老年人补贴制度，对经济困难的失能、高龄等老年人，根据其照护等级、困难状况等情况，经综合评估后给予相应的补贴。 -/
def norm_44df46b30abd_18 : Norm := ⟨"市人民政府", "建立特殊困难老年人补贴制度，对经济困难的失能、高龄等老年人，根据其照护等级、困难状况等情况，经综合评估后给予相应的补贴", .require⟩
theorem cases_44df46b30abd_18 : Cases norm_44df46b30abd_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　卫生健康主管部门应当指导医疗卫生机构为行动不便或者确有困难的老年人提供家庭出诊、家庭护理、家庭病床等延伸性医疗服务。 -/
def norm_44df46b30abd_21 : Norm := ⟨"卫生健康主管部门", "指导医疗卫生机构为行动不便或者确有困难的老年人提供家庭出诊、家庭护理、家庭病床等延伸性医疗服务", .require⟩
theorem cases_44df46b30abd_21 : Cases norm_44df46b30abd_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　设立养老机构应当依法办理登记手续。 -/
def norm_44df46b30abd_33 : Norm := ⟨"设立养老机构", "依法办理登记手续", .require⟩
theorem cases_44df46b30abd_33 : Cases norm_44df46b30abd_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　养老机构应当与入住老年人或者其代理人签订服务合同，明确当事人的权利和义务。 -/
def norm_44df46b30abd_37 : Norm := ⟨"养老机构", "与入住老年人或者其代理人签订服务合同，明确当事人的权利和义务", .require⟩
theorem cases_44df46b30abd_37 : Cases norm_44df46b30abd_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　养老机构应当定期评估入住老年人的照护需求，并根据评估结果制定分级照护服务计划。 -/
def norm_44df46b30abd_39 : Norm := ⟨"养老机构", "定期评估入住老年人的照护需求，并根据评估结果制定分级照护服务计划", .require⟩
theorem cases_44df46b30abd_39 : Cases norm_44df46b30abd_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　养老机构应当针对自然灾害、事故灾难、公共卫生和社会安全等事件，制定突发事件应急预案，并按照规定组建应急救援队伍，定期组织开展应急演练。 -/
def norm_44df46b30abd_41 : Norm := ⟨"养老机构", "针对自然灾害、事故灾难、公共卫生和社会安全等事件，制定突发事件应急预案，并按照规定组建应急救援队伍，定期组织开展应急演练", .require⟩
theorem cases_44df46b30abd_41 : Cases norm_44df46b30abd_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　区人民政府应当以基层医疗卫生机构为平台，整合各类医疗卫生和社会资源，推动医疗机构与养老服务组织合作，为居家养老、社区养老和机构养老的老年人提供基本医疗和护理服务。 -/
def norm_44df46b30abd_44 : Norm := ⟨"区人民政府", "以基层医疗卫生机构为平台，整合各类医疗卫生和社会资源，推动医疗机构与养老服务组织合作，为居家养老、社区养老和机构养老的老年人提供基本医疗和护理服务", .require⟩
theorem cases_44df46b30abd_44 : Cases norm_44df46b30abd_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　卫生健康主管部门应当支持二级及以上综合医院设立老年医学科，规范提供老年病诊疗服务。 -/
def norm_44df46b30abd_46 : Norm := ⟨"卫生健康主管部门", "支持二级及以上综合医院设立老年医学科，规范提供老年病诊疗服务", .require⟩
theorem cases_44df46b30abd_46 : Cases norm_44df46b30abd_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　养老服务组织应当在醒目位置公示服务项目及其收费标准、收费依据。 -/
def norm_44df46b30abd_51 : Norm := ⟨"养老服务组织", "在醒目位置公示服务项目及其收费标准、收费依据", .require⟩
theorem cases_44df46b30abd_51 : Cases norm_44df46b30abd_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　养老服务组织应当建立健全消防、安全值守、设施设备、食品药品、康复辅助器具等安全管理制度，配备必要的消防设施器材和应急救援设施设备等，及时排查并消除安全隐患。 -/
def norm_44df46b30abd_52 : Norm := ⟨"养老服务组织", "建立健全消防、安全值守、设施设备、食品药品、康复辅助器具等安全管理制度，配备必要的消防设施器材和应急救援设施设备等，及时排查并消除安全隐患", .require⟩
theorem cases_44df46b30abd_52 : Cases norm_44df46b30abd_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　养老服务组织应当配备与其运营服务相适应的管理人员、专业技术人员等，并根据服务类型、照护要求、服务对象数量等因素，配备相应比例的养老护理员。 -/
def norm_44df46b30abd_53 : Norm := ⟨"养老服务组织", "配备与其运营服务相适应的管理人员、专业技术人员等，并根据服务类型、照护要求、服务对象数量等因素，配备相应比例的养老护理员", .require⟩
theorem cases_44df46b30abd_53 : Cases norm_44df46b30abd_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　养老服务从业人员应当恪守职业道德，遵守行业规范，提高专业水平和服务质量。 -/
def norm_44df46b30abd_54 : Norm := ⟨"养老服务从业人员", "恪守职业道德，遵守行业规范，提高专业水平和服务质量", .require⟩
theorem cases_44df46b30abd_54 : Cases norm_44df46b30abd_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　养老服务组织应当与养老服务从业人员签订合同，保障其基本劳动权益，加强劳动保护和职业防护，依法缴纳社会保险费，定期开展健康检查，适时提供心理咨询疏导服务。 -/
def norm_44df46b30abd_55 : Norm := ⟨"养老服务组织", "与养老服务从业人员签订合同，保障其基本劳动权益，加强劳动保护和职业防护，依法缴纳社会保险费，定期开展健康检查，适时提供心理咨询疏导服务", .require⟩
theorem cases_44df46b30abd_55 : Cases norm_44df46b30abd_55 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　市人民政府应当制定政府购买养老服务的指导性目录，重点购买生活照料、康复护理、机构运营、社会工作和人员培养等服务，加强绩效评价。 -/
def norm_44df46b30abd_62 : Norm := ⟨"市人民政府", "制定政府购买养老服务的指导性目录，重点购买生活照料、康复护理、机构运营、社会工作和人员培养等服务，加强绩效评价", .require⟩
theorem cases_44df46b30abd_62 : Cases norm_44df46b30abd_62 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　市人民政府应当组织市民政、市场监督管理、规划、建设、卫生健康等部门落实养老服务国家标准、行业标准，并依照标准实施监督管理。 -/
def norm_44df46b30abd_67 : Norm := ⟨"市人民政府", "组织市民政、市场监督管理、规划、建设、卫生健康等部门落实养老服务国家标准、行业标准，并依照标准实施监督管理", .require⟩
theorem cases_44df46b30abd_67 : Cases norm_44df46b30abd_67 .aligned .opposed := obligation _ _

/- 原文节选　第六十九条　民政主管部门应当健全养老机构和社区养老服务设施等级评定制度，定期对其设施设备、人员配备、管理水平、服务质量等进行综合评定，并将等级评定结果向社会公布。 -/
def norm_44df46b30abd_69 : Norm := ⟨"民政主管部门", "健全养老机构和社区养老服务设施等级评定制度，定期对其设施设备、人员配备、管理水平、服务质量等进行综合评定，并将等级评定结果向社会公布", .require⟩
theorem cases_44df46b30abd_69 : Cases norm_44df46b30abd_69 .aligned .opposed := obligation _ _

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
-/
/- 原文节选　第七条　市再生资源回收行业管理部门应当会同发展改革、规划、工商行政、公安、环境保护、城市管理等有关主管部门，根据市循环经济发展规划编制市再生资源回收体系建设规划，由市商务行政主管部门报市人民政府批准公布后组织实施。 -/
def norm_365204189779_7 : Norm := ⟨"市再生资源回收行业管理部门", "会同发展改革、规划、工商行政、公安、环境保护、城市管理等有关主管部门，根据市循环经济发展规划编制市再生资源回收体系建设规划，由市商务行政主管部门报市人民政府批准公布后组织实施", .require⟩
theorem cases_365204189779_7 : Cases norm_365204189779_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　再生资源回收行业管理部门应当对本行政区域内再生资源流动回收人员建立服务和管理网络，引导再生资源回收企业招用再生资源流动回收人员。 -/
def norm_365204189779_9 : Norm := ⟨"再生资源回收行业管理部门", "对本行政区域内再生资源流动回收人员建立服务和管理网络，引导再生资源回收企业招用再生资源流动回收人员", .require⟩
theorem cases_365204189779_9 : Cases norm_365204189779_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市再生资源回收行业管理部门应当会同有关主管部门编制本市再生资源回收经营场所设置技术规范，并向社会公布。 -/
def norm_365204189779_12 : Norm := ⟨"市再生资源回收行业管理部门", "会同有关主管部门编制本市再生资源回收经营场所设置技术规范，并向社会公布", .require⟩
theorem cases_365204189779_12 : Cases norm_365204189779_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　再生资源回收经营者应当依照国家规定将回收的废弃电器电子产品交由有处理资格的企业处理。 -/
def norm_365204189779_20 : Norm := ⟨"再生资源回收经营者", "依照国家规定将回收的废弃电器电子产品交由有处理资格的企业处理", .require⟩
theorem cases_365204189779_20 : Cases norm_365204189779_20 .aligned .opposed := obligation _ _

/- 《武汉市农业机械化促进办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286afdcc2981
-/
/- 原文节选　第四条　市农业机械化主管部门应当会同有关部门编制市农业机械化发展规划，报市人民政府批准后组织实施。 -/
def norm_e964c7842c5b_4 : Norm := ⟨"市农业机械化主管部门", "会同有关部门编制市农业机械化发展规划，报市人民政府批准后组织实施", .require⟩
theorem cases_e964c7842c5b_4 : Cases norm_e964c7842c5b_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市科技行政主管部门应当会同有关部门确定市农业机械化科研开发项目，将其纳入市科技发展计划，安排科技开发资金对农业机械工业的技术创新给予支持。 -/
def norm_e964c7842c5b_6 : Norm := ⟨"市科技行政主管部门", "会同有关部门确定市农业机械化科研开发项目，将其纳入市科技发展计划，安排科技开发资金对农业机械工业的技术创新给予支持", .require⟩
theorem cases_e964c7842c5b_6 : Cases norm_e964c7842c5b_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　农业机械化主管部门应当加强对农业机械安全使用的宣传、教育和管理。 -/
def norm_e964c7842c5b_10 : Norm := ⟨"农业机械化主管部门", "加强对农业机械安全使用的宣传、教育和管理", .require⟩
theorem cases_e964c7842c5b_10 : Cases norm_e964c7842c5b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　驾驶农业机械的人员应当符合国家规定的驾驶许可条件，经考试合格后，由农业机械安全监督管理机构发给驾驶证。 -/
def norm_e964c7842c5b_19 : Norm := ⟨"驾驶农业机械的人员", "符合国家规定的驾驶许可条件，经考试合格后，由农业机械安全监督管理机构发给驾驶证", .require⟩
theorem cases_e964c7842c5b_19 : Cases norm_e964c7842c5b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　农业机械化主管部门应当会同公安交通管理部门在已建成的农村机耕道路上逐步设立符合国家规定标准的农业机械行驶标志。 -/
def norm_e964c7842c5b_21 : Norm := ⟨"农业机械化主管部门", "会同公安交通管理部门在已建成的农村机耕道路上逐步设立符合国家规定标准的农业机械行驶标志", .require⟩
theorem cases_e964c7842c5b_21 : Cases norm_e964c7842c5b_21 .aligned .opposed := obligation _ _

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
-/
/- 原文节选　第十七条　市历史文化风貌街区保护委员会应当定期组织规划、房屋主管部门开展历史文化风貌街区和优秀历史建筑资源的调查工作。 -/
def norm_a8199ea501d2_17 : Norm := ⟨"市历史文化风貌街区保护委员会", "定期组织规划、房屋主管部门开展历史文化风貌街区和优秀历史建筑资源的调查工作", .require⟩
theorem cases_a8199ea501d2_17 : Cases norm_a8199ea501d2_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市规划主管部门应当会同市房屋、文物主管部门组织编制历史文化风貌街区保护规划，并征求所在地区人民政府和相关管理部门的意见，依法报市人民政府批准后向社会公布。 -/
def norm_a8199ea501d2_19 : Norm := ⟨"市规划主管部门", "会同市房屋、文物主管部门组织编制历史文化风貌街区保护规划，并征求所在地区人民政府和相关管理部门的意见，依法报市人民政府批准后向社会公布", .require⟩
theorem cases_a8199ea501d2_19 : Cases norm_a8199ea501d2_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市规划主管部门应当根据历史文化风貌街区保护规划组织编制历史文化风貌街区修建性详细规划。 -/
def norm_a8199ea501d2_21 : Norm := ⟨"市规划主管部门", "根据历史文化风貌街区保护规划组织编制历史文化风貌街区修建性详细规划", .require⟩
theorem cases_a8199ea501d2_21 : Cases norm_a8199ea501d2_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市房屋主管部门应当根据优秀历史建筑的具体情况，逐幢编制保护图则，明确保护范围及其保护、修缮和使用的具体要求，经专家委员会评审后向社会公布。 -/
def norm_a8199ea501d2_33 : Norm := ⟨"市房屋主管部门", "根据优秀历史建筑的具体情况，逐幢编制保护图则，明确保护范围及其保护、修缮和使用的具体要求，经专家委员会评审后向社会公布", .require⟩
theorem cases_a8199ea501d2_33 : Cases norm_a8199ea501d2_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市房屋主管部门应当建立优秀历史建筑档案。 -/
def norm_a8199ea501d2_45 : Norm := ⟨"市房屋主管部门", "建立优秀历史建筑档案", .require⟩
theorem cases_a8199ea501d2_45 : Cases norm_a8199ea501d2_45 .aligned .opposed := obligation _ _

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
-/
/- 原文节选　第五条　古树名木行政主管部门应当加强对古树、名木和古树后续资源保护的科学研究，推广应用科学研究成果，宣传普及保护知识，提高保护管理水平。 -/
def norm_c600f3dcce7b_5 : Norm := ⟨"古树名木行政主管部门", "加强对古树、名木和古树后续资源保护的科学研究，推广应用科学研究成果，宣传普及保护知识，提高保护管理水平", .require⟩
theorem cases_c600f3dcce7b_5 : Cases norm_c600f3dcce7b_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市古树名木行政主管部门应当对已确认的古树、名木和古树后续资源建立档案，设立标志，标明树木编号、名称、学名、树龄、保护级别、养护责任单位和个人等内容。 -/
def norm_c600f3dcce7b_10 : Norm := ⟨"市古树名木行政主管部门", "对已确认的古树、名木和古树后续资源建立档案，设立标志，标明树木编号、名称、学名、树龄、保护级别、养护责任单位和个人等内容", .require⟩
theorem cases_c600f3dcce7b_10 : Cases norm_c600f3dcce7b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　古树名木行政主管部门应当与养护责任人签订养护管理责任书，明确养护要求和责任。 -/
def norm_c600f3dcce7b_13 : Norm := ⟨"古树名木行政主管部门", "与养护责任人签订养护管理责任书，明确养护要求和责任", .require⟩
theorem cases_c600f3dcce7b_13 : Cases norm_c600f3dcce7b_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市古树名木行政主管部门应当根据古树、名木和古树后续资源分级保护的需要，制定养护技术标准，并无偿向养护责任人提供必要的养护知识培训和技术指导。 -/
def norm_c600f3dcce7b_14 : Norm := ⟨"市古树名木行政主管部门", "根据古树、名木和古树后续资源分级保护的需要，制定养护技术标准，并无偿向养护责任人提供必要的养护知识培训和技术指导", .require⟩
theorem cases_c600f3dcce7b_14 : Cases norm_c600f3dcce7b_14 .aligned .opposed := obligation _ _

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
-/
/- 原文节选　第六条　市自然资源主管部门应当会同市发展改革、建设、水行政、交通运输、生态环境、农业农村、大数据等部门制定本市地质资料信息汇交共享目录，建立本市地质信息数据库和地质信息管理与服务系统，健全完善地质资料信息汇交共享机制。 -/
def norm_e1a445aef35f_6 : Norm := ⟨"市自然资源主管部门", "会同市发展改革、建设、水行政、交通运输、生态环境、农业农村、大数据等部门制定本市地质资料信息汇交共享目录，建立本市地质信息数据库和地质信息管理与服务系统，健全完善地质资料信息汇交共享机制", .require⟩
theorem cases_e1a445aef35f_6 : Cases norm_e1a445aef35f_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　自然资源主管部门应当建立地质灾害防治和地质环境保护专家咨询制度，组织专业机构和人员开展咨询。 -/
def norm_e1a445aef35f_7 : Norm := ⟨"自然资源主管部门", "建立地质灾害防治和地质环境保护专家咨询制度，组织专业机构和人员开展咨询", .require⟩
theorem cases_e1a445aef35f_7 : Cases norm_e1a445aef35f_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　自然资源主管部门应当会同应急管理、建设、水行政、交通运输、文化、旅游、气象等部门，组织开展地质灾害调查评价。 -/
def norm_e1a445aef35f_10 : Norm := ⟨"自然资源主管部门", "会同应急管理、建设、水行政、交通运输、文化、旅游、气象等部门，组织开展地质灾害调查评价", .require⟩
theorem cases_e1a445aef35f_10 : Cases norm_e1a445aef35f_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市自然资源主管部门应当会同相关部门和区人民政府，依据本市地质灾害调查评价成果和省地质灾害防治规划组织编制本市地质灾害防治规划，报市人民政府批准后公布实施，并报省自然资源主管部门备案。 -/
def norm_e1a445aef35f_12 : Norm := ⟨"市自然资源主管部门", "会同相关部门和区人民政府，依据本市地质灾害调查评价成果和省地质灾害防治规划组织编制本市地质灾害防治规划，报市人民政府批准后公布实施，并报省自然资源主管部门备案", .require⟩
theorem cases_e1a445aef35f_12 : Cases norm_e1a445aef35f_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　区人民政府应当建立由街道办事处、乡镇人民政府、居（村）民委员会、区自然资源主管部门、相关专业技术单位组成的网格化管理体系，开展地质灾害隐患巡查、排查、核查，对确认的地质灾害隐患点设立标志，及时上报险情灾情和新增地质灾害隐患，开展防灾避险培训和演练。 -/
def norm_e1a445aef35f_16 : Norm := ⟨"区人民政府", "建立由街道办事处、乡镇人民政府、居（村）民委员会、区自然资源主管部门、相关专业技术单位组成的网格化管理体系，开展地质灾害隐患巡查、排查、核查，对确认的地质灾害隐患点设立标志，及时上报险情灾情和新增地质灾害隐患，开展防灾避险培训和演练", .require⟩
theorem cases_e1a445aef35f_16 : Cases norm_e1a445aef35f_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市自然资源主管部门应当编制地质灾害监测方案，建立地质灾害监测预警平台，在岩溶地面塌陷易发区、地面沉降易发区、山体斜坡欠稳定区等重点防治区和重点隐患点布设地质灾害监测设施，会同建设、水行政、交通运输等部门对自然因素形成的地质灾害隐患实施动态监测。 -/
def norm_e1a445aef35f_17 : Norm := ⟨"市自然资源主管部门", "编制地质灾害监测方案，建立地质灾害监测预警平台，在岩溶地面塌陷易发区、地面沉降易发区、山体斜坡欠稳定区等重点防治区和重点隐患点布设地质灾害监测设施，会同建设、水行政、交通运输等部门对自然因素形成的地质灾害隐患实施动态监测", .require⟩
theorem cases_e1a445aef35f_17 : Cases norm_e1a445aef35f_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市自然资源主管部门应当会同市气象主管部门开展地质灾害气象风险预警。 -/
def norm_e1a445aef35f_24 : Norm := ⟨"市自然资源主管部门", "会同市气象主管部门开展地质灾害气象风险预警", .require⟩
theorem cases_e1a445aef35f_24 : Cases norm_e1a445aef35f_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　区自然资源主管部门应当组织具有相应专业技术能力的单位对地质灾害形成原因进行勘查界定，经专家论证后认定治理责任。 -/
def norm_e1a445aef35f_31 : Norm := ⟨"区自然资源主管部门", "组织具有相应专业技术能力的单位对地质灾害形成原因进行勘查界定，经专家论证后认定治理责任", .require⟩
theorem cases_e1a445aef35f_31 : Cases norm_e1a445aef35f_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市自然资源主管部门应当组织开展地质环境调查，会同市发展改革、生态环境、水行政、建设、交通运输、应急管理、文化、旅游、气象等部门，根据地质环境调查结果编制地质环境保护和利用规划，报市人民政府批准后公布实施。 -/
def norm_e1a445aef35f_36 : Norm := ⟨"市自然资源主管部门", "组织开展地质环境调查，会同市发展改革、生态环境、水行政、建设、交通运输、应急管理、文化、旅游、气象等部门，根据地质环境调查结果编制地质环境保护和利用规划，报市人民政府批准后公布实施", .require⟩
theorem cases_e1a445aef35f_36 : Cases norm_e1a445aef35f_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府应当划定山体保护范围，制定山体保护办法，对山体实施严格保护，避免或者减轻人为活动对山体和依附山体植被的破坏，实现资源利用、开发建设与生态保护协调发展。 -/
def norm_e1a445aef35f_39 : Norm := ⟨"市人民政府", "划定山体保护范围，制定山体保护办法，对山体实施严格保护，避免或者减轻人为活动对山体和依附山体植被的破坏，实现资源利用、开发建设与生态保护协调发展", .require⟩
theorem cases_e1a445aef35f_39 : Cases norm_e1a445aef35f_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　自然资源主管部门应当加强矿产资源勘查、开发等的管理工作。 -/
def norm_e1a445aef35f_40 : Norm := ⟨"自然资源主管部门", "加强矿产资源勘查、开发等的管理工作", .require⟩
theorem cases_e1a445aef35f_40 : Cases norm_e1a445aef35f_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市自然资源主管部门应当会同文化和旅游、园林和林业主管部门及相关区人民政府提出地质遗迹建议名录和保护范围，报市人民政府批准后公布。 -/
def norm_e1a445aef35f_41 : Norm := ⟨"市自然资源主管部门", "会同文化和旅游、园林和林业主管部门及相关区人民政府提出地质遗迹建议名录和保护范围，报市人民政府批准后公布", .require⟩
theorem cases_e1a445aef35f_41 : Cases norm_e1a445aef35f_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　区自然资源主管部门应当依据本市地质遗迹名录设立地质遗迹保护标志。 -/
def norm_e1a445aef35f_42 : Norm := ⟨"区自然资源主管部门", "依据本市地质遗迹名录设立地质遗迹保护标志", .require⟩
theorem cases_e1a445aef35f_42 : Cases norm_e1a445aef35f_42 .aligned .opposed := obligation _ _

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
-/
/- 原文节选　第六条　本市各级人民政府应当将城乡规划编制和管理的经费纳入本级财政预算，配备与城乡规划管理工作相适应的人员。 -/
def norm_052e8e0f0cf3_6 : Norm := ⟨"本市各级人民政府", "将城乡规划编制和管理的经费纳入本级财政预算，配备与城乡规划管理工作相适应的人员", .require⟩
theorem cases_052e8e0f0cf3_6 : Cases norm_052e8e0f0cf3_6 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　承接规划编制任务的单位应当具备相应资质，并遵守法律、法规的规定。 -/
def norm_052e8e0f0cf3_31 : Norm := ⟨"承接规划编制任务的单位", "具备相应资质，并遵守法律、法规的规定", .require⟩
theorem cases_052e8e0f0cf3_31 : Cases norm_052e8e0f0cf3_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府应当根据城市总体规划组织编制规划期限为五年的近期建设规划，划定城市发展重点功能区。 -/
def norm_052e8e0f0cf3_33 : Norm := ⟨"市人民政府", "根据城市总体规划组织编制规划期限为五年的近期建设规划，划定城市发展重点功能区", .require⟩
theorem cases_052e8e0f0cf3_33 : Cases norm_052e8e0f0cf3_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　城乡规划主管部门应当公示规划许可的事项、依据、条件、程序、期限以及需要提交的全部材料的目录和申请书示范文本。 -/
def norm_052e8e0f0cf3_39 : Norm := ⟨"城乡规划主管部门", "公示规划许可的事项、依据、条件、程序、期限以及需要提交的全部材料的目录和申请书示范文本", .require⟩
theorem cases_052e8e0f0cf3_39 : Cases norm_052e8e0f0cf3_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　设计单位应当按照规划要求和有关规定，进行建设工程规划设计。 -/
def norm_052e8e0f0cf3_48 : Norm := ⟨"设计单位", "按照规划要求和有关规定，进行建设工程规划设计", .require⟩
theorem cases_052e8e0f0cf3_48 : Cases norm_052e8e0f0cf3_48 .aligned .opposed := obligation _ _

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
-/
/- 原文节选　第五条　市交通行政部门应当根据城市综合交通发展规划，组织编制城市公共客运交通发展规划，报市人民政府批准后，纳入全市国民经济和社会发展计划以及城市总体规划。 -/
def norm_1af9c50b099a_5 : Norm := ⟨"市交通行政部门", "根据城市综合交通发展规划，组织编制城市公共客运交通发展规划，报市人民政府批准后，纳入全市国民经济和社会发展计划以及城市总体规划", .require⟩
theorem cases_1af9c50b099a_5 : Cases norm_1af9c50b099a_5 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市城市公共客运交通管理机构应当与取得线路经营权的经营者签订合同。 -/
def norm_1af9c50b099a_12 : Norm := ⟨"市城市公共客运交通管理机构", "与取得线路经营权的经营者签订合同", .require⟩
theorem cases_1af9c50b099a_12 : Cases norm_1af9c50b099a_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市交通行政部门和市城市公共客运交通管理机构应当建立健全监督制度，履行监督职责。 -/
def norm_1af9c50b099a_26 : Norm := ⟨"市交通行政部门和市城市公共客运交通管理机构", "建立健全监督制度，履行监督职责", .require⟩
theorem cases_1af9c50b099a_26 : Cases norm_1af9c50b099a_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　电车供配电单位应当按照国家规定的技术标准和规范，定期对电车触线网、馈线网、变电站等供配电设施进行维护，保证其安全和正常使用。 -/
def norm_1af9c50b099a_29 : Norm := ⟨"电车供配电单位", "按照国家规定的技术标准和规范，定期对电车触线网、馈线网、变电站等供配电设施进行维护，保证其安全和正常使用", .require⟩
theorem cases_1af9c50b099a_29 : Cases norm_1af9c50b099a_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市公安交通管理部门应当在城市有条件的主要道路、桥梁划设公共汽车和电车专用车道，并设置优先通行标志。 -/
def norm_1af9c50b099a_31 : Norm := ⟨"市公安交通管理部门", "在城市有条件的主要道路、桥梁划设公共汽车和电车专用车道，并设置优先通行标志", .require⟩
theorem cases_1af9c50b099a_31 : Cases norm_1af9c50b099a_31 .aligned .opposed := obligation _ _

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
-/
/- 原文节选　第十三条　市规划主管部门应当会同市园林主管部门划定公园的保护范围，实施控制管理。 -/
def norm_2312fd1bb6b7_13 : Norm := ⟨"市规划主管部门", "会同市园林主管部门划定公园的保护范围，实施控制管理", .require⟩
theorem cases_2312fd1bb6b7_13 : Cases norm_2312fd1bb6b7_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公园管理机构应当建立安全管理制度，加强水上娱乐、动（植）物展出、大型展览、节假日游园活动和游乐、康乐等服务设施的安全管理，落实应急医疗救护措施，保障游客生命财产安全。 -/
def norm_2312fd1bb6b7_21 : Norm := ⟨"公园管理机构", "建立安全管理制度，加强水上娱乐、动（植）物展出、大型展览、节假日游园活动和游乐、康乐等服务设施的安全管理，落实应急医疗救护措施，保障游客生命财产安全", .require⟩
theorem cases_2312fd1bb6b7_21 : Cases norm_2312fd1bb6b7_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　公园管理机构应当按照有关规定做好防风、防汛、防火和安全用电等工作，及时处理枯枝危树，定期检修湖泊堤坝，配备消防和抢救器材并定期保养、更新。 -/
def norm_2312fd1bb6b7_22 : Norm := ⟨"公园管理机构", "按照有关规定做好防风、防汛、防火和安全用电等工作，及时处理枯枝危树，定期检修湖泊堤坝，配备消防和抢救器材并定期保养、更新", .require⟩
theorem cases_2312fd1bb6b7_22 : Cases norm_2312fd1bb6b7_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　公园管理机构应当制定游园管理规范，建立健全日常巡查制度，对不文明游园行为进行劝阻，维护正常游园秩序。 -/
def norm_2312fd1bb6b7_26 : Norm := ⟨"公园管理机构", "制定游园管理规范，建立健全日常巡查制度，对不文明游园行为进行劝阻，维护正常游园秩序", .require⟩
theorem cases_2312fd1bb6b7_26 : Cases norm_2312fd1bb6b7_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　公园管理机构应当制定游园服务规范。 -/
def norm_2312fd1bb6b7_27 : Norm := ⟨"公园管理机构", "制定游园服务规范", .require⟩
theorem cases_2312fd1bb6b7_27 : Cases norm_2312fd1bb6b7_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　公园管理机构应当制订突发事件应急预案。 -/
def norm_2312fd1bb6b7_36 : Norm := ⟨"公园管理机构", "制订突发事件应急预案", .require⟩
theorem cases_2312fd1bb6b7_36 : Cases norm_2312fd1bb6b7_36 .aligned .opposed := obligation _ _

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
-/
/- 原文节选　第四条　市人民政府应当加强对全市城市更新工作的领导，建立健全城市更新协调推进机制，研究决定城市更新相关重大事项，将城市更新工作纳入国民经济和社会发展规划。 -/
def norm_88e8154fb0b1_4 : Norm := ⟨"市人民政府", "加强对全市城市更新工作的领导，建立健全城市更新协调推进机制，研究决定城市更新相关重大事项，将城市更新工作纳入国民经济和社会发展规划", .require⟩
theorem cases_88e8154fb0b1_4 : Cases norm_88e8154fb0b1_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市城市更新主管部门应当会同有关部门设立城市更新专家委员会。 -/
def norm_88e8154fb0b1_7 : Norm := ⟨"市城市更新主管部门", "会同有关部门设立城市更新专家委员会", .require⟩
theorem cases_88e8154fb0b1_7 : Cases norm_88e8154fb0b1_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当组织市城市更新、规划、自然资源、建设、数据等部门建立全市统一的城市更新信息系统，完善数据共享及信息安全管理机制，统筹推进城市更新信息化、数字化、智能化建设。 -/
def norm_88e8154fb0b1_8 : Norm := ⟨"市人民政府", "组织市城市更新、规划、自然资源、建设、数据等部门建立全市统一的城市更新信息系统，完善数据共享及信息安全管理机制，统筹推进城市更新信息化、数字化、智能化建设", .require⟩
theorem cases_88e8154fb0b1_8 : Cases norm_88e8154fb0b1_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市城市更新主管部门应当组织编制城市更新专项规划，明确城市更新总体目标、发展策略、更新重点、更新片区划定、组织体系和保障机制等内容，报市人民政府批准实施，并依法向社会公开。 -/
def norm_88e8154fb0b1_10 : Norm := ⟨"市城市更新主管部门", "组织编制城市更新专项规划，明确城市更新总体目标、发展策略、更新重点、更新片区划定、组织体系和保障机制等内容，报市人民政府批准实施，并依法向社会公开", .require⟩
theorem cases_88e8154fb0b1_10 : Cases norm_88e8154fb0b1_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市城市更新主管部门应当依据城市更新专项规划和城市更新项目库，组织编制城市更新年度计划，报市人民政府批准实施。 -/
def norm_88e8154fb0b1_13 : Norm := ⟨"市城市更新主管部门", "依据城市更新专项规划和城市更新项目库，组织编制城市更新年度计划，报市人民政府批准实施", .require⟩
theorem cases_88e8154fb0b1_13 : Cases norm_88e8154fb0b1_13 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市城市更新主管部门以及有关部门应当根据实际需要，及时制定城市更新操作指引、土地盘活利用等方面的政策、标准和规范。 -/
def norm_88e8154fb0b1_49 : Norm := ⟨"市城市更新主管部门以及有关部门", "根据实际需要，及时制定城市更新操作指引、土地盘活利用等方面的政策、标准和规范", .require⟩
theorem cases_88e8154fb0b1_49 : Cases norm_88e8154fb0b1_49 .aligned .opposed := obligation _ _

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
-/
/- 原文节选　第二十四条　城市管理执法部门应当编制城市桥梁、隧道养护维修中长期规划和年度计划，建立健全城市桥梁、隧道安全检测评估制度，指导和监督养护人按照国家有关规定对城市桥梁、隧道进行安全检测评估。 -/
def norm_3bfa5491c2b0_24 : Norm := ⟨"城市管理执法部门", "编制城市桥梁、隧道养护维修中长期规划和年度计划，建立健全城市桥梁、隧道安全检测评估制度，指导和监督养护人按照国家有关规定对城市桥梁、隧道进行安全检测评估", .require⟩
theorem cases_3bfa5491c2b0_24 : Cases norm_3bfa5491c2b0_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　城市管理执法部门应当建立预警和应急机制，制订城市桥梁、隧道突发事件应急预案。 -/
def norm_3bfa5491c2b0_28 : Norm := ⟨"城市管理执法部门", "建立预警和应急机制，制订城市桥梁、隧道突发事件应急预案", .require⟩
theorem cases_3bfa5491c2b0_28 : Cases norm_3bfa5491c2b0_28 .aligned .opposed := obligation _ _

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
-/
/- 原文节选　第四十七条　城市综合管理各部门应当建立岗位责任制，将法定职权分解到具体的机构和工作岗位，确定具体的管理和执法责任，实行行政处罚自由裁量基准制度和行政过错责任追究制度。 -/
def norm_3af3303b7a9b_47 : Norm := ⟨"城市综合管理各部门", "建立岗位责任制，将法定职权分解到具体的机构和工作岗位，确定具体的管理和执法责任，实行行政处罚自由裁量基准制度和行政过错责任追究制度", .require⟩
theorem cases_3af3303b7a9b_47 : Cases norm_3af3303b7a9b_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　城市综合管理各部门应当根据各自职责建立巡查制度。 -/
def norm_3af3303b7a9b_48 : Norm := ⟨"城市综合管理各部门", "根据各自职责建立巡查制度", .require⟩
theorem cases_3af3303b7a9b_48 : Cases norm_3af3303b7a9b_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　城市综合管理各部门应当制定相关的行业管理规范、技术标准，加强对养护、维修、保洁等作业单位的指导、监督和考核。 -/
def norm_3af3303b7a9b_52 : Norm := ⟨"城市综合管理各部门", "制定相关的行业管理规范、技术标准，加强对养护、维修、保洁等作业单位的指导、监督和考核", .require⟩
theorem cases_3af3303b7a9b_52 : Cases norm_3af3303b7a9b_52 .aligned .opposed := obligation _ _

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
-/
/- 原文节选　第七条　绿化主管部门应当采取措施促进城市绿化科学研究，推广绿化建设、养护先进技术以及雨水收集、中水利用等节水、节能技术，保护生物多样性，组织培育、应用本市适宜的植物品种。 -/
def norm_141d63126827_7 : Norm := ⟨"绿化主管部门", "采取措施促进城市绿化科学研究，推广绿化建设、养护先进技术以及雨水收集、中水利用等节水、节能技术，保护生物多样性，组织培育、应用本市适宜的植物品种", .require⟩
theorem cases_141d63126827_7 : Cases norm_141d63126827_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市规划主管部门和市绿化主管部门应当根据本市经济社会发展状况和城市绿化发展需要，按照国土空间规划的要求，共同组织编制城市绿地系统规划，报市人民政府批准。 -/
def norm_141d63126827_9 : Norm := ⟨"市规划主管部门和市绿化主管部门", "根据本市经济社会发展状况和城市绿化发展需要，按照国土空间规划的要求，共同组织编制城市绿地系统规划，报市人民政府批准", .require⟩
theorem cases_141d63126827_9 : Cases norm_141d63126827_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市绿化主管部门应当根据本地气候、土壤等自然条件，编制符合本市地域特色的树种规划，确定本市适宜种植的城市绿化树种和植物配置原则。 -/
def norm_141d63126827_15 : Norm := ⟨"市绿化主管部门", "根据本地气候、土壤等自然条件，编制符合本市地域特色的树种规划，确定本市适宜种植的城市绿化树种和植物配置原则", .require⟩
theorem cases_141d63126827_15 : Cases norm_141d63126827_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　规划主管部门应当会同绿化主管部门编制绿道建设规划，并按照规定程序报批。 -/
def norm_141d63126827_25 : Norm := ⟨"规划主管部门", "会同绿化主管部门编制绿道建设规划，并按照规定程序报批", .require⟩
theorem cases_141d63126827_25 : Cases norm_141d63126827_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市绿化主管部门应当根据国家标准和行业规范，结合本市实际，制定本市绿化养护技术规范。 -/
def norm_141d63126827_27 : Norm := ⟨"市绿化主管部门", "根据国家标准和行业规范，结合本市实际，制定本市绿化养护技术规范", .require⟩
theorem cases_141d63126827_27 : Cases norm_141d63126827_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　绿化主管部门应当会同有关部门定期开展城市绿化资源调查，建立城市绿化资源档案。 -/
def norm_141d63126827_28 : Norm := ⟨"绿化主管部门", "会同有关部门定期开展城市绿化资源调查，建立城市绿化资源档案", .require⟩
theorem cases_141d63126827_28 : Cases norm_141d63126827_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　任何单位和个人不得擅自改变绿地性质。 -/
def norm_141d63126827_34 : Norm := ⟨"任何单位和个人", "擅自改变绿地性质", .forbid⟩
theorem cases_141d63126827_34 : Cases norm_141d63126827_34 .opposed .aligned := prohibition _ _

/- 原文节选　第三十七条　任何单位和个人不得擅自占用绿地。 -/
def norm_141d63126827_37 : Norm := ⟨"任何单位和个人", "擅自占用绿地", .forbid⟩
theorem cases_141d63126827_37 : Cases norm_141d63126827_37 .opposed .aligned := prohibition _ _

/- 原文节选　第三十九条　任何单位和个人不得擅自移栽、砍伐树木。 -/
def norm_141d63126827_39 : Norm := ⟨"任何单位和个人", "擅自移栽、砍伐树木", .forbid⟩
theorem cases_141d63126827_39 : Cases norm_141d63126827_39 .opposed .aligned := prohibition _ _

/- 原文节选　第四十九条　绿化主管部门应当会同有关部门建立植物疫情监测预报网络，编制绿化防灾应急预案，健全有害生物预警预防控制体系。 -/
def norm_141d63126827_49 : Norm := ⟨"绿化主管部门", "会同有关部门建立植物疫情监测预报网络，编制绿化防灾应急预案，健全有害生物预警预防控制体系", .require⟩
theorem cases_141d63126827_49 : Cases norm_141d63126827_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　绿化主管部门应当依法对绿化工程的设计、施工、监理以及招标投标活动进行监督管理，建立绿化工程建设市场的信用体系。 -/
def norm_141d63126827_53 : Norm := ⟨"绿化主管部门", "依法对绿化工程的设计、施工、监理以及招标投标活动进行监督管理，建立绿化工程建设市场的信用体系", .require⟩
theorem cases_141d63126827_53 : Cases norm_141d63126827_53 .aligned .opposed := obligation _ _

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
-/
/- 原文节选　第五条　市人民政府应当根据经济社会发展需要、水资源状况和上级节水规划，组织编制节约用水规划。 -/
def norm_6282b8a740fe_5 : Norm := ⟨"市人民政府", "根据经济社会发展需要、水资源状况和上级节水规划，组织编制节约用水规划", .require⟩
theorem cases_6282b8a740fe_5 : Cases norm_6282b8a740fe_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市水行政主管部门应当会同有关部门按规定向社会公布节水型设备、产品名录，引导用水户使用和采用节水型设备、产品。 -/
def norm_6282b8a740fe_22 : Norm := ⟨"市水行政主管部门", "会同有关部门按规定向社会公布节水型设备、产品名录，引导用水户使用和采用节水型设备、产品", .require⟩
theorem cases_6282b8a740fe_22 : Cases norm_6282b8a740fe_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　水行政主管部门应当采取措施，推广采用再生水利用技术，鼓励利用再生水，提高再生水的利用率。 -/
def norm_6282b8a740fe_23 : Norm := ⟨"水行政主管部门", "采取措施，推广采用再生水利用技术，鼓励利用再生水，提高再生水的利用率", .require⟩
theorem cases_6282b8a740fe_23 : Cases norm_6282b8a740fe_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　节水监管机构应当加强节约用水统计工作，建立节约用水统计制度。 -/
def norm_6282b8a740fe_31 : Norm := ⟨"节水监管机构", "加强节约用水统计工作，建立节约用水统计制度", .require⟩
theorem cases_6282b8a740fe_31 : Cases norm_6282b8a740fe_31 .aligned .opposed := obligation _ _

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
-/
/- 原文节选　第五条　市人民政府应当建立基本生态控制线管理工作协调机制，研究解决基本生态控制线管理中的重大问题，将基本生态控制线管理工作纳入全市绩效考核内容，对基本生态控制线范围内的区域实行生态保护优先的绩效评价。 -/
def norm_2d0221cc7fc0_5 : Norm := ⟨"市人民政府", "建立基本生态控制线管理工作协调机制，研究解决基本生态控制线管理中的重大问题，将基本生态控制线管理工作纳入全市绩效考核内容，对基本生态控制线范围内的区域实行生态保护优先的绩效评价", .require⟩
theorem cases_2d0221cc7fc0_5 : Cases norm_2d0221cc7fc0_5 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市城乡规划主管部门应当按照相关技术标准和规范，结合实际地形地貌，适时对基本生态控制线进行后期校核，提高基本生态控制线的精确度。 -/
def norm_2d0221cc7fc0_14 : Norm := ⟨"市城乡规划主管部门", "按照相关技术标准和规范，结合实际地形地貌，适时对基本生态控制线进行后期校核，提高基本生态控制线的精确度", .require⟩
theorem cases_2d0221cc7fc0_14 : Cases norm_2d0221cc7fc0_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市城乡规划主管部门应当向社会公开基本生态控制线规划的查询方式。 -/
def norm_2d0221cc7fc0_17 : Norm := ⟨"市城乡规划主管部门", "向社会公开基本生态控制线规划的查询方式", .require⟩
theorem cases_2d0221cc7fc0_17 : Cases norm_2d0221cc7fc0_17 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人民政府应当建立基本生态控制线管理考核体系，将基本生态控制线管理工作纳入对区人民政府及其负责人、市人民政府相关部门及其负责人的考核内容。 -/
def norm_2d0221cc7fc0_41 : Norm := ⟨"市人民政府", "建立基本生态控制线管理考核体系，将基本生态控制线管理工作纳入对区人民政府及其负责人、市人民政府相关部门及其负责人的考核内容", .require⟩
theorem cases_2d0221cc7fc0_41 : Cases norm_2d0221cc7fc0_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市人民政府应当建立基本生态控制线管理的信息公开制度，定期公布基本生态控制线管理情况，保障公众的知情权、参与权。 -/
def norm_2d0221cc7fc0_43 : Norm := ⟨"市人民政府", "建立基本生态控制线管理的信息公开制度，定期公布基本生态控制线管理情况，保障公众的知情权、参与权", .require⟩
theorem cases_2d0221cc7fc0_43 : Cases norm_2d0221cc7fc0_43 .aligned .opposed := obligation _ _

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
-/
/- 原文节选　第四条　各级人民政府应当维护宗教团体、宗教活动场所、宗教教职人员和信教公民的合法权益，听取其意见，协调宗教事务管理工作。 -/
def norm_95f689ff31a6_4 : Norm := ⟨"各级人民政府", "维护宗教团体、宗教活动场所、宗教教职人员和信教公民的合法权益，听取其意见，协调宗教事务管理工作", .require⟩
theorem cases_95f689ff31a6_4 : Cases norm_95f689ff31a6_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　任何组织和个人不得利用宗教进行危害社会和公民生命财产安全的活动。 -/
def norm_95f689ff31a6_28 : Norm := ⟨"任何组织和个人", "利用宗教进行危害社会和公民生命财产安全的活动", .forbid⟩
theorem cases_95f689ff31a6_28 : Cases norm_95f689ff31a6_28 .opposed .aligned := prohibition _ _

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
-/
/- 原文节选　第七条　国家机关及使用财政性资金的其他组织应当厉行节约，杜绝浪费，带头遵守执行发展循环经济的相关规定。 -/
def norm_f13be06f7fe1_7 : Norm := ⟨"国家机关及使用财政性资金的其他组织", "厉行节约，杜绝浪费，带头遵守执行发展循环经济的相关规定", .require⟩
theorem cases_f13be06f7fe1_7 : Cases norm_f13be06f7fe1_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　公民应当增强循环经济的意识，合理消费，节约资源。 -/
def norm_f13be06f7fe1_8 : Norm := ⟨"公民", "增强循环经济的意识，合理消费，节约资源", .require⟩
theorem cases_f13be06f7fe1_8 : Cases norm_f13be06f7fe1_8 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　农业农村主管部门应当建立循环农业示范基地，推广节水、节肥、节药和农业机械节能技术，鼓励和支持从事农业生产的单位和个人使用农业、生物、物理综合防治技术，减少农药、化肥等农化物使用，发展生态农业。 -/
def norm_f13be06f7fe1_19 : Norm := ⟨"农业农村主管部门", "建立循环农业示范基地，推广节水、节肥、节药和农业机械节能技术，鼓励和支持从事农业生产的单位和个人使用农业、生物、物理综合防治技术，减少农药、化肥等农化物使用，发展生态农业", .require⟩
theorem cases_f13be06f7fe1_19 : Cases norm_f13be06f7fe1_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　生产经营者应当遵守限制商品过度包装的强制性标准，优先使用可循环、易回收、易拆解、易降解、无毒无害的包装材料。 -/
def norm_f13be06f7fe1_27 : Norm := ⟨"生产经营者", "遵守限制商品过度包装的强制性标准，优先使用可循环、易回收、易拆解、易降解、无毒无害的包装材料", .require⟩
theorem cases_f13be06f7fe1_27 : Cases norm_f13be06f7fe1_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　农业农村主管部门应当推进农业资源循环利用和农村清洁能源开发利用工作，支持农副产品加工废弃物、农作物秸秆、废旧农地膜的回收和综合利用。 -/
def norm_f13be06f7fe1_30 : Norm := ⟨"农业农村主管部门", "推进农业资源循环利用和农村清洁能源开发利用工作，支持农副产品加工废弃物、农作物秸秆、废旧农地膜的回收和综合利用", .require⟩
theorem cases_f13be06f7fe1_30 : Cases norm_f13be06f7fe1_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　城市管理主管部门应当统筹规划、建设生活垃圾分类收集、运输和处理系统，推进生活垃圾资源化利用和无害化处理。 -/
def norm_f13be06f7fe1_35 : Norm := ⟨"城市管理主管部门", "统筹规划、建设生活垃圾分类收集、运输和处理系统，推进生活垃圾资源化利用和无害化处理", .require⟩
theorem cases_f13be06f7fe1_35 : Cases norm_f13be06f7fe1_35 .aligned .opposed := obligation _ _

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
-/
/- 原文节选　第七条　公安交管部门应当依法履行职责，公开办事制度和程序，提高服务质量，加强交通警察队伍建设，确保执法公正、规范、文明、高效。 -/
def norm_d0d85bf6baa2_7 : Norm := ⟨"公安交管部门", "依法履行职责，公开办事制度和程序，提高服务质量，加强交通警察队伍建设，确保执法公正、规范、文明、高效", .require⟩
theorem cases_d0d85bf6baa2_7 : Cases norm_d0d85bf6baa2_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府应当编制道路交通安全管理规划，并向社会公布。 -/
def norm_d0d85bf6baa2_20 : Norm := ⟨"市人民政府", "编制道路交通安全管理规划，并向社会公布", .require⟩
theorem cases_d0d85bf6baa2_20 : Cases norm_d0d85bf6baa2_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　公安交管部门应当通过交通诱导系统、广播、电视、网络等形式，及时发布道路通行情况、交通管制措施等信息，引导车辆有序通行。 -/
def norm_d0d85bf6baa2_33 : Norm := ⟨"公安交管部门", "通过交通诱导系统、广播、电视、网络等形式，及时发布道路通行情况、交通管制措施等信息，引导车辆有序通行", .require⟩
theorem cases_d0d85bf6baa2_33 : Cases norm_d0d85bf6baa2_33 .aligned .opposed := obligation _ _

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
-/
/- 原文节选　第六条　市人民政府应当将全市客运出租汽车行业发展纳入本市综合交通运输体系发展规划，建立客运出租汽车管理综合协调机制，统筹发展巡游车和网约车，构建多样化、差异化出行体系，维护公平竞争的市场秩序。 -/
def norm_4def67cc9945_6 : Norm := ⟨"市人民政府", "将全市客运出租汽车行业发展纳入本市综合交通运输体系发展规划，建立客运出租汽车管理综合协调机制，统筹发展巡游车和网约车，构建多样化、差异化出行体系，维护公平竞争的市场秩序", .require⟩
theorem cases_4def67cc9945_6 : Cases norm_4def67cc9945_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　交通运输主管部门应当开展客运出租汽车行业的文明创建活动，对安全营运、文明行车、优质服务、拾金不昧、见义勇为等事迹突出的单位和个人给予奖励。 -/
def norm_4def67cc9945_9 : Norm := ⟨"交通运输主管部门", "开展客运出租汽车行业的文明创建活动，对安全营运、文明行车、优质服务、拾金不昧、见义勇为等事迹突出的单位和个人给予奖励", .require⟩
theorem cases_4def67cc9945_9 : Cases norm_4def67cc9945_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市交通运输主管部门应当根据交通出行需求和网约车发展定位，建立网约车运力规模动态调整机制。 -/
def norm_4def67cc9945_23 : Norm := ⟨"市交通运输主管部门", "根据交通出行需求和网约车发展定位，建立网约车运力规模动态调整机制", .require⟩
theorem cases_4def67cc9945_23 : Cases norm_4def67cc9945_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　交通运输主管部门应当会同公安机关交通管理等部门为客运出租汽车营运创造便利条件。 -/
def norm_4def67cc9945_38 : Norm := ⟨"交通运输主管部门", "会同公安机关交通管理等部门为客运出租汽车营运创造便利条件", .require⟩
theorem cases_4def67cc9945_38 : Cases norm_4def67cc9945_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　价格主管部门应当根据巡游车营运成本、交通状况、服务质量等因素适时调整运价标准，完善营运价格形成机制。 -/
def norm_4def67cc9945_39 : Norm := ⟨"价格主管部门", "根据巡游车营运成本、交通状况、服务质量等因素适时调整运价标准，完善营运价格形成机制", .require⟩
theorem cases_4def67cc9945_39 : Cases norm_4def67cc9945_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　交通运输主管部门应当建立完善以乘客评价为主要内容的考核体系和标准，每年对巡游车经营者和网约车平台公司开展服务质量信誉考核。 -/
def norm_4def67cc9945_42 : Norm := ⟨"交通运输主管部门", "建立完善以乘客评价为主要内容的考核体系和标准，每年对巡游车经营者和网约车平台公司开展服务质量信誉考核", .require⟩
theorem cases_4def67cc9945_42 : Cases norm_4def67cc9945_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　交通运输主管部门应当每年对驾驶员开展以违规服务记分为主要内容的服务质量信誉考核。 -/
def norm_4def67cc9945_43 : Norm := ⟨"交通运输主管部门", "每年对驾驶员开展以违规服务记分为主要内容的服务质量信誉考核", .require⟩
theorem cases_4def67cc9945_43 : Cases norm_4def67cc9945_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　税务部门应当加强客运出租汽车行业的税收征收监管，依法查处驾驶员不按照规定出具车费发票的违法行为。 -/
def norm_4def67cc9945_45 : Norm := ⟨"税务部门", "加强客运出租汽车行业的税收征收监管，依法查处驾驶员不按照规定出具车费发票的违法行为", .require⟩
theorem cases_4def67cc9945_45 : Cases norm_4def67cc9945_45 .aligned .opposed := obligation _ _

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
-/
/- 原文节选　第十一条　工会审计人员应当具备与审计工作相适应的专业资质和业务能力。 -/
def norm_c6bac84f89d1_11 : Norm := ⟨"工会审计人员", "具备与审计工作相适应的专业资质和业务能力", .require⟩
theorem cases_c6bac84f89d1_11 : Cases norm_c6bac84f89d1_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　工会审计人员应当依法履行职责，遵守行业规范。 -/
def norm_c6bac84f89d1_13 : Norm := ⟨"工会审计人员", "依法履行职责，遵守行业规范", .require⟩
theorem cases_c6bac84f89d1_13 : Cases norm_c6bac84f89d1_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　工会审计人员不得从事审计监督范围内的经济管理工作。 -/
def norm_c6bac84f89d1_14 : Norm := ⟨"工会审计人员", "从事审计监督范围内的经济管理工作", .forbid⟩
theorem cases_c6bac84f89d1_14 : Cases norm_c6bac84f89d1_14 .opposed .aligned := prohibition _ _

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
-/
/- 原文节选　第五条　各级人民政府应当支持工会组织依法独立自主地开展工作。 -/
def norm_045fd4103b9f_5 : Norm := ⟨"各级人民政府", "支持工会组织依法独立自主地开展工作", .require⟩
theorem cases_045fd4103b9f_5 : Cases norm_045fd4103b9f_5 .aligned .opposed := obligation _ _

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
-/
/- 原文节选　第四十八条　城市管理主管部门及相关职能部门应当依法公布城市容貌标准、市容和环境卫生管理标准及各项规定，作为实施市容环境卫生监督检查的依据。 -/
def norm_9ac0f760eb03_48 : Norm := ⟨"城市管理主管部门及相关职能部门", "依法公布城市容貌标准、市容和环境卫生管理标准及各项规定，作为实施市容环境卫生监督检查的依据", .require⟩
theorem cases_9ac0f760eb03_48 : Cases norm_9ac0f760eb03_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　城市管理执法部门及相关职能部门应当加强执法队伍建设，完善执法人员录用、教育、培训、考核机制，实行执法责任制和行政过错责任追究制。 -/
def norm_9ac0f760eb03_49 : Norm := ⟨"城市管理执法部门及相关职能部门", "加强执法队伍建设，完善执法人员录用、教育、培训、考核机制，实行执法责任制和行政过错责任追究制", .require⟩
theorem cases_9ac0f760eb03_49 : Cases norm_9ac0f760eb03_49 .aligned .opposed := obligation _ _

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
-/
/- 原文节选　第十条　规划主管部门应当依照国土空间规划，对府澴河流域国土空间实施分区、分类用途管制。 -/
def norm_adeab8e113c9_10 : Norm := ⟨"规划主管部门", "依照国土空间规划，对府澴河流域国土空间实施分区、分类用途管制", .require⟩
theorem cases_adeab8e113c9_10 : Cases norm_adeab8e113c9_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当根据府澴河流域生态环境和资源利用状况，组织编制生态环境分区管控方案和生态环境准入清单。 -/
def norm_adeab8e113c9_11 : Norm := ⟨"市人民政府", "根据府澴河流域生态环境和资源利用状况，组织编制生态环境分区管控方案和生态环境准入清单", .require⟩
theorem cases_adeab8e113c9_11 : Cases norm_adeab8e113c9_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　水行政主管部门应当组织编制和实施河湖生态流量（水位）保障方案，加强府澴河流域水利工程调度，推动实现河湖生态流量（水位）保障目标。 -/
def norm_adeab8e113c9_19 : Norm := ⟨"水行政主管部门", "组织编制和实施河湖生态流量（水位）保障方案，加强府澴河流域水利工程调度，推动实现河湖生态流量（水位）保障目标", .require⟩
theorem cases_adeab8e113c9_19 : Cases norm_adeab8e113c9_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　水行政主管部门应当会同生态环境、农业农村等部门，根据生活、生产经营和生态环境用水以及防汛抗旱等需要，科学核定府澴河流域水库等水利工程的下泄流量和泄流时段。 -/
def norm_adeab8e113c9_20 : Norm := ⟨"水行政主管部门", "会同生态环境、农业农村等部门，根据生活、生产经营和生态环境用水以及防汛抗旱等需要，科学核定府澴河流域水库等水利工程的下泄流量和泄流时段", .require⟩
theorem cases_adeab8e113c9_20 : Cases norm_adeab8e113c9_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　水行政主管部门应当会同有关部门，制定府澴河流域洪涝、干旱以及突发公共水危机事件的水量应急调度预案。 -/
def norm_adeab8e113c9_21 : Norm := ⟨"水行政主管部门", "会同有关部门，制定府澴河流域洪涝、干旱以及突发公共水危机事件的水量应急调度预案", .require⟩
theorem cases_adeab8e113c9_21 : Cases norm_adeab8e113c9_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　生态环境主管部门应当建立府澴河流域排污口监督管理制度，定期组织开展排污口排查整治和监测溯源，对违法设置的排污口依法予以处置，并向社会公布相关信息。 -/
def norm_adeab8e113c9_23 : Norm := ⟨"生态环境主管部门", "建立府澴河流域排污口监督管理制度，定期组织开展排污口排查整治和监测溯源，对违法设置的排污口依法予以处置，并向社会公布相关信息", .require⟩
theorem cases_adeab8e113c9_23 : Cases norm_adeab8e113c9_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　农业农村主管部门应当指导农业生产经营者科学合理使用化肥、农药和农用薄膜，推进测土配方施肥和农作物病虫害绿色防控，推广使用有机肥和高效低毒低残留农药，指导开展农业废弃物回收和集中处理。 -/
def norm_adeab8e113c9_28 : Norm := ⟨"农业农村主管部门", "指导农业生产经营者科学合理使用化肥、农药和农用薄膜，推进测土配方施肥和农作物病虫害绿色防控，推广使用有机肥和高效低毒低残留农药，指导开展农业废弃物回收和集中处理", .require⟩
theorem cases_adeab8e113c9_28 : Cases norm_adeab8e113c9_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　区人民政府应当根据水功能区划和区域环境承载能力，划定本辖区内府澴河流域畜禽养殖禁养区，并向社会公布。 -/
def norm_adeab8e113c9_29 : Norm := ⟨"区人民政府", "根据水功能区划和区域环境承载能力，划定本辖区内府澴河流域畜禽养殖禁养区，并向社会公布", .require⟩
theorem cases_adeab8e113c9_29 : Cases norm_adeab8e113c9_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　农业农村主管部门应当加强对府澴河流域水产养殖的监督管理，指导水产养殖者依法规范使用投入品，推广生态健康养殖技术，鼓励和支持水产生态健康养殖。 -/
def norm_adeab8e113c9_30 : Norm := ⟨"农业农村主管部门", "加强对府澴河流域水产养殖的监督管理，指导水产养殖者依法规范使用投入品，推广生态健康养殖技术，鼓励和支持水产生态健康养殖", .require⟩
theorem cases_adeab8e113c9_30 : Cases norm_adeab8e113c9_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　区人民政府应当采取措施预防和控制人为活动对本辖区内府澴河流域湿地及其生物多样性造成的不利影响，加强湿地污染防治，减缓湿地退化，维护府澴河湿地生态功能健康稳定。 -/
def norm_adeab8e113c9_34 : Norm := ⟨"区人民政府", "采取措施预防和控制人为活动对本辖区内府澴河流域湿地及其生物多样性造成的不利影响，加强湿地污染防治，减缓湿地退化，维护府澴河湿地生态功能健康稳定", .require⟩
theorem cases_adeab8e113c9_34 : Cases norm_adeab8e113c9_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　农业农村主管部门应当适时组织符合生态要求的水生生物增殖放流，加强对外来水生物种的监测预警。 -/
def norm_adeab8e113c9_37 : Norm := ⟨"农业农村主管部门", "适时组织符合生态要求的水生生物增殖放流，加强对外来水生物种的监测预警", .require⟩
theorem cases_adeab8e113c9_37 : Cases norm_adeab8e113c9_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市人民政府应当与孝感市、随州市人民政府共同建立府澴河流域联席会议协调机制，统筹协调府澴河流域保护的重大事项，推动跨区域协作。 -/
def norm_adeab8e113c9_38 : Norm := ⟨"市人民政府", "与孝感市、随州市人民政府共同建立府澴河流域联席会议协调机制，统筹协调府澴河流域保护的重大事项，推动跨区域协作", .require⟩
theorem cases_adeab8e113c9_38 : Cases norm_adeab8e113c9_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市人民政府应当与孝感市、随州市人民政府建立健全府澴河流域横向生态保护补偿机制。 -/
def norm_adeab8e113c9_43 : Norm := ⟨"市人民政府", "与孝感市、随州市人民政府建立健全府澴河流域横向生态保护补偿机制", .require⟩
theorem cases_adeab8e113c9_43 : Cases norm_adeab8e113c9_43 .aligned .opposed := obligation _ _

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
-/
/- 原文节选　第十四条　志愿服务组织应当依法到民政部门注册登记，依照章程开展志愿服务活动。 -/
def norm_365b5dc7a592_14 : Norm := ⟨"志愿服务组织", "依法到民政部门注册登记，依照章程开展志愿服务活动", .require⟩
theorem cases_365b5dc7a592_14 : Cases norm_365b5dc7a592_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　志愿服务组织应当根据法律、法规及章程的规定，建立健全内部治理结构，依法进行会计核算，明确决策、执行、监督等方面的职责权限。 -/
def norm_365b5dc7a592_15 : Norm := ⟨"志愿服务组织", "根据法律、法规及章程的规定，建立健全内部治理结构，依法进行会计核算，明确决策、执行、监督等方面的职责权限", .require⟩
theorem cases_365b5dc7a592_15 : Cases norm_365b5dc7a592_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　志愿服务组织应当对志愿服务活动进行安全和专业技术风险评估，作为与志愿者签订志愿服务协议、为志愿者购买保险的依据。 -/
def norm_365b5dc7a592_24 : Norm := ⟨"志愿服务组织", "对志愿服务活动进行安全和专业技术风险评估，作为与志愿者签订志愿服务协议、为志愿者购买保险的依据", .require⟩
theorem cases_365b5dc7a592_24 : Cases norm_365b5dc7a592_24 .aligned .opposed := obligation _ _

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
-/
/- 原文节选　第七条　各级人民政府应当将房屋使用安全监督管理专项经费纳入财政预算，保障房屋安全监督管理工作需要。 -/
def norm_de65460be91e_7 : Norm := ⟨"各级人民政府", "将房屋使用安全监督管理专项经费纳入财政预算，保障房屋安全监督管理工作需要", .require⟩
theorem cases_de65460be91e_7 : Cases norm_de65460be91e_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市房屋主管部门应当加强对房屋安全鉴定、白蚁防治行业协会的指导和监督，支持行业协会依法开展工作，发挥行业协会在房屋安全管理中的作用。 -/
def norm_de65460be91e_9 : Norm := ⟨"市房屋主管部门", "加强对房屋安全鉴定、白蚁防治行业协会的指导和监督，支持行业协会依法开展工作，发挥行业协会在房屋安全管理中的作用", .require⟩
theorem cases_de65460be91e_9 : Cases norm_de65460be91e_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　房屋主管部门应当加强房屋安全知识的宣传、教育，提高社会公众的房屋安全意识。 -/
def norm_de65460be91e_10 : Norm := ⟨"房屋主管部门", "加强房屋安全知识的宣传、教育，提高社会公众的房屋安全意识", .require⟩
theorem cases_de65460be91e_10 : Cases norm_de65460be91e_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　开发建设单位应当按照法律、法规的规定以及合同的约定，承担保修期间房屋质量缺陷的保修和治理责任。 -/
def norm_de65460be91e_12 : Norm := ⟨"开发建设单位", "按照法律、法规的规定以及合同的约定，承担保修期间房屋质量缺陷的保修和治理责任", .require⟩
theorem cases_de65460be91e_12 : Cases norm_de65460be91e_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　房屋安全鉴定单位应当及时向鉴定委托人出具《房屋安全鉴定书》，并将该鉴定书同时报房屋所在地的区房屋主管部门备案。 -/
def norm_de65460be91e_26 : Norm := ⟨"房屋安全鉴定单位", "及时向鉴定委托人出具《房屋安全鉴定书》，并将该鉴定书同时报房屋所在地的区房屋主管部门备案", .require⟩
theorem cases_de65460be91e_26 : Cases norm_de65460be91e_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　危险房屋所在地的区房屋主管部门应当督促和指导房屋安全责任人落实危险房屋治理措施。 -/
def norm_de65460be91e_31 : Norm := ⟨"危险房屋所在地的区房屋主管部门", "督促和指导房屋安全责任人落实危险房屋治理措施", .require⟩
theorem cases_de65460be91e_31 : Cases norm_de65460be91e_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市房屋主管部门应当加强房屋安全鉴定、白蚁防治的统一管理，拟定相应的示范文本。 -/
def norm_de65460be91e_36 : Norm := ⟨"市房屋主管部门", "加强房屋安全鉴定、白蚁防治的统一管理，拟定相应的示范文本", .require⟩
theorem cases_de65460be91e_36 : Cases norm_de65460be91e_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　区房屋主管部门应当建立危险房屋清册，对危险房屋逐栋登记，明确危险房屋监管责任人，掌握房屋安全责任人、房屋安全隐患的基本状况等相关信息，并通报街道办事处、乡（镇）人民政府。 -/
def norm_de65460be91e_40 : Norm := ⟨"区房屋主管部门", "建立危险房屋清册，对危险房屋逐栋登记，明确危险房屋监管责任人，掌握房屋安全责任人、房屋安全隐患的基本状况等相关信息，并通报街道办事处、乡（镇）人民政府", .require⟩
theorem cases_de65460be91e_40 : Cases norm_de65460be91e_40 .aligned .opposed := obligation _ _

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
-/
/- 原文节选　第六条　市人民政府应当统筹规划和协调推进全市托育服务发展。 -/
def norm_a361da0f0272_6 : Norm := ⟨"市人民政府", "统筹规划和协调推进全市托育服务发展", .require⟩
theorem cases_a361da0f0272_6 : Cases norm_a361da0f0272_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　托育服务行业协会应当依照法律、法规、规章和章程，制定符合实际的行业规范和服务标准，推进行业诚信建设，开展行业交流培训，参与服务质量评估，指导和监督会员托育服务活动，维护会员合法权益，促进行业规范健康发展。 -/
def norm_a361da0f0272_9 : Norm := ⟨"托育服务行业协会", "依照法律、法规、规章和章程，制定符合实际的行业规范和服务标准，推进行业诚信建设，开展行业交流培训，参与服务质量评估，指导和监督会员托育服务活动，维护会员合法权益，促进行业规范健康发展", .require⟩
theorem cases_a361da0f0272_9 : Cases norm_a361da0f0272_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　区人民政府应当统筹推动幼儿园配套建设托育服务设施。 -/
def norm_a361da0f0272_15 : Norm := ⟨"区人民政府", "统筹推动幼儿园配套建设托育服务设施", .require⟩
theorem cases_a361da0f0272_15 : Cases norm_a361da0f0272_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市卫生健康主管部门应当会同市发展改革、财政等部门制定普惠托育机构认定办法和支持政策。 -/
def norm_a361da0f0272_19 : Norm := ⟨"市卫生健康主管部门", "会同市发展改革、财政等部门制定普惠托育机构认定办法和支持政策", .require⟩
theorem cases_a361da0f0272_19 : Cases norm_a361da0f0272_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　兴办托育服务组织应当具备国家规定的基本条件，并按照有关规定办理登记、备案手续。 -/
def norm_a361da0f0272_28 : Norm := ⟨"兴办托育服务组织", "具备国家规定的基本条件，并按照有关规定办理登记、备案手续", .require⟩
theorem cases_a361da0f0272_28 : Cases norm_a361da0f0272_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　托育服务组织应当与婴幼儿监护人签订托育服务协议，明确双方权利义务、服务内容、收费标准、退费规则及争议纠纷处理办法等事项。 -/
def norm_a361da0f0272_31 : Norm := ⟨"托育服务组织", "与婴幼儿监护人签订托育服务协议，明确双方权利义务、服务内容、收费标准、退费规则及争议纠纷处理办法等事项", .require⟩
theorem cases_a361da0f0272_31 : Cases norm_a361da0f0272_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　托育服务组织应当在其经营场所、网络服务端醒目位置公示收费项目和标准、登记备案、人员资质、保育照护、营养膳食、卫生保健、安全保卫和投诉电话等信息。 -/
def norm_a361da0f0272_32 : Norm := ⟨"托育服务组织", "在其经营场所、网络服务端醒目位置公示收费项目和标准、登记备案、人员资质、保育照护、营养膳食、卫生保健、安全保卫和投诉电话等信息", .require⟩
theorem cases_a361da0f0272_32 : Cases norm_a361da0f0272_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　托育服务组织应当保障婴幼儿安全和健康，坚持保育和照护相结合的原则，合理安排婴幼儿在托期间的生活，科学安排营养膳食、体格锻炼，做好健康观察、清洁消毒、传染病预防与控制、常见病预防等卫生保健管理工作，促进婴幼儿健康成长。 -/
def norm_a361da0f0272_33 : Norm := ⟨"托育服务组织", "保障婴幼儿安全和健康，坚持保育和照护相结合的原则，合理安排婴幼儿在托期间的生活，科学安排营养膳食、体格锻炼，做好健康观察、清洁消毒、传染病预防与控制、常见病预防等卫生保健管理工作，促进婴幼儿健康成长", .require⟩
theorem cases_a361da0f0272_33 : Cases norm_a361da0f0272_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　托育服务组织应当建立健全安全保卫、消防、设施设备、食品药品等安全管理和安全责任制度，完善安全防范措施和应急处置机制，定期开展安全教育培训、安全检查和应急演练，及时排查和消除各类安全隐患。 -/
def norm_a361da0f0272_34 : Norm := ⟨"托育服务组织", "建立健全安全保卫、消防、设施设备、食品药品等安全管理和安全责任制度，完善安全防范措施和应急处置机制，定期开展安全教育培训、安全检查和应急演练，及时排查和消除各类安全隐患", .require⟩
theorem cases_a361da0f0272_34 : Cases norm_a361da0f0272_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市卫生健康主管部门应当建立托育服务质量评估制度，定期开展托育服务质量评估，并向社会公布评估结果。 -/
def norm_a361da0f0272_36 : Norm := ⟨"市卫生健康主管部门", "建立托育服务质量评估制度，定期开展托育服务质量评估，并向社会公布评估结果", .require⟩
theorem cases_a361da0f0272_36 : Cases norm_a361da0f0272_36 .aligned .opposed := obligation _ _

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
-/
/- 原文节选　第十九条　科学技术行政部门应当建设技术市场公共服务平台，建立由各类专业技术人员组成的专家库，收集、发布技术成果供求信息，定期进行技术交易的统计和分析并予以公布，实现技术市场信息资源共享。 -/
def norm_95c40482375e_19 : Norm := ⟨"科学技术行政部门", "建设技术市场公共服务平台，建立由各类专业技术人员组成的专家库，收集、发布技术成果供求信息，定期进行技术交易的统计和分析并予以公布，实现技术市场信息资源共享", .require⟩
theorem cases_95c40482375e_19 : Cases norm_95c40482375e_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　科学技术行政部门应当将技术市场管理服务的职责、执法依据、执法程序、工作标准、办事期限和过错责任追究办法等在其办公场所明示，并向社会公布。 -/
def norm_95c40482375e_20 : Norm := ⟨"科学技术行政部门", "将技术市场管理服务的职责、执法依据、执法程序、工作标准、办事期限和过错责任追究办法等在其办公场所明示，并向社会公布", .require⟩
theorem cases_95c40482375e_20 : Cases norm_95c40482375e_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市科学技术行政部门应当安排专项资金，用于组织技术交流、交易活动和技术市场的基础设施建设，以及技术市场的宣传、研究、法制建设和有关人员的培训，支持技术市场发展。 -/
def norm_95c40482375e_27 : Norm := ⟨"市科学技术行政部门", "安排专项资金，用于组织技术交流、交易活动和技术市场的基础设施建设，以及技术市场的宣传、研究、法制建设和有关人员的培训，支持技术市场发展", .require⟩
theorem cases_95c40482375e_27 : Cases norm_95c40482375e_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　科学技术行政部门应当加强对技术交易活动的监督检查。 -/
def norm_95c40482375e_29 : Norm := ⟨"科学技术行政部门", "加强对技术交易活动的监督检查", .require⟩
theorem cases_95c40482375e_29 : Cases norm_95c40482375e_29 .aligned .opposed := obligation _ _

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
-/
/- 原文节选　第十九条　卫生健康主管部门应当制订控制吸烟宣传教育计划，开展控制吸烟宣传教育活动，指导医疗卫生机构开展控制吸烟宣传教育活动，提高公众对吸烟和接触烟草烟雾危害的认识。 -/
def norm_a55396d5dbd2_19 : Norm := ⟨"卫生健康主管部门", "制订控制吸烟宣传教育计划，开展控制吸烟宣传教育活动，指导医疗卫生机构开展控制吸烟宣传教育活动，提高公众对吸烟和接触烟草烟雾危害的认识", .require⟩
theorem cases_a55396d5dbd2_19 : Cases norm_a55396d5dbd2_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　教育主管部门应当将控制吸烟教育纳入教育、教学内容，培养青少年的文明意识。 -/
def norm_a55396d5dbd2_20 : Norm := ⟨"教育主管部门", "将控制吸烟教育纳入教育、教学内容，培养青少年的文明意识", .require⟩
theorem cases_a55396d5dbd2_20 : Cases norm_a55396d5dbd2_20 .aligned .opposed := obligation _ _

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
-/
/- 原文节选　第九条　市城市管理执法部门应当建立全市违法建设监控平台，利用信息技术手段加强对违法建设的监督管理。 -/
def norm_382b34c31b66_9 : Norm := ⟨"市城市管理执法部门", "建立全市违法建设监控平台，利用信息技术手段加强对违法建设的监督管理", .require⟩
theorem cases_382b34c31b66_9 : Cases norm_382b34c31b66_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　区人民政府应当建立由街道办事处、乡镇人民政府、居民委员会、村民委员会和相关部门组成的违法建设巡查网络，实行网格化监管。 -/
def norm_382b34c31b66_10 : Norm := ⟨"区人民政府", "建立由街道办事处、乡镇人民政府、居民委员会、村民委员会和相关部门组成的违法建设巡查网络，实行网格化监管", .require⟩
theorem cases_382b34c31b66_10 : Cases norm_382b34c31b66_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　执法机关应当将违法建设行政处罚、行政强制等信息向市信用信息平台推送，依法记入相关主体的信用记录。 -/
def norm_382b34c31b66_27 : Norm := ⟨"执法机关", "将违法建设行政处罚、行政强制等信息向市信用信息平台推送，依法记入相关主体的信用记录", .require⟩
theorem cases_382b34c31b66_27 : Cases norm_382b34c31b66_27 .aligned .opposed := obligation _ _

end LocalLaw.Duty
