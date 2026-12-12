import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
-/
/- 原文节选　第十六条　学校不得擅自改变校舍的使用功能。 -/
def norm_ee55bc2ed5d7_16 : Norm := ⟨"学校", "擅自改变校舍的使用功能", .forbid⟩
theorem cases_ee55bc2ed5d7_16 : Cases norm_ee55bc2ed5d7_16 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　任何单位或个人不得依傍学校围墙或建（构）筑物墙体修建各种永久性、临时性建（构）筑物、堆放物品及张贴或涂写广告、启事、海报等。 -/
def norm_ee55bc2ed5d7_23 : Norm := ⟨"任何单位或个人", "依傍学校围墙或建（构）筑物墙体修建各种永久性、临时性建（构）筑物、堆放物品及张贴或涂写广告、启事、海报等", .forbid⟩
theorem cases_ee55bc2ed5d7_23 : Cases norm_ee55bc2ed5d7_23 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　任何单位或个人不得擅自进入校园内进行放牧、放养宠物、挖沙、取土、种植、打场、堆放物品、倾倒污物、练习驾驶技术、摆摊设点经商等妨碍教学的活动。 -/
def norm_ee55bc2ed5d7_24 : Norm := ⟨"任何单位或个人", "擅自进入校园内进行放牧、放养宠物、挖沙、取土、种植、打场、堆放物品、倾倒污物、练习驾驶技术、摆摊设点经商等妨碍教学的活动", .forbid⟩
theorem cases_ee55bc2ed5d7_24 : Cases norm_ee55bc2ed5d7_24 .opposed .aligned := prohibition _ _

/- 《吉林市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
-/
/- 原文节选　第十条　专门委员会的组成人员不得担任国家行政机关、监察机关、审判机关和检察机关的职务。 -/
def norm_64dc60b689b6_10 : Norm := ⟨"专门委员会的组成人员", "担任国家行政机关、监察机关、审判机关和检察机关的职务", .forbid⟩
theorem cases_64dc60b689b6_10 : Cases norm_64dc60b689b6_10 .opposed .aligned := prohibition _ _

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
-/
/- 原文节选　第八条　市人民代表大会代表应当认真履行代表职责，在市人民代表大会会议举行前，应深入调查研究，了解人民群众的意见和要求，为参加人民代表大会会议审议议案做准备。 -/
def norm_f5f90def05f0_8 : Norm := ⟨"市人民代表大会代表", "认真履行代表职责，在市人民代表大会会议举行前，应深入调查研究，了解人民群众的意见和要求，为参加人民代表大会会议审议议案做准备", .require⟩
theorem cases_f5f90def05f0_8 : Cases norm_f5f90def05f0_8 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　特定问题调查委员会应当向市人民代表大会提出调查报告。 -/
def norm_f5f90def05f0_44 : Norm := ⟨"特定问题调查委员会", "向市人民代表大会提出调查报告", .require⟩
theorem cases_f5f90def05f0_44 : Cases norm_f5f90def05f0_44 .aligned .opposed := obligation _ _

/- 《吉林市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce
-/
/- 原文节选　第七条　市人民政府计划部门应当在市人民代表大会会议举行的一个月前(中期、长期计划为二个月前)，就计划草案的编制情况向市人民代表大会财政经济委员会和有关专门委员会汇报，同时提交计划的主要内容、编制说明、重点建设项目及资金来源等有关材料。 -/
def norm_23b58d4111ba_7 : Norm := ⟨"市人民政府计划部门", "在市人民代表大会会议举行的一个月前(中期、长期计划为二个月前)，就计划草案的编制情况向市人民代表大会财政经济委员会和有关专门委员会汇报，同时提交计划的主要内容、编制说明、重点建设项目及资金来源等有关材料", .require⟩
theorem cases_23b58d4111ba_7 : Cases norm_23b58d4111ba_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民代表大会财政经济委员会应当会同有关专门委员会对国民经济和社会发展计划草案进行初审，并且提出初审意见，经常务委员会主任会议同意，交市人民政府。 -/
def norm_23b58d4111ba_8 : Norm := ⟨"市人民代表大会财政经济委员会", "会同有关专门委员会对国民经济和社会发展计划草案进行初审，并且提出初审意见，经常务委员会主任会议同意，交市人民政府", .require⟩
theorem cases_23b58d4111ba_8 : Cases norm_23b58d4111ba_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民代表大会财政经济委员会应当会同有关专门委员会对国民经济和社会发展计划调整方案进行初审，并且向市人民代表大会常务委员会或者市人民代表大会提出初审意见。 -/
def norm_23b58d4111ba_20 : Norm := ⟨"市人民代表大会财政经济委员会", "会同有关专门委员会对国民经济和社会发展计划调整方案进行初审，并且向市人民代表大会常务委员会或者市人民代表大会提出初审意见", .require⟩
theorem cases_23b58d4111ba_20 : Cases norm_23b58d4111ba_20 .aligned .opposed := obligation _ _

