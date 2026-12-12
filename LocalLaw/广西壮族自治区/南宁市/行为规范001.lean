import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
-/
/- 原文节选　第十条　武鸣县人民政府和市人民政府行政管理部门应当支持管理委员会的工作。 -/
def norm_da0d7566ae59_10 : Norm := ⟨"武鸣县人民政府和市人民政府行政管理部门", "支持管理委员会的工作", .require⟩
theorem cases_da0d7566ae59_10 : Cases norm_da0d7566ae59_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　管理委员会应当建立畅通、高效的投诉处理机制，依法及时、公正、公平地处理投诉案件，保护投资者的合法权益。 -/
def norm_da0d7566ae59_12 : Norm := ⟨"管理委员会", "建立畅通、高效的投诉处理机制，依法及时、公正、公平地处理投诉案件，保护投资者的合法权益", .require⟩
theorem cases_da0d7566ae59_12 : Cases norm_da0d7566ae59_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　开发区的企事业单位应当依法设置会计账簿，按有关规定向管理委员会报送会计报表及统计报表，依法接受税务、工商、财政、审计、统计等有关部门的监督。 -/
def norm_da0d7566ae59_17 : Norm := ⟨"开发区的企事业单位", "依法设置会计账簿，按有关规定向管理委员会报送会计报表及统计报表，依法接受税务、工商、财政、审计、统计等有关部门的监督", .require⟩
theorem cases_da0d7566ae59_17 : Cases norm_da0d7566ae59_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　开发区的用人单位应当依照有关劳动保障法律、法规和规章的规定，实行劳动合同制度、最低工资制度、劳动保护制度和社会保险制度。 -/
def norm_da0d7566ae59_18 : Norm := ⟨"开发区的用人单位", "依照有关劳动保障法律、法规和规章的规定，实行劳动合同制度、最低工资制度、劳动保护制度和社会保险制度", .require⟩
theorem cases_da0d7566ae59_18 : Cases norm_da0d7566ae59_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　管理委员会应当制定、调整和公布开发区投资产业政策和产业指导目录。 -/
def norm_da0d7566ae59_20 : Norm := ⟨"管理委员会", "制定、调整和公布开发区投资产业政策和产业指导目录", .require⟩
theorem cases_da0d7566ae59_20 : Cases norm_da0d7566ae59_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当将华侨事业的发展纳入全市国民经济和社会发展规划，在水、电、交通等基础设施建设方面予以扶持，在财政、技术、人才等方面给予支持。 -/
def norm_da0d7566ae59_32 : Norm := ⟨"市人民政府", "将华侨事业的发展纳入全市国民经济和社会发展规划，在水、电、交通等基础设施建设方面予以扶持，在财政、技术、人才等方面给予支持", .require⟩
theorem cases_da0d7566ae59_32 : Cases norm_da0d7566ae59_32 .aligned .opposed := obligation _ _

/- 《南宁市奖励和保护见义勇为人员规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019052a4294f0ca1
-/
/- 原文节选　第十三条　任何单位和个人不得歪曲、丑化、亵渎、否定见义勇为人员事迹。 -/
def norm_d3a0b07802f0_13 : Norm := ⟨"任何单位和个人", "歪曲、丑化、亵渎、否定见义勇为人员事迹", .forbid⟩
theorem cases_d3a0b07802f0_13 : Cases norm_d3a0b07802f0_13 .opposed .aligned := prohibition _ _

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
-/
/- 原文节选　第七条　民族地区的学校应当推广使用全国通用的普通话和规范文字。 -/
def norm_e5cc2164df2d_7 : Norm := ⟨"民族地区的学校", "推广使用全国通用的普通话和规范文字", .require⟩
theorem cases_e5cc2164df2d_7 : Cases norm_e5cc2164df2d_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当鼓励和引导少数民族和民族地区的有条件的群众自费送子女到经济发达地区或城市求学就读。 -/
def norm_e5cc2164df2d_9 : Norm := ⟨"各级人民政府", "鼓励和引导少数民族和民族地区的有条件的群众自费送子女到经济发达地区或城市求学就读", .require⟩
theorem cases_e5cc2164df2d_9 : Cases norm_e5cc2164df2d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当按照国家有关规定办好寄宿制学校。 -/
def norm_e5cc2164df2d_11 : Norm := ⟨"各级人民政府", "按照国家有关规定办好寄宿制学校", .require⟩
theorem cases_e5cc2164df2d_11 : Cases norm_e5cc2164df2d_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县（区）人民政府应当确保各类民族学校、民族班和贫困、边远的民族地区中小学校在校生的人均公用经费高于其他普通学校的百分之十五。 -/
def norm_e5cc2164df2d_35 : Norm := ⟨"县（区）人民政府", "确保各类民族学校、民族班和贫困、边远的民族地区中小学校在校生的人均公用经费高于其他普通学校的百分之十五", .require⟩
theorem cases_e5cc2164df2d_35 : Cases norm_e5cc2164df2d_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　各级人民政府应当鼓励境内外社会组织及个人对贫困、边远的民族地区教育事业的捐赠。 -/
def norm_e5cc2164df2d_36 : Norm := ⟨"各级人民政府", "鼓励境内外社会组织及个人对贫困、边远的民族地区教育事业的捐赠", .require⟩
theorem cases_e5cc2164df2d_36 : Cases norm_e5cc2164df2d_36 .aligned .opposed := obligation _ _

/- 《南宁市科技创新促进规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814
-/
/- 原文节选　第七条　市人民政府科学技术行政部门应当根据国民经济和社会发展规划组织编制科技创新发展规划，报市人民政府批准后组织实施。 -/
def norm_2148dbf131d9_7 : Norm := ⟨"市人民政府科学技术行政部门", "根据国民经济和社会发展规划组织编制科技创新发展规划，报市人民政府批准后组织实施", .require⟩
theorem cases_2148dbf131d9_7 : Cases norm_2148dbf131d9_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府科学技术行政部门应当完善科技计划项目的立项方式，以重点产业科研选题为导向，凝练科技需求，经公开征集意见建议，制定、发布科技计划项目申报指南，为创新主体开展科技创新活动提供指引。 -/
def norm_2148dbf131d9_9 : Norm := ⟨"市人民政府科学技术行政部门", "完善科技计划项目的立项方式，以重点产业科研选题为导向，凝练科技需求，经公开征集意见建议，制定、发布科技计划项目申报指南，为创新主体开展科技创新活动提供指引", .require⟩
theorem cases_2148dbf131d9_9 : Cases norm_2148dbf131d9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当健全科技成果转移转化激励机制，支持企业转化自有或者购买的科技成果并实现产业化，引导和鼓励技术转移机构、科技中介机构、技术经纪人开展技术转移服务。 -/
def norm_2148dbf131d9_19 : Norm := ⟨"市人民政府", "健全科技成果转移转化激励机制，支持企业转化自有或者购买的科技成果并实现产业化，引导和鼓励技术转移机构、科技中介机构、技术经纪人开展技术转移服务", .require⟩
theorem cases_2148dbf131d9_19 : Cases norm_2148dbf131d9_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　代表本级人民政府履行出资人职责的机构应当强化国有企业向种子期、初创期科技型企业投资导向，侧重科技企业孵化、新兴产业培育和长期资本增值，实施长效考核激励约束分配机制。 -/
def norm_2148dbf131d9_22 : Norm := ⟨"代表本级人民政府履行出资人职责的机构", "强化国有企业向种子期、初创期科技型企业投资导向，侧重科技企业孵化、新兴产业培育和长期资本增值，实施长效考核激励约束分配机制", .require⟩
theorem cases_2148dbf131d9_22 : Cases norm_2148dbf131d9_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当加强与粤港澳大湾区、长三角等发达地区的协同创新，推动创新人才、先进技术与成果、科技资本等流通，吸引各类创新要素向本市聚集和融合。 -/
def norm_2148dbf131d9_26 : Norm := ⟨"市人民政府", "加强与粤港澳大湾区、长三角等发达地区的协同创新，推动创新人才、先进技术与成果、科技资本等流通，吸引各类创新要素向本市聚集和融合", .require⟩
theorem cases_2148dbf131d9_26 : Cases norm_2148dbf131d9_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府应当深化本市与东盟国家城市的科技交流合作机制，推动科技人文交流、技术转移、成果转化和创新创业等多领域的全方位合作，推进面向东盟、服务区域全面经济伙伴关系协定的产学研应用中心建设，强化技术成果与东盟国家转移转化合作，加强面向东盟开放合作的科技创新环境建设。 -/
def norm_2148dbf131d9_27 : Norm := ⟨"市人民政府", "深化本市与东盟国家城市的科技交流合作机制，推动科技人文交流、技术转移、成果转化和创新创业等多领域的全方位合作，推进面向东盟、服务区域全面经济伙伴关系协定的产学研应用中心建设，强化技术成果与东盟国家转移转化合作，加强面向东盟开放合作的科技创新环境建设", .require⟩
theorem cases_2148dbf131d9_27 : Cases norm_2148dbf131d9_27 .aligned .opposed := obligation _ _

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
-/
/- 原文节选　第八条　有关城区人民政府和市人民政府行政管理部门应当支持管理委员会的工作。 -/
def norm_be165f0c0486_8 : Norm := ⟨"有关城区人民政府和市人民政府行政管理部门", "支持管理委员会的工作", .require⟩
theorem cases_be165f0c0486_8 : Cases norm_be165f0c0486_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　管理委员会应当建立畅通、高效的投诉处理机制，及时解决公民、法人和其他组织反映的问题。 -/
def norm_be165f0c0486_10 : Norm := ⟨"管理委员会", "建立畅通、高效的投诉处理机制，及时解决公民、法人和其他组织反映的问题", .require⟩
theorem cases_be165f0c0486_10 : Cases norm_be165f0c0486_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　管理委员会应当根据需要，发展相应的社会事业。 -/
def norm_be165f0c0486_31 : Norm := ⟨"管理委员会", "根据需要，发展相应的社会事业", .require⟩
theorem cases_be165f0c0486_31 : Cases norm_be165f0c0486_31 .aligned .opposed := obligation _ _

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
-/
/- 原文节选　第五条　任何单位和个人不得侵占、破坏中小学校、幼儿园用地。 -/
def norm_b0480dd66ff8_5 : Norm := ⟨"任何单位和个人", "侵占、破坏中小学校、幼儿园用地", .forbid⟩
theorem cases_b0480dd66ff8_5 : Cases norm_b0480dd66ff8_5 .opposed .aligned := prohibition _ _

/- 原文节选　第十二条　县（区）人民政府应当根据本辖区内人口居住分布状况，合理确定城市建成区之外的乡镇和农村地区中小学校、幼儿园建设用地标准。 -/
def norm_b0480dd66ff8_12 : Norm := ⟨"县（区）人民政府", "根据本辖区内人口居住分布状况，合理确定城市建成区之外的乡镇和农村地区中小学校、幼儿园建设用地标准", .require⟩
theorem cases_b0480dd66ff8_12 : Cases norm_b0480dd66ff8_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　建设单位应当按照国家、自治区规定的设计规范和建设标准设计和建设中小学校、幼儿园。 -/
def norm_b0480dd66ff8_13 : Norm := ⟨"建设单位", "按照国家、自治区规定的设计规范和建设标准设计和建设中小学校、幼儿园", .require⟩
theorem cases_b0480dd66ff8_13 : Cases norm_b0480dd66ff8_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　任何单位和个人不得擅自改变中小学校、幼儿园的规划用地性质。 -/
def norm_b0480dd66ff8_20 : Norm := ⟨"任何单位和个人", "擅自改变中小学校、幼儿园的规划用地性质", .forbid⟩
theorem cases_b0480dd66ff8_20 : Cases norm_b0480dd66ff8_20 .opposed .aligned := prohibition _ _

/- 《南宁市五象岭保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0
-/
/- 原文节选　第九条　五象岭保护管理机构应当在五象岭保护范围边界及核心保护区、现状控制区和综合利用区之间设立永久性界桩或者其他边界标识。 -/
def norm_ae646ead47a4_9 : Norm := ⟨"五象岭保护管理机构", "在五象岭保护范围边界及核心保护区、现状控制区和综合利用区之间设立永久性界桩或者其他边界标识", .require⟩
theorem cases_ae646ead47a4_9 : Cases norm_ae646ead47a4_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　五象岭保护管理机构应当对五象岭保护范围内的植被、水体、地形地貌、野生动物等资源进行调查，并建立数据档案。 -/
def norm_ae646ead47a4_10 : Norm := ⟨"五象岭保护管理机构", "对五象岭保护范围内的植被、水体、地形地貌、野生动物等资源进行调查，并建立数据档案", .require⟩
theorem cases_ae646ead47a4_10 : Cases norm_ae646ead47a4_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　五象岭保护管理机构应当采取生态修复、优化树种结构、有害生物防控等措施，提高森林资源的生态价值。 -/
def norm_ae646ead47a4_11 : Norm := ⟨"五象岭保护管理机构", "采取生态修复、优化树种结构、有害生物防控等措施，提高森林资源的生态价值", .require⟩
theorem cases_ae646ead47a4_11 : Cases norm_ae646ead47a4_11 .aligned .opposed := obligation _ _

