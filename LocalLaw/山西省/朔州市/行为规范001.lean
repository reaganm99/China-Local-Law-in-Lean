import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《朔州市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
-/
/- 原文节选　第六条　村民委员会应当协助乡（镇）人民政府做好农村自建房的管理和服务工作，对村民办理自建房申请有关材料进行初审，有关材料初审后，报送乡（镇）人民政府。 -/
def norm_32cec86be6e9_6 : Norm := ⟨"村民委员会", "协助乡（镇）人民政府做好农村自建房的管理和服务工作，对村民办理自建房申请有关材料进行初审，有关材料初审后，报送乡（镇）人民政府", .require⟩
theorem cases_32cec86be6e9_6 : Cases norm_32cec86be6e9_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　乡（镇）人民政府和村民委员会应当建立农村宅基地审批和建房规划许可事项公开制度。 -/
def norm_32cec86be6e9_13 : Norm := ⟨"乡（镇）人民政府和村民委员会", "建立农村宅基地审批和建房规划许可事项公开制度", .require⟩
theorem cases_32cec86be6e9_13 : Cases norm_32cec86be6e9_13 .aligned .opposed := obligation _ _

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
-/
/- 原文节选　第七条　各级人民政府应当加强固体废物污染环境防治科学知识的宣传普及，倡导和培育绿色生产和绿色生活方式。 -/
def norm_ed87aab0dcb2_7 : Norm := ⟨"各级人民政府", "加强固体废物污染环境防治科学知识的宣传普及，倡导和培育绿色生产和绿色生活方式", .require⟩
theorem cases_ed87aab0dcb2_7 : Cases norm_ed87aab0dcb2_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当组织有关部门编制固体废物污染环境防治规划、固体废物综合利用规划，并组织实施。 -/
def norm_ed87aab0dcb2_10 : Norm := ⟨"市人民政府", "组织有关部门编制固体废物污染环境防治规划、固体废物综合利用规划，并组织实施", .require⟩
theorem cases_ed87aab0dcb2_10 : Cases norm_ed87aab0dcb2_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市生态环境主管部门应当会同工业和信息化、住房和城乡建设、农业农村、卫生健康等主管部门，定期向社会发布本行政区域固体废物的产生种类、产生量、处置能力、利用处置状况等信息。 -/
def norm_ed87aab0dcb2_15 : Norm := ⟨"市生态环境主管部门", "会同工业和信息化、住房和城乡建设、农业农村、卫生健康等主管部门，定期向社会发布本行政区域固体废物的产生种类、产生量、处置能力、利用处置状况等信息", .require⟩
theorem cases_ed87aab0dcb2_15 : Cases norm_ed87aab0dcb2_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　产生工业固体废物的单位应当建立健全工业固体废物产生、收集、贮存、运输、利用、处置全过程的污染环境防治责任制度，促进固体废物综合利用，规范固体废物处置活动。 -/
def norm_ed87aab0dcb2_18 : Norm := ⟨"产生工业固体废物的单位", "建立健全工业固体废物产生、收集、贮存、运输、利用、处置全过程的污染环境防治责任制度，促进固体废物综合利用，规范固体废物处置活动", .require⟩
theorem cases_ed87aab0dcb2_18 : Cases norm_ed87aab0dcb2_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　煤炭采选企业应当采用先进生产工艺技术和清洁生产措施，减少煤矸石产生量。 -/
def norm_ed87aab0dcb2_20 : Norm := ⟨"煤炭采选企业", "采用先进生产工艺技术和清洁生产措施，减少煤矸石产生量", .require⟩
theorem cases_ed87aab0dcb2_20 : Cases norm_ed87aab0dcb2_20 .aligned .opposed := obligation _ _

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
-/
/- 原文节选　第十六条　湿地公园管理机构应当会同生态环境部门按照有关法律、法规的规定,加强对湿地公园内建设项目自然生态环境的监测和评估。 -/
def norm_e0fcf0415bfe_16 : Norm := ⟨"湿地公园管理机构", "会同生态环境部门按照有关法律、法规的规定,加强对湿地公园内建设项目自然生态环境的监测和评估", .require⟩
theorem cases_e0fcf0415bfe_16 : Cases norm_e0fcf0415bfe_16 .aligned .opposed := obligation _ _

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
-/
/- 原文节选　第五条　代表应当通过视察、专题调研和代表小组活动等，围绕本行政区域政治、经济、文化、社会生活中的重大问题和人民群众普遍关心的问题，对市人大及其常委会、市人民政府及其部门、市中级人民法院、市人民检察院和其他机关、组织的工作提出建议、批评和意见。 -/
def norm_880eefcdc7c9_5 : Norm := ⟨"代表", "通过视察、专题调研和代表小组活动等，围绕本行政区域政治、经济、文化、社会生活中的重大问题和人民群众普遍关心的问题，对市人大及其常委会、市人民政府及其部门、市中级人民法院、市人民检察院和其他机关、组织的工作提出建议、批评和意见", .require⟩
theorem cases_880eefcdc7c9_5 : Cases norm_880eefcdc7c9_5 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人大常委会人事代表工作委员会应当对代表提出的建议、批评和意见进行调查研究、综合分析，认为需要重点办理的，报请市人大常委会主任会议研究同意后，交由有关机关、组织重点办理。 -/
def norm_880eefcdc7c9_14 : Norm := ⟨"市人大常委会人事代表工作委员会", "对代表提出的建议、批评和意见进行调查研究、综合分析，认为需要重点办理的，报请市人大常委会主任会议研究同意后，交由有关机关、组织重点办理", .require⟩
theorem cases_880eefcdc7c9_14 : Cases norm_880eefcdc7c9_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人大常委会人事代表工作委员会应当将代表建议、批评和意见的交办情况书面告知代表。 -/
def norm_880eefcdc7c9_17 : Norm := ⟨"市人大常委会人事代表工作委员会", "将代表建议、批评和意见的交办情况书面告知代表", .require⟩
theorem cases_880eefcdc7c9_17 : Cases norm_880eefcdc7c9_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　承办单位应当将代表建议、批评和意见办理工作，纳入本单位重要议事日程，由主要负责人负总责，分管负责人具体负责，建立健全办理工作制度，严格办理程序，提高办理效率。 -/
def norm_880eefcdc7c9_18 : Norm := ⟨"承办单位", "将代表建议、批评和意见办理工作，纳入本单位重要议事日程，由主要负责人负总责，分管负责人具体负责，建立健全办理工作制度，严格办理程序，提高办理效率", .require⟩
theorem cases_880eefcdc7c9_18 : Cases norm_880eefcdc7c9_18 .aligned .opposed := obligation _ _