/- 《吉林市工业节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb
-/
/- 原文节选　第六条　市人民政府应当根据国家和省的中长期节能规划，组织编制本市工业节能中长期专项规划，并制定年度工业节能计划。 -/
def norm_0939d49d0a2d_6 : Norm := ⟨"市人民政府", "根据国家和省的中长期节能规划，组织编制本市工业节能中长期专项规划，并制定年度工业节能计划", .require⟩
theorem cases_0939d49d0a2d_6 : Cases norm_0939d49d0a2d_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当将工业节能目标完成情况和节能措施落实情况，作为对县（市）区人民政府和开发区管委会及其负责人年度业绩考核的内容。 -/
def norm_0939d49d0a2d_12 : Norm := ⟨"市人民政府", "将工业节能目标完成情况和节能措施落实情况，作为对县（市）区人民政府和开发区管委会及其负责人年度业绩考核的内容", .require⟩
theorem cases_0939d49d0a2d_12 : Cases norm_0939d49d0a2d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级科技主管部门应当依据市、县（市）区人民政府及开发区管委会节能专项资金使用计划，制定节能科技研究、开发、引进计划，推进节能科技创新。 -/
def norm_0939d49d0a2d_13 : Norm := ⟨"各级科技主管部门", "依据市、县（市）区人民政府及开发区管委会节能专项资金使用计划，制定节能科技研究、开发、引进计划，推进节能科技创新", .require⟩
theorem cases_0939d49d0a2d_13 : Cases norm_0939d49d0a2d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　重点用能单位应当提高能源利用效率，控制产品能耗增量，根据市、县（市）区人民政府和开发区管委会下达的工业节能目标制定年度工业节能计划。 -/
def norm_0939d49d0a2d_17 : Norm := ⟨"重点用能单位", "提高能源利用效率，控制产品能耗增量，根据市、县（市）区人民政府和开发区管委会下达的工业节能目标制定年度工业节能计划", .require⟩
theorem cases_0939d49d0a2d_17 : Cases norm_0939d49d0a2d_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　重点用能单位应当建立能源消耗统计、报告制度，定期向市、县（市）区人民政府、开发区管委会工业节能主管部门和统计部门报送能源消耗统计表。 -/
def norm_0939d49d0a2d_18 : Norm := ⟨"重点用能单位", "建立能源消耗统计、报告制度，定期向市、县（市）区人民政府、开发区管委会工业节能主管部门和统计部门报送能源消耗统计表", .require⟩
theorem cases_0939d49d0a2d_18 : Cases norm_0939d49d0a2d_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　工业用能单位应当按照国家有关规定，加强能源计量管理，配备合格的能源计量器具。 -/
def norm_0939d49d0a2d_21 : Norm := ⟨"工业用能单位", "按照国家有关规定，加强能源计量管理，配备合格的能源计量器具", .require⟩
theorem cases_0939d49d0a2d_21 : Cases norm_0939d49d0a2d_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　重点用能单位应当委托具有相应资质的机构按照国家、省有关规定和技术标准开展能量平衡测试。 -/
def norm_0939d49d0a2d_27 : Norm := ⟨"重点用能单位", "委托具有相应资质的机构按照国家、省有关规定和技术标准开展能量平衡测试", .require⟩
theorem cases_0939d49d0a2d_27 : Cases norm_0939d49d0a2d_27 .aligned .opposed := obligation _ _

/- 《吉林市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf9ba50024d7
-/
/- 原文节选　第六条　市人民政府应当根据用血情况，组织开展“献血月”、“献血周”等集中献血活动。 -/
def norm_1a8e3840936e_6 : Norm := ⟨"市人民政府", "根据用血情况，组织开展“献血月”、“献血周”等集中献血活动", .require⟩
theorem cases_1a8e3840936e_6 : Cases norm_1a8e3840936e_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市卫生健康主管部门应当制定采供血应急预案，纳入市人民政府应急管理体系。 -/
def norm_1a8e3840936e_7 : Norm := ⟨"市卫生健康主管部门", "制定采供血应急预案，纳入市人民政府应急管理体系", .require⟩
theorem cases_1a8e3840936e_7 : Cases norm_1a8e3840936e_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　医疗机构必须按照国家有关法律、法规和技术规范进行血液运输、储存和使用。 -/
def norm_1a8e3840936e_15 : Norm := ⟨"医疗机构", "按照国家有关法律、法规和技术规范进行血液运输、储存和使用", .require⟩
theorem cases_1a8e3840936e_15 : Cases norm_1a8e3840936e_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当将献血工作纳入年度目标考核体系，对献血工作成绩显著的单位和个人给予表彰和奖励。 -/
def norm_1a8e3840936e_19 : Norm := ⟨"市人民政府", "将献血工作纳入年度目标考核体系，对献血工作成绩显著的单位和个人给予表彰和奖励", .require⟩
theorem cases_1a8e3840936e_19 : Cases norm_1a8e3840936e_19 .aligned .opposed := obligation _ _

/- 《吉林市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283081d5740b
-/
/- 原文节选　第七条　兽医主管部门应当建立健全动物疫病预防、动物疫病控制和扑灭、动物和动物产品检疫、监督管理等档案资料。 -/
def norm_a3aea6a8be44_7 : Norm := ⟨"兽医主管部门", "建立健全动物疫病预防、动物疫病控制和扑灭、动物和动物产品检疫、监督管理等档案资料", .require⟩
theorem cases_a3aea6a8be44_7 : Cases norm_a3aea6a8be44_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　兽医主管部门应当根据国家、省的动物疫病监测计划，结合实际制定动物疫病监测计划。 -/
def norm_a3aea6a8be44_15 : Norm := ⟨"兽医主管部门", "根据国家、省的动物疫病监测计划，结合实际制定动物疫病监测计划", .require⟩
theorem cases_a3aea6a8be44_15 : Cases norm_a3aea6a8be44_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　兽医主管部门必须按照国家和省有关规定实行强制免疫和计划免疫，并且实施免疫登记制度。 -/
def norm_a3aea6a8be44_16 : Norm := ⟨"兽医主管部门", "按照国家和省有关规定实行强制免疫和计划免疫，并且实施免疫登记制度", .require⟩
theorem cases_a3aea6a8be44_16 : Cases norm_a3aea6a8be44_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　兽医主管部门应当会同有关部门制定规定动物疫病控制应急预案，报永吉县人民政府和管委会批准后执行，并且报市人民政府备案。 -/
def norm_a3aea6a8be44_20 : Norm := ⟨"兽医主管部门", "会同有关部门制定规定动物疫病控制应急预案，报永吉县人民政府和管委会批准后执行，并且报市人民政府备案", .require⟩
theorem cases_a3aea6a8be44_20 : Cases norm_a3aea6a8be44_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　动物卫生监督机构应当依据法律、法规和有关规定进行检疫。 -/
def norm_a3aea6a8be44_27 : Norm := ⟨"动物卫生监督机构", "依据法律、法规和有关规定进行检疫", .require⟩
theorem cases_a3aea6a8be44_27 : Cases norm_a3aea6a8be44_27 .aligned .opposed := obligation _ _

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
-/
/- 原文节选　第二十四条　任何单位和个人不得盗伐、滥伐森林和林木，盗挖、滥挖树木。 -/
def norm_ccb04b3dc651_24 : Norm := ⟨"任何单位和个人", "盗伐、滥伐森林和林木，盗挖、滥挖树木", .forbid⟩
theorem cases_ccb04b3dc651_24 : Cases norm_ccb04b3dc651_24 .opposed .aligned := prohibition _ _