/- 《南宁市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e
-/
/- 原文节选　第四条　市人民政府应当将会展业发展纳入国民经济和社会发展规划，制定促进会展业发展的政策措施，建立会展业发展议事协调机制，将促进会展业发展所需工作经费列入本级预算。 -/
def norm_b283db976a91_4 : Norm := ⟨"市人民政府", "将会展业发展纳入国民经济和社会发展规划，制定促进会展业发展的政策措施，建立会展业发展议事协调机制，将促进会展业发展所需工作经费列入本级预算", .require⟩
theorem cases_b283db976a91_4 : Cases norm_b283db976a91_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当依托中国—东盟博览会、中国—东盟商务与投资峰会，深化国际会展和经贸交流合作，主动融入“一带一路”、粤港澳大湾区、长江经济带、成渝地区双城经济圈和西部陆海新通道等重大战略，加强区域联动、扩大开放合作、推动产业发展、提升城市品质，推进区域性国际会展城市建设。 -/
def norm_b283db976a91_6 : Norm := ⟨"市人民政府", "依托中国—东盟博览会、中国—东盟商务与投资峰会，深化国际会展和经贸交流合作，主动融入“一带一路”、粤港澳大湾区、长江经济带、成渝地区双城经济圈和西部陆海新通道等重大战略，加强区域联动、扩大开放合作、推动产业发展、提升城市品质，推进区域性国际会展城市建设", .require⟩
theorem cases_b283db976a91_6 : Cases norm_b283db976a91_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　会展行业协会应当加强行业自律，引导行业规范运营，协助引进品牌会展企业和会展项目，推动行业公平竞争、有序发展。 -/
def norm_b283db976a91_7 : Norm := ⟨"会展行业协会", "加强行业自律，引导行业规范运营，协助引进品牌会展企业和会展项目，推动行业公平竞争、有序发展", .require⟩
theorem cases_b283db976a91_7 : Cases norm_b283db976a91_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府商务部门应当编制会展业发展规划，报市人民政府批准后，向社会公布并组织实施。 -/
def norm_b283db976a91_8 : Norm := ⟨"市人民政府商务部门", "编制会展业发展规划，报市人民政府批准后，向社会公布并组织实施", .require⟩
theorem cases_b283db976a91_8 : Cases norm_b283db976a91_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当建立会展业人才培养和引进机制，支持引进高层次、紧缺型会展人才，组建会展专家智库，为会展业高质量发展提供智力支持。 -/
def norm_b283db976a91_12 : Norm := ⟨"市人民政府", "建立会展业人才培养和引进机制，支持引进高层次、紧缺型会展人才，组建会展专家智库，为会展业高质量发展提供智力支持", .require⟩
theorem cases_b283db976a91_12 : Cases norm_b283db976a91_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当发挥中国—东盟博览会、中国—东盟商务与投资峰会等品牌效应，借助南宁国际民歌艺术节和“壮族三月三”民族节日等特色节庆优势，整合传统媒体与新媒体资源，通过品牌宣传、城市推广、招商推介、经贸交流等方式推介宣传南宁城市会展形象，提升“南宁会展”的品牌知名度。 -/
def norm_b283db976a91_15 : Norm := ⟨"市人民政府", "发挥中国—东盟博览会、中国—东盟商务与投资峰会等品牌效应，借助南宁国际民歌艺术节和“壮族三月三”民族节日等特色节庆优势，整合传统媒体与新媒体资源，通过品牌宣传、城市推广、招商推介、经贸交流等方式推介宣传南宁城市会展形象，提升“南宁会展”的品牌知名度", .require⟩
theorem cases_b283db976a91_15 : Cases norm_b283db976a91_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府应当对重大会展活动实施保障，组织开展安全管理、服务保障、应急救援等工作，保障会展活动正常进行。 -/
def norm_b283db976a91_27 : Norm := ⟨"市人民政府", "对重大会展活动实施保障，组织开展安全管理、服务保障、应急救援等工作，保障会展活动正常进行", .require⟩
theorem cases_b283db976a91_27 : Cases norm_b283db976a91_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　举办单位应当在会展场馆设置投诉处理点，并在场馆明显位置公布公安、商务、市场监督管理等有关部门的投诉举报电话。 -/
def norm_b283db976a91_29 : Norm := ⟨"举办单位", "在会展场馆设置投诉处理点，并在场馆明显位置公布公安、商务、市场监督管理等有关部门的投诉举报电话", .require⟩
theorem cases_b283db976a91_29 : Cases norm_b283db976a91_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　举办单位应当依法做好知识产权保护工作，在参展合同中约定知识产权保护条款。 -/
def norm_b283db976a91_30 : Norm := ⟨"举办单位", "依法做好知识产权保护工作，在参展合同中约定知识产权保护条款", .require⟩
theorem cases_b283db976a91_30 : Cases norm_b283db976a91_30 .aligned .opposed := obligation _ _

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
-/
/- 原文节选　第八条　市公安机关交通管理部门应当建立全市统一的停车信息管理系统，并与城市管理综合行政执法等部门共享管理信息，发布停车引导信息。 -/
def norm_22daafd5699d_8 : Norm := ⟨"市公安机关交通管理部门", "建立全市统一的停车信息管理系统，并与城市管理综合行政执法等部门共享管理信息，发布停车引导信息", .require⟩
theorem cases_22daafd5699d_8 : Cases norm_22daafd5699d_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市自然资源管理部门和公安机关交通管理部门应当会同发展改革、交通运输、市政园林等部门，根据国土空间规划、城市综合交通体系规划以及交通需求状况，科学合理编制停车场专项规划，经市人民政府批准后实施。 -/
def norm_22daafd5699d_9 : Norm := ⟨"市自然资源管理部门和公安机关交通管理部门", "会同发展改革、交通运输、市政园林等部门，根据国土空间规划、城市综合交通体系规划以及交通需求状况，科学合理编制停车场专项规划，经市人民政府批准后实施", .require⟩
theorem cases_22daafd5699d_9 : Cases norm_22daafd5699d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市自然资源管理部门应当会同公安机关交通管理部门、市政园林部门综合考虑人口规模和密度、土地开发强度、车辆保有量、道路交通承载能力和公共交通服务水平等因素，制定建设项目停车位配建标准，并向社会公布。 -/
def norm_22daafd5699d_12 : Norm := ⟨"市自然资源管理部门", "会同公安机关交通管理部门、市政园林部门综合考虑人口规模和密度、土地开发强度、车辆保有量、道路交通承载能力和公共交通服务水平等因素，制定建设项目停车位配建标准，并向社会公布", .require⟩
theorem cases_22daafd5699d_12 : Cases norm_22daafd5699d_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　提供互联网停车服务的经营者应当建立共享停车服务管理制度，与停车位提供者和停放者约定服务内容、各方权利义务，并按照要求将停车位信息、收费标准等服务信息上传至停车信息管理系统。 -/
def norm_22daafd5699d_30 : Norm := ⟨"提供互联网停车服务的经营者", "建立共享停车服务管理制度，与停车位提供者和停放者约定服务内容、各方权利义务，并按照要求将停车位信息、收费标准等服务信息上传至停车信息管理系统", .require⟩
theorem cases_22daafd5699d_30 : Cases norm_22daafd5699d_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　任何单位和个人不得设置车位锁、专用牌等妨碍道路停车位正常使用的障碍物。 -/
def norm_22daafd5699d_40 : Norm := ⟨"任何单位和个人", "设置车位锁、专用牌等妨碍道路停车位正常使用的障碍物", .forbid⟩
theorem cases_22daafd5699d_40 : Cases norm_22daafd5699d_40 .opposed .aligned := prohibition _ _

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
-/
/- 原文节选　第六条　市人民政府应当建立全域旅游宣传推广机制，推广本市旅游形象。 -/
def norm_3a54d505a63c_6 : Norm := ⟨"市人民政府", "建立全域旅游宣传推广机制，推广本市旅游形象", .require⟩
theorem cases_3a54d505a63c_6 : Cases norm_3a54d505a63c_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　旅游行业协会应当开展行业自律和行业管理活动，发挥服务、引导、协调和监督作用。 -/
def norm_3a54d505a63c_7 : Norm := ⟨"旅游行业协会", "开展行业自律和行业管理活动，发挥服务、引导、协调和监督作用", .require⟩
theorem cases_3a54d505a63c_7 : Cases norm_3a54d505a63c_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当推动与东盟、粤港澳大湾区、西部陆海新通道节点城市等区域的旅游合作，加强旅游资源开发、旅游线路设计和市场联合推广等方面的交流合作。 -/
def norm_3a54d505a63c_8 : Norm := ⟨"市人民政府", "推动与东盟、粤港澳大湾区、西部陆海新通道节点城市等区域的旅游合作，加强旅游资源开发、旅游线路设计和市场联合推广等方面的交流合作", .require⟩
theorem cases_3a54d505a63c_8 : Cases norm_3a54d505a63c_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当依托中国---东盟博览会永久举办地优势，鼓励和支持举办国际博览会、交易会、文化艺术交流会、学术研讨会等，促进会展商务旅游国际化。 -/
def norm_3a54d505a63c_16 : Norm := ⟨"市人民政府", "依托中国---东盟博览会永久举办地优势，鼓励和支持举办国际博览会、交易会、文化艺术交流会、学术研讨会等，促进会展商务旅游国际化", .require⟩
theorem cases_3a54d505a63c_16 : Cases norm_3a54d505a63c_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当加快环湖、沿江、绕山、穿城绿廊建设，构建郊野---城区---社区三级绿道网络，提升城市公园绿地的旅游服务功能，完善体育健身设施、便民设施等休闲服务设施，拓展城市公共休闲旅游空间。 -/
def norm_3a54d505a63c_19 : Norm := ⟨"市人民政府", "加快环湖、沿江、绕山、穿城绿廊建设，构建郊野---城区---社区三级绿道网络，提升城市公园绿地的旅游服务功能，完善体育健身设施、便民设施等休闲服务设施，拓展城市公共休闲旅游空间", .require⟩
theorem cases_3a54d505a63c_19 : Cases norm_3a54d505a63c_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府应当支持各类主体依法拓展入境旅游市场，发展离境免税购物业务，协调海关、边防检查、检验检疫、口岸签证等部门，为旅游者提供高效便捷的出入境服务，促进出入境旅游发展。 -/
def norm_3a54d505a63c_28 : Norm := ⟨"市人民政府", "支持各类主体依法拓展入境旅游市场，发展离境免税购物业务，协调海关、边防检查、检验检疫、口岸签证等部门，为旅游者提供高效便捷的出入境服务，促进出入境旅游发展", .require⟩
theorem cases_3a54d505a63c_28 : Cases norm_3a54d505a63c_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　旅游主管部门应当会同公安、交通运输等部门在通往景区景点的道路设置旅游指示标识，并根据需要及时更新、增补。 -/
def norm_3a54d505a63c_32 : Norm := ⟨"旅游主管部门", "会同公安、交通运输等部门在通往景区景点的道路设置旅游指示标识，并根据需要及时更新、增补", .require⟩
theorem cases_3a54d505a63c_32 : Cases norm_3a54d505a63c_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　旅游主管部门应当会同有关部门在主要旅游景区、交通枢纽站点、商业中心等建设旅游集散中心和游客服务中心，形成多层级旅游集散与服务网络，为旅游者提供旅游信息咨询、交通换乘、旅游商品销售、旅游投诉、物品寄存、旅游救援等服务。 -/
def norm_3a54d505a63c_35 : Norm := ⟨"旅游主管部门", "会同有关部门在主要旅游景区、交通枢纽站点、商业中心等建设旅游集散中心和游客服务中心，形成多层级旅游集散与服务网络，为旅游者提供旅游信息咨询、交通换乘、旅游商品销售、旅游投诉、物品寄存、旅游救援等服务", .require⟩
theorem cases_3a54d505a63c_35 : Cases norm_3a54d505a63c_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　旅游主管部门应当建立和完善旅游市场诚信体系，依法将旅游经营者资质、经营服务质量、旅游经营者和从业人员的相关信用信息等纳入旅游市场诚信体系。 -/
def norm_3a54d505a63c_42 : Norm := ⟨"旅游主管部门", "建立和完善旅游市场诚信体系，依法将旅游经营者资质、经营服务质量、旅游经营者和从业人员的相关信用信息等纳入旅游市场诚信体系", .require⟩
theorem cases_3a54d505a63c_42 : Cases norm_3a54d505a63c_42 .aligned .opposed := obligation _ _

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
-/
/- 原文节选　第三十三条　公园管理机构应当根据需要配备专职或者兼职的安全管理人员，制定安全管理制度和突发事件应急预案，并定期进行应急演练。 -/
def norm_53f630ee850d_33 : Norm := ⟨"公园管理机构", "根据需要配备专职或者兼职的安全管理人员，制定安全管理制度和突发事件应急预案，并定期进行应急演练", .require⟩
theorem cases_53f630ee850d_33 : Cases norm_53f630ee850d_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　公园管理机构应当公布公园游客容量。 -/
def norm_53f630ee850d_34 : Norm := ⟨"公园管理机构", "公布公园游客容量", .require⟩
theorem cases_53f630ee850d_34 : Cases norm_53f630ee850d_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　公园管理机构应当根据国家有关规定对公园内的设备、设施进行质量和安全检查，并定期维护，使其保持完好、安全。 -/
def norm_53f630ee850d_35 : Norm := ⟨"公园管理机构", "根据国家有关规定对公园内的设备、设施进行质量和安全检查，并定期维护，使其保持完好、安全", .require⟩
theorem cases_53f630ee850d_35 : Cases norm_53f630ee850d_35 .aligned .opposed := obligation _ _

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
-/
/- 原文节选　第二十一条　各级人民政府应当扶持公益林周边居民开发和使用生态能源。 -/
def norm_849f0217b32c_21 : Norm := ⟨"各级人民政府", "扶持公益林周边居民开发和使用生态能源", .require⟩
theorem cases_849f0217b32c_21 : Cases norm_849f0217b32c_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当对财政困难的县（区）的公益林保护给予适当扶持。 -/
def norm_849f0217b32c_26 : Norm := ⟨"市人民政府", "对财政困难的县（区）的公益林保护给予适当扶持", .require⟩
theorem cases_849f0217b32c_26 : Cases norm_849f0217b32c_26 .aligned .opposed := obligation _ _

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
-/
/- 原文节选　第三条　市人民政府应当加强对本行政区域内农贸市场管理工作的组织领导，建立协调机制，研究解决农贸市场管理中的重大问题。 -/
def norm_2a2244430007_3 : Norm := ⟨"市人民政府", "加强对本行政区域内农贸市场管理工作的组织领导，建立协调机制，研究解决农贸市场管理中的重大问题", .require⟩
theorem cases_2a2244430007_3 : Cases norm_2a2244430007_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　农贸市场行业协会应当加强行业自律，建立健全行业规范，推动行业诚信建设，引导、督促本行业经营者依法经营。 -/
def norm_2a2244430007_6 : Norm := ⟨"农贸市场行业协会", "加强行业自律，建立健全行业规范，推动行业诚信建设，引导、督促本行业经营者依法经营", .require⟩
theorem cases_2a2244430007_6 : Cases norm_2a2244430007_6 .aligned .opposed := obligation _ _

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
-/
/- 原文节选　第七条　市人民政府应当根据区域特点、社会公众出行需求，编制出租汽车行业发展规划，促进巡游车转型升级和网约车管理创新，科学确定出租汽车运力规模，建立运力动态监测和调整机制，适应市场发展需要。 -/
def norm_402b60b11e76_7 : Norm := ⟨"市人民政府", "根据区域特点、社会公众出行需求，编制出租汽车行业发展规划，促进巡游车转型升级和网约车管理创新，科学确定出租汽车运力规模，建立运力动态监测和调整机制，适应市场发展需要", .require⟩
theorem cases_402b60b11e76_7 : Cases norm_402b60b11e76_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　出租汽车行业协会应当加强行业自律，教育和督促会员单位遵守法律、法规和职业规范，提升服务质量，促进行业健康发展。 -/
def norm_402b60b11e76_8 : Norm := ⟨"出租汽车行业协会", "加强行业自律，教育和督促会员单位遵守法律、法规和职业规范，提升服务质量，促进行业健康发展", .require⟩
theorem cases_402b60b11e76_8 : Cases norm_402b60b11e76_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　公安机关应当配合交通运输主管部门及时核查本条例第十九条第四项规定的信息，并将核查结果在三个工作日内反馈交通运输主管部门。 -/
def norm_402b60b11e76_20 : Norm := ⟨"公安机关", "配合交通运输主管部门及时核查本条例第十九条第四项规定的信息，并将核查结果在三个工作日内反馈交通运输主管部门", .require⟩
theorem cases_402b60b11e76_20 : Cases norm_402b60b11e76_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　出租汽车企业应当制定突发事件应急预案。 -/
def norm_402b60b11e76_27 : Norm := ⟨"出租汽车企业", "制定突发事件应急预案", .require⟩
theorem cases_402b60b11e76_27 : Cases norm_402b60b11e76_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　巡游车企业应当合理安排驾驶员交接班时间，避开早、晚客流高峰交接班。 -/
def norm_402b60b11e76_32 : Norm := ⟨"巡游车企业", "合理安排驾驶员交接班时间，避开早、晚客流高峰交接班", .require⟩
theorem cases_402b60b11e76_32 : Cases norm_402b60b11e76_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　公安机关交通管理部门应当会同自然资源、交通运输等部门综合道路条件、车流量、人流量等因素，在主、次干道两侧、轨道交通出入口合理规划和设置巡游车上下客站，供巡游车上下乘客并即停即走。 -/
def norm_402b60b11e76_35 : Norm := ⟨"公安机关交通管理部门", "会同自然资源、交通运输等部门综合道路条件、车流量、人流量等因素，在主、次干道两侧、轨道交通出入口合理规划和设置巡游车上下客站，供巡游车上下乘客并即停即走", .require⟩
theorem cases_402b60b11e76_35 : Cases norm_402b60b11e76_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市交通运输主管部门应当建立出租汽车服务管理信息系统，与出租汽车企业信息平台互联互通，实现指挥调度、服务评价和行业监管的信息化。 -/
def norm_402b60b11e76_42 : Norm := ⟨"市交通运输主管部门", "建立出租汽车服务管理信息系统，与出租汽车企业信息平台互联互通，实现指挥调度、服务评价和行业监管的信息化", .require⟩
theorem cases_402b60b11e76_42 : Cases norm_402b60b11e76_42 .aligned .opposed := obligation _ _

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
-/
/- 原文节选　第十一条　市人民政府应当定期组织县（市、区）人民政府开展历史文化街区和历史建筑普查工作。 -/
def norm_341b2698eb44_11 : Norm := ⟨"市人民政府", "定期组织县（市、区）人民政府开展历史文化街区和历史建筑普查工作", .require⟩
theorem cases_341b2698eb44_11 : Cases norm_341b2698eb44_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市人民政府文化广电和旅游部门应当统筹本市历史文化街区和历史建筑旅游资源，组织收集、整理红色文化、民族文化、生态文化以及其他文化元素，挖掘其历史故事、文化价值和精神内涵，促进历史文化资源保护与旅游业融合发展。 -/
def norm_341b2698eb44_38 : Norm := ⟨"市人民政府文化广电和旅游部门", "统筹本市历史文化街区和历史建筑旅游资源，组织收集、整理红色文化、民族文化、生态文化以及其他文化元素，挖掘其历史故事、文化价值和精神内涵，促进历史文化资源保护与旅游业融合发展", .require⟩
theorem cases_341b2698eb44_38 : Cases norm_341b2698eb44_38 .aligned .opposed := obligation _ _

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
-/
/- 原文节选　第六条　市管廊主管部门应当会同相关部门编制城市管廊专项规划，报市人民政府批准后实施。 -/
def norm_a61a62e2ed06_6 : Norm := ⟨"市管廊主管部门", "会同相关部门编制城市管廊专项规划，报市人民政府批准后实施", .require⟩
theorem cases_a61a62e2ed06_6 : Cases norm_a61a62e2ed06_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市管廊主管部门应当编制城市管廊五年建设规划和年度建设计划，征求有关部门和管线等相关单位的意见后，报市人民政府批准实施。 -/
def norm_a61a62e2ed06_8 : Norm := ⟨"市管廊主管部门", "编制城市管廊五年建设规划和年度建设计划，征求有关部门和管线等相关单位的意见后，报市人民政府批准实施", .require⟩
theorem cases_a61a62e2ed06_8 : Cases norm_a61a62e2ed06_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　管廊建设单位应当在管廊建设工程验收合格后三个月内，向城建档案管理机构和管廊运营单位移交竣工档案、测绘成果及其电子文件等资料。 -/
def norm_a61a62e2ed06_14 : Norm := ⟨"管廊建设单位", "在管廊建设工程验收合格后三个月内，向城建档案管理机构和管廊运营单位移交竣工档案、测绘成果及其电子文件等资料", .require⟩
theorem cases_a61a62e2ed06_14 : Cases norm_a61a62e2ed06_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　管廊运营单位应当与入廊管线单位签订协议，明确管线入廊的种类、时间、费用以及双方的权利和义务。 -/
def norm_a61a62e2ed06_17 : Norm := ⟨"管廊运营单位", "与入廊管线单位签订协议，明确管线入廊的种类、时间、费用以及双方的权利和义务", .require⟩
theorem cases_a61a62e2ed06_17 : Cases norm_a61a62e2ed06_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　管廊运营单位应当建立管廊信息管理系统，负责管廊及入廊管线空间地理信息的收集、储存，以及系统的运行维护和动态管理。 -/
def norm_a61a62e2ed06_27 : Norm := ⟨"管廊运营单位", "建立管廊信息管理系统，负责管廊及入廊管线空间地理信息的收集、储存，以及系统的运行维护和动态管理", .require⟩
theorem cases_a61a62e2ed06_27 : Cases norm_a61a62e2ed06_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　管廊主管部门应当加强对管廊运营维护的指导、检查和监督，并对运营服务质量进行考核。 -/
def norm_a61a62e2ed06_29 : Norm := ⟨"管廊主管部门", "加强对管廊运营维护的指导、检查和监督，并对运营服务质量进行考核", .require⟩
theorem cases_a61a62e2ed06_29 : Cases norm_a61a62e2ed06_29 .aligned .opposed := obligation _ _

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
-/
/- 原文节选　第四条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_1cf7b48db569_4 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_1cf7b48db569_4 : Cases norm_1cf7b48db569_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民代表大会常务委员会应当在每届常务委员会任期的第一年制定立法规划，在每年第一季度制定年度立法计划。 -/
def norm_1cf7b48db569_10 : Norm := ⟨"市人民代表大会常务委员会", "在每届常务委员会任期的第一年制定立法规划，在每年第一季度制定年度立法计划", .require⟩
theorem cases_1cf7b48db569_10 : Cases norm_1cf7b48db569_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　法规草案起草单位应当制定起草工作方案，并报送市人民代表大会有关的专门委员会及常务委员会法制工作机构。 -/
def norm_1cf7b48db569_14 : Norm := ⟨"法规草案起草单位", "制定起草工作方案，并报送市人民代表大会有关的专门委员会及常务委员会法制工作机构", .require⟩
theorem cases_1cf7b48db569_14 : Cases norm_1cf7b48db569_14 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　市人民代表大会及其常务委员会应当在地方性法规立项、起草、审议等过程中开展立法工作协商，广泛听取各方面意见，根据需要征求政协委员、民主党派、工商联、无党派人士、人民团体、社会组织的意见建议。 -/
def norm_1cf7b48db569_66 : Norm := ⟨"市人民代表大会及其常务委员会", "在地方性法规立项、起草、审议等过程中开展立法工作协商，广泛听取各方面意见，根据需要征求政协委员、民主党派、工商联、无党派人士、人民团体、社会组织的意见建议", .require⟩
theorem cases_1cf7b48db569_66 : Cases norm_1cf7b48db569_66 .aligned .opposed := obligation _ _

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
-/
/- 原文节选　第五条　市人民政府应当将城市供水节水纳入国民经济和社会发展计划，实行统一规划、合理布局、协调发展。 -/
def norm_517714ca337b_5 : Norm := ⟨"市人民政府", "将城市供水节水纳入国民经济和社会发展计划，实行统一规划、合理布局、协调发展", .require⟩
theorem cases_517714ca337b_5 : Cases norm_517714ca337b_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当建立城市供水安全保障体系，规划建设城市应急水源并连接城市公共供水管网，确保城市供水安全。 -/
def norm_517714ca337b_6 : Norm := ⟨"市人民政府", "建立城市供水安全保障体系，规划建设城市应急水源并连接城市公共供水管网，确保城市供水安全", .require⟩
theorem cases_517714ca337b_6 : Cases norm_517714ca337b_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市供水节水行政主管部门应当会同有关部门，根据本市城市总体规划、土地利用规划和经济社会发展需要，编制城市供水、节水专项规划，并按照规定报批后实施。 -/
def norm_517714ca337b_7 : Norm := ⟨"市供水节水行政主管部门", "会同有关部门，根据本市城市总体规划、土地利用规划和经济社会发展需要，编制城市供水、节水专项规划，并按照规定报批后实施", .require⟩
theorem cases_517714ca337b_7 : Cases norm_517714ca337b_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　供水节水行政主管部门应当加强对城市供水水质的监测并按照规定进行抽检，逐步实现城市供水水质在线监测。 -/
def norm_517714ca337b_14 : Norm := ⟨"供水节水行政主管部门", "加强对城市供水水质的监测并按照规定进行抽检，逐步实现城市供水水质在线监测", .require⟩
theorem cases_517714ca337b_14 : Cases norm_517714ca337b_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　城市供水企业应当与用户签订供水用水合同。 -/
def norm_517714ca337b_17 : Norm := ⟨"城市供水企业", "与用户签订供水用水合同", .require⟩
theorem cases_517714ca337b_17 : Cases norm_517714ca337b_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　计划用水单位应当按照年度用水计划用水。 -/
def norm_517714ca337b_22 : Norm := ⟨"计划用水单位", "按照年度用水计划用水", .require⟩
theorem cases_517714ca337b_22 : Cases norm_517714ca337b_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市供水节水行政主管部门应当定期向社会公布节水型生活用水器具指引名录以及国家、自治区明令淘汰的用水设施设备和器具名录。 -/
def norm_517714ca337b_26 : Norm := ⟨"市供水节水行政主管部门", "定期向社会公布节水型生活用水器具指引名录以及国家、自治区明令淘汰的用水设施设备和器具名录", .require⟩
theorem cases_517714ca337b_26 : Cases norm_517714ca337b_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　工业企业应当提高工业用水重复利用率，减少污水排放量。 -/
def norm_517714ca337b_29 : Norm := ⟨"工业企业", "提高工业用水重复利用率，减少污水排放量", .require⟩
theorem cases_517714ca337b_29 : Cases norm_517714ca337b_29 .aligned .opposed := obligation _ _

