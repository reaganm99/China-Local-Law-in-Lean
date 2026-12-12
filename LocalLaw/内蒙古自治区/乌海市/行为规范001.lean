import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
-/
/- 原文节选　第五条　市人民代表大会及其常务委员会应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。 -/
def norm_41f2a22450c3_5 : Norm := ⟨"市人民代表大会及其常务委员会", "坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性", .require⟩
theorem cases_41f2a22450c3_5 : Cases norm_41f2a22450c3_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，坚持党委领导、人大主导、政府依托、各方参与的立法工作格局。 -/
def norm_41f2a22450c3_6 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，坚持党委领导、人大主导、政府依托、各方参与的立法工作格局", .require⟩
theorem cases_41f2a22450c3_6 : Cases norm_41f2a22450c3_6 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　常务委员会应当健全地方性法规清理工作长效机制。 -/
def norm_41f2a22450c3_60 : Norm := ⟨"常务委员会", "健全地方性法规清理工作长效机制", .require⟩
theorem cases_41f2a22450c3_60 : Cases norm_41f2a22450c3_60 .aligned .opposed := obligation _ _

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
-/
/- 原文节选　第五条　区人民政府应当在镇人民政府、街道办事处设立物业管理工作机构，负责组织协调辖区物业管理相关工作。 -/
def norm_c3302dcfc62a_5 : Norm := ⟨"区人民政府", "在镇人民政府、街道办事处设立物业管理工作机构，负责组织协调辖区物业管理相关工作", .require⟩
theorem cases_c3302dcfc62a_5 : Cases norm_c3302dcfc62a_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　物业管理行业协会应当依法制定和组织实施自律性规范，实行自律管理，编制团体标准、调解行业纠纷，组织业务培训，维护企业合法权益，推动行业健康有序发展。 -/
def norm_c3302dcfc62a_8 : Norm := ⟨"物业管理行业协会", "依法制定和组织实施自律性规范，实行自律管理，编制团体标准、调解行业纠纷，组织业务培训，维护企业合法权益，推动行业健康有序发展", .require⟩
theorem cases_c3302dcfc62a_8 : Cases norm_c3302dcfc62a_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　建设单位应当在物业管理区域内配置物业管理用房。 -/
def norm_c3302dcfc62a_11 : Norm := ⟨"建设单位", "在物业管理区域内配置物业管理用房", .require⟩
theorem cases_c3302dcfc62a_11 : Cases norm_c3302dcfc62a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　建设单位应当在签订物业承接查验协议后，及时向物业服务人移交共用部位、共用设施设备。 -/
def norm_c3302dcfc62a_15 : Norm := ⟨"建设单位", "在签订物业承接查验协议后，及时向物业服务人移交共用部位、共用设施设备", .require⟩
theorem cases_c3302dcfc62a_15 : Cases norm_c3302dcfc62a_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　建设单位应当按照法律、法规规定和商品房买卖合同约定，向物业买受人交付房屋。 -/
def norm_c3302dcfc62a_17 : Norm := ⟨"建设单位", "按照法律、法规规定和商品房买卖合同约定，向物业买受人交付房屋", .require⟩
theorem cases_c3302dcfc62a_17 : Cases norm_c3302dcfc62a_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市住宅物业行政主管部门应当根据物业管理合同履行、投诉处理和日常检查等情况，建立物业服务企业诚信档案，对物业服务人实施分类监管，建立激励和惩戒制度。 -/
def norm_c3302dcfc62a_29 : Norm := ⟨"市住宅物业行政主管部门", "根据物业管理合同履行、投诉处理和日常检查等情况，建立物业服务企业诚信档案，对物业服务人实施分类监管，建立激励和惩戒制度", .require⟩
theorem cases_c3302dcfc62a_29 : Cases norm_c3302dcfc62a_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市住宅物业行政主管部门应当发布住宅小区物业管理项目清单，明确物业管理内容和标准。 -/
def norm_c3302dcfc62a_32 : Norm := ⟨"市住宅物业行政主管部门", "发布住宅小区物业管理项目清单，明确物业管理内容和标准", .require⟩
theorem cases_c3302dcfc62a_32 : Cases norm_c3302dcfc62a_32 .aligned .opposed := obligation _ _