/- 《吉林市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e713971d3
-/
/- 原文节选　第八条　科协基层组织的专职工作人员应当享受所在单位同级工作人员的待遇。 -/
def norm_5f03ad9ae78d_8 : Norm := ⟨"科协基层组织的专职工作人员", "享受所在单位同级工作人员的待遇", .require⟩
theorem cases_5f03ad9ae78d_8 : Cases norm_5f03ad9ae78d_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　科协及所属科学技术团体应当加强农村实用技术推广和科学技术普及工作，建立和发展农村科学技术普及示范基地、示范户，开展科学技术扶贫以及培育农民科学技术人才工作，推动农村经济发展。 -/
def norm_5f03ad9ae78d_12 : Norm := ⟨"科协及所属科学技术团体", "加强农村实用技术推广和科学技术普及工作，建立和发展农村科学技术普及示范基地、示范户，开展科学技术扶贫以及培育农民科学技术人才工作，推动农村经济发展", .require⟩
theorem cases_5f03ad9ae78d_12 : Cases norm_5f03ad9ae78d_12 .aligned .opposed := obligation _ _

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
-/
/- 原文节选　第三十一条　科学技术人员所在单位应当执行国家、省关于在艰苦、边远地区或者恶劣、危险环境中工作的科学技术人员的补贴、工作岗位和职业健康卫生保护等方面的相关政策和规定。 -/
def norm_86bf61c1e355_31 : Norm := ⟨"科学技术人员所在单位", "执行国家、省关于在艰苦、边远地区或者恶劣、危险环境中工作的科学技术人员的补贴、工作岗位和职业健康卫生保护等方面的相关政策和规定", .require⟩
theorem cases_86bf61c1e355_31 : Cases norm_86bf61c1e355_31 .aligned .opposed := obligation _ _

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
-/
/- 原文节选　第五条　物业管理协会应当加强行业自律，依法参与信用管理，推进物业服务标准化建设，加强从业人员培训，提升物业服务行业整体服务水平，协调解决行业纠纷，推动物业服务行业健康发展。 -/
def norm_8b1d0031dabf_5 : Norm := ⟨"物业管理协会", "加强行业自律，依法参与信用管理，推进物业服务标准化建设，加强从业人员培训，提升物业服务行业整体服务水平，协调解决行业纠纷，推动物业服务行业健康发展", .require⟩
theorem cases_8b1d0031dabf_5 : Cases norm_8b1d0031dabf_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　建设单位应当在办理商品房预售许可证或者商品房现房销售前，将划定的物业管理区域资料报送物业所在地的街道办事处、乡镇人民政府备案。 -/
def norm_8b1d0031dabf_7 : Norm := ⟨"建设单位", "在办理商品房预售许可证或者商品房现房销售前，将划定的物业管理区域资料报送物业所在地的街道办事处、乡镇人民政府备案", .require⟩
theorem cases_8b1d0031dabf_7 : Cases norm_8b1d0031dabf_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　建设单位应当通过招投标方式选聘前期物业服务人提供前期物业服务。 -/
def norm_8b1d0031dabf_16 : Norm := ⟨"建设单位", "通过招投标方式选聘前期物业服务人提供前期物业服务", .require⟩
theorem cases_8b1d0031dabf_16 : Cases norm_8b1d0031dabf_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　业主应当根据物业服务合同约定的付费方式和标准，按时足额支付物业费。 -/
def norm_8b1d0031dabf_26 : Norm := ⟨"业主", "根据物业服务合同约定的付费方式和标准，按时足额支付物业费", .require⟩
theorem cases_8b1d0031dabf_26 : Cases norm_8b1d0031dabf_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　业主应当依法在办理商品房买卖合同备案时足额交存专项维修资金。 -/
def norm_8b1d0031dabf_35 : Norm := ⟨"业主", "依法在办理商品房买卖合同备案时足额交存专项维修资金", .require⟩
theorem cases_8b1d0031dabf_35 : Cases norm_8b1d0031dabf_35 .aligned .opposed := obligation _ _

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
-/
/- 原文节选　第十三条　房屋征收部门应当按照经人民政府最终通过、同意、批准的征收补偿方案，概算房屋征收补偿资金额度。 -/
def norm_8504fb5c92d5_13 : Norm := ⟨"房屋征收部门", "按照经人民政府最终通过、同意、批准的征收补偿方案，概算房屋征收补偿资金额度", .require⟩
theorem cases_8504fb5c92d5_13 : Cases norm_8504fb5c92d5_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　评估机构应当安排注册房地产估价师对被征收房屋入户进行实地查勘，调查被征收房屋状况，并通过拍摄等方式取得影像资料，做好实地查勘记录。 -/
def norm_8504fb5c92d5_20 : Norm := ⟨"评估机构", "安排注册房地产估价师对被征收房屋入户进行实地查勘，调查被征收房屋状况，并通过拍摄等方式取得影像资料，做好实地查勘记录", .require⟩
theorem cases_8504fb5c92d5_20 : Cases norm_8504fb5c92d5_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　评估机构应当按照房屋征收评估委托合同的约定，向房屋征收部门提供分户的初步评估结果。 -/
def norm_8504fb5c92d5_23 : Norm := ⟨"评估机构", "按照房屋征收评估委托合同的约定，向房屋征收部门提供分户的初步评估结果", .require⟩
theorem cases_8504fb5c92d5_23 : Cases norm_8504fb5c92d5_23 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　房屋征收部门应当依法建立房屋征收补偿档案，并将分户补偿情况在房屋征收范围内向被征收人公布。 -/
def norm_8504fb5c92d5_60 : Norm := ⟨"房屋征收部门", "依法建立房屋征收补偿档案，并将分户补偿情况在房屋征收范围内向被征收人公布", .require⟩
theorem cases_8504fb5c92d5_60 : Cases norm_8504fb5c92d5_60 .aligned .opposed := obligation _ _

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
-/
/- 原文节选　第六条　市人民代表大会及其常务委员会应当加强对地方立法的组织协调，发挥在地方立法工作中的主导作用。 -/
def norm_e18200e5f990_6 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对地方立法的组织协调，发挥在地方立法工作中的主导作用", .require⟩
theorem cases_e18200e5f990_6 : Cases norm_e18200e5f990_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民代表大会常务委员会的法制工作机构应当在每届的最后一年编制下一届五年的立法规划草案，经下一届届初的市人民代表大会常务委员会主任会议通过。 -/
def norm_e18200e5f990_7 : Norm := ⟨"市人民代表大会常务委员会的法制工作机构", "在每届的最后一年编制下一届五年的立法规划草案，经下一届届初的市人民代表大会常务委员会主任会议通过", .require⟩
theorem cases_e18200e5f990_7 : Cases norm_e18200e5f990_7 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市人民代表大会常务委员会应当根据省人大常委会法制工作机构提出的意见，认真研究修改。 -/
def norm_e18200e5f990_45 : Norm := ⟨"市人民代表大会常务委员会", "根据省人大常委会法制工作机构提出的意见，认真研究修改", .require⟩
theorem cases_e18200e5f990_45 : Cases norm_e18200e5f990_45 .aligned .opposed := obligation _ _

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
-/
/- 原文节选　第六条　市供热主管部门应当会同有关部门编制供热专项规划，经市人民政府批准后，纳入城市总体规划。 -/
def norm_2e87e7ba3a0c_6 : Norm := ⟨"市供热主管部门", "会同有关部门编制供热专项规划，经市人民政府批准后，纳入城市总体规划", .require⟩
theorem cases_2e87e7ba3a0c_6 : Cases norm_2e87e7ba3a0c_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市供热主管部门应当根据供热专项规划统筹安排热源建设、热量分配和管网布局，明确供热区域和供热方式。 -/
def norm_2e87e7ba3a0c_7 : Norm := ⟨"市供热主管部门", "根据供热专项规划统筹安排热源建设、热量分配和管网布局，明确供热区域和供热方式", .require⟩
theorem cases_2e87e7ba3a0c_7 : Cases norm_2e87e7ba3a0c_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　采用热电联产热源的供热经营企业应当按照有关规定配套建设供热调峰锅炉，满足调峰需要。 -/
def norm_2e87e7ba3a0c_12 : Norm := ⟨"采用热电联产热源的供热经营企业", "按照有关规定配套建设供热调峰锅炉，满足调峰需要", .require⟩
theorem cases_2e87e7ba3a0c_12 : Cases norm_2e87e7ba3a0c_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　供热经营企业应当按照供热专项规划及经营许可确定的供热区域和供热方式提供供热服务。 -/
def norm_2e87e7ba3a0c_23 : Norm := ⟨"供热经营企业", "按照供热专项规划及经营许可确定的供热区域和供热方式提供供热服务", .require⟩
theorem cases_2e87e7ba3a0c_23 : Cases norm_2e87e7ba3a0c_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　供热经营企业应当确保供热设施符合环保、节能、安全技术规范和标准要求。 -/
def norm_2e87e7ba3a0c_27 : Norm := ⟨"供热经营企业", "确保供热设施符合环保、节能、安全技术规范和标准要求", .require⟩
theorem cases_2e87e7ba3a0c_27 : Cases norm_2e87e7ba3a0c_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　供热经营企业不得超负荷供热。 -/
def norm_2e87e7ba3a0c_31 : Norm := ⟨"供热经营企业", "超负荷供热", .forbid⟩
theorem cases_2e87e7ba3a0c_31 : Cases norm_2e87e7ba3a0c_31 .opposed .aligned := prohibition _ _