/- 《南宁市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189a98fc5ff4050
-/
/- 原文节选　第九条　市市政设施行政主管部门应当在城市桥梁安全保护区设置区域保护标志。 -/
def norm_3146eda80855_9 : Norm := ⟨"市市政设施行政主管部门", "在城市桥梁安全保护区设置区域保护标志", .require⟩
theorem cases_3146eda80855_9 : Cases norm_3146eda80855_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　城市桥梁维护管理机构应当按照招标投标的规定选择符合条件的养护维修作业单位承担城市桥梁的养护、维修工作。 -/
def norm_3146eda80855_12 : Norm := ⟨"城市桥梁维护管理机构", "按照招标投标的规定选择符合条件的养护维修作业单位承担城市桥梁的养护、维修工作", .require⟩
theorem cases_3146eda80855_12 : Cases norm_3146eda80855_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市政设施行政主管部门应当制定城市桥梁的突发事件应急预案。 -/
def norm_3146eda80855_14 : Norm := ⟨"市政设施行政主管部门", "制定城市桥梁的突发事件应急预案", .require⟩
theorem cases_3146eda80855_14 : Cases norm_3146eda80855_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市市政设施行政主管部门应当建立、健全城市桥梁检测评估制度，督促城市桥梁维护管理机构按照国家有关规定对其所管辖的城市桥梁进行安全检测评估，并将城市桥梁的检测评估结果及评定的技术等级及时归档。 -/
def norm_3146eda80855_15 : Norm := ⟨"市市政设施行政主管部门", "建立、健全城市桥梁检测评估制度，督促城市桥梁维护管理机构按照国家有关规定对其所管辖的城市桥梁进行安全检测评估，并将城市桥梁的检测评估结果及评定的技术等级及时归档", .require⟩
theorem cases_3146eda80855_15 : Cases norm_3146eda80855_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市市政设施行政主管部门应当逐步建立跨邕江桥梁健康监测系统，由城市桥梁维护管理机构负责对桥梁安全情况实施监测。 -/
def norm_3146eda80855_16 : Norm := ⟨"市市政设施行政主管部门", "逐步建立跨邕江桥梁健康监测系统，由城市桥梁维护管理机构负责对桥梁安全情况实施监测", .require⟩
theorem cases_3146eda80855_16 : Cases norm_3146eda80855_16 .aligned .opposed := obligation _ _

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
-/
/- 原文节选　第五条　市人民政府应当加强对城市轨道交通建设工作的领导，并确定专门机构负责统筹、协调城市轨道交通规划和建设管理中的重大事项。 -/
def norm_809b243de5be_5 : Norm := ⟨"市人民政府", "加强对城市轨道交通建设工作的领导，并确定专门机构负责统筹、协调城市轨道交通规划和建设管理中的重大事项", .require⟩
theorem cases_809b243de5be_5 : Cases norm_809b243de5be_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市交通运输行政主管部门应当制定并公布城市轨道交通运营服务规范和乘客守则，指导和监督城市轨道交通运营活动，并进行运营服务质量考核。 -/
def norm_809b243de5be_27 : Norm := ⟨"市交通运输行政主管部门", "制定并公布城市轨道交通运营服务规范和乘客守则，指导和监督城市轨道交通运营活动，并进行运营服务质量考核", .require⟩
theorem cases_809b243de5be_27 : Cases norm_809b243de5be_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市公安机关应当会同市交通运输行政主管部门、城市轨道交通运营单位制定城市轨道交通安全检查设施设备和监控设施设备设置标准、人员配备标准、检查分类分级标准及操作规范。 -/
def norm_809b243de5be_31 : Norm := ⟨"市公安机关", "会同市交通运输行政主管部门、城市轨道交通运营单位制定城市轨道交通安全检查设施设备和监控设施设备设置标准、人员配备标准、检查分类分级标准及操作规范", .require⟩
theorem cases_809b243de5be_31 : Cases norm_809b243de5be_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市人民政府应当制定处置城市轨道交通突发事件应急预案，建立应急处置联动机制。 -/
def norm_809b243de5be_40 : Norm := ⟨"市人民政府", "制定处置城市轨道交通突发事件应急预案，建立应急处置联动机制", .require⟩
theorem cases_809b243de5be_40 : Cases norm_809b243de5be_40 .aligned .opposed := obligation _ _

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
-/
/- 原文节选　第四条　城镇排水主管部门应当会同发展改革、自然资源、生态环境、水利等有关部门，根据国民经济和社会发展规划、国土空间规划、水污染防治规划和防洪规划编制城镇排水与污水处理规划，并与环境保护规划、水资源规划、海绵城市规划、地下空间开发利用规划等专项规划相衔接。 -/
def norm_67da9d6cf326_4 : Norm := ⟨"城镇排水主管部门", "会同发展改革、自然资源、生态环境、水利等有关部门，根据国民经济和社会发展规划、国土空间规划、水污染防治规划和防洪规划编制城镇排水与污水处理规划，并与环境保护规划、水资源规划、海绵城市规划、地下空间开发利用规划等专项规划相衔接", .require⟩
theorem cases_67da9d6cf326_4 : Cases norm_67da9d6cf326_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　城镇排水主管部门应当建立城镇排水设施地理信息系统，实行信息化管理，逐步完善排水管网等设施数据动态更新机制，确保系统数据的时效性与准确性。 -/
def norm_67da9d6cf326_11 : Norm := ⟨"城镇排水主管部门", "建立城镇排水设施地理信息系统，实行信息化管理，逐步完善排水管网等设施数据动态更新机制，确保系统数据的时效性与准确性", .require⟩
theorem cases_67da9d6cf326_11 : Cases norm_67da9d6cf326_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　城镇排水主管部门应当按照城镇排水与污水处理规划的要求，加强城镇低洼区域等易涝点的治理，开展重点部位雨量和积水深度监测，组织城镇排水与污水处理设施检查。 -/
def norm_67da9d6cf326_12 : Norm := ⟨"城镇排水主管部门", "按照城镇排水与污水处理规划的要求，加强城镇低洼区域等易涝点的治理，开展重点部位雨量和积水深度监测，组织城镇排水与污水处理设施检查", .require⟩
theorem cases_67da9d6cf326_12 : Cases norm_67da9d6cf326_12 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　城镇污水处理设施维护运营单位不得擅自停止设施运行或者减少污水的处理。 -/
def norm_67da9d6cf326_19 : Norm := ⟨"城镇污水处理设施维护运营单位", "擅自停止设施运行或者减少污水的处理", .forbid⟩
theorem cases_67da9d6cf326_19 : Cases norm_67da9d6cf326_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　城镇排水主管部门应当建立、健全对城镇排水与污水处理设施维护运营单位的监督考核制度，对城镇排水与污水处理设施运行情况、成本核算、设施维护、污泥处理处置等进行全过程监管，并将监督考核情况定期向社会公布。 -/
def norm_67da9d6cf326_21 : Norm := ⟨"城镇排水主管部门", "建立、健全对城镇排水与污水处理设施维护运营单位的监督考核制度，对城镇排水与污水处理设施运行情况、成本核算、设施维护、污泥处理处置等进行全过程监管，并将监督考核情况定期向社会公布", .require⟩
theorem cases_67da9d6cf326_21 : Cases norm_67da9d6cf326_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　任何单位和个人不得擅自拆除、改动城镇排水与污水处理设施。 -/
def norm_67da9d6cf326_25 : Norm := ⟨"任何单位和个人", "擅自拆除、改动城镇排水与污水处理设施", .forbid⟩
theorem cases_67da9d6cf326_25 : Cases norm_67da9d6cf326_25 .opposed .aligned := prohibition _ _

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
-/
/- 原文节选　第七条　大明山所在地的村民委员会应当配合做好大明山生态保护工作，鼓励村民委员会将大明山生态保护纳入村规民约中。 -/
def norm_594d0714b7a3_7 : Norm := ⟨"大明山所在地的村民委员会", "配合做好大明山生态保护工作，鼓励村民委员会将大明山生态保护纳入村规民约中", .require⟩
theorem cases_594d0714b7a3_7 : Cases norm_594d0714b7a3_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当建立健全大明山生态保护绩效考核制度，实行自然资源离任审计和生态环境损害责任终身追究制度。 -/
def norm_594d0714b7a3_9 : Norm := ⟨"市人民政府", "建立健全大明山生态保护绩效考核制度，实行自然资源离任审计和生态环境损害责任终身追究制度", .require⟩
theorem cases_594d0714b7a3_9 : Cases norm_594d0714b7a3_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　大明山保护管理机构应当会同市自然资源、生态环境、林业、水利、文化广电和旅游等有关部门以及大明山所在地的县（区）人民政府，组织编制大明山保护总体规划和详细规划，报市人民政府审批后公布实施。 -/
def norm_594d0714b7a3_12 : Norm := ⟨"大明山保护管理机构", "会同市自然资源、生态环境、林业、水利、文化广电和旅游等有关部门以及大明山所在地的县（区）人民政府，组织编制大明山保护总体规划和详细规划，报市人民政府审批后公布实施", .require⟩
theorem cases_594d0714b7a3_12 : Cases norm_594d0714b7a3_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　大明山保护管理机构应当加强自然保护区科普基地（展厅、展馆）建设，完善科普设施设备，强化科普功能，普及科普知识。 -/
def norm_594d0714b7a3_18 : Norm := ⟨"大明山保护管理机构", "加强自然保护区科普基地（展厅、展馆）建设，完善科普设施设备，强化科普功能，普及科普知识", .require⟩
theorem cases_594d0714b7a3_18 : Cases norm_594d0714b7a3_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　大明山保护管理机构和大明山所在地的县（区）人民政府应当在自然保护区、自然保护小区和大明山边界统一设置界桩、界碑等保护标识和保护设施。 -/
def norm_594d0714b7a3_19 : Norm := ⟨"大明山保护管理机构和大明山所在地的县（区）人民政府", "在自然保护区、自然保护小区和大明山边界统一设置界桩、界碑等保护标识和保护设施", .require⟩
theorem cases_594d0714b7a3_19 : Cases norm_594d0714b7a3_19 .aligned .opposed := obligation _ _

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
-/
/- 原文节选　第五条　市人民政府应当建立湿地公园保护综合协调机制，协调解决湿地公园保护的重大问题。 -/
def norm_73f5c7c48a90_5 : Norm := ⟨"市人民政府", "建立湿地公园保护综合协调机制，协调解决湿地公园保护的重大问题", .require⟩
theorem cases_73f5c7c48a90_5 : Cases norm_73f5c7c48a90_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　湿地公园所在地的村民委员会应当配合做好湿地公园保护的相关工作。 -/
def norm_73f5c7c48a90_6 : Norm := ⟨"湿地公园所在地的村民委员会", "配合做好湿地公园保护的相关工作", .require⟩
theorem cases_73f5c7c48a90_6 : Cases norm_73f5c7c48a90_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当建立健全湿地公园生态保护管理绩效考核制度，实行自然资源资产离任审计和生态环境损害责任终身追究制度。 -/
def norm_73f5c7c48a90_9 : Norm := ⟨"市人民政府", "建立健全湿地公园生态保护管理绩效考核制度，实行自然资源资产离任审计和生态环境损害责任终身追究制度", .require⟩
theorem cases_73f5c7c48a90_9 : Cases norm_73f5c7c48a90_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　管理机构应当在湿地公园设置地理界标、宣传牌等保护标识，以及安全防护和环境卫生等设施。 -/
def norm_73f5c7c48a90_18 : Norm := ⟨"管理机构", "在湿地公园设置地理界标、宣传牌等保护标识，以及安全防护和环境卫生等设施", .require⟩
theorem cases_73f5c7c48a90_18 : Cases norm_73f5c7c48a90_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　管理机构应当制定专项保护方案，加强对湿地公园自然资源、生态环境和人文历史风貌资源的保护。 -/
def norm_73f5c7c48a90_19 : Norm := ⟨"管理机构", "制定专项保护方案，加强对湿地公园自然资源、生态环境和人文历史风貌资源的保护", .require⟩
theorem cases_73f5c7c48a90_19 : Cases norm_73f5c7c48a90_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　管理机构应当组织开展湿地资源调查和环境动态监测，建立湿地资源档案和环境监测数据库，加强生态风险预警。 -/
def norm_73f5c7c48a90_20 : Norm := ⟨"管理机构", "组织开展湿地资源调查和环境动态监测，建立湿地资源档案和环境监测数据库，加强生态风险预警", .require⟩
theorem cases_73f5c7c48a90_20 : Cases norm_73f5c7c48a90_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　管理机构应当根据候鸟迁徙规律，在候鸟迁徙的季节和区域，采取专项保护措施，减少人为干扰。 -/
def norm_73f5c7c48a90_22 : Norm := ⟨"管理机构", "根据候鸟迁徙规律，在候鸟迁徙的季节和区域，采取专项保护措施，减少人为干扰", .require⟩
theorem cases_73f5c7c48a90_22 : Cases norm_73f5c7c48a90_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　管理机构应当通过污染治理、植被恢复、野生动物栖息地恢复、围网拆除、有害生物防治等手段，逐步恢复湿地生态功能。 -/
def norm_73f5c7c48a90_28 : Norm := ⟨"管理机构", "通过污染治理、植被恢复、野生动物栖息地恢复、围网拆除、有害生物防治等手段，逐步恢复湿地生态功能", .require⟩
theorem cases_73f5c7c48a90_28 : Cases norm_73f5c7c48a90_28 .aligned .opposed := obligation _ _