/- 《乌海市促进可降解材料产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45d0bab258a7
-/
/- 原文节选　第七条　市人民政府应当将促进可降解材料产业的发展经费列入财政预算，建立健全研发支持、应用鼓励和质效提升等制度机制。 -/
def norm_e23b1d2ad508_7 : Norm := ⟨"市人民政府", "将促进可降解材料产业的发展经费列入财政预算，建立健全研发支持、应用鼓励和质效提升等制度机制", .require⟩
theorem cases_e23b1d2ad508_7 : Cases norm_e23b1d2ad508_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　乌海高新技术产业开发区管理委员会应当建立以亩均、水均、碳均为核心内容的园区综合评价体系，并将评价结果与第八条所规定的生产要素保障强度挂钩，推动建设自治区低碳、零碳示范园区和创建国家级高新区。 -/
def norm_e23b1d2ad508_9 : Norm := ⟨"乌海高新技术产业开发区管理委员会", "建立以亩均、水均、碳均为核心内容的园区综合评价体系，并将评价结果与第八条所规定的生产要素保障强度挂钩，推动建设自治区低碳、零碳示范园区和创建国家级高新区", .require⟩
theorem cases_e23b1d2ad508_9 : Cases norm_e23b1d2ad508_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　可降解材料企业应当围绕制约可降解材料产品的低成本产业化技术开展科技攻关，促进可降解材料产业关键技术、设备、产品的研发和科技成果转化，在上下游创新链条上布局研发应用项目，提高产业链整体协同发展和抗风险能力，推动产业链高质量发展。 -/
def norm_e23b1d2ad508_14 : Norm := ⟨"可降解材料企业", "围绕制约可降解材料产品的低成本产业化技术开展科技攻关，促进可降解材料产业关键技术、设备、产品的研发和科技成果转化，在上下游创新链条上布局研发应用项目，提高产业链整体协同发展和抗风险能力，推动产业链高质量发展", .require⟩
theorem cases_e23b1d2ad508_14 : Cases norm_e23b1d2ad508_14 .aligned .opposed := obligation _ _

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
-/
/- 原文节选　第六条　市人民政府住房和城乡建设部门应当建立养犬管理信息系统，实现养犬登记、管理、处罚网上办理。 -/
def norm_5e5821c84c33_6 : Norm := ⟨"市人民政府住房和城乡建设部门", "建立养犬管理信息系统，实现养犬登记、管理、处罚网上办理", .require⟩
theorem cases_5e5821c84c33_6 : Cases norm_5e5821c84c33_6 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　区人民政府应当设置犬只收治机构，或者委托第三方机构收治犬只。 -/
def norm_5e5821c84c33_30 : Norm := ⟨"区人民政府", "设置犬只收治机构，或者委托第三方机构收治犬只", .require⟩
theorem cases_5e5821c84c33_30 : Cases norm_5e5821c84c33_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　犬只收治机构应当建立犬只管理档案，记录犬只品种、收容时间、免疫情况等相关信息，对收治犬只进行免疫和绝育，及时救治病犬。 -/
def norm_5e5821c84c33_31 : Norm := ⟨"犬只收治机构", "建立犬只管理档案，记录犬只品种、收容时间、免疫情况等相关信息，对收治犬只进行免疫和绝育，及时救治病犬", .require⟩
theorem cases_5e5821c84c33_31 : Cases norm_5e5821c84c33_31 .aligned .opposed := obligation _ _

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
-/
/- 原文节选　第六条　市人民政府水行政主管部门应当会同有关部门编制地下水资源保护规划，经自治区人民政府水行政主管部门审核后，报市人民政府批准后实施。 -/
def norm_219fd1f3191a_6 : Norm := ⟨"市人民政府水行政主管部门", "会同有关部门编制地下水资源保护规划，经自治区人民政府水行政主管部门审核后，报市人民政府批准后实施", .require⟩
theorem cases_219fd1f3191a_6 : Cases norm_219fd1f3191a_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　区人民政府应当根据地下水水源条件和应急备用的需要，建设应急备用地下水水源工程，制定动用、调度、管理预案，确保在发生突发事件时，应急备用水源能够正常使用。 -/
def norm_219fd1f3191a_24 : Norm := ⟨"区人民政府", "根据地下水水源条件和应急备用的需要，建设应急备用地下水水源工程，制定动用、调度、管理预案，确保在发生突发事件时，应急备用水源能够正常使用", .require⟩
theorem cases_219fd1f3191a_24 : Cases norm_219fd1f3191a_24 .aligned .opposed := obligation _ _

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
-/
/- 原文节选　第十一条　市人民政府住房和城乡建设部门应当组织相关行政管理部门联合开展城市综合管理专项行动，查处跨区域及重大复杂案件。 -/
def norm_86381279d0c8_11 : Norm := ⟨"市人民政府住房和城乡建设部门", "组织相关行政管理部门联合开展城市综合管理专项行动，查处跨区域及重大复杂案件", .require⟩
theorem cases_86381279d0c8_11 : Cases norm_86381279d0c8_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　园林管理单位应当规范绿化建设和养护作业，保持作业周边环境干净整洁。 -/
def norm_86381279d0c8_23 : Norm := ⟨"园林管理单位", "规范绿化建设和养护作业，保持作业周边环境干净整洁", .require⟩
theorem cases_86381279d0c8_23 : Cases norm_86381279d0c8_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　城市综合管理相关部门应当制定相应的突发事件应急预案，并积极组织开展应急演练和应急知识的宣传普及活动。 -/
def norm_86381279d0c8_31 : Norm := ⟨"城市综合管理相关部门", "制定相应的突发事件应急预案，并积极组织开展应急演练和应急知识的宣传普及活动", .require⟩
theorem cases_86381279d0c8_31 : Cases norm_86381279d0c8_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府住房和城乡建设部门应当建立和完善行政执法监督机制、执法过错追究制度、行政裁量权基准制度等，督促各区城市管理综合执法部门及其执法人员依法履行职责。 -/
def norm_86381279d0c8_33 : Norm := ⟨"市人民政府住房和城乡建设部门", "建立和完善行政执法监督机制、执法过错追究制度、行政裁量权基准制度等，督促各区城市管理综合执法部门及其执法人员依法履行职责", .require⟩
theorem cases_86381279d0c8_33 : Cases norm_86381279d0c8_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　城市管理综合执法部门应当依照法定程序开展执法活动，保障当事人依法享有陈述、申辩等权利。 -/
def norm_86381279d0c8_34 : Norm := ⟨"城市管理综合执法部门", "依照法定程序开展执法活动，保障当事人依法享有陈述、申辩等权利", .require⟩
theorem cases_86381279d0c8_34 : Cases norm_86381279d0c8_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　各区城市管理综合执法部门应当建立和完善城市综合管理和执法行为举报、投诉制度，并向社会公布。 -/
def norm_86381279d0c8_37 : Norm := ⟨"各区城市管理综合执法部门", "建立和完善城市综合管理和执法行为举报、投诉制度，并向社会公布", .require⟩
theorem cases_86381279d0c8_37 : Cases norm_86381279d0c8_37 .aligned .opposed := obligation _ _

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
-/
/- 原文节选　第五条　市人民政府生态环境主管部门应当对本行政区域工业用地土壤污染防治工作实施统一监督管理。 -/
def norm_f521d3dd0251_5 : Norm := ⟨"市人民政府生态环境主管部门", "对本行政区域工业用地土壤污染防治工作实施统一监督管理", .require⟩
theorem cases_f521d3dd0251_5 : Cases norm_f521d3dd0251_5 .aligned .opposed := obligation _ _

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
-/
/- 原文节选　第八条　市人民政府规划主管部门应当按照国土空间规划和本条例规定，会同有关部门和海勃湾区人民政府编制海勃湾生态涵养区保护规划和建设控制规划，报市人民政府批准后实施，并向社会公布。 -/
def norm_c28a15f0abe8_8 : Norm := ⟨"市人民政府规划主管部门", "按照国土空间规划和本条例规定，会同有关部门和海勃湾区人民政府编制海勃湾生态涵养区保护规划和建设控制规划，报市人民政府批准后实施，并向社会公布", .require⟩
theorem cases_c28a15f0abe8_8 : Cases norm_c28a15f0abe8_8 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　海勃湾区人民政府应当在海勃湾生态涵养区边界设置标识。 -/
def norm_c28a15f0abe8_19 : Norm := ⟨"海勃湾区人民政府", "在海勃湾生态涵养区边界设置标识", .require⟩
theorem cases_c28a15f0abe8_19 : Cases norm_c28a15f0abe8_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　海勃湾区人民政府应当推动农业结构调整，推行农业绿色生产方式，加强农业生态和资源保护，提升环境质量和资源利用效率。 -/
def norm_c28a15f0abe8_21 : Norm := ⟨"海勃湾区人民政府", "推动农业结构调整，推行农业绿色生产方式，加强农业生态和资源保护，提升环境质量和资源利用效率", .require⟩
theorem cases_c28a15f0abe8_21 : Cases norm_c28a15f0abe8_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　海勃湾区人民政府应当定期调查评估海勃湾生态涵养区地下水资源状况，系统推进地下水超采治理。 -/
def norm_c28a15f0abe8_22 : Norm := ⟨"海勃湾区人民政府", "定期调查评估海勃湾生态涵养区地下水资源状况，系统推进地下水超采治理", .require⟩
theorem cases_c28a15f0abe8_22 : Cases norm_c28a15f0abe8_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　海勃湾区人民政府应当建立环境保护和卫生长效管理机制。 -/
def norm_c28a15f0abe8_23 : Norm := ⟨"海勃湾区人民政府", "建立环境保护和卫生长效管理机制", .require⟩
theorem cases_c28a15f0abe8_23 : Cases norm_c28a15f0abe8_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　海勃湾区人民政府应当建立海勃湾生态涵养区环境质量动态监测、评价制度，开展地下水水量、水位、水质等动态监测工作。 -/
def norm_c28a15f0abe8_25 : Norm := ⟨"海勃湾区人民政府", "建立海勃湾生态涵养区环境质量动态监测、评价制度，开展地下水水量、水位、水质等动态监测工作", .require⟩
theorem cases_c28a15f0abe8_25 : Cases norm_c28a15f0abe8_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　海勃湾区人民政府应当按照国家有关规定，严格执行产业结构调整指导目录，严守生态保护红线，加强全域空间用途管控，严控房地产开发建设，严控建设规模，通过盘活存量、优化结构、提升城乡建设用地合理配置和集约高效利用水平。 -/
def norm_c28a15f0abe8_27 : Norm := ⟨"海勃湾区人民政府", "按照国家有关规定，严格执行产业结构调整指导目录，严守生态保护红线，加强全域空间用途管控，严控房地产开发建设，严控建设规模，通过盘活存量、优化结构、提升城乡建设用地合理配置和集约高效利用水平", .require⟩
theorem cases_c28a15f0abe8_27 : Cases norm_c28a15f0abe8_27 .aligned .opposed := obligation _ _

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
-/
/- 原文节选　第八条　矿山企业应当按照国家和自治区绿色矿山建设标准履行绿色矿山建设义务。 -/
def norm_57ba10c74ad3_8 : Norm := ⟨"矿山企业", "按照国家和自治区绿色矿山建设标准履行绿色矿山建设义务", .require⟩
theorem cases_57ba10c74ad3_8 : Cases norm_57ba10c74ad3_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　矿山企业应当在开采过程中积极开展国家和自治区绿色矿山达标建设，加快推进采矿技术升级和开采工艺优化，强化废水、废气和固体废弃物管理，提高安全生产管理水平，推进尾矿和矸石等综合利用。 -/
def norm_57ba10c74ad3_10 : Norm := ⟨"矿山企业", "在开采过程中积极开展国家和自治区绿色矿山达标建设，加快推进采矿技术升级和开采工艺优化，强化废水、废气和固体废弃物管理，提高安全生产管理水平，推进尾矿和矸石等综合利用", .require⟩
theorem cases_57ba10c74ad3_10 : Cases norm_57ba10c74ad3_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　矿山企业应当选择国家鼓励、支持和推广的自动化、信息化和智能化开采技术和工艺，提高生产装备和现代化管理水平。 -/
def norm_57ba10c74ad3_12 : Norm := ⟨"矿山企业", "选择国家鼓励、支持和推广的自动化、信息化和智能化开采技术和工艺，提高生产装备和现代化管理水平", .require⟩
theorem cases_57ba10c74ad3_12 : Cases norm_57ba10c74ad3_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　纳入绿色矿山名录的采矿权人应当持续开展绿色矿山维护。 -/
def norm_57ba10c74ad3_13 : Norm := ⟨"纳入绿色矿山名录的采矿权人", "持续开展绿色矿山维护", .require⟩
theorem cases_57ba10c74ad3_13 : Cases norm_57ba10c74ad3_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当统筹协调本市行政区域内对矿山企业的统一执法，市、区人民政府及其相关部门按照属地管理原则，对辖区内矿山企业的行政执法管理实行属地监管。 -/
def norm_57ba10c74ad3_15 : Norm := ⟨"市人民政府", "统筹协调本市行政区域内对矿山企业的统一执法，市、区人民政府及其相关部门按照属地管理原则，对辖区内矿山企业的行政执法管理实行属地监管", .require⟩
theorem cases_57ba10c74ad3_15 : Cases norm_57ba10c74ad3_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　采矿权人应当设立矿区生态修复费用专用账户，按照规定提取矿区生态修复费用，专门用于矿区生态修复。 -/
def norm_57ba10c74ad3_17 : Norm := ⟨"采矿权人", "设立矿区生态修复费用专用账户，按照规定提取矿区生态修复费用，专门用于矿区生态修复", .require⟩
theorem cases_57ba10c74ad3_17 : Cases norm_57ba10c74ad3_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　区人民政府应当将矿区办公厂区、生活区统一纳入城市精细化管理，健全完善管理标准体系，一体推进矿区环境综合治理，统筹推进老旧企业厂区和矿区内居民区综合改造，持续改善矿区生活环境和品质。 -/
def norm_57ba10c74ad3_28 : Norm := ⟨"区人民政府", "将矿区办公厂区、生活区统一纳入城市精细化管理，健全完善管理标准体系，一体推进矿区环境综合治理，统筹推进老旧企业厂区和矿区内居民区综合改造，持续改善矿区生活环境和品质", .require⟩
theorem cases_57ba10c74ad3_28 : Cases norm_57ba10c74ad3_28 .aligned .opposed := obligation _ _

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
-/
/- 原文节选　第十六条　工业企业应当建立节约用水管理制度，加大节约用水资金投入，严格执行行业用水定额，对生产用水进行全过程控制。 -/
def norm_8e3948ef8961_16 : Norm := ⟨"工业企业", "建立节约用水管理制度，加大节约用水资金投入，严格执行行业用水定额，对生产用水进行全过程控制", .require⟩
theorem cases_8e3948ef8961_16 : Cases norm_8e3948ef8961_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城市公共供水单位和自建供水设施的单位应当加强供水设施的维护和管理，建立巡查制度，强化信息化管理，定期进行管网查漏。 -/
def norm_8e3948ef8961_22 : Norm := ⟨"城市公共供水单位和自建供水设施的单位", "加强供水设施的维护和管理，建立巡查制度，强化信息化管理，定期进行管网查漏", .require⟩
theorem cases_8e3948ef8961_22 : Cases norm_8e3948ef8961_22 .aligned .opposed := obligation _ _

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
-/
/- 原文节选　第七条　各级人民政府及相关部门应当加强黄河河道保护的宣传教育，普及河道保护和管理相关知识，引导社会公众自觉遵守河道保护和管理的法律、法规，增强河道保护和管理的意识。 -/
def norm_913cf19ad073_7 : Norm := ⟨"各级人民政府及相关部门", "加强黄河河道保护的宣传教育，普及河道保护和管理相关知识，引导社会公众自觉遵守河道保护和管理的法律、法规，增强河道保护和管理的意识", .require⟩
theorem cases_913cf19ad073_7 : Cases norm_913cf19ad073_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　区人民政府应当组织做好本行政区域防洪规划和建立防御洪水方案，完善防洪工程体系和洪涝灾害监测预报预警体系，组织防洪区内的单位和居民积极参加防洪工作，因地制宜采取防洪避洪措施。 -/
def norm_913cf19ad073_10 : Norm := ⟨"区人民政府", "组织做好本行政区域防洪规划和建立防御洪水方案，完善防洪工程体系和洪涝灾害监测预报预警体系，组织防洪区内的单位和居民积极参加防洪工作，因地制宜采取防洪避洪措施", .require⟩
theorem cases_913cf19ad073_10 : Cases norm_913cf19ad073_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　区人民政府水行政主管部门应当按照国土空间规划和防洪规划等，负责组织编制本行政区域内河道岸线保护和利用规划，科学划分河道水域岸线保护区、保留区、控制利用区，明确岸线分区管控要求，报本级人民政府批准实施，并报上一级人民政府水行政主管部门备案。 -/
def norm_913cf19ad073_14 : Norm := ⟨"区人民政府水行政主管部门", "按照国土空间规划和防洪规划等，负责组织编制本行政区域内河道岸线保护和利用规划，科学划分河道水域岸线保护区、保留区、控制利用区，明确岸线分区管控要求，报本级人民政府批准实施，并报上一级人民政府水行政主管部门备案", .require⟩
theorem cases_913cf19ad073_14 : Cases norm_913cf19ad073_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　区人民政府应当加强黄河河道采砂管理，明确有关部门职责，建立河道采砂管理协调机制，研究解决采砂管理中的重大问题。 -/
def norm_913cf19ad073_19 : Norm := ⟨"区人民政府", "加强黄河河道采砂管理，明确有关部门职责，建立河道采砂管理协调机制，研究解决采砂管理中的重大问题", .require⟩
theorem cases_913cf19ad073_19 : Cases norm_913cf19ad073_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　区人民政府应当组织做好本行政区域内黄河河道岸线及周边区域垃圾、废弃物的收集、清理和处置，防止进入水体造成环境污染，减少河道漂浮物的产生。 -/
def norm_913cf19ad073_23 : Norm := ⟨"区人民政府", "组织做好本行政区域内黄河河道岸线及周边区域垃圾、废弃物的收集、清理和处置，防止进入水体造成环境污染，减少河道漂浮物的产生", .require⟩
theorem cases_913cf19ad073_23 : Cases norm_913cf19ad073_23 .aligned .opposed := obligation _ _

end LocalLaw.Duty