/- 原文节选　第四十二条　建设单位应当按照有关规定对其新建工程配套的供热设施履行两个供热期的保修责任，保修期结束后，将公共供热设施移交供热经营企业管理。 -/
def norm_2e87e7ba3a0c_42 : Norm := ⟨"建设单位", "按照有关规定对其新建工程配套的供热设施履行两个供热期的保修责任，保修期结束后，将公共供热设施移交供热经营企业管理", .require⟩
theorem cases_2e87e7ba3a0c_42 : Cases norm_2e87e7ba3a0c_42 .aligned .opposed := obligation _ _

/- 《吉林市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666def3f501b6
-/
/- 原文节选　第三条　各级人民政府应当作好城市园林绿化建设、管理的组织领导工作。 -/
def norm_64316005f936_3 : Norm := ⟨"各级人民政府", "作好城市园林绿化建设、管理的组织领导工作", .require⟩
theorem cases_64316005f936_3 : Cases norm_64316005f936_3 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　生产绿地的经营单位必须具有相应的资质。 -/
def norm_64316005f936_12 : Norm := ⟨"生产绿地的经营单位", "具有相应的资质", .require⟩
theorem cases_64316005f936_12 : Cases norm_64316005f936_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　任何单位和个人不得擅自砍伐和移植城市树木。 -/
def norm_64316005f936_15 : Norm := ⟨"任何单位和个人", "擅自砍伐和移植城市树木", .forbid⟩
theorem cases_64316005f936_15 : Cases norm_64316005f936_15 .opposed .aligned := prohibition _ _

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
-/
/- 原文节选　第十六条　市客运出租汽车管理机构应当建立健全管理目标责任制，加强对客运出租汽车经营者、从业人员的管理。 -/
def norm_0c7313950453_16 : Norm := ⟨"市客运出租汽车管理机构", "建立健全管理目标责任制，加强对客运出租汽车经营者、从业人员的管理", .require⟩
theorem cases_0c7313950453_16 : Cases norm_0c7313950453_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市交通行政管理部门应当制定客运出租汽车停车场（站）管理制度和规范。 -/
def norm_0c7313950453_17 : Norm := ⟨"市交通行政管理部门", "制定客运出租汽车停车场（站）管理制度和规范", .require⟩
theorem cases_0c7313950453_17 : Cases norm_0c7313950453_17 .aligned .opposed := obligation _ _

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
-/
/- 原文节选　第十三条　物业服务企业应当按照约定承担房屋共用部位的安全检查、维修、养护责任。 -/
def norm_2b4bde82e44b_13 : Norm := ⟨"物业服务企业", "按照约定承担房屋共用部位的安全检查、维修、养护责任", .require⟩
theorem cases_2b4bde82e44b_13 : Cases norm_2b4bde82e44b_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　物业服务企业应当对物业服务区域内的房屋安全定期进行检查。 -/
def norm_2b4bde82e44b_22 : Norm := ⟨"物业服务企业", "对物业服务区域内的房屋安全定期进行检查", .require⟩
theorem cases_2b4bde82e44b_22 : Cases norm_2b4bde82e44b_22 .aligned .opposed := obligation _ _

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
-/
/- 原文节选　第十八条　自然资源主管部门应当按合同约定，提供已出让使用权的土地。 -/
def norm_a7efacf4f037_18 : Norm := ⟨"自然资源主管部门", "按合同约定，提供已出让使用权的土地", .require⟩
theorem cases_a7efacf4f037_18 : Cases norm_a7efacf4f037_18 .aligned .opposed := obligation _ _

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
-/
/- 原文节选　第八条　市人民政府工业和信息化主管部门应当会同文物、规划和自然资源、住房和城乡建设、国有资产等部门定期开展工业遗存调查。 -/
def norm_a215fae0fbd1_8 : Norm := ⟨"市人民政府工业和信息化主管部门", "会同文物、规划和自然资源、住房和城乡建设、国有资产等部门定期开展工业遗存调查", .require⟩
theorem cases_a215fae0fbd1_8 : Cases norm_a215fae0fbd1_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府工业和信息化主管部门应当组织工业遗产保护专家对申请的项目进行评审和现场核查，经审查合格并公示后，公布市级工业遗产名单并授牌。 -/
def norm_a215fae0fbd1_11 : Norm := ⟨"市人民政府工业和信息化主管部门", "组织工业遗产保护专家对申请的项目进行评审和现场核查，经审查合格并公示后，公布市级工业遗产名单并授牌", .require⟩
theorem cases_a215fae0fbd1_11 : Cases norm_a215fae0fbd1_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当建立市级工业遗产保护专家库，由工业、文物、历史、文化、旅游、科技、城乡规划、建筑、法律和经济等方面的专业人员组成，为市级工业遗产的认定、调整、撤销以及保护、利用等有关事项决策提供咨询意见。 -/
def norm_a215fae0fbd1_13 : Norm := ⟨"市人民政府", "建立市级工业遗产保护专家库，由工业、文物、历史、文化、旅游、科技、城乡规划、建筑、法律和经济等方面的专业人员组成，为市级工业遗产的认定、调整、撤销以及保护、利用等有关事项决策提供咨询意见", .require⟩
theorem cases_a215fae0fbd1_13 : Cases norm_a215fae0fbd1_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府工业和信息化主管部门应当与市级工业遗产所有权人签订保护协议，明确相关权利与义务。 -/
def norm_a215fae0fbd1_15 : Norm := ⟨"市人民政府工业和信息化主管部门", "与市级工业遗产所有权人签订保护协议，明确相关权利与义务", .require⟩
theorem cases_a215fae0fbd1_15 : Cases norm_a215fae0fbd1_15 .aligned .opposed := obligation _ _

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
-/
/- 原文节选　第四十七条　市政设施管理机构应当制定相应的管理、维修、养护和疏浚制度，按照相关技术规程定期进行维护，保障排水设施的完好、畅通和安全运行。 -/
def norm_0ecadfda04d0_47 : Norm := ⟨"市政设施管理机构", "制定相应的管理、维修、养护和疏浚制度，按照相关技术规程定期进行维护，保障排水设施的完好、畅通和安全运行", .require⟩
theorem cases_0ecadfda04d0_47 : Cases norm_0ecadfda04d0_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　城市污水处理运营单位应当按照相关技术规程及时做好维护，保证污水处理设备、设施、仪表等正常运行。 -/
def norm_0ecadfda04d0_50 : Norm := ⟨"城市污水处理运营单位", "按照相关技术规程及时做好维护，保证污水处理设备、设施、仪表等正常运行", .require⟩
theorem cases_0ecadfda04d0_50 : Cases norm_0ecadfda04d0_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　任何单位和个人不得擅自在城市功能照明设施上安装和悬挂各种宣传品、广告和其他物品。 -/
def norm_0ecadfda04d0_55 : Norm := ⟨"任何单位和个人", "擅自在城市功能照明设施上安装和悬挂各种宣传品、广告和其他物品", .forbid⟩
theorem cases_0ecadfda04d0_55 : Cases norm_0ecadfda04d0_55 .opposed .aligned := prohibition _ _