/- 《南宁市宾阳炮龙文化保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a25582c8674d0
-/
/- 原文节选　第五条　市人民政府应当加强对宾阳炮龙文化保护工作的组织领导，协调解决重大问题。 -/
def norm_b451cc6968c0_5 : Norm := ⟨"市人民政府", "加强对宾阳炮龙文化保护工作的组织领导，协调解决重大问题", .require⟩
theorem cases_b451cc6968c0_5 : Cases norm_b451cc6968c0_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　宾阳县人民政府文化主管部门应当会同有关部门编制宾阳炮龙文化保护专项规划，经宾阳县人民政府批准后公布实施。 -/
def norm_b451cc6968c0_8 : Norm := ⟨"宾阳县人民政府文化主管部门", "会同有关部门编制宾阳炮龙文化保护专项规划，经宾阳县人民政府批准后公布实施", .require⟩
theorem cases_b451cc6968c0_8 : Cases norm_b451cc6968c0_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　宾阳县人民政府应当支持各级非物质文化遗产代表性项目的代表性传承人在宾州古城等历史文化街区以及其他适宜场所设置工作室、传习场所，常态化开展宾阳炮龙文化展示展演活动。 -/
def norm_b451cc6968c0_11 : Norm := ⟨"宾阳县人民政府", "支持各级非物质文化遗产代表性项目的代表性传承人在宾州古城等历史文化街区以及其他适宜场所设置工作室、传习场所，常态化开展宾阳炮龙文化展示展演活动", .require⟩
theorem cases_b451cc6968c0_11 : Cases norm_b451cc6968c0_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　宾阳县人民政府应当在特色文化街区、景观小品等的规划建设中体现宾阳炮龙文化要素，并将具有宾阳炮龙文化特色的经典性元素、标志性符号，合理应用于公共建筑、公共场所、交通设施等的设计、装饰。 -/
def norm_b451cc6968c0_12 : Norm := ⟨"宾阳县人民政府", "在特色文化街区、景观小品等的规划建设中体现宾阳炮龙文化要素，并将具有宾阳炮龙文化特色的经典性元素、标志性符号，合理应用于公共建筑、公共场所、交通设施等的设计、装饰", .require⟩
theorem cases_b451cc6968c0_12 : Cases norm_b451cc6968c0_12 .aligned .opposed := obligation _ _