/- 《朔州市人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4
-/
/- 原文节选　第八条　代表应当通过视察、专题调研等活动，深入实际，调查研究，提出议案。 -/
def norm_14f0b318237e_8 : Norm := ⟨"代表", "通过视察、专题调研等活动，深入实际，调查研究，提出议案", .require⟩
theorem cases_14f0b318237e_8 : Cases norm_14f0b318237e_8 .aligned .opposed := obligation _ _

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
-/
/- 原文节选　第十二条　常务委员会组成人员应当按时出席常务委员会会议。 -/
def norm_75b84e53d7f9_12 : Norm := ⟨"常务委员会组成人员", "按时出席常务委员会会议", .require⟩
theorem cases_75b84e53d7f9_12 : Cases norm_75b84e53d7f9_12 .aligned .opposed := obligation _ _

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
-/
/- 原文节选　第六条　物业服务行业组织应当加强行业自律，规范行业行为，协助有关部门处理物业管理纠纷，促进物业服务行业健康发展。 -/
def norm_038f39fadb8d_6 : Norm := ⟨"物业服务行业组织", "加强行业自律，规范行业行为，协助有关部门处理物业管理纠纷，促进物业服务行业健康发展", .require⟩
theorem cases_038f39fadb8d_6 : Cases norm_038f39fadb8d_6 .aligned .opposed := obligation _ _

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
-/
/- 原文节选　第十八条　公安机关应当建立养犬服务信息系统和犬只管理电子档案，与农业农村、城市管理、市场监督管理、卫生健康等部门实行登记、免疫和监督管理等信息共享。 -/
def norm_764cad82d8c7_18 : Norm := ⟨"公安机关", "建立养犬服务信息系统和犬只管理电子档案，与农业农村、城市管理、市场监督管理、卫生健康等部门实行登记、免疫和监督管理等信息共享", .require⟩
theorem cases_764cad82d8c7_18 : Cases norm_764cad82d8c7_18 .aligned .opposed := obligation _ _

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
-/
/- 原文节选　第九条　市人民政府应当将立法经费列入本级财政预算，并予以保障。 -/
def norm_c616770fb9e7_9 : Norm := ⟨"市人民政府", "将立法经费列入本级财政预算，并予以保障", .require⟩
theorem cases_c616770fb9e7_9 : Cases norm_c616770fb9e7_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　常务委员会应当根据经济社会发展和全面深化改革需要，制定年度立法计划，统筹安排立法工作。 -/
def norm_c616770fb9e7_16 : Norm := ⟨"常务委员会", "根据经济社会发展和全面深化改革需要，制定年度立法计划，统筹安排立法工作", .require⟩
theorem cases_c616770fb9e7_16 : Cases norm_c616770fb9e7_16 .aligned .opposed := obligation _ _