/- 原文节选　第五十六条　任何单位和个人不得擅自在城市功能照明设施上架设线缆、安置其他设施或者接用城市功能照明电源。 -/
def norm_0ecadfda04d0_56 : Norm := ⟨"任何单位和个人", "擅自在城市功能照明设施上架设线缆、安置其他设施或者接用城市功能照明电源", .forbid⟩
theorem cases_0ecadfda04d0_56 : Cases norm_0ecadfda04d0_56 .opposed .aligned := prohibition _ _

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
-/
/- 原文节选　第六条　登记机关必须建立相应的制度和房屋权属登记信息系统，公布相关信息。 -/
def norm_eb81c31c59b4_6 : Norm := ⟨"登记机关", "建立相应的制度和房屋权属登记信息系统，公布相关信息", .require⟩
theorem cases_eb81c31c59b4_6 : Cases norm_eb81c31c59b4_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　登记机关应当建立房屋权属档案。 -/
def norm_eb81c31c59b4_21 : Norm := ⟨"登记机关", "建立房屋权属档案", .require⟩
theorem cases_eb81c31c59b4_21 : Cases norm_eb81c31c59b4_21 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　登记机关必须颁发国家统一的房屋权属证书，并加盖登记机关登记专用章。 -/
def norm_eb81c31c59b4_47 : Norm := ⟨"登记机关", "颁发国家统一的房屋权属证书，并加盖登记机关登记专用章", .require⟩
theorem cases_eb81c31c59b4_47 : Cases norm_eb81c31c59b4_47 .aligned .opposed := obligation _ _

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
-/
/- 原文节选　第七条　市旅游管理部门应当以全市国民经济和社会发展规划及城市总体规划为依据，委托具有旅游规划设计资质的机构，编制旅游发展规划，在征求上级旅游管理部门意见后，报市人民政府批准后组织实施。 -/
def norm_ef06595ad1cd_7 : Norm := ⟨"市旅游管理部门", "以全市国民经济和社会发展规划及城市总体规划为依据，委托具有旅游规划设计资质的机构，编制旅游发展规划，在征求上级旅游管理部门意见后，报市人民政府批准后组织实施", .require⟩
theorem cases_ef06595ad1cd_7 : Cases norm_ef06595ad1cd_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市旅游管理部门应当会同有关部门及县（市）区人民政府做好旅游资源的普查、评价工作，建立旅游资源档案和待开发的旅游项目库。 -/
def norm_ef06595ad1cd_11 : Norm := ⟨"市旅游管理部门", "会同有关部门及县（市）区人民政府做好旅游资源的普查、评价工作，建立旅游资源档案和待开发的旅游项目库", .require⟩
theorem cases_ef06595ad1cd_11 : Cases norm_ef06595ad1cd_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　旅游经营者应当加强对从业人员职业道德、业务素质的教育和培训，按照国家和旅游行业标准，实行规范化、标准化服务。 -/
def norm_ef06595ad1cd_28 : Norm := ⟨"旅游经营者", "加强对从业人员职业道德、业务素质的教育和培训，按照国家和旅游行业标准，实行规范化、标准化服务", .require⟩
theorem cases_ef06595ad1cd_28 : Cases norm_ef06595ad1cd_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　旅游经营者应当如实向旅游管理部门提供旅游经营情况和旅游统计、财务报表等相关资料，接受旅游管理部门的监督和检查。 -/
def norm_ef06595ad1cd_30 : Norm := ⟨"旅游经营者", "如实向旅游管理部门提供旅游经营情况和旅游统计、财务报表等相关资料，接受旅游管理部门的监督和检查", .require⟩
theorem cases_ef06595ad1cd_30 : Cases norm_ef06595ad1cd_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　旅行社及其导游人员不得强迫或者变相强迫旅游者参加额外付费项目。 -/
def norm_ef06595ad1cd_35 : Norm := ⟨"旅行社及其导游人员", "强迫或者变相强迫旅游者参加额外付费项目", .forbid⟩
theorem cases_ef06595ad1cd_35 : Cases norm_ef06595ad1cd_35 .opposed .aligned := prohibition _ _