/- 《南宁市居家社区养老服务规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2849f351e27
-/
/- 原文节选　第十三条　医疗卫生机构应当通过开通预约就诊绿色通道、提供线上线下相结合的就医服务等方式，为居家老年人提供医疗巡诊、健康管理、保健咨询、用药指导、急诊急救等服务。 -/
def norm_ee41caa27c41_13 : Norm := ⟨"医疗卫生机构", "通过开通预约就诊绿色通道、提供线上线下相结合的就医服务等方式，为居家老年人提供医疗巡诊、健康管理、保健咨询、用药指导、急诊急救等服务", .require⟩
theorem cases_ee41caa27c41_13 : Cases norm_ee41caa27c41_13 .aligned .opposed := obligation _ _

/- 《南宁市居民生活用水二次供水管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cb1a9c443ef
-/
/- 原文节选　第十四条　二次供水设施管理单位应当加强二次供水的水质管理，按照规定对水质开展常规检测，至少每六个月对贮水设施进行一次清洗消毒，并经有相应资质的水质检测机构检测合格。 -/
def norm_add27807f3fc_14 : Norm := ⟨"二次供水设施管理单位", "加强二次供水的水质管理，按照规定对水质开展常规检测，至少每六个月对贮水设施进行一次清洗消毒，并经有相应资质的水质检测机构检测合格", .require⟩
theorem cases_add27807f3fc_14 : Cases norm_add27807f3fc_14 .aligned .opposed := obligation _ _

/- 《南宁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b07ebfb7c675b
-/
/- 原文节选　第十八条　市志愿服务工作机构应当为在国务院民政部门指定的志愿服务信息系统注册登记并参加该系统发布的志愿服务项目活动的志愿者，购买志愿者人身意外伤害保险。 -/
def norm_7f8e15064049_18 : Norm := ⟨"市志愿服务工作机构", "为在国务院民政部门指定的志愿服务信息系统注册登记并参加该系统发布的志愿服务项目活动的志愿者，购买志愿者人身意外伤害保险", .require⟩
theorem cases_7f8e15064049_18 : Cases norm_7f8e15064049_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　民政部门应当建立志愿服务信息记录抽查制度，重点对志愿服务记录的真实性、合法性进行抽查，并将抽查结果向社会公开。 -/
def norm_7f8e15064049_21 : Norm := ⟨"民政部门", "建立志愿服务信息记录抽查制度，重点对志愿服务记录的真实性、合法性进行抽查，并将抽查结果向社会公开", .require⟩
theorem cases_7f8e15064049_21 : Cases norm_7f8e15064049_21 .aligned .opposed := obligation _ _

/- 《南宁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e03ae9f020521
-/
/- 原文节选　第六条　市生态环境主管部门应当组织有关行业主管部门根据环境空气质量监测数据，并结合行业特点、生产规模、地理位置、污染程度等因素，确定重点扬尘污染源单位名录，并向社会公布。 -/
def norm_24ad716a342c_6 : Norm := ⟨"市生态环境主管部门", "组织有关行业主管部门根据环境空气质量监测数据，并结合行业特点、生产规模、地理位置、污染程度等因素，确定重点扬尘污染源单位名录，并向社会公布", .require⟩
theorem cases_24ad716a342c_6 : Cases norm_24ad716a342c_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　重点扬尘污染源单位应当按照规定安装、使用扬尘在线监控设施，保证设施正常运行，并与本市扬尘治理综合管理系统联网，实现数据实时传输。 -/
def norm_24ad716a342c_7 : Norm := ⟨"重点扬尘污染源单位", "按照规定安装、使用扬尘在线监控设施，保证设施正常运行，并与本市扬尘治理综合管理系统联网，实现数据实时传输", .require⟩
theorem cases_24ad716a342c_7 : Cases norm_24ad716a342c_7 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当建立扬尘污染防治联合执法机制。 -/
def norm_24ad716a342c_17 : Norm := ⟨"市人民政府", "建立扬尘污染防治联合执法机制", .require⟩
theorem cases_24ad716a342c_17 : Cases norm_24ad716a342c_17 .aligned .opposed := obligation _ _

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
-/
/- 原文节选　第六条　村民委员会应当协助江西镇人民政府和有关部门做好古镇保护工作，教育、引导村民按照古镇保护要求，保护和合理使用古镇街巷、历史建筑等各类历史文化遗产。 -/
def norm_7983f969d207_6 : Norm := ⟨"村民委员会", "协助江西镇人民政府和有关部门做好古镇保护工作，教育、引导村民按照古镇保护要求，保护和合理使用古镇街巷、历史建筑等各类历史文化遗产", .require⟩
theorem cases_7983f969d207_6 : Cases norm_7983f969d207_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　江南区人民政府应当组织编制古镇保护规划，报自治区人民政府批准后公布。 -/
def norm_7983f969d207_8 : Norm := ⟨"江南区人民政府", "组织编制古镇保护规划，报自治区人民政府批准后公布", .require⟩
theorem cases_7983f969d207_8 : Cases norm_7983f969d207_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　古镇保护管理机构应当依据古镇保护规划设立固定标识，标明核心保护区、建设控制地带、环境协调区的范围界线，并以图示方式将保护范围向社会公示。 -/
def norm_7983f969d207_10 : Norm := ⟨"古镇保护管理机构", "依据古镇保护规划设立固定标识，标明核心保护区、建设控制地带、环境协调区的范围界线，并以图示方式将保护范围向社会公示", .require⟩
theorem cases_7983f969d207_10 : Cases norm_7983f969d207_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　古镇保护管理机构应当根据古镇保护规划，会同自然资源、住房和城乡建设、文化广电和旅游等有关部门编制古镇历史建筑和其他建筑的外部修缮技术导则，报江南区人民政府批准后公布。 -/
def norm_7983f969d207_18 : Norm := ⟨"古镇保护管理机构", "根据古镇保护规划，会同自然资源、住房和城乡建设、文化广电和旅游等有关部门编制古镇历史建筑和其他建筑的外部修缮技术导则，报江南区人民政府批准后公布", .require⟩
theorem cases_7983f969d207_18 : Cases norm_7983f969d207_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　古镇保护管理机构应当会同有关部门编制古镇户外设施设备设置导则，报江南区人民政府批准后公布。 -/
def norm_7983f969d207_24 : Norm := ⟨"古镇保护管理机构", "会同有关部门编制古镇户外设施设备设置导则，报江南区人民政府批准后公布", .require⟩
theorem cases_7983f969d207_24 : Cases norm_7983f969d207_24 .aligned .opposed := obligation _ _