/- 原文节选　第七十三条　常务委员会工作机构应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_c616770fb9e7_73 : Norm := ⟨"常务委员会工作机构", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_c616770fb9e7_73 : Cases norm_c616770fb9e7_73 .aligned .opposed := obligation _ _

/- 《朔州市城市垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9
-/
/- 原文节选　第九条　产生生活垃圾的单位和个人应当按照规定缴纳生活垃圾处理费。 -/
def norm_266a91480f88_9 : Norm := ⟨"产生生活垃圾的单位和个人", "按照规定缴纳生活垃圾处理费", .require⟩
theorem cases_266a91480f88_9 : Cases norm_266a91480f88_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　建设单位应当履行建筑垃圾源头减量义务，采取有效措施预防和减少建筑垃圾的产生和排放，将建筑垃圾减量化措施费用、处理费用纳入工程概算预算。 -/
def norm_266a91480f88_15 : Norm := ⟨"建设单位", "履行建筑垃圾源头减量义务，采取有效措施预防和减少建筑垃圾的产生和排放，将建筑垃圾减量化措施费用、处理费用纳入工程概算预算", .require⟩
theorem cases_266a91480f88_15 : Cases norm_266a91480f88_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　施工单位应当编制建筑垃圾处理方案，并报工程所在地县级人民政府环境卫生主管部门备案。 -/
def norm_266a91480f88_16 : Norm := ⟨"施工单位", "编制建筑垃圾处理方案，并报工程所在地县级人民政府环境卫生主管部门备案", .require⟩
theorem cases_266a91480f88_16 : Cases norm_266a91480f88_16 .aligned .opposed := obligation _ _

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
-/
/- 原文节选　第八条　企业事业单位和其他生产经营者应当采取有效措施，防止、减少大气污染，对所造成的损害依法承担责任。 -/
def norm_65fbfef5b1cd_8 : Norm := ⟨"企业事业单位和其他生产经营者", "采取有效措施，防止、减少大气污染，对所造成的损害依法承担责任", .require⟩
theorem cases_65fbfef5b1cd_8 : Cases norm_65fbfef5b1cd_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当根据省人民政府确定的重点大气污染物排放总量控制指标，结合本市环境质量状况、产业结构，制定重点大气污染物控制或者削减计划。 -/
def norm_65fbfef5b1cd_9 : Norm := ⟨"市人民政府", "根据省人民政府确定的重点大气污染物排放总量控制指标，结合本市环境质量状况、产业结构，制定重点大气污染物控制或者削减计划", .require⟩
theorem cases_65fbfef5b1cd_9 : Cases norm_65fbfef5b1cd_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　企业事业单位和其他生产经营者应当按照国家有关规定和监测规范，对其排放的工业废气和《中华人民共和国大气污染防治法》第七十八条规定名录中所列有毒有害大气污染物进行监测，并保存原始监测记录。 -/
def norm_65fbfef5b1cd_10 : Norm := ⟨"企业事业单位和其他生产经营者", "按照国家有关规定和监测规范，对其排放的工业废气和《中华人民共和国大气污染防治法》第七十八条规定名录中所列有毒有害大气污染物进行监测，并保存原始监测记录", .require⟩
theorem cases_65fbfef5b1cd_10 : Cases norm_65fbfef5b1cd_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当按照国家、省的有关规定，依法划定并逐步扩大高污染燃料禁燃区、禁煤区的范围。 -/
def norm_65fbfef5b1cd_12 : Norm := ⟨"市人民政府", "按照国家、省的有关规定，依法划定并逐步扩大高污染燃料禁燃区、禁煤区的范围", .require⟩
theorem cases_65fbfef5b1cd_12 : Cases norm_65fbfef5b1cd_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　煤炭企业应当按照环境保护标准综合利用和处置煤矸石。 -/
def norm_65fbfef5b1cd_18 : Norm := ⟨"煤炭企业", "按照环境保护标准综合利用和处置煤矸石", .require⟩
theorem cases_65fbfef5b1cd_18 : Cases norm_65fbfef5b1cd_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　机动车维修单位应当按照防治大气污染的要求和国家有关技术规范对在用机动车进行维修，使其达到规定的排放标准。 -/
def norm_65fbfef5b1cd_23 : Norm := ⟨"机动车维修单位", "按照防治大气污染的要求和国家有关技术规范对在用机动车进行维修，使其达到规定的排放标准", .require⟩
theorem cases_65fbfef5b1cd_23 : Cases norm_65fbfef5b1cd_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　排放油烟的餐饮服务业经营者应当安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染。 -/
def norm_65fbfef5b1cd_32 : Norm := ⟨"排放油烟的餐饮服务业经营者", "安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染", .require⟩
theorem cases_65fbfef5b1cd_32 : Cases norm_65fbfef5b1cd_32 .aligned .opposed := obligation _ _