/- 原文节选　第四十八条　旅游经营者应当按照国家有关规定，建立安全管理制度、卫生管理制度、责任制度和事故应急预案制度。 -/
def norm_ef06595ad1cd_48 : Norm := ⟨"旅游经营者", "按照国家有关规定，建立安全管理制度、卫生管理制度、责任制度和事故应急预案制度", .require⟩
theorem cases_ef06595ad1cd_48 : Cases norm_ef06595ad1cd_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　旅游经营者必须为旅游者办理旅游人身意外保险。 -/
def norm_ef06595ad1cd_50 : Norm := ⟨"旅游经营者", "为旅游者办理旅游人身意外保险", .require⟩
theorem cases_ef06595ad1cd_50 : Cases norm_ef06595ad1cd_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　相关行政管理部门应当加强对旅游市场的治理和监督，查处无证（无照）经营、强迫交易、强行提供服务、价格欺诈等行为。 -/
def norm_ef06595ad1cd_55 : Norm := ⟨"相关行政管理部门", "加强对旅游市场的治理和监督，查处无证（无照）经营、强迫交易、强行提供服务、价格欺诈等行为", .require⟩
theorem cases_ef06595ad1cd_55 : Cases norm_ef06595ad1cd_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　旅游管理部门应当建立健全旅游投诉制度，设立并公布旅游投诉电话。 -/
def norm_ef06595ad1cd_56 : Norm := ⟨"旅游管理部门", "建立健全旅游投诉制度，设立并公布旅游投诉电话", .require⟩
theorem cases_ef06595ad1cd_56 : Cases norm_ef06595ad1cd_56 .aligned .opposed := obligation _ _

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
-/
/- 原文节选　第十一条　各单位应当按照规定建立资料归档管理制度，将归档的资料及时进行收集、整理，并在规定期限内移交本单位档案管理机构。 -/
def norm_b19f1ba95a1e_11 : Norm := ⟨"各单位", "按照规定建立资料归档管理制度，将归档的资料及时进行收集、整理，并在规定期限内移交本单位档案管理机构", .require⟩
theorem cases_b19f1ba95a1e_11 : Cases norm_b19f1ba95a1e_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各单位应当使用符合规定标准的档案管理系统。 -/
def norm_b19f1ba95a1e_12 : Norm := ⟨"各单位", "使用符合规定标准的档案管理系统", .require⟩
theorem cases_b19f1ba95a1e_12 : Cases norm_b19f1ba95a1e_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各单位应当按照规定收集和集中管理本单位所属人员的人事劳动、社会保障、医疗等涉及公民权益的档案和其他具有凭证作用的资料，并确保其完整、安全和有效利用。 -/
def norm_b19f1ba95a1e_18 : Norm := ⟨"各单位", "按照规定收集和集中管理本单位所属人员的人事劳动、社会保障、医疗等涉及公民权益的档案和其他具有凭证作用的资料，并确保其完整、安全和有效利用", .require⟩
theorem cases_b19f1ba95a1e_18 : Cases norm_b19f1ba95a1e_18 .aligned .opposed := obligation _ _

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
-/
/- 原文节选　第五条　各级人民政府应当坚持积极鼓励、大力支持、正确引导、依法管理的原则，保证民办学校与公办学校具有同等法律地位，保障民办学校办学的自主权。 -/
def norm_a3f4c0a03ef0_5 : Norm := ⟨"各级人民政府", "坚持积极鼓励、大力支持、正确引导、依法管理的原则，保证民办学校与公办学校具有同等法律地位，保障民办学校办学的自主权", .require⟩
theorem cases_a3f4c0a03ef0_5 : Cases norm_a3f4c0a03ef0_5 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　民办学校应当有与其办学层次、规模和专业设置相适应的教师队伍。 -/
def norm_a3f4c0a03ef0_15 : Norm := ⟨"民办学校", "有与其办学层次、规模和专业设置相适应的教师队伍", .require⟩
theorem cases_a3f4c0a03ef0_15 : Cases norm_a3f4c0a03ef0_15 .aligned .opposed := obligation _ _

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
-/
/- 原文节选　第八条　市气象主管机构应当根据气象灾害防御系统建设规划，会同市有关部门和县（市）、区人民政府编制全市气象灾害防御重要设施装备建设计划，按有关规定上报批准后实施。 -/
def norm_bc61d3ffe012_8 : Norm := ⟨"市气象主管机构", "根据气象灾害防御系统建设规划，会同市有关部门和县（市）、区人民政府编制全市气象灾害防御重要设施装备建设计划，按有关规定上报批准后实施", .require⟩
theorem cases_bc61d3ffe012_8 : Cases norm_bc61d3ffe012_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市气象主管机构应当组织对重大灾害性天气和气象灾害实施联合监测，并根据防御气象灾害的需要，建立跨区域、跨部门的气象灾害联合监测网络。 -/
def norm_bc61d3ffe012_11 : Norm := ⟨"市气象主管机构", "组织对重大灾害性天气和气象灾害实施联合监测，并根据防御气象灾害的需要，建立跨区域、跨部门的气象灾害联合监测网络", .require⟩
theorem cases_bc61d3ffe012_11 : Cases norm_bc61d3ffe012_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　气候可行性论证机构应当根据项目需要以及项目建设单位的委托，开展气候可行性论证。 -/
def norm_bc61d3ffe012_16 : Norm := ⟨"气候可行性论证机构", "根据项目需要以及项目建设单位的委托，开展气候可行性论证", .require⟩
theorem cases_bc61d3ffe012_16 : Cases norm_bc61d3ffe012_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　防雷工程的施工单位应当按照审核同意的防雷装置设计方案进行施工，并依法接受监督管理。 -/
def norm_bc61d3ffe012_29 : Norm := ⟨"防雷工程的施工单位", "按照审核同意的防雷装置设计方案进行施工，并依法接受监督管理", .require⟩
theorem cases_bc61d3ffe012_29 : Cases norm_bc61d3ffe012_29 .aligned .opposed := obligation _ _