/- 《南宁市昆仑关保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b
-/
/- 原文节选　第六条　市人民政府应当将昆仑关保护管理工作纳入国民经济和社会发展规划，将所需经费列入市本级预算。 -/
def norm_7ffb79c0b015_6 : Norm := ⟨"市人民政府", "将昆仑关保护管理工作纳入国民经济和社会发展规划，将所需经费列入市本级预算", .require⟩
theorem cases_7ffb79c0b015_6 : Cases norm_7ffb79c0b015_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　昆仑关管理机构应当依法组织编制昆仑关总体规划和控制性详细规划，报市人民政府批准后向社会公布。 -/
def norm_7ffb79c0b015_7 : Norm := ⟨"昆仑关管理机构", "依法组织编制昆仑关总体规划和控制性详细规划，报市人民政府批准后向社会公布", .require⟩
theorem cases_7ffb79c0b015_7 : Cases norm_7ffb79c0b015_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　昆仑关管理机构应当组织研究、发掘、收集、整理昆仑关的抗战文化、民俗文化、古关文化资料，组织调查、监测昆仑关战役遗址、遗迹、文物古迹和重要景观并建立档案。 -/
def norm_7ffb79c0b015_10 : Norm := ⟨"昆仑关管理机构", "组织研究、发掘、收集、整理昆仑关的抗战文化、民俗文化、古关文化资料，组织调查、监测昆仑关战役遗址、遗迹、文物古迹和重要景观并建立档案", .require⟩
theorem cases_7ffb79c0b015_10 : Cases norm_7ffb79c0b015_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　昆仑关管理机构应当建立健全有害生物防治、森林防火、水土保持、地质灾害防治等管理制度，制定相应的保护措施，组织落实保护责任。 -/
def norm_7ffb79c0b015_12 : Norm := ⟨"昆仑关管理机构", "建立健全有害生物防治、森林防火、水土保持、地质灾害防治等管理制度，制定相应的保护措施，组织落实保护责任", .require⟩
theorem cases_7ffb79c0b015_12 : Cases norm_7ffb79c0b015_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　昆仑关管理机构应当维护和修缮昆仑关内抗战英烈墓，并将周边散葬、无人管理或者疏于管理的抗战英烈墓迁至关内妥善安置。 -/
def norm_7ffb79c0b015_21 : Norm := ⟨"昆仑关管理机构", "维护和修缮昆仑关内抗战英烈墓，并将周边散葬、无人管理或者疏于管理的抗战英烈墓迁至关内妥善安置", .require⟩
theorem cases_7ffb79c0b015_21 : Cases norm_7ffb79c0b015_21 .aligned .opposed := obligation _ _

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
-/
/- 原文节选　第九条　机动车和非道路移动机械维修单位应当按照大气污染防治的要求和国家有关技术规范，对送修的机动车和非道路移动机械进行维修保养，使其达到规定的排放标准。 -/
def norm_3e0acf13b01c_9 : Norm := ⟨"机动车和非道路移动机械维修单位", "按照大气污染防治的要求和国家有关技术规范，对送修的机动车和非道路移动机械进行维修保养，使其达到规定的排放标准", .require⟩
theorem cases_3e0acf13b01c_9 : Cases norm_3e0acf13b01c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　交通运输管理部门应当会同生态环境主管部门建立机动车排气污染检测与维修制度，定期向社会公布本市机动车排气污染控制装置的维修企业名录。 -/
def norm_3e0acf13b01c_12 : Norm := ⟨"交通运输管理部门", "会同生态环境主管部门建立机动车排气污染检测与维修制度，定期向社会公布本市机动车排气污染控制装置的维修企业名录", .require⟩
theorem cases_3e0acf13b01c_12 : Cases norm_3e0acf13b01c_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　生态环境主管部门应当建立非道路移动机械排气污染防治数据信息系统，定期向社会公告非道路移动机械备案的相关信息。 -/
def norm_3e0acf13b01c_16 : Norm := ⟨"生态环境主管部门", "建立非道路移动机械排气污染防治数据信息系统，定期向社会公告非道路移动机械备案的相关信息", .require⟩
theorem cases_3e0acf13b01c_16 : Cases norm_3e0acf13b01c_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　任何单位和个人不得出租、出借超过国家排放标准或者排放黑烟等可见污染物的非道路移动机械。 -/
def norm_3e0acf13b01c_19 : Norm := ⟨"任何单位和个人", "出租、出借超过国家排放标准或者排放黑烟等可见污染物的非道路移动机械", .forbid⟩
theorem cases_3e0acf13b01c_19 : Cases norm_3e0acf13b01c_19 .opposed .aligned := prohibition _ _

/- 《南宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
-/
/- 原文节选　第二十五条　殡葬服务单位应当制定规范化的服务制度，并向社会公布。 -/
def norm_cb2c1575f409_25 : Norm := ⟨"殡葬服务单位", "制定规范化的服务制度，并向社会公布", .require⟩
theorem cases_cb2c1575f409_25 : Cases norm_cb2c1575f409_25 .aligned .opposed := obligation _ _

/- 《南宁市水土保持若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e5c5ee4039a
-/
/- 原文节选　第十四条　水行政主管部门应当对落实水土保持措施及履行水土流失防治义务情况进行监督检查。 -/
def norm_760497c8118b_14 : Norm := ⟨"水行政主管部门", "对落实水土保持措施及履行水土流失防治义务情况进行监督检查", .require⟩
theorem cases_760497c8118b_14 : Cases norm_760497c8118b_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　水行政主管部门和其他有关部门应当将存在水土保持违法行为的生产建设单位、施工单位以及水土保持设计、监理、监测、技术评估等单位，依法纳入信用管理，实行联合惩戒。 -/
def norm_760497c8118b_15 : Norm := ⟨"水行政主管部门和其他有关部门", "将存在水土保持违法行为的生产建设单位、施工单位以及水土保持设计、监理、监测、技术评估等单位，依法纳入信用管理，实行联合惩戒", .require⟩
theorem cases_760497c8118b_15 : Cases norm_760497c8118b_15 .aligned .opposed := obligation _ _

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
-/
/- 原文节选　第二十七条　任何单位和个人不得直接向水库排放超过水污染物排放标准的生活污水。 -/
def norm_1577178cee66_27 : Norm := ⟨"任何单位和个人", "直接向水库排放超过水污染物排放标准的生活污水", .forbid⟩
theorem cases_1577178cee66_27 : Cases norm_1577178cee66_27 .opposed .aligned := prohibition _ _

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
-/
/- 原文节选　第十九条　消防安全重点单位应当按照有关规定建立专职消防队或者志愿消防队。 -/
def norm_4ce3e9d15f02_19 : Norm := ⟨"消防安全重点单位", "按照有关规定建立专职消防队或者志愿消防队", .require⟩
theorem cases_4ce3e9d15f02_19 : Cases norm_4ce3e9d15f02_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　专职消防队的组建单位应当与专职消防队员签订劳动合同，保障其依法享受特殊工种的工资、福利待遇。 -/
def norm_4ce3e9d15f02_20 : Norm := ⟨"专职消防队的组建单位", "与专职消防队员签订劳动合同，保障其依法享受特殊工种的工资、福利待遇", .require⟩
theorem cases_4ce3e9d15f02_20 : Cases norm_4ce3e9d15f02_20 .aligned .opposed := obligation _ _

/- 《南宁市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baef7ce59231d
-/
/- 原文节选　第六条　县级以上人民政府民族事务行政主管部门应当加强有关法律、法规和民族政策、民族风俗习惯知识的宣传教育工作。 -/
def norm_5663b490f8fb_6 : Norm := ⟨"县级以上人民政府民族事务行政主管部门", "加强有关法律、法规和民族政策、民族风俗习惯知识的宣传教育工作", .require⟩
theorem cases_5663b490f8fb_6 : Cases norm_5663b490f8fb_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当鼓励和引导企业和个人投资生产、经营清真食品，扶持清真食品行业发展。 -/
def norm_5663b490f8fb_7 : Norm := ⟨"各级人民政府", "鼓励和引导企业和个人投资生产、经营清真食品，扶持清真食品行业发展", .require⟩
theorem cases_5663b490f8fb_7 : Cases norm_5663b490f8fb_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　清真食品生产经营者应当按照清真要求屠宰禽畜或者加工、制作清真食品。 -/
def norm_5663b490f8fb_8 : Norm := ⟨"清真食品生产经营者", "按照清真要求屠宰禽畜或者加工、制作清真食品", .require⟩
theorem cases_5663b490f8fb_8 : Cases norm_5663b490f8fb_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　清真食品生产经营者不得将清真食品专用包装物以及有同“清真”的名称、标志相同或者近似的字样或者标识符号的包装物用于非清真食品。 -/
def norm_5663b490f8fb_14 : Norm := ⟨"清真食品生产经营者", "将清真食品专用包装物以及有同“清真”的名称、标志相同或者近似的字样或者标识符号的包装物用于非清真食品", .forbid⟩
theorem cases_5663b490f8fb_14 : Cases norm_5663b490f8fb_14 .opposed .aligned := prohibition _ _

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
-/
/- 原文节选　第九条　管道燃气经营企业应当与市、县人民政府或者其授权的燃气管理部门签订特许经营协议，取得特许经营权。 -/
def norm_03e98c852a3e_9 : Norm := ⟨"管道燃气经营企业", "与市、县人民政府或者其授权的燃气管理部门签订特许经营协议，取得特许经营权", .require⟩
theorem cases_03e98c852a3e_9 : Cases norm_03e98c852a3e_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　燃气经营企业应当与燃气用户签订供气用气合同，明确双方的权利和义务。 -/
def norm_03e98c852a3e_17 : Norm := ⟨"燃气经营企业", "与燃气用户签订供气用气合同，明确双方的权利和义务", .require⟩
theorem cases_03e98c852a3e_17 : Cases norm_03e98c852a3e_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　燃气经营企业应当根据有关规定，制定本单位的燃气应急预案，建立应急管理制度，配备专职抢修人员和必要的抢修设备、器材，向社会和用户公布抢修电话。 -/
def norm_03e98c852a3e_21 : Norm := ⟨"燃气经营企业", "根据有关规定，制定本单位的燃气应急预案，建立应急管理制度，配备专职抢修人员和必要的抢修设备、器材，向社会和用户公布抢修电话", .require⟩
theorem cases_03e98c852a3e_21 : Cases norm_03e98c852a3e_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　住房和城乡建设行政主管部门应当建立健全监督管理制度，对燃气经营企业的经营活动、服务情况以及设施安全进行监督检查，并将监督检查结果向社会公布，督促企业对存在的问题进行限期整改。 -/
def norm_03e98c852a3e_22 : Norm := ⟨"住房和城乡建设行政主管部门", "建立健全监督管理制度，对燃气经营企业的经营活动、服务情况以及设施安全进行监督检查，并将监督检查结果向社会公布，督促企业对存在的问题进行限期整改", .require⟩
theorem cases_03e98c852a3e_22 : Cases norm_03e98c852a3e_22 .aligned .opposed := obligation _ _

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
-/
/- 原文节选　第十六条　医疗卫生机构应当发挥专业优势开展健康促进与教育活动，面向公众开展健康科普。 -/
def norm_5c3f6b84805c_16 : Norm := ⟨"医疗卫生机构", "发挥专业优势开展健康促进与教育活动，面向公众开展健康科普", .require⟩
theorem cases_5c3f6b84805c_16 : Cases norm_5c3f6b84805c_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　爱卫会成员单位应当组织开展多种形式的控制吸烟宣传教育，按照市人民政府确定的职责负责相关场所和区域控制吸烟工作的日常监督管理。 -/
def norm_5c3f6b84805c_23 : Norm := ⟨"爱卫会成员单位", "组织开展多种形式的控制吸烟宣传教育，按照市人民政府确定的职责负责相关场所和区域控制吸烟工作的日常监督管理", .require⟩
theorem cases_5c3f6b84805c_23 : Cases norm_5c3f6b84805c_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　建筑工地施工单位应当采取措施抑制扬尘、降低噪声，加强排水排污、围挡设置、出入口硬化、进出车辆冲洗等管理，做好建筑垃圾和生活垃圾分类、收集、处理，确保工地宿舍、厨房、厕所符合卫生要求。 -/
def norm_5c3f6b84805c_30 : Norm := ⟨"建筑工地施工单位", "采取措施抑制扬尘、降低噪声，加强排水排污、围挡设置、出入口硬化、进出车辆冲洗等管理，做好建筑垃圾和生活垃圾分类、收集、处理，确保工地宿舍、厨房、厕所符合卫生要求", .require⟩
theorem cases_5c3f6b84805c_30 : Cases norm_5c3f6b84805c_30 .aligned .opposed := obligation _ _

/- 《南宁市特种行业治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929e1248c54ae6
-/
/- 原文节选　第五条　各特种行业协会应当指导和督促经营者及其从业人员依法履行治安防范责任，协助做好本行业治安管理工作。 -/
def norm_18dd069506f0_5 : Norm := ⟨"各特种行业协会", "指导和督促经营者及其从业人员依法履行治安防范责任，协助做好本行业治安管理工作", .require⟩
theorem cases_18dd069506f0_5 : Cases norm_18dd069506f0_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府公安机关应当运用信息化管理技术，提高特种行业治安管理效能。 -/
def norm_18dd069506f0_6 : Norm := ⟨"市人民政府公安机关", "运用信息化管理技术，提高特种行业治安管理效能", .require⟩
theorem cases_18dd069506f0_6 : Cases norm_18dd069506f0_6 .aligned .opposed := obligation _ _