/- 《朔州市应县佛宫寺释迦塔保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747209e8660e9c
-/
/- 原文节选　第五条　市人民政府应当加强对佛宫寺释迦塔保护工作的组织领导，负责将其纳入国民经济和社会发展规划及城乡规划。 -/
def norm_f3dfb5f6dd55_5 : Norm := ⟨"市人民政府", "加强对佛宫寺释迦塔保护工作的组织领导，负责将其纳入国民经济和社会发展规划及城乡规划", .require⟩
theorem cases_f3dfb5f6dd55_5 : Cases norm_f3dfb5f6dd55_5 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　佛宫寺释迦塔保护管理机构应当对影响释迦塔保护的各种因素开展日常监测，对监测结果进行分析，形成定期监测报告，经市、应县人民政府审核后，报省文物行政部门。 -/
def norm_f3dfb5f6dd55_17 : Norm := ⟨"佛宫寺释迦塔保护管理机构", "对影响释迦塔保护的各种因素开展日常监测，对监测结果进行分析，形成定期监测报告，经市、应县人民政府审核后，报省文物行政部门", .require⟩
theorem cases_f3dfb5f6dd55_17 : Cases norm_f3dfb5f6dd55_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　佛宫寺释迦塔保护管理机构应当建立健全保护管理档案，准确、完整记录保护管理工作中的重要事件和具体数据。 -/
def norm_f3dfb5f6dd55_18 : Norm := ⟨"佛宫寺释迦塔保护管理机构", "建立健全保护管理档案，准确、完整记录保护管理工作中的重要事件和具体数据", .require⟩
theorem cases_f3dfb5f6dd55_18 : Cases norm_f3dfb5f6dd55_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　佛宫寺释迦塔保护管理机构应当加强对佛宫寺释迦塔历史、科学、艺术、社会、文化等价值的研究和传播，支持与佛宫寺释迦塔相关的非物质文化遗产的传承。 -/
def norm_f3dfb5f6dd55_20 : Norm := ⟨"佛宫寺释迦塔保护管理机构", "加强对佛宫寺释迦塔历史、科学、艺术、社会、文化等价值的研究和传播，支持与佛宫寺释迦塔相关的非物质文化遗产的传承", .require⟩
theorem cases_f3dfb5f6dd55_20 : Cases norm_f3dfb5f6dd55_20 .aligned .opposed := obligation _ _