/- 《吉林市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1
-/
/- 原文节选　第二十九条　任何单位和个人不得妨碍水土保持监督管理人员依法执行公务。 -/
def norm_68580fe61262_29 : Norm := ⟨"任何单位和个人", "妨碍水土保持监督管理人员依法执行公务", .forbid⟩
theorem cases_68580fe61262_29 : Cases norm_68580fe61262_29 .opposed .aligned := prohibition _ _

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
-/
/- 原文节选　第五条　国家机关和事业单位工作人员应当带头参加爱国卫生活动。 -/
def norm_331f7a43daa4_5 : Norm := ⟨"国家机关和事业单位工作人员", "带头参加爱国卫生活动", .require⟩
theorem cases_331f7a43daa4_5 : Cases norm_331f7a43daa4_5 .aligned .opposed := obligation _ _

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
-/
/- 原文节选　第二十二条　业主委员会应当建立档案。 -/
def norm_eb7a7c354e0f_22 : Norm := ⟨"业主委员会", "建立档案", .require⟩
theorem cases_eb7a7c354e0f_22 : Cases norm_eb7a7c354e0f_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　业主委员会应当按照业主大会议事规则的规定，按期进行换届改选。 -/
def norm_eb7a7c354e0f_23 : Norm := ⟨"业主委员会", "按照业主大会议事规则的规定，按期进行换届改选", .require⟩
theorem cases_eb7a7c354e0f_23 : Cases norm_eb7a7c354e0f_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　物业服务企业应当向市、县（市）物业行政主管部门交纳物业服务保证金。 -/
def norm_eb7a7c354e0f_28 : Norm := ⟨"物业服务企业", "向市、县（市）物业行政主管部门交纳物业服务保证金", .require⟩
theorem cases_eb7a7c354e0f_28 : Cases norm_eb7a7c354e0f_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　开发建设单位应当制定临时管理规约。 -/
def norm_eb7a7c354e0f_36 : Norm := ⟨"开发建设单位", "制定临时管理规约", .require⟩
theorem cases_eb7a7c354e0f_36 : Cases norm_eb7a7c354e0f_36 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　物业服务企业应当按照物业服务合同的约定，提供物业服务。 -/
def norm_eb7a7c354e0f_59 : Norm := ⟨"物业服务企业", "按照物业服务合同的约定，提供物业服务", .require⟩
theorem cases_eb7a7c354e0f_59 : Cases norm_eb7a7c354e0f_59 .aligned .opposed := obligation _ _