/- 《南宁市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde2463b80e5f
-/
/- 原文节选　第八条　各级人民政府应当采取措施加强献血宣传。 -/
def norm_5e714a29ce6d_8 : Norm := ⟨"各级人民政府", "采取措施加强献血宣传", .require⟩
theorem cases_5e714a29ce6d_8 : Cases norm_5e714a29ce6d_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　医疗机构应当储备急救用血，保障急救用血需求。 -/
def norm_5e714a29ce6d_9 : Norm := ⟨"医疗机构", "储备急救用血，保障急救用血需求", .require⟩
theorem cases_5e714a29ce6d_9 : Cases norm_5e714a29ce6d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市卫生健康主管部门应当建立血液管理信息系统，连通相关行政部门、疾病预防控制机构和医疗机构，实现献血者及血液的信息化管理。 -/
def norm_5e714a29ce6d_15 : Norm := ⟨"市卫生健康主管部门", "建立血液管理信息系统，连通相关行政部门、疾病预防控制机构和医疗机构，实现献血者及血液的信息化管理", .require⟩
theorem cases_5e714a29ce6d_15 : Cases norm_5e714a29ce6d_15 .aligned .opposed := obligation _ _

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
-/
/- 原文节选　第七条　自然资源主管部门应当根据城市总体规划，按照城市区域声环境质量标准及民用建筑隔声设计规范要求，合理划定医院、学校、机关、科研单位和住宅区等噪声敏感建筑物集中区域与可能产生环境噪声污染的工业企业和城市道路等市政基础设施的噪声防护距离。 -/
def norm_19822b9404c3_7 : Norm := ⟨"自然资源主管部门", "根据城市总体规划，按照城市区域声环境质量标准及民用建筑隔声设计规范要求，合理划定医院、学校、机关、科研单位和住宅区等噪声敏感建筑物集中区域与可能产生环境噪声污染的工业企业和城市道路等市政基础设施的噪声防护距离", .require⟩
theorem cases_19822b9404c3_7 : Cases norm_19822b9404c3_7 .aligned .opposed := obligation _ _

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
-/
/- 原文节选　第九条　单位和个人应当树立环境保护意识，减少生活垃圾产生，履行生活垃圾分类投放义务。 -/
def norm_6a263c1c4962_9 : Norm := ⟨"单位和个人", "树立环境保护意识，减少生活垃圾产生，履行生活垃圾分类投放义务", .require⟩
theorem cases_6a263c1c4962_9 : Cases norm_6a263c1c4962_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市环境卫生主管部门应当会同自然资源、发展改革、住房城乡建设等主管部门，组织编制建设工程配套生活垃圾分类设施建设标准。 -/
def norm_6a263c1c4962_11 : Norm := ⟨"市环境卫生主管部门", "会同自然资源、发展改革、住房城乡建设等主管部门，组织编制建设工程配套生活垃圾分类设施建设标准", .require⟩
theorem cases_6a263c1c4962_11 : Cases norm_6a263c1c4962_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市环境卫生主管部门应当制定城乡生活垃圾分类指导目录、标志和投放规则等，并向社会公布。 -/
def norm_6a263c1c4962_16 : Norm := ⟨"市环境卫生主管部门", "制定城乡生活垃圾分类指导目录、标志和投放规则等，并向社会公布", .require⟩
theorem cases_6a263c1c4962_16 : Cases norm_6a263c1c4962_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县（区）人民政府应当组织建设有害垃圾贮存点。 -/
def norm_6a263c1c4962_22 : Norm := ⟨"县（区）人民政府", "组织建设有害垃圾贮存点", .require⟩
theorem cases_6a263c1c4962_22 : Cases norm_6a263c1c4962_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县（区）人民政府应当因地制宜组织建设农村生活垃圾集中存放点、转运站等收集设施和资源化处理设施，按需配备农村生活垃圾分类收集容器、分类运输车辆，合理布局可回收物回收网点，促进农村生活垃圾减量、资源化利用和无害化处理最大化。 -/
def norm_6a263c1c4962_25 : Norm := ⟨"县（区）人民政府", "因地制宜组织建设农村生活垃圾集中存放点、转运站等收集设施和资源化处理设施，按需配备农村生活垃圾分类收集容器、分类运输车辆，合理布局可回收物回收网点，促进农村生活垃圾减量、资源化利用和无害化处理最大化", .require⟩
theorem cases_6a263c1c4962_25 : Cases norm_6a263c1c4962_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　商务主管部门应当合理布局可回收物回收点，建立可回收物回收利用信息平台，向社会公众提供可回收物目录、回收方式、预约回收服务等信息。 -/
def norm_6a263c1c4962_33 : Norm := ⟨"商务主管部门", "合理布局可回收物回收点，建立可回收物回收利用信息平台，向社会公众提供可回收物目录、回收方式、预约回收服务等信息", .require⟩
theorem cases_6a263c1c4962_33 : Cases norm_6a263c1c4962_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　产生生活垃圾的单位和个人应当按照规定缴纳生活垃圾处理费。 -/
def norm_6a263c1c4962_40 : Norm := ⟨"产生生活垃圾的单位和个人", "按照规定缴纳生活垃圾处理费", .require⟩
theorem cases_6a263c1c4962_40 : Cases norm_6a263c1c4962_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　环境卫生主管部门应当建立生活垃圾分类工作的监督检查制度，对生活垃圾分类投放管理责任人和生活垃圾收集、运输、处置单位的业务活动进行监督检查，并及时向社会公开检查情况和查处结果。 -/
def norm_6a263c1c4962_42 : Norm := ⟨"环境卫生主管部门", "建立生活垃圾分类工作的监督检查制度，对生活垃圾分类投放管理责任人和生活垃圾收集、运输、处置单位的业务活动进行监督检查，并及时向社会公开检查情况和查处结果", .require⟩
theorem cases_6a263c1c4962_42 : Cases norm_6a263c1c4962_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　环境卫生主管部门应当建立生活垃圾分类全流程监管信息系统，将生活垃圾收集、运输、处置单位生产经营信息纳入全流程监管信息系统。 -/
def norm_6a263c1c4962_43 : Norm := ⟨"环境卫生主管部门", "建立生活垃圾分类全流程监管信息系统，将生活垃圾收集、运输、处置单位生产经营信息纳入全流程监管信息系统", .require⟩
theorem cases_6a263c1c4962_43 : Cases norm_6a263c1c4962_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　环境卫生主管部门应当制定本行政区域生活垃圾收集、运输、处置应急预案，建立应急机制。 -/
def norm_6a263c1c4962_44 : Norm := ⟨"环境卫生主管部门", "制定本行政区域生活垃圾收集、运输、处置应急预案，建立应急机制", .require⟩
theorem cases_6a263c1c4962_44 : Cases norm_6a263c1c4962_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市环境卫生主管部门应当建立生活垃圾收集、运输和处置单位的信用档案，将其违规行为和处理结果等信息纳入信用档案和信用评价体系，对生活垃圾收集、运输和处置单位的服务质量和信用等级进行年度评价，并公布评价结果。 -/
def norm_6a263c1c4962_46 : Norm := ⟨"市环境卫生主管部门", "建立生活垃圾收集、运输和处置单位的信用档案，将其违规行为和处理结果等信息纳入信用档案和信用评价体系，对生活垃圾收集、运输和处置单位的服务质量和信用等级进行年度评价，并公布评价结果", .require⟩
theorem cases_6a263c1c4962_46 : Cases norm_6a263c1c4962_46 .aligned .opposed := obligation _ _

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
-/
/- 原文节选　第六条　电动自行车行业协会应当加强行业自律管理，建立健全行业规范，开展行业诚信建设，指导、督促会员依法生产经营，促进行业健康发展，并协助有关部门做好电动自行车的管理工作。 -/
def norm_35a80e532b79_6 : Norm := ⟨"电动自行车行业协会", "加强行业自律管理，建立健全行业规范，开展行业诚信建设，指导、督促会员依法生产经营，促进行业健康发展，并协助有关部门做好电动自行车的管理工作", .require⟩
theorem cases_35a80e532b79_6 : Cases norm_35a80e532b79_6 .aligned .opposed := obligation _ _

/- 《南宁市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe94cf2e12eb
-/
/- 原文节选　第八条　市卫生健康主管部门应当将社会急救医疗网络建设纳入全市医疗卫生设施专项规划。 -/
def norm_22dd605bb453_8 : Norm := ⟨"市卫生健康主管部门", "将社会急救医疗网络建设纳入全市医疗卫生设施专项规划", .require⟩
theorem cases_22dd605bb453_8 : Cases norm_22dd605bb453_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　急救医护人员应当按急救医疗工作规范，实施现场应急救护。 -/
def norm_22dd605bb453_18 : Norm := ⟨"急救医护人员", "按急救医疗工作规范，实施现场应急救护", .require⟩
theorem cases_22dd605bb453_18 : Cases norm_22dd605bb453_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　卫生健康主管部门应当公布社会急救医疗监督投诉电话，接受社会监督。 -/
def norm_22dd605bb453_33 : Norm := ⟨"卫生健康主管部门", "公布社会急救医疗监督投诉电话，接受社会监督", .require⟩
theorem cases_22dd605bb453_33 : Cases norm_22dd605bb453_33 .aligned .opposed := obligation _ _

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
-/
/- 原文节选　第十一条　管理机构应当按照湿地公园分区管理范围，设置保护标识、界碑（标）。 -/
def norm_c5f3aacb4d97_11 : Norm := ⟨"管理机构", "按照湿地公园分区管理范围，设置保护标识、界碑（标）", .require⟩
theorem cases_c5f3aacb4d97_11 : Cases norm_c5f3aacb4d97_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　管理机构应当加强对湿地公园的水体、地形地貌、野生动物、植物植被等生态资源，人文历史风貌资源以及国家和地方重点保护动物繁殖地、停歇地、栖息地、植物植被生长环境等生态环境的保护，并建立资源和环境数据档案。 -/
def norm_c5f3aacb4d97_12 : Norm := ⟨"管理机构", "加强对湿地公园的水体、地形地貌、野生动物、植物植被等生态资源，人文历史风貌资源以及国家和地方重点保护动物繁殖地、停歇地、栖息地、植物植被生长环境等生态环境的保护，并建立资源和环境数据档案", .require⟩
theorem cases_c5f3aacb4d97_12 : Cases norm_c5f3aacb4d97_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　管理机构应当制定极端天气以及火灾、溺水等安全事故的专项应急预案，设置必要的安全防护设施及警示标识。 -/
def norm_c5f3aacb4d97_13 : Norm := ⟨"管理机构", "制定极端天气以及火灾、溺水等安全事故的专项应急预案，设置必要的安全防护设施及警示标识", .require⟩
theorem cases_c5f3aacb4d97_13 : Cases norm_c5f3aacb4d97_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　横县人民政府应当制定扶持、保护水源涵养林、水土保持林的优惠政策和措施，鼓励保护范围内的居民种植水源涵养林、水土保持林。 -/
def norm_c5f3aacb4d97_15 : Norm := ⟨"横县人民政府", "制定扶持、保护水源涵养林、水土保持林的优惠政策和措施，鼓励保护范围内的居民种植水源涵养林、水土保持林", .require⟩
theorem cases_c5f3aacb4d97_15 : Cases norm_c5f3aacb4d97_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　横县人民政府应当组织水利、生态环境部门对湿地公园内的水质状况进行定期监测，建立水质监测档案，编制水环境质量报告，并定期向社会公布水环境质量状况信息。 -/
def norm_c5f3aacb4d97_16 : Norm := ⟨"横县人民政府", "组织水利、生态环境部门对湿地公园内的水质状况进行定期监测，建立水质监测档案，编制水环境质量报告，并定期向社会公布水环境质量状况信息", .require⟩
theorem cases_c5f3aacb4d97_16 : Cases norm_c5f3aacb4d97_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　横县人民政府应当根据湿地公园保护管理的需要，在保护范围内的村庄、居民集中区规划、建设污水处理设施，实现污水达标排放。 -/
def norm_c5f3aacb4d97_24 : Norm := ⟨"横县人民政府", "根据湿地公园保护管理的需要，在保护范围内的村庄、居民集中区规划、建设污水处理设施，实现污水达标排放", .require⟩
theorem cases_c5f3aacb4d97_24 : Cases norm_c5f3aacb4d97_24 .aligned .opposed := obligation _ _

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
-/
/- 原文节选　第十条　任何单位和个人不得利用违法建（构）筑物作为生产经营场所。 -/
def norm_c3eb31063bae_10 : Norm := ⟨"任何单位和个人", "利用违法建（构）筑物作为生产经营场所", .forbid⟩
theorem cases_c3eb31063bae_10 : Cases norm_c3eb31063bae_10 .opposed .aligned := prohibition _ _

/- 原文节选　第十一条　任何单位和个人不得向违法建设提供水、电接驳。 -/
def norm_c3eb31063bae_11 : Norm := ⟨"任何单位和个人", "向违法建设提供水、电接驳", .forbid⟩
theorem cases_c3eb31063bae_11 : Cases norm_c3eb31063bae_11 .opposed .aligned := prohibition _ _

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
-/
/- 原文节选　第三十八条　公安机关交通管理部门应当通过互联网、广播电台等媒体及时向社会发布路况和道路交通拥堵预警信息，引导交通出行，疏解交通拥堵。 -/
def norm_c0ea741b3101_38 : Norm := ⟨"公安机关交通管理部门", "通过互联网、广播电台等媒体及时向社会发布路况和道路交通拥堵预警信息，引导交通出行，疏解交通拥堵", .require⟩
theorem cases_c0ea741b3101_38 : Cases norm_c0ea741b3101_38 .aligned .opposed := obligation _ _