/- 《朔州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115
-/
/- 原文节选　第九条　各级人民政府应当加强扬尘污染防治的宣传工作，增强全社会扬尘污染防治意识，推动公众参与扬尘污染防治。 -/
def norm_3aa44e4adc25_9 : Norm := ⟨"各级人民政府", "加强扬尘污染防治的宣传工作，增强全社会扬尘污染防治意识，推动公众参与扬尘污染防治", .require⟩
theorem cases_3aa44e4adc25_9 : Cases norm_3aa44e4adc25_9 .aligned .opposed := obligation _ _

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
-/
/- 原文节选　第十一条　各级人民政府应当加强桑干河流域生态修复与保护相关科学知识和法律法规的宣传教育，鼓励基层群众性自治组织、社会组织、环保志愿者开展桑干河流域生态修复与保护宣传活动。 -/
def norm_adbd0f335c7d_11 : Norm := ⟨"各级人民政府", "加强桑干河流域生态修复与保护相关科学知识和法律法规的宣传教育，鼓励基层群众性自治组织、社会组织、环保志愿者开展桑干河流域生态修复与保护宣传活动", .require⟩
theorem cases_adbd0f335c7d_11 : Cases norm_adbd0f335c7d_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当在省人民政府统一领导下，与桑干河流域上下游同级人民政府共同建立桑干河上下游流域生态修复与保护协同共治机制，协商解决桑干河流域水资源管理、水污染防治、横向生态保护补偿、联合执法等重大事项。 -/
def norm_adbd0f335c7d_15 : Norm := ⟨"市人民政府", "在省人民政府统一领导下，与桑干河流域上下游同级人民政府共同建立桑干河上下游流域生态修复与保护协同共治机制，协商解决桑干河流域水资源管理、水污染防治、横向生态保护补偿、联合执法等重大事项", .require⟩
theorem cases_adbd0f335c7d_15 : Cases norm_adbd0f335c7d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当与桑干河流域上下游同级人民政府共同建立桑干河流域生态环境、资源、水文以及灾害预防等监测网络体系和监测信息共享机制，完善生态环境风险报告和预警机制，建立突发环境事件和重大自然灾害应急联动工作机制。 -/
def norm_adbd0f335c7d_16 : Norm := ⟨"市人民政府", "与桑干河流域上下游同级人民政府共同建立桑干河流域生态环境、资源、水文以及灾害预防等监测网络体系和监测信息共享机制，完善生态环境风险报告和预警机制，建立突发环境事件和重大自然灾害应急联动工作机制", .require⟩
theorem cases_adbd0f335c7d_16 : Cases norm_adbd0f335c7d_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当与桑干河流域上下游同级人民政府共同建立河道清理联动机制，协商确定联动清理时间、范围、标准等事项，依法实行桑干河河道管理范围内耕地有序退出和处置桑干河流域河道岸线空间范围内违法违规建筑物、构筑物。 -/
def norm_adbd0f335c7d_17 : Norm := ⟨"市人民政府", "与桑干河流域上下游同级人民政府共同建立河道清理联动机制，协商确定联动清理时间、范围、标准等事项，依法实行桑干河河道管理范围内耕地有序退出和处置桑干河流域河道岸线空间范围内违法违规建筑物、构筑物", .require⟩
theorem cases_adbd0f335c7d_17 : Cases norm_adbd0f335c7d_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当与桑干河流域上下游同级人民政府共同建立行政执法协作机制，统一处罚标准及裁量基准，依法开展对桑干河流域自然资源破坏、生态环境污染、生态系统损害等方面的联合执法活动。 -/
def norm_adbd0f335c7d_19 : Norm := ⟨"市人民政府", "与桑干河流域上下游同级人民政府共同建立行政执法协作机制，统一处罚标准及裁量基准，依法开展对桑干河流域自然资源破坏、生态环境污染、生态系统损害等方面的联合执法活动", .require⟩
theorem cases_adbd0f335c7d_19 : Cases norm_adbd0f335c7d_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府水行政主管部门应当会同县（市、区）人民政府依法划定桑干河水工程管理和保护范围。 -/
def norm_adbd0f335c7d_35 : Norm := ⟨"市人民政府水行政主管部门", "会同县（市、区）人民政府依法划定桑干河水工程管理和保护范围", .require⟩
theorem cases_adbd0f335c7d_35 : Cases norm_adbd0f335c7d_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市人民政府应当按照桑干河流域生态修复与保护目标，对县（市、区）人民政府生态修复与保护工作进行监督检查和考核评价。 -/
def norm_adbd0f335c7d_44 : Norm := ⟨"市人民政府", "按照桑干河流域生态修复与保护目标，对县（市、区）人民政府生态修复与保护工作进行监督检查和考核评价", .require⟩
theorem cases_adbd0f335c7d_44 : Cases norm_adbd0f335c7d_44 .aligned .opposed := obligation _ _

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
-/
/- 原文节选　第二十五条　国有林业经营单位应当编制森林经营方案，明确森林培育、森林抚育、退化林修复和管护等经营任务和措施，依法报请批准。 -/
def norm_dc6d3b0dbf17_25 : Norm := ⟨"国有林业经营单位", "编制森林经营方案，明确森林培育、森林抚育、退化林修复和管护等经营任务和措施，依法报请批准", .require⟩
theorem cases_dc6d3b0dbf17_25 : Cases norm_dc6d3b0dbf17_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　采伐林木的组织和个人应当在采伐后的当年或者次年内完成更新造林作业。 -/
def norm_dc6d3b0dbf17_37 : Norm := ⟨"采伐林木的组织和个人", "在采伐后的当年或者次年内完成更新造林作业", .require⟩
theorem cases_dc6d3b0dbf17_37 : Cases norm_dc6d3b0dbf17_37 .aligned .opposed := obligation _ _

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
-/
/- 原文节选　第八条　电动自行车行业协会应当建立健全行业自律制度，开展对电动自行车生产、销售等的指导服务工作，引导行业健康有序发展。 -/
def norm_1ccf96265737_8 : Norm := ⟨"电动自行车行业协会", "建立健全行业自律制度，开展对电动自行车生产、销售等的指导服务工作，引导行业健康有序发展", .require⟩
theorem cases_1ccf96265737_8 : Cases norm_1ccf96265737_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　公安机关交通管理部门应当建立电动自行车登记管理信息平台，对登记的电动自行车进行信息采集，实行档案管理。 -/
def norm_1ccf96265737_22 : Norm := ⟨"公安机关交通管理部门", "建立电动自行车登记管理信息平台，对登记的电动自行车进行信息采集，实行档案管理", .require⟩
theorem cases_1ccf96265737_22 : Cases norm_1ccf96265737_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　公安机关交通管理部门应当通过设立交通违法教育室（点）、组织观看交通安全宣传片、发放交通安全宣传资料等方式，加强对电动自行车驾驶员的安全教育培训。 -/
def norm_1ccf96265737_30 : Norm := ⟨"公安机关交通管理部门", "通过设立交通违法教育室（点）、组织观看交通安全宣传片、发放交通安全宣传资料等方式，加强对电动自行车驾驶员的安全教育培训", .require⟩
theorem cases_1ccf96265737_30 : Cases norm_1ccf96265737_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　公安机关交通管理部门应当设置和施划电动自行车停放标志、标线。 -/
def norm_1ccf96265737_31 : Norm := ⟨"公安机关交通管理部门", "设置和施划电动自行车停放标志、标线", .require⟩
theorem cases_1ccf96265737_31 : Cases norm_1ccf96265737_31 .aligned .opposed := obligation _ _

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
-/
/- 原文节选　第七条　村（居）民委员会应当加强神头泉域水资源保护的宣传、教育和引导，协助做好神头泉域水资源保护工作。 -/
def norm_06ea2ab4fc2d_7 : Norm := ⟨"村（居）民委员会", "加强神头泉域水资源保护的宣传、教育和引导，协助做好神头泉域水资源保护工作", .require⟩
theorem cases_06ea2ab4fc2d_7 : Cases norm_06ea2ab4fc2d_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府水行政主管部门应当根据省人民政府批准后公布的泉域范围及其重点保护区范围，协助省人民政府水行政主管部门做好勘查定界、设立保护标志和提示标识、建立档案等相关工作。 -/
def norm_06ea2ab4fc2d_13 : Norm := ⟨"市人民政府水行政主管部门", "根据省人民政府批准后公布的泉域范围及其重点保护区范围，协助省人民政府水行政主管部门做好勘查定界、设立保护标志和提示标识、建立档案等相关工作", .require⟩
theorem cases_06ea2ab4fc2d_13 : Cases norm_06ea2ab4fc2d_13 .aligned .opposed := obligation _ _

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
-/
/- 原文节选　第十条　各级人民政府及其有关部门应当组织开展饮用水水源地保护宣传教育活动，提高公众的饮用水水源地保护意识。 -/
def norm_98f323d8612d_10 : Norm := ⟨"各级人民政府及其有关部门", "组织开展饮用水水源地保护宣传教育活动，提高公众的饮用水水源地保护意识", .require⟩
theorem cases_98f323d8612d_10 : Cases norm_98f323d8612d_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　水行政主管部门应当会同规划和自然资源、生态环境、住房和城乡建设、卫生健康等有关部门，建立地下水观测网络，开展地下水动态观测和水质监测工作。 -/
def norm_98f323d8612d_21 : Norm := ⟨"水行政主管部门", "会同规划和自然资源、生态环境、住房和城乡建设、卫生健康等有关部门，建立地下水观测网络，开展地下水动态观测和水质监测工作", .require⟩
theorem cases_98f323d8612d_21 : Cases norm_98f323d8612d_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　住房和城乡建设主管部门应当加强对饮用水水源保护区生活污水、垃圾集中收集、运输、处置等工作的监督管理，并对水源地供水单位的供水工作进行指导。 -/
def norm_98f323d8612d_25 : Norm := ⟨"住房和城乡建设主管部门", "加强对饮用水水源保护区生活污水、垃圾集中收集、运输、处置等工作的监督管理，并对水源地供水单位的供水工作进行指导", .require⟩
theorem cases_98f323d8612d_25 : Cases norm_98f323d8612d_25 .aligned .opposed := obligation _ _

end LocalLaw.Duty