/- 原文节选　第八十九条　市物业行政主管部门应当制定《前期物业服务合同》、《临时管理规约》、《业主大会议事规则》、《管理规约》、《自行管理规约》、《物业承接验收协议》等示范文本。 -/
def norm_eb7a7c354e0f_89 : Norm := ⟨"市物业行政主管部门", "制定《前期物业服务合同》、《临时管理规约》、《业主大会议事规则》、《管理规约》、《自行管理规约》、《物业承接验收协议》等示范文本", .require⟩
theorem cases_eb7a7c354e0f_89 : Cases norm_eb7a7c354e0f_89 .aligned .opposed := obligation _ _

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
-/
/- 原文节选　第十六条　通信主管部门和市场监督管理部门应当推进电梯轿厢内移动通信信号覆盖，研究推进智能电梯信息安全工作。 -/
def norm_757531087719_16 : Norm := ⟨"通信主管部门和市场监督管理部门", "推进电梯轿厢内移动通信信号覆盖，研究推进智能电梯信息安全工作", .require⟩
theorem cases_757531087719_16 : Cases norm_757531087719_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　电梯维护保养单位应当制定应急措施和救援预案。 -/
def norm_757531087719_21 : Norm := ⟨"电梯维护保养单位", "制定应急措施和救援预案", .require⟩
theorem cases_757531087719_21 : Cases norm_757531087719_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府市场监督管理部门应当完善电梯智慧监管应急处置服务平台，建立数字化电梯全生命周期质量安全追溯体系。 -/
def norm_757531087719_26 : Norm := ⟨"市人民政府市场监督管理部门", "完善电梯智慧监管应急处置服务平台，建立数字化电梯全生命周期质量安全追溯体系", .require⟩
theorem cases_757531087719_26 : Cases norm_757531087719_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府市场监督管理部门应当将在本市开展电梯维护保养、检验、检测、安全评估活动的单位名称、负责人、资质、住所、作业人员、应急救援电话等信息录入电梯智慧监管应急处置服务平台。 -/
def norm_757531087719_27 : Norm := ⟨"市人民政府市场监督管理部门", "将在本市开展电梯维护保养、检验、检测、安全评估活动的单位名称、负责人、资质、住所、作业人员、应急救援电话等信息录入电梯智慧监管应急处置服务平台", .require⟩
theorem cases_757531087719_27 : Cases norm_757531087719_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府市场监督管理部门应当加强对电梯行业的信用监管，定期向社会公布信用评价结果。 -/
def norm_757531087719_28 : Norm := ⟨"市人民政府市场监督管理部门", "加强对电梯行业的信用监管，定期向社会公布信用评价结果", .require⟩
theorem cases_757531087719_28 : Cases norm_757531087719_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府市场监督管理部门应当建立电梯安全三级应急救援机制。 -/
def norm_757531087719_31 : Norm := ⟨"市人民政府市场监督管理部门", "建立电梯安全三级应急救援机制", .require⟩
theorem cases_757531087719_31 : Cases norm_757531087719_31 .aligned .opposed := obligation _ _

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
-/
/- 原文节选　第九条　县级以上人民政府应当编制与农村和城市发展相适应的总体绿化规划，并纳入国民经济和社会发展规划。 -/
def norm_97a3e3e7b107_9 : Norm := ⟨"县级以上人民政府", "编制与农村和城市发展相适应的总体绿化规划，并纳入国民经济和社会发展规划", .require⟩
theorem cases_97a3e3e7b107_9 : Cases norm_97a3e3e7b107_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市绿化委员会应当制定并颁布适用于不同类型单位和绿化工程项目的绿化标准，促进城乡绿化的规范化、标准化、科学化。 -/
def norm_97a3e3e7b107_14 : Norm := ⟨"市绿化委员会", "制定并颁布适用于不同类型单位和绿化工程项目的绿化标准，促进城乡绿化的规范化、标准化、科学化", .require⟩
theorem cases_97a3e3e7b107_14 : Cases norm_97a3e3e7b107_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何单位和个人不得擅自砍伐树木和占用林地、绿地。 -/
def norm_97a3e3e7b107_26 : Norm := ⟨"任何单位和个人", "擅自砍伐树木和占用林地、绿地", .forbid⟩
theorem cases_97a3e3e7b107_26 : Cases norm_97a3e3e7b107_26 .opposed .aligned := prohibition _ _

/- 《吉林市防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7
-/
/- 原文节选　第十六条　任何单位和个人不得擅自修建蓄水工程，确需修建的，须按管理权限经水行政主管部门批准，并到相关部门办理手续。 -/
def norm_79a6d7b4b86b_16 : Norm := ⟨"任何单位和个人", "擅自修建蓄水工程，确需修建的，须按管理权限经水行政主管部门批准，并到相关部门办理手续", .forbid⟩
theorem cases_79a6d7b4b86b_16 : Cases norm_79a6d7b4b86b_16 .opposed .aligned := prohibition _ _

/- 《吉林市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462
-/
/- 原文节选　第六条　餐饮行业协会应当发挥行业自律作用，参与制定有关标准，推广餐厨垃圾减量化方法，将餐厨垃圾管理工作纳入餐饮单位等级评价范围。 -/
def norm_dd1d8ebdf679_6 : Norm := ⟨"餐饮行业协会", "发挥行业自律作用，参与制定有关标准，推广餐厨垃圾减量化方法，将餐厨垃圾管理工作纳入餐饮单位等级评价范围", .require⟩
theorem cases_dd1d8ebdf679_6 : Cases norm_dd1d8ebdf679_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市环境卫生行政主管部门应当依法通过公开招标等公平竞争方式选定餐厨垃圾收运、处置企业，向中标企业颁发特许经营许可证，并向社会公布。 -/
def norm_dd1d8ebdf679_9 : Norm := ⟨"市环境卫生行政主管部门", "依法通过公开招标等公平竞争方式选定餐厨垃圾收运、处置企业，向中标企业颁发特许经营许可证，并向社会公布", .require⟩
theorem cases_dd1d8ebdf679_9 : Cases norm_dd1d8ebdf679_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　餐厨垃圾收运和处置企业不得擅自停业或者歇业。 -/
def norm_dd1d8ebdf679_15 : Norm := ⟨"餐厨垃圾收运和处置企业", "擅自停业或者歇业", .forbid⟩
theorem cases_dd1d8ebdf679_15 : Cases norm_dd1d8ebdf679_15 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　市环境卫生行政主管部门应当建立餐厨垃圾管理信息平台，对餐厨垃圾排放、收运、处置等情况进行监控。 -/
def norm_dd1d8ebdf679_19 : Norm := ⟨"市环境卫生行政主管部门", "建立餐厨垃圾管理信息平台，对餐厨垃圾排放、收运、处置等情况进行监控", .require⟩
theorem cases_dd1d8ebdf679_19 : Cases norm_dd1d8ebdf679_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市环境卫生行政主管部门应当会同有关部门制定餐厨垃圾管理应急预案，建立餐厨垃圾应急处理系统，确保紧急或者特殊情况下餐厨垃圾的正常收运和处置。 -/
def norm_dd1d8ebdf679_22 : Norm := ⟨"市环境卫生行政主管部门", "会同有关部门制定餐厨垃圾管理应急预案，建立餐厨垃圾应急处理系统，确保紧急或者特殊情况下餐厨垃圾的正常收运和处置", .require⟩
theorem cases_dd1d8ebdf679_22 : Cases norm_dd1d8ebdf679_22 .aligned .opposed := obligation _ _

end LocalLaw.Duty