/- 《南宁市邕江滨水区域条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1
-/
/- 原文节选　第七条　市人民政府应当推动邕江滨水区域数字化建设，运用地理信息技术、大数据技术以及创新应用技术等，促进邕江滨水区域规划、建设和管理科学化、精细化、高效化。 -/
def norm_720546f42490_7 : Norm := ⟨"市人民政府", "推动邕江滨水区域数字化建设，运用地理信息技术、大数据技术以及创新应用技术等，促进邕江滨水区域规划、建设和管理科学化、精细化、高效化", .require⟩
theorem cases_720546f42490_7 : Cases norm_720546f42490_7 .aligned .opposed := obligation _ _

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
-/
/- 原文节选　第八条　环境保护行政主管部门应当会同城乡建设、水利、水产畜牧兽医等部门和海事管理机构，根据流域水污染防治的需要，建立、完善水环境安全预测预警系统和水环境信息资源共享机制。 -/
def norm_04302eb74247_8 : Norm := ⟨"环境保护行政主管部门", "会同城乡建设、水利、水产畜牧兽医等部门和海事管理机构，根据流域水污染防治的需要，建立、完善水环境安全预测预警系统和水环境信息资源共享机制", .require⟩
theorem cases_04302eb74247_8 : Cases norm_04302eb74247_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市环境保护行政主管部门应当在郁江及其主要支流跨市交接断面、主要支流跨县（区）交接断面及其汇入郁江入口处设置监测点，监测水环境质量，并定期向社会公布监测结果。 -/
def norm_04302eb74247_9 : Norm := ⟨"市环境保护行政主管部门", "在郁江及其主要支流跨市交接断面、主要支流跨县（区）交接断面及其汇入郁江入口处设置监测点，监测水环境质量，并定期向社会公布监测结果", .require⟩
theorem cases_04302eb74247_9 : Cases norm_04302eb74247_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　农业部门和乡（镇）人民政府应当对农业水污染防治实施监督管理，指导农业生产者合理施用化肥，推广使用高效、低毒、低残留农药，控制农药用量。 -/
def norm_04302eb74247_22 : Norm := ⟨"农业部门和乡（镇）人民政府", "对农业水污染防治实施监督管理，指导农业生产者合理施用化肥，推广使用高效、低毒、低残留农药，控制农药用量", .require⟩
theorem cases_04302eb74247_22 : Cases norm_04302eb74247_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　水产畜牧兽医部门应当加强对畜禽和水产养殖污染防治的监督检查和技术指导，鼓励推广使用生态养殖技术，预防、控制和减少养殖造成的水环境污染。 -/
def norm_04302eb74247_24 : Norm := ⟨"水产畜牧兽医部门", "加强对畜禽和水产养殖污染防治的监督检查和技术指导，鼓励推广使用生态养殖技术，预防、控制和减少养殖造成的水环境污染", .require⟩
theorem cases_04302eb74247_24 : Cases norm_04302eb74247_24 .aligned .opposed := obligation _ _

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
-/
/- 原文节选　第六条　各级人民政府应当根据城乡居民生活用水持续和安全可靠的需要，加强对饮用水水源水量、水质的保护和整治，加快供水工程的建设，实现多个水源同时供水。 -/
def norm_0c6ee43ad832_6 : Norm := ⟨"各级人民政府", "根据城乡居民生活用水持续和安全可靠的需要，加强对饮用水水源水量、水质的保护和整治，加快供水工程的建设，实现多个水源同时供水", .require⟩
theorem cases_0c6ee43ad832_6 : Cases norm_0c6ee43ad832_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当统筹兼顾、综合平衡，逐步建立流域和区域生态补偿机制以及饮用水水源调配利用机制。 -/
def norm_0c6ee43ad832_8 : Norm := ⟨"各级人民政府", "统筹兼顾、综合平衡，逐步建立流域和区域生态补偿机制以及饮用水水源调配利用机制", .require⟩
theorem cases_0c6ee43ad832_8 : Cases norm_0c6ee43ad832_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当加强农村饮用水水源保护，实施农村饮用水安全工程，加强水源选择、水质鉴定和卫生防护等工作，改善村镇饮用水条件。 -/
def norm_0c6ee43ad832_9 : Norm := ⟨"各级人民政府", "加强农村饮用水水源保护，实施农村饮用水安全工程，加强水源选择、水质鉴定和卫生防护等工作，改善村镇饮用水条件", .require⟩
theorem cases_0c6ee43ad832_9 : Cases norm_0c6ee43ad832_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府应当逐步对饮用水水源保护区内影响水源保护的设施实行限期关闭，对单位和个人实行限期搬迁。 -/
def norm_0c6ee43ad832_29 : Norm := ⟨"各级人民政府", "逐步对饮用水水源保护区内影响水源保护的设施实行限期关闭，对单位和个人实行限期搬迁", .require⟩
theorem cases_0c6ee43ad832_29 : Cases norm_0c6ee43ad832_29 .aligned .opposed := obligation _ _

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
-/
/- 原文节选　第四条　南宁市人民政府应当加强对茉莉花保护发展工作的领导，建立茉莉花保护发展协调机制，研究解决茉莉花保护发展的重大问题。 -/
def norm_849bde8cc364_4 : Norm := ⟨"南宁市人民政府", "加强对茉莉花保护发展工作的领导，建立茉莉花保护发展协调机制，研究解决茉莉花保护发展的重大问题", .require⟩
theorem cases_849bde8cc364_4 : Cases norm_849bde8cc364_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　横州市人民政府应当将茉莉花保护和产业发展规划报南宁市人民政府批准。 -/
def norm_849bde8cc364_6 : Norm := ⟨"横州市人民政府", "将茉莉花保护和产业发展规划报南宁市人民政府批准", .require⟩
theorem cases_849bde8cc364_6 : Cases norm_849bde8cc364_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　南宁市人民政府应当加大对茉莉花保护发展的资金支持。 -/
def norm_849bde8cc364_8 : Norm := ⟨"南宁市人民政府", "加大对茉莉花保护发展的资金支持", .require⟩
theorem cases_849bde8cc364_8 : Cases norm_849bde8cc364_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　横州市人民政府应当支持和推动茉莉花种植基地的建设。 -/
def norm_849bde8cc364_12 : Norm := ⟨"横州市人民政府", "支持和推动茉莉花种植基地的建设", .require⟩
theorem cases_849bde8cc364_12 : Cases norm_849bde8cc364_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　茉莉花种植基地所在地的乡镇人民政府应当与种植基地内的相关企业、农民专业合作社、农户等签订协议，明确各方的权利和义务。 -/
def norm_849bde8cc364_13 : Norm := ⟨"茉莉花种植基地所在地的乡镇人民政府", "与种植基地内的相关企业、农民专业合作社、农户等签订协议，明确各方的权利和义务", .require⟩
theorem cases_849bde8cc364_13 : Cases norm_849bde8cc364_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　横州市人民政府应当采取措施，推进茉莉花种植区域道路、水利等基础设施建设。 -/
def norm_849bde8cc364_18 : Norm := ⟨"横州市人民政府", "采取措施，推进茉莉花种植区域道路、水利等基础设施建设", .require⟩
theorem cases_849bde8cc364_18 : Cases norm_849bde8cc364_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　横州市农业行政主管部门应当加强对优、特、珍、稀茉莉花种质资源的保护，组织开展茉莉花种质资源普查，收集、整理、鉴定、登记、保存种质资源。 -/
def norm_849bde8cc364_22 : Norm := ⟨"横州市农业行政主管部门", "加强对优、特、珍、稀茉莉花种质资源的保护，组织开展茉莉花种质资源普查，收集、整理、鉴定、登记、保存种质资源", .require⟩
theorem cases_849bde8cc364_22 : Cases norm_849bde8cc364_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　横州市农业行政主管部门应当建立茉莉花良种繁育基地，加强品种选育和改良工作，组织良种植株示范、推广，扩大良种的种植规模。 -/
def norm_849bde8cc364_23 : Norm := ⟨"横州市农业行政主管部门", "建立茉莉花良种繁育基地，加强品种选育和改良工作，组织良种植株示范、推广，扩大良种的种植规模", .require⟩
theorem cases_849bde8cc364_23 : Cases norm_849bde8cc364_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　横州市人民政府应当加强信息技术在茉莉花产业的应用，运用大数据对茉莉花种植和茉莉花制品的生产加工、交易、检验、检测信息数据进行数据化管理、分析，并利用数据分析结果开展产业发展综合分析、监管、决策、服务。 -/
def norm_849bde8cc364_24 : Norm := ⟨"横州市人民政府", "加强信息技术在茉莉花产业的应用，运用大数据对茉莉花种植和茉莉花制品的生产加工、交易、检验、检测信息数据进行数据化管理、分析，并利用数据分析结果开展产业发展综合分析、监管、决策、服务", .require⟩
theorem cases_849bde8cc364_24 : Cases norm_849bde8cc364_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　横州市人民政府应当建立茉莉花及其制品质量安全追溯体系，监督和指导茉莉花及其制品的生产经营者全面落实质量安全追溯制度。 -/
def norm_849bde8cc364_28 : Norm := ⟨"横州市人民政府", "建立茉莉花及其制品质量安全追溯体系，监督和指导茉莉花及其制品的生产经营者全面落实质量安全追溯制度", .require⟩
theorem cases_849bde8cc364_28 : Cases norm_849bde8cc364_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　横州市人民政府应当建立茉莉花及其制品的质量安全检验检测体系，指导茉莉花种植企业、农民专业合作社、农户和茉莉花制品生产经营者加强质量安全管理。 -/
def norm_849bde8cc364_29 : Norm := ⟨"横州市人民政府", "建立茉莉花及其制品的质量安全检验检测体系，指导茉莉花种植企业、农民专业合作社、农户和茉莉花制品生产经营者加强质量安全管理", .require⟩
theorem cases_849bde8cc364_29 : Cases norm_849bde8cc364_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　横州市人民政府应当建立横县茉莉花及其制品地理标志等品牌保护机制，打造区域公用品牌。 -/
def norm_849bde8cc364_30 : Norm := ⟨"横州市人民政府", "建立横县茉莉花及其制品地理标志等品牌保护机制，打造区域公用品牌", .require⟩
theorem cases_849bde8cc364_30 : Cases norm_849bde8cc364_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　横州市文化行政主管部门应当加强对茉莉花农耕文化、可移动文物、不可移动文物和有关民俗实物的挖掘、征集、保护、研究和展示工作。 -/
def norm_849bde8cc364_36 : Norm := ⟨"横州市文化行政主管部门", "加强对茉莉花农耕文化、可移动文物、不可移动文物和有关民俗实物的挖掘、征集、保护、研究和展示工作", .require⟩
theorem cases_849bde8cc364_36 : Cases norm_849bde8cc364_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　横州市人民政府应当依法建立茉莉花历史文化保护名录，将与茉莉花生产活动密切相关的传统技艺、茶厂（场）、节庆、歌舞、礼仪、民俗等保护对象登记造册，建立档案，并向社会公布。 -/
def norm_849bde8cc364_37 : Norm := ⟨"横州市人民政府", "依法建立茉莉花历史文化保护名录，将与茉莉花生产活动密切相关的传统技艺、茶厂（场）、节庆、歌舞、礼仪、民俗等保护对象登记造册，建立档案，并向社会公布", .require⟩
theorem cases_849bde8cc364_37 : Cases norm_849bde8cc364_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　横州市人民政府应当开发推广茉莉花文化旅游，根据当地实际开展茉莉花采栽节、文化节等活动，加强茉莉花文化展示、宣传、推介和对外交流。 -/
def norm_849bde8cc364_39 : Norm := ⟨"横州市人民政府", "开发推广茉莉花文化旅游，根据当地实际开展茉莉花采栽节、文化节等活动，加强茉莉花文化展示、宣传、推介和对外交流", .require⟩
theorem cases_849bde8cc364_39 : Cases norm_849bde8cc364_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　横州市人民政府应当在乡镇规划和建设中融入茉莉花历史文化元素，建设茉莉花文化特色小镇、主题公园、特色文化街区等，彰显茉莉花文化特色。 -/
def norm_849bde8cc364_40 : Norm := ⟨"横州市人民政府", "在乡镇规划和建设中融入茉莉花历史文化元素，建设茉莉花文化特色小镇、主题公园、特色文化街区等，彰显茉莉花文化特色", .require⟩
theorem cases_849bde8cc364_40 : Cases norm_849bde8cc364_40 .aligned .opposed := obligation _ _

end LocalLaw.Duty
