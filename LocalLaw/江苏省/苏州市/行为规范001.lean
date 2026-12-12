import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《苏州市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c1ca0597
-/
/- 原文节选　第八条　各级人事行政主管部门应当利用现有的教育设施，依托高等院校、科研单位、学术团体设立的培训机构和其他有条件的培训机构，逐步建立和完善继续教育实施网络。 -/
def norm_2a212e78adea_8 : Norm := ⟨"各级人事行政主管部门", "利用现有的教育设施，依托高等院校、科研单位、学术团体设立的培训机构和其他有条件的培训机构，逐步建立和完善继续教育实施网络", .require⟩
theorem cases_2a212e78adea_8 : Cases norm_2a212e78adea_8 .aligned .opposed := obligation _ _

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
-/
/- 原文节选　第四条　市人民政府应当加强对太湖生态岛保护和发展工作的统一领导，并建立工作协调机制，协调解决重大问题。 -/
def norm_a43f45a88a07_4 : Norm := ⟨"市人民政府", "加强对太湖生态岛保护和发展工作的统一领导，并建立工作协调机制，协调解决重大问题", .require⟩
theorem cases_a43f45a88a07_4 : Cases norm_a43f45a88a07_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　金庭镇人民政府及相关农村集体经济组织应当合理开发集体资源，积极盘活利用闲置集体资产，发展壮大新型农村集体经济，带动集体成员增收。 -/
def norm_a43f45a88a07_27 : Norm := ⟨"金庭镇人民政府及相关农村集体经济组织", "合理开发集体资源，积极盘活利用闲置集体资产，发展壮大新型农村集体经济，带动集体成员增收", .require⟩
theorem cases_a43f45a88a07_27 : Cases norm_a43f45a88a07_27 .aligned .opposed := obligation _ _

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
-/
/- 原文节选　第十条　统计部门应当根据国家和省的有关规定，会同妇女联合会建立分性别统计制度，建设分性别数据库，完善妇女发展监测评估体系。 -/
def norm_d1d6580b7926_10 : Norm := ⟨"统计部门", "根据国家和省的有关规定，会同妇女联合会建立分性别统计制度，建设分性别数据库，完善妇女发展监测评估体系", .require⟩
theorem cases_d1d6580b7926_10 : Cases norm_d1d6580b7926_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　本市各级人民政府应当维护公平就业的环境，消除就业性别歧视，制定政策并采取措施，对女性就业困难群体给予扶持和援助。 -/
def norm_d1d6580b7926_15 : Norm := ⟨"本市各级人民政府", "维护公平就业的环境，消除就业性别歧视，制定政策并采取措施，对女性就业困难群体给予扶持和援助", .require⟩
theorem cases_d1d6580b7926_15 : Cases norm_d1d6580b7926_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　用人单位不得因结婚、怀孕、生育、哺乳等情形，降低女职工的工资福利待遇，单方解除与女职工的劳动（聘用）合同。 -/
def norm_d1d6580b7926_16 : Norm := ⟨"用人单位", "因结婚、怀孕、生育、哺乳等情形，降低女职工的工资福利待遇，单方解除与女职工的劳动（聘用）合同", .forbid⟩
theorem cases_d1d6580b7926_16 : Cases norm_d1d6580b7926_16 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　政府及其有关部门应当支持女性参与文化产业发展。 -/
def norm_d1d6580b7926_22 : Norm := ⟨"政府及其有关部门", "支持女性参与文化产业发展", .require⟩
theorem cases_d1d6580b7926_22 : Cases norm_d1d6580b7926_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　公安机关应当按照家庭暴力警情处置规范要求，在妇女遭受家庭暴力向公安机关报案时，及时出警，制止家庭暴力，并按照有关规定调查取证。 -/
def norm_d1d6580b7926_28 : Norm := ⟨"公安机关", "按照家庭暴力警情处置规范要求，在妇女遭受家庭暴力向公安机关报案时，及时出警，制止家庭暴力，并按照有关规定调查取证", .require⟩
theorem cases_d1d6580b7926_28 : Cases norm_d1d6580b7926_28 .aligned .opposed := obligation _ _

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
-/
/- 原文节选　第七条　平安建设组织协调机构应当根据工作需要，确定本行政区域内有关单位作为成员，并实行动态调整。 -/
def norm_9dab65973c46_7 : Norm := ⟨"平安建设组织协调机构", "根据工作需要，确定本行政区域内有关单位作为成员，并实行动态调整", .require⟩
theorem cases_9dab65973c46_7 : Cases norm_9dab65973c46_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当统筹规划社会矛盾纠纷调处化解中心建设。 -/
def norm_9dab65973c46_9 : Norm := ⟨"市人民政府", "统筹规划社会矛盾纠纷调处化解中心建设", .require⟩
theorem cases_9dab65973c46_9 : Cases norm_9dab65973c46_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　平安建设组织协调机构及其成员单位应当组织开展“苏城善治”平安文化建设，推进国家安全教育、法治教育和公民道德建设，提高公民的平安文化素养。 -/
def norm_9dab65973c46_11 : Norm := ⟨"平安建设组织协调机构及其成员单位", "组织开展“苏城善治”平安文化建设，推进国家安全教育、法治教育和公民道德建设，提高公民的平安文化素养", .require⟩
theorem cases_9dab65973c46_11 : Cases norm_9dab65973c46_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　本市各级人民政府和有关部门应当依法行政，严格执法，优化公共服务，完善社会保障和社会救助制度，预防、减少社会风险。 -/
def norm_9dab65973c46_13 : Norm := ⟨"本市各级人民政府和有关部门", "依法行政，严格执法，优化公共服务，完善社会保障和社会救助制度，预防、减少社会风险", .require⟩
theorem cases_9dab65973c46_13 : Cases norm_9dab65973c46_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　平安建设组织协调机构应当组织成员单位确定专项领域突出问题排查整治年度工作要点，并协调开展专项治理。 -/
def norm_9dab65973c46_25 : Norm := ⟨"平安建设组织协调机构", "组织成员单位确定专项领域突出问题排查整治年度工作要点，并协调开展专项治理", .require⟩
theorem cases_9dab65973c46_25 : Cases norm_9dab65973c46_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　本市各级人民政府应当加强安全生产基础设施建设和安全生产监管能力建设。 -/
def norm_9dab65973c46_31 : Norm := ⟨"本市各级人民政府", "加强安全生产基础设施建设和安全生产监管能力建设", .require⟩
theorem cases_9dab65973c46_31 : Cases norm_9dab65973c46_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级市（区）人民政府应当建立健全对严重精神障碍患者的服务管理工作机制，强化信息互通，完善危机干预、帮扶救助等心理健康服务。 -/
def norm_9dab65973c46_34 : Norm := ⟨"县级市（区）人民政府", "建立健全对严重精神障碍患者的服务管理工作机制，强化信息互通，完善危机干预、帮扶救助等心理健康服务", .require⟩
theorem cases_9dab65973c46_34 : Cases norm_9dab65973c46_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　人民团体应当在各自工作范围内做好平安建设工作。 -/
def norm_9dab65973c46_38 : Norm := ⟨"人民团体", "在各自工作范围内做好平安建设工作", .require⟩
theorem cases_9dab65973c46_38 : Cases norm_9dab65973c46_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　公民应当遵守法律和社会公德，增进家庭和邻里关系和谐，增强自我防护意识，提高安全防范能力。 -/
def norm_9dab65973c46_43 : Norm := ⟨"公民", "遵守法律和社会公德，增进家庭和邻里关系和谐，增强自我防护意识，提高安全防范能力", .require⟩
theorem cases_9dab65973c46_43 : Cases norm_9dab65973c46_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　平安建设组织协调机构应当按照有关规定开展平安建设宣传教育，将平安建设相关的法律、法规、典型案例等内容纳入法治宣传教育工作。 -/
def norm_9dab65973c46_45 : Norm := ⟨"平安建设组织协调机构", "按照有关规定开展平安建设宣传教育，将平安建设相关的法律、法规、典型案例等内容纳入法治宣传教育工作", .require⟩
theorem cases_9dab65973c46_45 : Cases norm_9dab65973c46_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　本市各级人民政府应当将平安建设数字化纳入数字政府建设规划，建设、运行市域社会治理现代化指挥平台，建立健全跨部门、跨区域、常态化的信息资源共享机制。 -/
def norm_9dab65973c46_47 : Norm := ⟨"本市各级人民政府", "将平安建设数字化纳入数字政府建设规划，建设、运行市域社会治理现代化指挥平台，建立健全跨部门、跨区域、常态化的信息资源共享机制", .require⟩
theorem cases_9dab65973c46_47 : Cases norm_9dab65973c46_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　市平安建设组织协调机构应当对县级市（区）人民政府、有关部门和单位平安建设目标管理责任制的落实情况进行监督、检查和考核。 -/
def norm_9dab65973c46_48 : Norm := ⟨"市平安建设组织协调机构", "对县级市（区）人民政府、有关部门和单位平安建设目标管理责任制的落实情况进行监督、检查和考核", .require⟩
theorem cases_9dab65973c46_48 : Cases norm_9dab65973c46_48 .aligned .opposed := obligation _ _

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
-/
/- 原文节选　第十六条　公共管理和服务机构应当建立健全本行业、本领域公共数据质量管理体系，加强数据质量管控。 -/
def norm_d4fabcc0b2f3_16 : Norm := ⟨"公共管理和服务机构", "建立健全本行业、本领域公共数据质量管理体系，加强数据质量管控", .require⟩
theorem cases_d4fabcc0b2f3_16 : Cases norm_d4fabcc0b2f3_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　工业和信息化等部门应当指导企业结合发展模式，形成企业数据分类清单，并引导企业按照数据管理能力成熟度评估模型国家标准参与评估，提升企业数据管理能力。 -/
def norm_d4fabcc0b2f3_18 : Norm := ⟨"工业和信息化等部门", "指导企业结合发展模式，形成企业数据分类清单，并引导企业按照数据管理能力成熟度评估模型国家标准参与评估，提升企业数据管理能力", .require⟩
theorem cases_d4fabcc0b2f3_18 : Cases norm_d4fabcc0b2f3_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　工业和信息化部门应当支持工业企业将设备和业务系统接入国家工业大数据平台。 -/
def norm_d4fabcc0b2f3_19 : Norm := ⟨"工业和信息化部门", "支持工业企业将设备和业务系统接入国家工业大数据平台", .require⟩
theorem cases_d4fabcc0b2f3_19 : Cases norm_d4fabcc0b2f3_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　本市各级人民政府和有关部门应当促进数字技术与实体经济深度融合，赋能传统产业转型升级，推动数字经济核心产业高质量发展，加快电子信息、装备制造、先进材料、生物医药等产业创新集群建设。 -/
def norm_d4fabcc0b2f3_22 : Norm := ⟨"本市各级人民政府和有关部门", "促进数字技术与实体经济深度融合，赋能传统产业转型升级，推动数字经济核心产业高质量发展，加快电子信息、装备制造、先进材料、生物医药等产业创新集群建设", .require⟩
theorem cases_d4fabcc0b2f3_22 : Cases norm_d4fabcc0b2f3_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　本市各级人民政府和有关部门应当加强农业农村大数据建设，推进大数据技术在农业生产、加工、销售、物流等领域的深度应用，赋能乡村基本公共服务，提升乡村人居环境，促进农业产业和乡村治理数字化。 -/
def norm_d4fabcc0b2f3_23 : Norm := ⟨"本市各级人民政府和有关部门", "加强农业农村大数据建设，推进大数据技术在农业生产、加工、销售、物流等领域的深度应用，赋能乡村基本公共服务，提升乡村人居环境，促进农业产业和乡村治理数字化", .require⟩
theorem cases_d4fabcc0b2f3_23 : Cases norm_d4fabcc0b2f3_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　本市各级人民政府和有关部门应当提高民生领域数字化水平，推动数据赋能生活数字化转型。 -/
def norm_d4fabcc0b2f3_25 : Norm := ⟨"本市各级人民政府和有关部门", "提高民生领域数字化水平，推动数据赋能生活数字化转型", .require⟩
theorem cases_d4fabcc0b2f3_25 : Cases norm_d4fabcc0b2f3_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市网信部门应当会同有关部门开展智能社会治理实验，围绕教育、卫生健康、养老、社区治理、城市管理、环境治理、体育等领域搭建典型的应用场景，促进数字技术在智能社会治理中的应用，探索制定智能社会治理的标准、规范和政策措施。 -/
def norm_d4fabcc0b2f3_27 : Norm := ⟨"市网信部门", "会同有关部门开展智能社会治理实验，围绕教育、卫生健康、养老、社区治理、城市管理、环境治理、体育等领域搭建典型的应用场景，促进数字技术在智能社会治理中的应用，探索制定智能社会治理的标准、规范和政策措施", .require⟩
theorem cases_d4fabcc0b2f3_27 : Cases norm_d4fabcc0b2f3_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　本市各级人民政府应当培育壮大数据要素市场主体，鼓励通过实质性加工和创新性劳动形成数据产品和服务，并依法、有序参与数据要素市场交易。 -/
def norm_d4fabcc0b2f3_33 : Norm := ⟨"本市各级人民政府", "培育壮大数据要素市场主体，鼓励通过实质性加工和创新性劳动形成数据产品和服务，并依法、有序参与数据要素市场交易", .require⟩
theorem cases_d4fabcc0b2f3_33 : Cases norm_d4fabcc0b2f3_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市有关部门应当探索建立数据要素配置的统计指标体系和评估评价指南，科学评价各县级市（区）、各部门、各领域数据对经济社会发展的贡献度。 -/
def norm_d4fabcc0b2f3_40 : Norm := ⟨"市有关部门", "探索建立数据要素配置的统计指标体系和评估评价指南，科学评价各县级市（区）、各部门、各领域数据对经济社会发展的贡献度", .require⟩
theorem cases_d4fabcc0b2f3_40 : Cases norm_d4fabcc0b2f3_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市市场监督管理部门应当会同市有关部门协同推进数据分类分级、交易流通、安全等数据相关标准的建设和管理，推动科研机构、行业协会、产业联盟和企业参与制定国际、国家、行业和地方标准。 -/
def norm_d4fabcc0b2f3_49 : Norm := ⟨"市市场监督管理部门", "会同市有关部门协同推进数据分类分级、交易流通、安全等数据相关标准的建设和管理，推动科研机构、行业协会、产业联盟和企业参与制定国际、国家、行业和地方标准", .require⟩
theorem cases_d4fabcc0b2f3_49 : Cases norm_d4fabcc0b2f3_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　市大数据主管部门应当建立公共数据管理工作监督检查机制。 -/
def norm_d4fabcc0b2f3_51 : Norm := ⟨"市大数据主管部门", "建立公共数据管理工作监督检查机制", .require⟩
theorem cases_d4fabcc0b2f3_51 : Cases norm_d4fabcc0b2f3_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　市网信部门应当统筹协调数据跨境安全管理工作，落实国家有关规定，组织开展数据出境安全评估申报工作，强化数据出境安全监管。 -/
def norm_d4fabcc0b2f3_58 : Norm := ⟨"市网信部门", "统筹协调数据跨境安全管理工作，落实国家有关规定，组织开展数据出境安全评估申报工作，强化数据出境安全监管", .require⟩
theorem cases_d4fabcc0b2f3_58 : Cases norm_d4fabcc0b2f3_58 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　企业应当加强数据安全防护，建立数据隐私保护和安全审查制度，提高设备、网络、业务系统的实时监测和安全检测能力。 -/
def norm_d4fabcc0b2f3_59 : Norm := ⟨"企业", "加强数据安全防护，建立数据隐私保护和安全审查制度，提高设备、网络、业务系统的实时监测和安全检测能力", .require⟩
theorem cases_d4fabcc0b2f3_59 : Cases norm_d4fabcc0b2f3_59 .aligned .opposed := obligation _ _

/- 《苏州市昆曲保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5eab406ba
-/
/- 原文节选　第十条　中小学校应当因地制宜地开展昆曲知识的宣传、教育活动。 -/
def norm_32129975602c_10 : Norm := ⟨"中小学校", "因地制宜地开展昆曲知识的宣传、教育活动", .require⟩
theorem cases_32129975602c_10 : Cases norm_32129975602c_10 .aligned .opposed := obligation _ _

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
-/
/- 原文节选　第四条　各级人民政府应当把档案事业列入本地区国民经济和社会发展计划，把档案信息化建设纳入政府信息化规划，把档案事业所需经费列入本级财政预算。 -/
def norm_3bcc3d766935_4 : Norm := ⟨"各级人民政府", "把档案事业列入本地区国民经济和社会发展计划，把档案信息化建设纳入政府信息化规划，把档案事业所需经费列入本级财政预算", .require⟩
theorem cases_3bcc3d766935_4 : Cases norm_3bcc3d766935_4 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　档案中介服务机构应当依法设立，并自设立后一个月内向档案行政管理部门办理备案手续。 -/
def norm_3bcc3d766935_12 : Norm := ⟨"档案中介服务机构", "依法设立，并自设立后一个月内向档案行政管理部门办理备案手续", .require⟩
theorem cases_3bcc3d766935_12 : Cases norm_3bcc3d766935_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　档案工作人员应当具备档案专业和相关专业知识，并接受专业培训和继续教育。 -/
def norm_3bcc3d766935_13 : Norm := ⟨"档案工作人员", "具备档案专业和相关专业知识，并接受专业培训和继续教育", .require⟩
theorem cases_3bcc3d766935_13 : Cases norm_3bcc3d766935_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　档案行政管理部门应当为重大事项的承办、处置单位提供档案业务指导，监督做好重大事项档案材料的收集、整理、归档和保管工作。 -/
def norm_3bcc3d766935_20 : Norm := ⟨"档案行政管理部门", "为重大事项的承办、处置单位提供档案业务指导，监督做好重大事项档案材料的收集、整理、归档和保管工作", .require⟩
theorem cases_3bcc3d766935_20 : Cases norm_3bcc3d766935_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　档案行政管理部门应当在重大事项结束后，会同承办、处置单位对重大事项档案进行验收。 -/
def norm_3bcc3d766935_21 : Norm := ⟨"档案行政管理部门", "在重大事项结束后，会同承办、处置单位对重大事项档案进行验收", .require⟩
theorem cases_3bcc3d766935_21 : Cases norm_3bcc3d766935_21 .aligned .opposed := obligation _ _

/- 《苏州市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a
-/
/- 原文节选　第九条　负有知识产权管理职责的部门应当建立知识产权违法案件协调联动和线上线下快速协查机制，加强对侵权集中领域和易发风险区域的联合监督检查。 -/
def norm_8b84fdd07b63_9 : Norm := ⟨"负有知识产权管理职责的部门", "建立知识产权违法案件协调联动和线上线下快速协查机制，加强对侵权集中领域和易发风险区域的联合监督检查", .require⟩
theorem cases_8b84fdd07b63_9 : Cases norm_8b84fdd07b63_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　负有知识产权管理职责的部门应当支持知识产权保护中心建设。 -/
def norm_8b84fdd07b63_10 : Norm := ⟨"负有知识产权管理职责的部门", "支持知识产权保护中心建设", .require⟩
theorem cases_8b84fdd07b63_10 : Cases norm_8b84fdd07b63_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市市场监管（知识产权）部门应当依法履行专利侵权纠纷行政裁决职责，建立行政裁决指导机制。 -/
def norm_8b84fdd07b63_11 : Norm := ⟨"市市场监管（知识产权）部门", "依法履行专利侵权纠纷行政裁决职责，建立行政裁决指导机制", .require⟩
theorem cases_8b84fdd07b63_11 : Cases norm_8b84fdd07b63_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　司法行政部门应当会同市场监管（知识产权）部门指导公证机构优化知识产权保护的公证流程，运用大数据、区块链等技术，创新公证证明和公证服务方式，为知识产权的创造、运用与保护提供公证服务。 -/
def norm_8b84fdd07b63_14 : Norm := ⟨"司法行政部门", "会同市场监管（知识产权）部门指导公证机构优化知识产权保护的公证流程，运用大数据、区块链等技术，创新公证证明和公证服务方式，为知识产权的创造、运用与保护提供公证服务", .require⟩
theorem cases_8b84fdd07b63_14 : Cases norm_8b84fdd07b63_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市场监管（知识产权）部门应当加强商标管理，规范注册商标使用行为，建立容易被侵权注册商标的重点保护机制，对侵犯注册商标专用权、恶意申请商标注册、违法从事商标代理业务等行为依法予以查处。 -/
def norm_8b84fdd07b63_15 : Norm := ⟨"市场监管（知识产权）部门", "加强商标管理，规范注册商标使用行为，建立容易被侵权注册商标的重点保护机制，对侵犯注册商标专用权、恶意申请商标注册、违法从事商标代理业务等行为依法予以查处", .require⟩
theorem cases_8b84fdd07b63_15 : Cases norm_8b84fdd07b63_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市场监管（知识产权）部门应当协调有关部门共同推动商业秘密保护体系建设，指导权利人提升商业秘密保护意识，建立健全商业秘密保护制度，采取有效措施，防止商业秘密泄露。 -/
def norm_8b84fdd07b63_16 : Norm := ⟨"市场监管（知识产权）部门", "协调有关部门共同推动商业秘密保护体系建设，指导权利人提升商业秘密保护意识，建立健全商业秘密保护制度，采取有效措施，防止商业秘密泄露", .require⟩
theorem cases_8b84fdd07b63_16 : Cases norm_8b84fdd07b63_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市场监管（知识产权）部门应当加强重点产业和新兴产业知识产权保护工作，开展知识产权侵权监测，建立应急响应机制。 -/
def norm_8b84fdd07b63_17 : Norm := ⟨"市场监管（知识产权）部门", "加强重点产业和新兴产业知识产权保护工作，开展知识产权侵权监测，建立应急响应机制", .require⟩
theorem cases_8b84fdd07b63_17 : Cases norm_8b84fdd07b63_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市场监管（知识产权）部门应当围绕重点产业和新兴产业，完善知识产权强企培育梯队体系，推动企业进行核心知识产权和相关标准的布局，引导建设产业知识产权运营中心、产业知识产权与标准协同创新中心、高价值专利培育示范中心。 -/
def norm_8b84fdd07b63_22 : Norm := ⟨"市场监管（知识产权）部门", "围绕重点产业和新兴产业，完善知识产权强企培育梯队体系，推动企业进行核心知识产权和相关标准的布局，引导建设产业知识产权运营中心、产业知识产权与标准协同创新中心、高价值专利培育示范中心", .require⟩
theorem cases_8b84fdd07b63_22 : Cases norm_8b84fdd07b63_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　版权部门应当采取措施，鼓励和支持优秀作品的创作、推广、应用和传播，促进适应数字经济形态的著作权创造与运用，引导著作权人依法进行著作权登记，推动著作权交易和产业健康发展。 -/
def norm_8b84fdd07b63_23 : Norm := ⟨"版权部门", "采取措施，鼓励和支持优秀作品的创作、推广、应用和传播，促进适应数字经济形态的著作权创造与运用，引导著作权人依法进行著作权登记，推动著作权交易和产业健康发展", .require⟩
theorem cases_8b84fdd07b63_23 : Cases norm_8b84fdd07b63_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市场监管（知识产权）部门应当会同发展和改革、科学技术、工业和信息化等部门建立健全专利导航制度，对重点产业和新兴产业的专利信息开展分析，定期发布专利导航成果，为宏观决策、产业规划、企业经营、技术研发和人才管理等活动提供指引。 -/
def norm_8b84fdd07b63_25 : Norm := ⟨"市场监管（知识产权）部门", "会同发展和改革、科学技术、工业和信息化等部门建立健全专利导航制度，对重点产业和新兴产业的专利信息开展分析，定期发布专利导航成果，为宏观决策、产业规划、企业经营、技术研发和人才管理等活动提供指引", .require⟩
theorem cases_8b84fdd07b63_25 : Cases norm_8b84fdd07b63_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　知识产权服务机构应当依法开展知识产权代理、运营、评估、法律等服务活动，诚实守信，维护委托人的合法权益。 -/
def norm_8b84fdd07b63_33 : Norm := ⟨"知识产权服务机构", "依法开展知识产权代理、运营、评估、法律等服务活动，诚实守信，维护委托人的合法权益", .require⟩
theorem cases_8b84fdd07b63_33 : Cases norm_8b84fdd07b63_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市场监管（知识产权）部门应当建立企业上市知识产权风险防控机制，加强对拟上市企业的知识产权服务，指导拟上市企业进行知识产权风险排查与应对。 -/
def norm_8b84fdd07b63_34 : Norm := ⟨"市场监管（知识产权）部门", "建立企业上市知识产权风险防控机制，加强对拟上市企业的知识产权服务，指导拟上市企业进行知识产权风险排查与应对", .require⟩
theorem cases_8b84fdd07b63_34 : Cases norm_8b84fdd07b63_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市场监管（知识产权）部门应当加强知识产权国际服务平台建设，提供海外知识产权立法、执法、司法等有关信息，协助企业对接海外知识产权服务资源。 -/
def norm_8b84fdd07b63_36 : Norm := ⟨"市场监管（知识产权）部门", "加强知识产权国际服务平台建设，提供海外知识产权立法、执法、司法等有关信息，协助企业对接海外知识产权服务资源", .require⟩
theorem cases_8b84fdd07b63_36 : Cases norm_8b84fdd07b63_36 .aligned .opposed := obligation _ _

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
-/
/- 原文节选　第八条　市人民政府应当优化基础研究总体布局和发展环境，建立面向基础研究和前沿技术研究的长期稳定支持制度，设立自然科学基金。 -/
def norm_89dce6e46fe9_8 : Norm := ⟨"市人民政府", "优化基础研究总体布局和发展环境，建立面向基础研究和前沿技术研究的长期稳定支持制度，设立自然科学基金", .require⟩
theorem cases_89dce6e46fe9_8 : Cases norm_89dce6e46fe9_8 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　本市国有企业应当建立健全有利于技术创新的研究开发投入制度、分配制度和考核评价制度，完善激励约束机制。 -/
def norm_89dce6e46fe9_33 : Norm := ⟨"本市国有企业", "建立健全有利于技术创新的研究开发投入制度、分配制度和考核评价制度，完善激励约束机制", .require⟩
theorem cases_89dce6e46fe9_33 : Cases norm_89dce6e46fe9_33 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　市科技行政主管部门应当整合科技研发资源，建立科技创新资源共享机制，建设综合性科技公共服务平台，为科技创新活动提供大型科学仪器设施、科技文献、科学数据等开放共享和增值服务。 -/
def norm_89dce6e46fe9_61 : Norm := ⟨"市科技行政主管部门", "整合科技研发资源，建立科技创新资源共享机制，建设综合性科技公共服务平台，为科技创新活动提供大型科学仪器设施、科技文献、科学数据等开放共享和增值服务", .require⟩
theorem cases_89dce6e46fe9_61 : Cases norm_89dce6e46fe9_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　司法行政部门应当协调公共法律服务中心、法律服务机构，为高等学校、科研机构、企业以及科学技术人员的科技创新活动提供法律服务。 -/
def norm_89dce6e46fe9_65 : Norm := ⟨"司法行政部门", "协调公共法律服务中心、法律服务机构，为高等学校、科研机构、企业以及科学技术人员的科技创新活动提供法律服务", .require⟩
theorem cases_89dce6e46fe9_65 : Cases norm_89dce6e46fe9_65 .aligned .opposed := obligation _ _

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
-/
/- 原文节选　第九条　本市各级人民政府及其有关部门应当开展精神卫生宣传教育，鼓励和支持各类团体和社会组织普及精神卫生知识，提高公众对精神障碍的认知和预防能力，培育自尊自信、理性平和、积极向上的社会心态。 -/
def norm_d5bf01dbb330_9 : Norm := ⟨"本市各级人民政府及其有关部门", "开展精神卫生宣传教育，鼓励和支持各类团体和社会组织普及精神卫生知识，提高公众对精神障碍的认知和预防能力，培育自尊自信、理性平和、积极向上的社会心态", .require⟩
theorem cases_d5bf01dbb330_9 : Cases norm_d5bf01dbb330_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　卫生健康行政部门应当建立心理援助热线、网络平台、公众号等，向公众提供心理健康教育、心理咨询等公益服务。 -/
def norm_d5bf01dbb330_17 : Norm := ⟨"卫生健康行政部门", "建立心理援助热线、网络平台、公众号等，向公众提供心理健康教育、心理咨询等公益服务", .require⟩
theorem cases_d5bf01dbb330_17 : Cases norm_d5bf01dbb330_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市卫生健康行政部门应当建立精神卫生信息系统，掌握精神障碍患者情况和精神卫生工作信息，定期开展精神障碍流行病学调查。 -/
def norm_d5bf01dbb330_19 : Norm := ⟨"市卫生健康行政部门", "建立精神卫生信息系统，掌握精神障碍患者情况和精神卫生工作信息，定期开展精神障碍流行病学调查", .require⟩
theorem cases_d5bf01dbb330_19 : Cases norm_d5bf01dbb330_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　本市各级人民政府应当采取措施，多渠道培养、吸引从事精神卫生工作的各类专业化、职业化人才，满足社会需求。 -/
def norm_d5bf01dbb330_22 : Norm := ⟨"本市各级人民政府", "采取措施，多渠道培养、吸引从事精神卫生工作的各类专业化、职业化人才，满足社会需求", .require⟩
theorem cases_d5bf01dbb330_22 : Cases norm_d5bf01dbb330_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　本市各级人民政府应当改善从事精神卫生服务专业技术人员和社会工作者的工作条件，保障其合法权益。 -/
def norm_d5bf01dbb330_23 : Norm := ⟨"本市各级人民政府", "改善从事精神卫生服务专业技术人员和社会工作者的工作条件，保障其合法权益", .require⟩
theorem cases_d5bf01dbb330_23 : Cases norm_d5bf01dbb330_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　家庭成员应当共同培育积极健康的家庭文化，营造文明和睦的家庭环境。 -/
def norm_d5bf01dbb330_28 : Norm := ⟨"家庭成员", "共同培育积极健康的家庭文化，营造文明和睦的家庭环境", .require⟩
theorem cases_d5bf01dbb330_28 : Cases norm_d5bf01dbb330_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　卫生健康行政部门应当按照国家有关规定，做好严重精神障碍发病报告管理工作。 -/
def norm_d5bf01dbb330_30 : Norm := ⟨"卫生健康行政部门", "按照国家有关规定，做好严重精神障碍发病报告管理工作", .require⟩
theorem cases_d5bf01dbb330_30 : Cases norm_d5bf01dbb330_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　卫生健康行政部门应当加强精神卫生医疗质量管理，建立和完善符合精神障碍特点的分级诊疗和转诊机制。 -/
def norm_d5bf01dbb330_31 : Norm := ⟨"卫生健康行政部门", "加强精神卫生医疗质量管理，建立和完善符合精神障碍特点的分级诊疗和转诊机制", .require⟩
theorem cases_d5bf01dbb330_31 : Cases norm_d5bf01dbb330_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　卫生健康等部门应当按照有关规定，减免严重精神障碍患者医疗费用。 -/
def norm_d5bf01dbb330_37 : Norm := ⟨"卫生健康等部门", "按照有关规定，减免严重精神障碍患者医疗费用", .require⟩
theorem cases_d5bf01dbb330_37 : Cases norm_d5bf01dbb330_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　社区精神障碍康复机构应当提供医学康复、教育康复、职业康复、社会康复等专业服务，帮助精神障碍患者恢复生活自理能力、回归社会。 -/
def norm_d5bf01dbb330_39 : Norm := ⟨"社区精神障碍康复机构", "提供医学康复、教育康复、职业康复、社会康复等专业服务，帮助精神障碍患者恢复生活自理能力、回归社会", .require⟩
theorem cases_d5bf01dbb330_39 : Cases norm_d5bf01dbb330_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　家庭成员应当为精神障碍患者提供有利于康复的环境，帮助精神障碍患者进行药物治疗以及生活自理能力、社会适应能力等方面的康复训练。 -/
def norm_d5bf01dbb330_41 : Norm := ⟨"家庭成员", "为精神障碍患者提供有利于康复的环境，帮助精神障碍患者进行药物治疗以及生活自理能力、社会适应能力等方面的康复训练", .require⟩
theorem cases_d5bf01dbb330_41 : Cases norm_d5bf01dbb330_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　本市各级人民政府应当采取措施，扶持有劳动能力的精神障碍患者从事力所能及的劳动，并为已经康复的人员提供就业服务，帮助精神障碍患者融入社会。 -/
def norm_d5bf01dbb330_42 : Norm := ⟨"本市各级人民政府", "采取措施，扶持有劳动能力的精神障碍患者从事力所能及的劳动，并为已经康复的人员提供就业服务，帮助精神障碍患者融入社会", .require⟩
theorem cases_d5bf01dbb330_42 : Cases norm_d5bf01dbb330_42 .aligned .opposed := obligation _ _

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
-/
/- 原文节选　第十三条　市人民政府应当根据有关规定制定社区教育、老年教育等涉及终身学习的经费标准。 -/
def norm_20e22f94e454_13 : Norm := ⟨"市人民政府", "根据有关规定制定社区教育、老年教育等涉及终身学习的经费标准", .require⟩
theorem cases_20e22f94e454_13 : Cases norm_20e22f94e454_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　本市各级人民政府应当按照有关规定将终身学习服务列入政府购买服务指导性目录，利用企业、民办非企业单位开发的优质学习资源，促进各类学习资源开放共享，为市民终身学习提供便捷多样的服务。 -/
def norm_20e22f94e454_14 : Norm := ⟨"本市各级人民政府", "按照有关规定将终身学习服务列入政府购买服务指导性目录，利用企业、民办非企业单位开发的优质学习资源，促进各类学习资源开放共享，为市民终身学习提供便捷多样的服务", .require⟩
theorem cases_20e22f94e454_14 : Cases norm_20e22f94e454_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　本市各级人民政府应当加强公共阅读设施建设，根据人口规模和学习需求合理设置公共图书馆、农家书屋、城市书房、社区书屋、职工书屋等便民公共阅读服务场所。 -/
def norm_20e22f94e454_15 : Norm := ⟨"本市各级人民政府", "加强公共阅读设施建设，根据人口规模和学习需求合理设置公共图书馆、农家书屋、城市书房、社区书屋、职工书屋等便民公共阅读服务场所", .require⟩
theorem cases_20e22f94e454_15 : Cases norm_20e22f94e454_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　本市各级人民政府应当整合各类教育资源，健全城乡一体的社区教育网络，在市、县级市（区）、镇（街道）、村（社区）分别设立社区大学、社区培训学院、社区教育中心、市民学校等社区教育机构，并按照有关规定配备教育设施、设备和人员。 -/
def norm_20e22f94e454_16 : Norm := ⟨"本市各级人民政府", "整合各类教育资源，健全城乡一体的社区教育网络，在市、县级市（区）、镇（街道）、村（社区）分别设立社区大学、社区培训学院、社区教育中心、市民学校等社区教育机构，并按照有关规定配备教育设施、设备和人员", .require⟩
theorem cases_20e22f94e454_16 : Cases norm_20e22f94e454_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　本市各级人民政府应当加快发展老年教育，扩大老年教育资源供给，扶持建设老年教育机构。 -/
def norm_20e22f94e454_17 : Norm := ⟨"本市各级人民政府", "加快发展老年教育，扩大老年教育资源供给，扶持建设老年教育机构", .require⟩
theorem cases_20e22f94e454_17 : Cases norm_20e22f94e454_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　教育行政部门应当加强终身学习数字化建设，建立健全终身学习公共服务平台，整合学习资源，为市民提供专业、实时、便捷的学习服务。 -/
def norm_20e22f94e454_20 : Norm := ⟨"教育行政部门", "加强终身学习数字化建设，建立健全终身学习公共服务平台，整合学习资源，为市民提供专业、实时、便捷的学习服务", .require⟩
theorem cases_20e22f94e454_20 : Cases norm_20e22f94e454_20 .aligned .opposed := obligation _ _

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
-/
/- 原文节选　第七条　各级人民政府应当加强对苏州园林保护和管理的领导，将其纳入国民经济和社会发展计划，列为城市建设和管理的重要部分，督促有关部门履行职责，确保苏州园林的有效保护管理。 -/
def norm_86ca08137400_7 : Norm := ⟨"各级人民政府", "加强对苏州园林保护和管理的领导，将其纳入国民经济和社会发展计划，列为城市建设和管理的重要部分，督促有关部门履行职责，确保苏州园林的有效保护管理", .require⟩
theorem cases_86ca08137400_7 : Cases norm_86ca08137400_7 .aligned .opposed := obligation _ _

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
-/
/- 原文节选　第八条　市人民政府应当按照以块为主、条块结合的原则，制定具体办法，合理界定市、姑苏区人民政府及其部门的相关保护职责，推进管理重心、管理力量下移。 -/
def norm_f0485f73fb01_8 : Norm := ⟨"市人民政府", "按照以块为主、条块结合的原则，制定具体办法，合理界定市、姑苏区人民政府及其部门的相关保护职责，推进管理重心、管理力量下移", .require⟩
theorem cases_f0485f73fb01_8 : Cases norm_f0485f73fb01_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　组织编制机关应当将历史文化名城、历史文化街区和历史地段的保护规划草案，在政府网站或者本市主要新闻媒体上公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。 -/
def norm_f0485f73fb01_14 : Norm := ⟨"组织编制机关", "将历史文化名城、历史文化街区和历史地段的保护规划草案，在政府网站或者本市主要新闻媒体上公告，并采取论证会、听证会或者其他方式征求专家和公众的意见", .require⟩
theorem cases_f0485f73fb01_14 : Cases norm_f0485f73fb01_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市城乡规划主管部门应当依据保护规划相关要求，组织编制历史城区和苏州国家历史文化名城其他重点地区的城市设计，报市人民政府审批。 -/
def norm_f0485f73fb01_18 : Norm := ⟨"市城乡规划主管部门", "依据保护规划相关要求，组织编制历史城区和苏州国家历史文化名城其他重点地区的城市设计，报市人民政府审批", .require⟩
theorem cases_f0485f73fb01_18 : Cases norm_f0485f73fb01_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当按照保护对象分类建立苏州国家历史文化名城保护名录制度。 -/
def norm_f0485f73fb01_26 : Norm := ⟨"市人民政府", "按照保护对象分类建立苏州国家历史文化名城保护名录制度", .require⟩
theorem cases_f0485f73fb01_26 : Cases norm_f0485f73fb01_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　姑苏区人民政府应当对保护对象设立保护标志。 -/
def norm_f0485f73fb01_27 : Norm := ⟨"姑苏区人民政府", "对保护对象设立保护标志", .require⟩
theorem cases_f0485f73fb01_27 : Cases norm_f0485f73fb01_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市城乡规划主管部门应当会同市住房和城乡建设、文化（文物）主管部门和姑苏区人民政府，组织制定传统民居形制导则和图集，明确传统民居的建筑高度、体量、外观形象、色彩、材料、细部特征、工艺手法等要求。 -/
def norm_f0485f73fb01_31 : Norm := ⟨"市城乡规划主管部门", "会同市住房和城乡建设、文化（文物）主管部门和姑苏区人民政府，组织制定传统民居形制导则和图集，明确传统民居的建筑高度、体量、外观形象、色彩、材料、细部特征、工艺手法等要求", .require⟩
theorem cases_f0485f73fb01_31 : Cases norm_f0485f73fb01_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当建立历史城区保护补偿制度，通过资金补贴或者其他政策措施，对单位和个人因政府进行历史城区保护而受到的损失，给予适当补偿。 -/
def norm_f0485f73fb01_32 : Norm := ⟨"市人民政府", "建立历史城区保护补偿制度，通过资金补贴或者其他政策措施，对单位和个人因政府进行历史城区保护而受到的损失，给予适当补偿", .require⟩
theorem cases_f0485f73fb01_32 : Cases norm_f0485f73fb01_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府应当制定非物质文化遗产保护传承扶持政策。 -/
def norm_f0485f73fb01_35 : Norm := ⟨"市人民政府", "制定非物质文化遗产保护传承扶持政策", .require⟩
theorem cases_f0485f73fb01_35 : Cases norm_f0485f73fb01_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　姑苏区人民政府应当引进和培育与苏州国家历史文化名城保护相关的规划、古建修复、苏工苏作、古树名木复壮等方面的专业人才，以及引进或者成立专门研究机构，增加对人才培养和使用的投入。 -/
def norm_f0485f73fb01_39 : Norm := ⟨"姑苏区人民政府", "引进和培育与苏州国家历史文化名城保护相关的规划、古建修复、苏工苏作、古树名木复壮等方面的专业人才，以及引进或者成立专门研究机构，增加对人才培养和使用的投入", .require⟩
theorem cases_f0485f73fb01_39 : Cases norm_f0485f73fb01_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　姑苏区人民政府应当组织建立包含地理、历史文化、规划、地名等信息在内的苏州国家历史文化名城保护信息管理系统，提高保护工作的智能化管理水平。 -/
def norm_f0485f73fb01_41 : Norm := ⟨"姑苏区人民政府", "组织建立包含地理、历史文化、规划、地名等信息在内的苏州国家历史文化名城保护信息管理系统，提高保护工作的智能化管理水平", .require⟩
theorem cases_f0485f73fb01_41 : Cases norm_f0485f73fb01_41 .aligned .opposed := obligation _ _

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
-/
/- 原文节选　第六条　教育行政主管部门和其他学校主管部门应当加强学校的安全管理工作，建立健全学校安全管理和伤害事故预防的工作制度，监督学校落实预防伤害事故的措施。 -/
def norm_a34320c337fa_6 : Norm := ⟨"教育行政主管部门和其他学校主管部门", "加强学校的安全管理工作，建立健全学校安全管理和伤害事故预防的工作制度，监督学校落实预防伤害事故的措施", .require⟩
theorem cases_a34320c337fa_6 : Cases norm_a34320c337fa_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　卫生行政主管部门应当对学校的食品和饮用水的卫生状况以及疾病预防和控制工作依法进行监督、检查，指导学校改进卫生工作。 -/
def norm_a34320c337fa_7 : Norm := ⟨"卫生行政主管部门", "对学校的食品和饮用水的卫生状况以及疾病预防和控制工作依法进行监督、检查，指导学校改进卫生工作", .require⟩
theorem cases_a34320c337fa_7 : Cases norm_a34320c337fa_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　学校应当依据保险法律、行政法规的有关规定，参加学生伤害事故责任保险。 -/
def norm_a34320c337fa_31 : Norm := ⟨"学校", "依据保险法律、行政法规的有关规定，参加学生伤害事故责任保险", .require⟩
theorem cases_a34320c337fa_31 : Cases norm_a34320c337fa_31 .aligned .opposed := obligation _ _

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
-/
/- 原文节选　第十一条　教育行政等有关部门应当建立健全心理健康教育培训制度，组织教职工参加心理健康教育培训，指导学校配备专职和兼职心理健康教育教师。 -/
def norm_fc0418839e1d_11 : Norm := ⟨"教育行政等有关部门", "建立健全心理健康教育培训制度，组织教职工参加心理健康教育培训，指导学校配备专职和兼职心理健康教育教师", .require⟩
theorem cases_fc0418839e1d_11 : Cases norm_fc0418839e1d_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　教育行政部门应当加强学生心理健康家庭教育指导，完善线上和线下家庭教育平台，建立健全家庭教育指导专门队伍，定期组织家庭教育指导活动。 -/
def norm_fc0418839e1d_12 : Norm := ⟨"教育行政部门", "加强学生心理健康家庭教育指导，完善线上和线下家庭教育平台，建立健全家庭教育指导专门队伍，定期组织家庭教育指导活动", .require⟩
theorem cases_fc0418839e1d_12 : Cases norm_fc0418839e1d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　教育行政部门应当会同卫生健康行政部门建立健全学生心理健康医教协同机制，指导学校与医疗机构建立常态化工作联系，组建学生心理健康专家团队，加强学生心理健康状况分析研究。 -/
def norm_fc0418839e1d_14 : Norm := ⟨"教育行政部门", "会同卫生健康行政部门建立健全学生心理健康医教协同机制，指导学校与医疗机构建立常态化工作联系，组建学生心理健康专家团队，加强学生心理健康状况分析研究", .require⟩
theorem cases_fc0418839e1d_14 : Cases norm_fc0418839e1d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　卫生健康行政部门应当加强“12356”心理援助热线建设，为学生和家长等提供二十四小时心理健康教育、心理咨询、心理疏导、心理危机干预等服务。 -/
def norm_fc0418839e1d_16 : Norm := ⟨"卫生健康行政部门", "加强“12356”心理援助热线建设，为学生和家长等提供二十四小时心理健康教育、心理咨询、心理疏导、心理危机干预等服务", .require⟩
theorem cases_fc0418839e1d_16 : Cases norm_fc0418839e1d_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　网信部门应当督促属地网络平台、网络账号及时排查、清理影响学生身心健康的网络违法和不良信息，配合教育行政部门开展涉及学生心理健康的舆论引导工作。 -/
def norm_fc0418839e1d_18 : Norm := ⟨"网信部门", "督促属地网络平台、网络账号及时排查、清理影响学生身心健康的网络违法和不良信息，配合教育行政部门开展涉及学生心理健康的舆论引导工作", .require⟩
theorem cases_fc0418839e1d_18 : Cases norm_fc0418839e1d_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　学校应当注重德智体美劳“五育融合”，健全学生心理健康工作体系，推动学生思想道德素质、科学文化素质和身心健康素质协调发展。 -/
def norm_fc0418839e1d_19 : Norm := ⟨"学校", "注重德智体美劳“五育融合”，健全学生心理健康工作体系，推动学生思想道德素质、科学文化素质和身心健康素质协调发展", .require⟩
theorem cases_fc0418839e1d_19 : Cases norm_fc0418839e1d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　学校应当为每个学生配备一名成长导师。 -/
def norm_fc0418839e1d_21 : Norm := ⟨"学校", "为每个学生配备一名成长导师", .require⟩
theorem cases_fc0418839e1d_21 : Cases norm_fc0418839e1d_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　学校应当推进心理辅导室建设，规范管理运行，常态化开展学生心理辅导和心理健康服务。 -/
def norm_fc0418839e1d_23 : Norm := ⟨"学校", "推进心理辅导室建设，规范管理运行，常态化开展学生心理辅导和心理健康服务", .require⟩
theorem cases_fc0418839e1d_23 : Cases norm_fc0418839e1d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　学校应当重点关注有先天性疾病、存在早期心理创伤、家庭遭遇重大变故、沉迷网络等学生群体，掌握其心理健康状况，及时提供关爱服务。 -/
def norm_fc0418839e1d_27 : Norm := ⟨"学校", "重点关注有先天性疾病、存在早期心理创伤、家庭遭遇重大变故、沉迷网络等学生群体，掌握其心理健康状况，及时提供关爱服务", .require⟩
theorem cases_fc0418839e1d_27 : Cases norm_fc0418839e1d_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　学校应当畅通家校沟通渠道，告知学生父母或者其他监护人需要配合的事项以及学生在校期间学习、生活和心理等情况，指导学生父母或者其他监护人开展家庭教育和心理疏导。 -/
def norm_fc0418839e1d_29 : Norm := ⟨"学校", "畅通家校沟通渠道，告知学生父母或者其他监护人需要配合的事项以及学生在校期间学习、生活和心理等情况，指导学生父母或者其他监护人开展家庭教育和心理疏导", .require⟩
theorem cases_fc0418839e1d_29 : Cases norm_fc0418839e1d_29 .aligned .opposed := obligation _ _

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
-/
/- 原文节选　第七条　村民委员会应当协助做好村庄规划编制、农村住房建设管理、基础设施和公共服务设施建设与维护管理等活动，依法推动将乡村建设的相关内容纳入村规民约，指导村民依法建设住房。 -/
def norm_c2dd2bc45fb5_7 : Norm := ⟨"村民委员会", "协助做好村庄规划编制、农村住房建设管理、基础设施和公共服务设施建设与维护管理等活动，依法推动将乡村建设的相关内容纳入村规民约，指导村民依法建设住房", .require⟩
theorem cases_c2dd2bc45fb5_7 : Cases norm_c2dd2bc45fb5_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　自然资源和规划部门应当根据国土空间规划组织编制镇村布局规划，报本级人民政府批准。 -/
def norm_c2dd2bc45fb5_10 : Norm := ⟨"自然资源和规划部门", "根据国土空间规划组织编制镇村布局规划，报本级人民政府批准", .require⟩
theorem cases_c2dd2bc45fb5_10 : Cases norm_c2dd2bc45fb5_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　镇人民政府应当依法组织编制村庄规划，报上一级人民政府审批。 -/
def norm_c2dd2bc45fb5_11 : Norm := ⟨"镇人民政府", "依法组织编制村庄规划，报上一级人民政府审批", .require⟩
theorem cases_c2dd2bc45fb5_11 : Cases norm_c2dd2bc45fb5_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　本市各级人民政府和有关部门应当按照相关规划要求，根据村庄所处地域、基础条件、发展方向做好风貌管控，因地制宜推进乡村风貌的保护提升。 -/
def norm_c2dd2bc45fb5_17 : Norm := ⟨"本市各级人民政府和有关部门", "按照相关规划要求，根据村庄所处地域、基础条件、发展方向做好风貌管控，因地制宜推进乡村风貌的保护提升", .require⟩
theorem cases_c2dd2bc45fb5_17 : Cases norm_c2dd2bc45fb5_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　镇人民政府应当组织清理村内道路、公共场所的堆放物，规范宣传栏、户外广告等设施设置，组织修缮、处理残破、损毁的村民集体所有的建筑物、构筑物，督促村民修缮、处理残破、损毁的住房、附属用房，保持村庄公共空间有序、美观、整洁。 -/
def norm_c2dd2bc45fb5_22 : Norm := ⟨"镇人民政府", "组织清理村内道路、公共场所的堆放物，规范宣传栏、户外广告等设施设置，组织修缮、处理残破、损毁的村民集体所有的建筑物、构筑物，督促村民修缮、处理残破、损毁的住房、附属用房，保持村庄公共空间有序、美观、整洁", .require⟩
theorem cases_c2dd2bc45fb5_22 : Cases norm_c2dd2bc45fb5_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级市（区）人民政府应当组织交通运输部门和镇人民政府以县域为单元，加强农村公路的建设、管理和养护，推进乡道、村道的提档升级，提升道路通达深度和农村公路技术等级。 -/
def norm_c2dd2bc45fb5_24 : Norm := ⟨"县级市（区）人民政府", "组织交通运输部门和镇人民政府以县域为单元，加强农村公路的建设、管理和养护，推进乡道、村道的提档升级，提升道路通达深度和农村公路技术等级", .require⟩
theorem cases_c2dd2bc45fb5_24 : Cases norm_c2dd2bc45fb5_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　水务部门应当推进乡村防汛抗旱基础设施建设。 -/
def norm_c2dd2bc45fb5_25 : Norm := ⟨"水务部门", "推进乡村防汛抗旱基础设施建设", .require⟩
theorem cases_c2dd2bc45fb5_25 : Cases norm_c2dd2bc45fb5_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　水务部门应当巩固提升城乡一体化供水服务水平，优化管网布局，更新改造老旧供水管网，保障农村地区供水安全。 -/
def norm_c2dd2bc45fb5_26 : Norm := ⟨"水务部门", "巩固提升城乡一体化供水服务水平，优化管网布局，更新改造老旧供水管网，保障农村地区供水安全", .require⟩
theorem cases_c2dd2bc45fb5_26 : Cases norm_c2dd2bc45fb5_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级市（区）人民政府应当巩固提升农村电力保障水平，开展配套电网改造，发展太阳能、地热能、生物质能等清洁能源，按照有关规定推进燃气管网建设。 -/
def norm_c2dd2bc45fb5_28 : Norm := ⟨"县级市（区）人民政府", "巩固提升农村电力保障水平，开展配套电网改造，发展太阳能、地热能、生物质能等清洁能源，按照有关规定推进燃气管网建设", .require⟩
theorem cases_c2dd2bc45fb5_28 : Cases norm_c2dd2bc45fb5_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　镇人民政府应当结合农业生产实际，推进综合农事服务场所建设，集中配备育秧、农机库房、烘干、维修车间等设施设备，满足农业生产服务需求。 -/
def norm_c2dd2bc45fb5_31 : Norm := ⟨"镇人民政府", "结合农业生产实际，推进综合农事服务场所建设，集中配备育秧、农机库房、烘干、维修车间等设施设备，满足农业生产服务需求", .require⟩
theorem cases_c2dd2bc45fb5_31 : Cases norm_c2dd2bc45fb5_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　本市各级人民政府和有关部门应当统筹城乡数字化基础设施建设，推进广播电视、交通、电力、水利等乡村基础设施的网络化、数字化、智能化改造，组织实施信息基础设施提升工程。 -/
def norm_c2dd2bc45fb5_33 : Norm := ⟨"本市各级人民政府和有关部门", "统筹城乡数字化基础设施建设，推进广播电视、交通、电力、水利等乡村基础设施的网络化、数字化、智能化改造，组织实施信息基础设施提升工程", .require⟩
theorem cases_c2dd2bc45fb5_33 : Cases norm_c2dd2bc45fb5_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市人民政府应当加大农村住房建设土地使用支持力度，加强对宅基地管理的指导和监督。 -/
def norm_c2dd2bc45fb5_34 : Norm := ⟨"市人民政府", "加大农村住房建设土地使用支持力度，加强对宅基地管理的指导和监督", .require⟩
theorem cases_c2dd2bc45fb5_34 : Cases norm_c2dd2bc45fb5_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　住房和城乡建设部门应当组织编制农村住房设计通用图集，免费供村民选择使用。 -/
def norm_c2dd2bc45fb5_36 : Norm := ⟨"住房和城乡建设部门", "组织编制农村住房设计通用图集，免费供村民选择使用", .require⟩
theorem cases_c2dd2bc45fb5_36 : Cases norm_c2dd2bc45fb5_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　建房村民应当委托具有相应资质的建筑施工单位或者具备相应技能的乡村建设工匠进行施工。 -/
def norm_c2dd2bc45fb5_42 : Norm := ⟨"建房村民", "委托具有相应资质的建筑施工单位或者具备相应技能的乡村建设工匠进行施工", .require⟩
theorem cases_c2dd2bc45fb5_42 : Cases norm_c2dd2bc45fb5_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　建房村民应当承担农村住房建设主体责任。 -/
def norm_c2dd2bc45fb5_43 : Norm := ⟨"建房村民", "承担农村住房建设主体责任", .require⟩
theorem cases_c2dd2bc45fb5_43 : Cases norm_c2dd2bc45fb5_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　镇人民政府应当按照档案管理规定，建立农村住房建设档案，采取数字化等方式，对收集到的农村住房建设资料进行整理归档，并推进信息共享。 -/
def norm_c2dd2bc45fb5_46 : Norm := ⟨"镇人民政府", "按照档案管理规定，建立农村住房建设档案，采取数字化等方式，对收集到的农村住房建设资料进行整理归档，并推进信息共享", .require⟩
theorem cases_c2dd2bc45fb5_46 : Cases norm_c2dd2bc45fb5_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　本市各级人民政府应当建立农村危旧住房管理机制。 -/
def norm_c2dd2bc45fb5_48 : Norm := ⟨"本市各级人民政府", "建立农村危旧住房管理机制", .require⟩
theorem cases_c2dd2bc45fb5_48 : Cases norm_c2dd2bc45fb5_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　本市各级人民政府应当将乡村建设工作作为政府支出的重点领域，合理安排乡村建设资金投入。 -/
def norm_c2dd2bc45fb5_52 : Norm := ⟨"本市各级人民政府", "将乡村建设工作作为政府支出的重点领域，合理安排乡村建设资金投入", .require⟩
theorem cases_c2dd2bc45fb5_52 : Cases norm_c2dd2bc45fb5_52 .aligned .opposed := obligation _ _

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
-/
/- 原文节选　第十一条　数据部门应当会同发展和改革、工业和信息化等部门，支持人工智能应用领域的公共数据开发利用、企业数据共享激励、行业数据融合开发，构筑多元化、集约化、标准化的数据资源供给体系。 -/
def norm_0bcad175eeac_11 : Norm := ⟨"数据部门", "会同发展和改革、工业和信息化等部门，支持人工智能应用领域的公共数据开发利用、企业数据共享激励、行业数据融合开发，构筑多元化、集约化、标准化的数据资源供给体系", .require⟩
theorem cases_0bcad175eeac_11 : Cases norm_0bcad175eeac_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当支持人工智能全产业链发展，推动人工智能产业集聚区建设，营造人工智能发展良好生态。 -/
def norm_0bcad175eeac_17 : Norm := ⟨"市人民政府", "支持人工智能全产业链发展，推动人工智能产业集聚区建设，营造人工智能发展良好生态", .require⟩
theorem cases_0bcad175eeac_17 : Cases norm_0bcad175eeac_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　科技等部门应当支持人工智能创新成果高效转化。 -/
def norm_0bcad175eeac_22 : Norm := ⟨"科技等部门", "支持人工智能创新成果高效转化", .require⟩
theorem cases_0bcad175eeac_22 : Cases norm_0bcad175eeac_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　有关行业主管部门应当采取措施推动开放本行业、本领域应用场景，促进场景培育、推广。 -/
def norm_0bcad175eeac_30 : Norm := ⟨"有关行业主管部门", "采取措施推动开放本行业、本领域应用场景，促进场景培育、推广", .require⟩
theorem cases_0bcad175eeac_30 : Cases norm_0bcad175eeac_30 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　市场监督管理等部门应当建立人工智能领域知识产权协同保护机制，提供知识产权保护风险预警、维权辅导等服务，引导企业开展境外知识产权布局。 -/
def norm_0bcad175eeac_51 : Norm := ⟨"市场监督管理等部门", "建立人工智能领域知识产权协同保护机制，提供知识产权保护风险预警、维权辅导等服务，引导企业开展境外知识产权布局", .require⟩
theorem cases_0bcad175eeac_51 : Cases norm_0bcad175eeac_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　市场监督管理等部门应当统筹本市人工智能领域标准化工作，推动人工智能标准体系建设。 -/
def norm_0bcad175eeac_52 : Norm := ⟨"市场监督管理等部门", "统筹本市人工智能领域标准化工作，推动人工智能标准体系建设", .require⟩
theorem cases_0bcad175eeac_52 : Cases norm_0bcad175eeac_52 .aligned .opposed := obligation _ _

/- 《苏州市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4
-/
/- 原文节选　第四条　代表应当围绕本市经济社会发展中的重大问题和人民群众普遍关心的问题，深入开展调查研究，广泛听取各方意见，在充分酝酿并认真准备的基础上提出议案。 -/
def norm_7041f0cb600a_4 : Norm := ⟨"代表", "围绕本市经济社会发展中的重大问题和人民群众普遍关心的问题，深入开展调查研究，广泛听取各方意见，在充分酝酿并认真准备的基础上提出议案", .require⟩
theorem cases_7041f0cb600a_4 : Cases norm_7041f0cb600a_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民代表大会常务委员会代表议案工作机构应当做好代表议案相关资料的收集、立卷、归档工作。 -/
def norm_7041f0cb600a_25 : Norm := ⟨"市人民代表大会常务委员会代表议案工作机构", "做好代表议案相关资料的收集、立卷、归档工作", .require⟩
theorem cases_7041f0cb600a_25 : Cases norm_7041f0cb600a_25 .aligned .opposed := obligation _ _

/- 《苏州市人民代表大会常务委员会关于执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837fe9e7778
-/
/- 原文节选　第六条　常务委员会应当围绕本行政区域内关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，有计划地对有关法律、法规实施情况组织执法检查。 -/
def norm_b3983d5759e7_6 : Norm := ⟨"常务委员会", "围绕本行政区域内关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，有计划地对有关法律、法规实施情况组织执法检查", .require⟩
theorem cases_b3983d5759e7_6 : Cases norm_b3983d5759e7_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　常务委员会应当根据精干、效能的原则建立执法检查组。 -/
def norm_b3983d5759e7_8 : Norm := ⟨"常务委员会", "根据精干、效能的原则建立执法检查组", .require⟩
theorem cases_b3983d5759e7_8 : Cases norm_b3983d5759e7_8 .aligned .opposed := obligation _ _

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
-/
/- 原文节选　第四条　本市各级人民政府应当加强对优化营商环境工作的组织领导，持续完善优化营商环境政策措施，建立健全工作协调机制，建立政企互动沟通机制，及时协调、解决优化营商环境工作中的重大问题，增强行政行为的公开透明度和可预期性。 -/
def norm_2395f509a9ed_4 : Norm := ⟨"本市各级人民政府", "加强对优化营商环境工作的组织领导，持续完善优化营商环境政策措施，建立健全工作协调机制，建立政企互动沟通机制，及时协调、解决优化营商环境工作中的重大问题，增强行政行为的公开透明度和可预期性", .require⟩
theorem cases_2395f509a9ed_4 : Cases norm_2395f509a9ed_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　本市各级人民政府和有关部门应当结合实际，充分运用现行法律制度、政策资源，探索具体可行的优化营商环境创新做法。 -/
def norm_2395f509a9ed_5 : Norm := ⟨"本市各级人民政府和有关部门", "结合实际，充分运用现行法律制度、政策资源，探索具体可行的优化营商环境创新做法", .require⟩
theorem cases_2395f509a9ed_5 : Cases norm_2395f509a9ed_5 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　税务机关应当优化办税缴费流程，精简办税资料，减轻办税缴费负担。 -/
def norm_2395f509a9ed_40 : Norm := ⟨"税务机关", "优化办税缴费流程，精简办税资料，减轻办税缴费负担", .require⟩
theorem cases_2395f509a9ed_40 : Cases norm_2395f509a9ed_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　不动产登记机构应当提供网上登记服务，并与有关部门加强业务协同、数据共享，推动交易、纳税、登记全流程网上办理。 -/
def norm_2395f509a9ed_42 : Norm := ⟨"不动产登记机构", "提供网上登记服务，并与有关部门加强业务协同、数据共享，推动交易、纳税、登记全流程网上办理", .require⟩
theorem cases_2395f509a9ed_42 : Cases norm_2395f509a9ed_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　本市各级人民政府和有关部门应当支持中介服务机构发展，加强中介服务收费监管和信用监管，规范中介服务机构及其从业人员执业行为。 -/
def norm_2395f509a9ed_43 : Norm := ⟨"本市各级人民政府和有关部门", "支持中介服务机构发展，加强中介服务收费监管和信用监管，规范中介服务机构及其从业人员执业行为", .require⟩
theorem cases_2395f509a9ed_43 : Cases norm_2395f509a9ed_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　本市各级人民政府和有关部门应当构建亲清新型政商关系，建立常态高效的市场主体意见征集机制，采用多种方式及时倾听和回应市场主体的合理反映和诉求，依法帮助市场主体协调解决生产经营中遇到的困难和问题。 -/
def norm_2395f509a9ed_45 : Norm := ⟨"本市各级人民政府和有关部门", "构建亲清新型政商关系，建立常态高效的市场主体意见征集机制，采用多种方式及时倾听和回应市场主体的合理反映和诉求，依法帮助市场主体协调解决生产经营中遇到的困难和问题", .require⟩
theorem cases_2395f509a9ed_45 : Cases norm_2395f509a9ed_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　本市各级人民政府和有关部门应当做好营商环境舆情收集和回应工作，对于在舆情中暴露的损害营商环境的行为及时调查处理，并向社会公开调查处理结果。 -/
def norm_2395f509a9ed_46 : Norm := ⟨"本市各级人民政府和有关部门", "做好营商环境舆情收集和回应工作，对于在舆情中暴露的损害营商环境的行为及时调查处理，并向社会公开调查处理结果", .require⟩
theorem cases_2395f509a9ed_46 : Cases norm_2395f509a9ed_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　本市各级人民政府和有关部门应当遵循谁执法谁普法的原则，加强优化营商环境法治宣传教育，营造良好的优化营商环境氛围。 -/
def norm_2395f509a9ed_58 : Norm := ⟨"本市各级人民政府和有关部门", "遵循谁执法谁普法的原则，加强优化营商环境法治宣传教育，营造良好的优化营商环境氛围", .require⟩
theorem cases_2395f509a9ed_58 : Cases norm_2395f509a9ed_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　监察机关应当加强对公职人员推动优化营商环境工作的监督，畅通市场主体反映问题的渠道，严肃查处损害营商环境的违法违规行为。 -/
def norm_2395f509a9ed_61 : Norm := ⟨"监察机关", "加强对公职人员推动优化营商环境工作的监督，畅通市场主体反映问题的渠道，严肃查处损害营商环境的违法违规行为", .require⟩
theorem cases_2395f509a9ed_61 : Cases norm_2395f509a9ed_61 .aligned .opposed := obligation _ _

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
-/
/- 原文节选　第十一条　市发展和改革部门应当会同工业和信息化、交通运输等部门建立全市统一的低空经济产业服务平台，提供政策解读、产品展示、场景发布、供需对接、金融支持等服务。 -/
def norm_5960372a926a_11 : Norm := ⟨"市发展和改革部门", "会同工业和信息化、交通运输等部门建立全市统一的低空经济产业服务平台，提供政策解读、产品展示、场景发布、供需对接、金融支持等服务", .require⟩
theorem cases_5960372a926a_11 : Cases norm_5960372a926a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　交通运输部门应当会同工业和信息化、市场监督管理等部门培育发展适航审定的服务机构。 -/
def norm_5960372a926a_19 : Norm := ⟨"交通运输部门", "会同工业和信息化、市场监督管理等部门培育发展适航审定的服务机构", .require⟩
theorem cases_5960372a926a_19 : Cases norm_5960372a926a_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　气象部门应当加强低空气象监测基础设施规划和建设，会同有关部门建立气象监测预报预警服务体系，组织低空气象监测预报预警技术研发，为低空飞行提供气象服务保障。 -/
def norm_5960372a926a_24 : Norm := ⟨"气象部门", "加强低空气象监测基础设施规划和建设，会同有关部门建立气象监测预报预警服务体系，组织低空气象监测预报预警技术研发，为低空飞行提供气象服务保障", .require⟩
theorem cases_5960372a926a_24 : Cases norm_5960372a926a_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当组织建设具备低空飞行计划申报、航路规划、飞行控制、通信感知、监管处置等功能的低空智能网联系统。 -/
def norm_5960372a926a_25 : Norm := ⟨"市人民政府", "组织建设具备低空飞行计划申报、航路规划、飞行控制、通信感知、监管处置等功能的低空智能网联系统", .require⟩
theorem cases_5960372a926a_25 : Cases norm_5960372a926a_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当组织发展和改革、自然资源和规划、住房和城乡建设、交通运输、数据等部门，汇聚实景三维、低空空域等数据，构建本市低空数字底座。 -/
def norm_5960372a926a_26 : Norm := ⟨"市人民政府", "组织发展和改革、自然资源和规划、住房和城乡建设、交通运输、数据等部门，汇聚实景三维、低空空域等数据，构建本市低空数字底座", .require⟩
theorem cases_5960372a926a_26 : Cases norm_5960372a926a_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市交通运输部门应当依托低空智能网联系统，组织建设全市统一的低空飞行服务平台，与上级平台进行信息和服务对接，提升低空飞行服务质效。 -/
def norm_5960372a926a_31 : Norm := ⟨"市交通运输部门", "依托低空智能网联系统，组织建设全市统一的低空飞行服务平台，与上级平台进行信息和服务对接，提升低空飞行服务质效", .require⟩
theorem cases_5960372a926a_31 : Cases norm_5960372a926a_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　交通运输部门应当统筹推进市内、城际等客运航线的运营，推动发展联程接驳、空中通勤、商务出行等低空出行新业态。 -/
def norm_5960372a926a_37 : Norm := ⟨"交通运输部门", "统筹推进市内、城际等客运航线的运营，推动发展联程接驳、空中通勤、商务出行等低空出行新业态", .require⟩
theorem cases_5960372a926a_37 : Cases norm_5960372a926a_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　农业农村部门应当推动低空航空器在农情监测、播种施肥投饵、病虫害防治、农产品搬运等农业生产作业活动中的应用。 -/
def norm_5960372a926a_40 : Norm := ⟨"农业农村部门", "推动低空航空器在农情监测、播种施肥投饵、病虫害防治、农产品搬运等农业生产作业活动中的应用", .require⟩
theorem cases_5960372a926a_40 : Cases norm_5960372a926a_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　本市各级人民政府和有关部门应当统筹安排资金支持低空经济发展，重点用于引进和培育低空经济企业、开展技术创新、促进应用场景推广。 -/
def norm_5960372a926a_42 : Norm := ⟨"本市各级人民政府和有关部门", "统筹安排资金支持低空经济发展，重点用于引进和培育低空经济企业、开展技术创新、促进应用场景推广", .require⟩
theorem cases_5960372a926a_42 : Cases norm_5960372a926a_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市场监督管理部门应当会同工业和信息化等部门推动低空经济相关标准化工作，推进与长三角区域其他城市、低空经济发展先行地区技术和服务标准转化应用。 -/
def norm_5960372a926a_45 : Norm := ⟨"市场监督管理部门", "会同工业和信息化等部门推动低空经济相关标准化工作，推进与长三角区域其他城市、低空经济发展先行地区技术和服务标准转化应用", .require⟩
theorem cases_5960372a926a_45 : Cases norm_5960372a926a_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　公安机关应当根据公布的管制空域具体范围，对低空航空器在管制空域及其周边飞行时实施分级管控，采取预警、警告、限制飞行等措施。 -/
def norm_5960372a926a_52 : Norm := ⟨"公安机关", "根据公布的管制空域具体范围，对低空航空器在管制空域及其周边飞行时实施分级管控，采取预警、警告、限制飞行等措施", .require⟩
theorem cases_5960372a926a_52 : Cases norm_5960372a926a_52 .aligned .opposed := obligation _ _

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
-/
/- 原文节选　第十九条　业主委员会成员应当由本物业管理区域内履行业主义务、热心公益事业、责任心强、具有一定组织能力的业主担任。 -/
def norm_fe2ad679a073_19 : Norm := ⟨"业主委员会成员", "由本物业管理区域内履行业主义务、热心公益事业、责任心强、具有一定组织能力的业主担任", .require⟩
theorem cases_fe2ad679a073_19 : Cases norm_fe2ad679a073_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　物业管理委员会应当根据物业管理区域实际情况，及时指导推动成立业主大会、业主委员会。 -/
def norm_fe2ad679a073_30 : Norm := ⟨"物业管理委员会", "根据物业管理区域实际情况，及时指导推动成立业主大会、业主委员会", .require⟩
theorem cases_fe2ad679a073_30 : Cases norm_fe2ad679a073_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级市（区）物业管理行政主管部门应当建立物业管理区域档案。 -/
def norm_fe2ad679a073_34 : Norm := ⟨"县级市（区）物业管理行政主管部门", "建立物业管理区域档案", .require⟩
theorem cases_fe2ad679a073_34 : Cases norm_fe2ad679a073_34 .aligned .opposed := obligation _ _

/- 原文节选　第七十四条　任何单位和个人不得擅自占用、挖掘物业管理区域内的道路、场地、绿地或者占用其他共用部位、共用设施设备。 -/
def norm_fe2ad679a073_74 : Norm := ⟨"任何单位和个人", "擅自占用、挖掘物业管理区域内的道路、场地、绿地或者占用其他共用部位、共用设施设备", .forbid⟩
theorem cases_fe2ad679a073_74 : Cases norm_fe2ad679a073_74 .opposed .aligned := prohibition _ _

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
-/
/- 原文节选　第十七条　公共汽车客运服务设施日常管理单位应当按照管理规范和要求，对设施进行定期维护保养，保持设施完好、整洁。 -/
def norm_b348a4d7de94_17 : Norm := ⟨"公共汽车客运服务设施日常管理单位", "按照管理规范和要求，对设施进行定期维护保养，保持设施完好、整洁", .require⟩
theorem cases_b348a4d7de94_17 : Cases norm_b348a4d7de94_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　交通运输主管部门应当监督指导经营者建立公交线路运行显示、多媒体综合查询以及乘客服务等信息系统，实现公共汽车与轨道交通等服务系统互联互通，并定期向社会发布有关信息，为乘客提供出行方案、换乘方式等实时公交信息查询服务。 -/
def norm_b348a4d7de94_28 : Norm := ⟨"交通运输主管部门", "监督指导经营者建立公交线路运行显示、多媒体综合查询以及乘客服务等信息系统，实现公共汽车与轨道交通等服务系统互联互通，并定期向社会发布有关信息，为乘客提供出行方案、换乘方式等实时公交信息查询服务", .require⟩
theorem cases_b348a4d7de94_28 : Cases norm_b348a4d7de94_28 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　交通运输主管部门应当会同有关部门制定公共汽车客运突发事件应急预案，报本级人民政府批准。 -/
def norm_b348a4d7de94_44 : Norm := ⟨"交通运输主管部门", "会同有关部门制定公共汽车客运突发事件应急预案，报本级人民政府批准", .require⟩
theorem cases_b348a4d7de94_44 : Cases norm_b348a4d7de94_44 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　交通运输主管部门应当每年对公共汽车运营服务状况组织评估，并建立健全乘客代表参与机制和第三方评估机制。 -/
def norm_b348a4d7de94_50 : Norm := ⟨"交通运输主管部门", "每年对公共汽车运营服务状况组织评估，并建立健全乘客代表参与机制和第三方评估机制", .require⟩
theorem cases_b348a4d7de94_50 : Cases norm_b348a4d7de94_50 .aligned .opposed := obligation _ _

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
-/
/- 原文节选　第三条　各级人民政府应当将公路发展纳入本地区国民经济和社会发展计划，依法保障公路规划、建设资金，并将公路管理、养护所需经费以及公路管理机构行使公路行政管理职能所需经费纳入本级人民政府财政预算。 -/
def norm_730129860432_3 : Norm := ⟨"各级人民政府", "将公路发展纳入本地区国民经济和社会发展计划，依法保障公路规划、建设资金，并将公路管理、养护所需经费以及公路管理机构行使公路行政管理职能所需经费纳入本级人民政府财政预算", .require⟩
theorem cases_730129860432_3 : Cases norm_730129860432_3 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　收费公路经营管理者应当按照公路等级设置符合标准的公路附属设施，由公路管理机构监督实施。 -/
def norm_730129860432_34 : Norm := ⟨"收费公路经营管理者", "按照公路等级设置符合标准的公路附属设施，由公路管理机构监督实施", .require⟩
theorem cases_730129860432_34 : Cases norm_730129860432_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　高速公路经营管理者应当完善高速公路加油、汽车维修、餐饮住宿、商品供应等配套设施，提高高速公路综合服务能力。 -/
def norm_730129860432_35 : Norm := ⟨"高速公路经营管理者", "完善高速公路加油、汽车维修、餐饮住宿、商品供应等配套设施，提高高速公路综合服务能力", .require⟩
theorem cases_730129860432_35 : Cases norm_730129860432_35 .aligned .opposed := obligation _ _

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
-/
/- 原文节选　第七条　公安机关应当制定年度宣传计划，会同有关部门和单位开展依法、文明、科学养犬知识的宣传教育。 -/
def norm_62377885dc7e_7 : Norm := ⟨"公安机关", "制定年度宣传计划，会同有关部门和单位开展依法、文明、科学养犬知识的宣传教育", .require⟩
theorem cases_62377885dc7e_7 : Cases norm_62377885dc7e_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　个人不得饲养大型犬只、烈性犬只。 -/
def norm_62377885dc7e_13 : Norm := ⟨"个人", "饲养大型犬只、烈性犬只", .forbid⟩
theorem cases_62377885dc7e_13 : Cases norm_62377885dc7e_13 .opposed .aligned := prohibition _ _

/- 原文节选　第十八条　公安机关应当建立养犬管理电子档案。 -/
def norm_62377885dc7e_18 : Norm := ⟨"公安机关", "建立养犬管理电子档案", .require⟩
theorem cases_62377885dc7e_18 : Cases norm_62377885dc7e_18 .aligned .opposed := obligation _ _

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
-/
/- 原文节选　第九条　地方海事管理机构应当加强对船员的水上交通安全教育，负责船员培训工作的监督管理。 -/
def norm_633b3e8c3d07_9 : Norm := ⟨"地方海事管理机构", "加强对船员的水上交通安全教育，负责船员培训工作的监督管理", .require⟩
theorem cases_633b3e8c3d07_9 : Cases norm_633b3e8c3d07_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　地方海事管理机构应当在航道沿线的古桥、古驳岸、古码头等文物保护单位和古建筑的水域，设置限速、禁停等交通安全标志。 -/
def norm_633b3e8c3d07_15 : Norm := ⟨"地方海事管理机构", "在航道沿线的古桥、古驳岸、古码头等文物保护单位和古建筑的水域，设置限速、禁停等交通安全标志", .require⟩
theorem cases_633b3e8c3d07_15 : Cases norm_633b3e8c3d07_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　风景旅游区管理机构应当加强对所属水域的交通安全管理，督促水上旅游经营单位建立、健全安全管理制度和应急预案，并定期开展演练。 -/
def norm_633b3e8c3d07_22 : Norm := ⟨"风景旅游区管理机构", "加强对所属水域的交通安全管理，督促水上旅游经营单位建立、健全安全管理制度和应急预案，并定期开展演练", .require⟩
theorem cases_633b3e8c3d07_22 : Cases norm_633b3e8c3d07_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　水上旅游经营单位应当在游客自行操作旅游船艇的活动水域，设置明显标志或者隔离设施。 -/
def norm_633b3e8c3d07_24 : Norm := ⟨"水上旅游经营单位", "在游客自行操作旅游船艇的活动水域，设置明显标志或者隔离设施", .require⟩
theorem cases_633b3e8c3d07_24 : Cases norm_633b3e8c3d07_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　地方海事管理机构应当加强对险要航段、船闸等过船设施水域的通航安全现场监管。 -/
def norm_633b3e8c3d07_32 : Norm := ⟨"地方海事管理机构", "加强对险要航段、船闸等过船设施水域的通航安全现场监管", .require⟩
theorem cases_633b3e8c3d07_32 : Cases norm_633b3e8c3d07_32 .aligned .opposed := obligation _ _

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
-/
/- 原文节选　第八条　本市各级人民政府及其有关部门应当定期组织开展出租房屋居住安全宣传教育，提高出租人、承租人居住安全意识。 -/
def norm_04ff206d1311_8 : Norm := ⟨"本市各级人民政府及其有关部门", "定期组织开展出租房屋居住安全宣传教育，提高出租人、承租人居住安全意识", .require⟩
theorem cases_04ff206d1311_8 : Cases norm_04ff206d1311_8 .aligned .opposed := obligation _ _

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
-/
/- 原文节选　第二十一条　起草单位应当成立有本单位负责人和相关业务机构工作人员，以及人民代表大会代表、有关专家参加的起草小组。 -/
def norm_7b2fa61a8f39_21 : Norm := ⟨"起草单位", "成立有本单位负责人和相关业务机构工作人员，以及人民代表大会代表、有关专家参加的起草小组", .require⟩
theorem cases_7b2fa61a8f39_21 : Cases norm_7b2fa61a8f39_21 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　法制工作委员会应当将常务委员会会议第一次审议意见和征集到的各方面意见汇总整理报送法制委员会，并根据需要印发常务委员会会议。 -/
def norm_7b2fa61a8f39_45 : Norm := ⟨"法制工作委员会", "将常务委员会会议第一次审议意见和征集到的各方面意见汇总整理报送法制委员会，并根据需要印发常务委员会会议", .require⟩
theorem cases_7b2fa61a8f39_45 : Cases norm_7b2fa61a8f39_45 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　法制工作委员会应当做好地方性法规的立法资料收集、立卷、归档和地方性法规汇编工作，并根据需要组织开展英文文本翻译工作。 -/
def norm_7b2fa61a8f39_63 : Norm := ⟨"法制工作委员会", "做好地方性法规的立法资料收集、立卷、归档和地方性法规汇编工作，并根据需要组织开展英文文本翻译工作", .require⟩
theorem cases_7b2fa61a8f39_63 : Cases norm_7b2fa61a8f39_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　常务委员会应当组织对地方性法规或者地方性法规中有关规定进行立法后评估。 -/
def norm_7b2fa61a8f39_66 : Norm := ⟨"常务委员会", "组织对地方性法规或者地方性法规中有关规定进行立法后评估", .require⟩
theorem cases_7b2fa61a8f39_66 : Cases norm_7b2fa61a8f39_66 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　常务委员会应当聘请专家顾问参与立法活动，提供咨询论证意见。 -/
def norm_7b2fa61a8f39_68 : Norm := ⟨"常务委员会", "聘请专家顾问参与立法活动，提供咨询论证意见", .require⟩
theorem cases_7b2fa61a8f39_68 : Cases norm_7b2fa61a8f39_68 .aligned .opposed := obligation _ _

/- 《苏州市古城墙保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b01618cdc58f30310
-/
/- 原文节选　第四条　市人民政府应当加强对古城墙保护工作的领导和统筹协调，将古城墙保护工作纳入国民经济和社会发展规划。 -/
def norm_1c723a84d3c9_4 : Norm := ⟨"市人民政府", "加强对古城墙保护工作的领导和统筹协调，将古城墙保护工作纳入国民经济和社会发展规划", .require⟩
theorem cases_1c723a84d3c9_4 : Cases norm_1c723a84d3c9_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　姑苏区人民政府应当在保护范围显著位置和其他需要提示公众的地段设立古城墙保护标志。 -/
def norm_1c723a84d3c9_11 : Norm := ⟨"姑苏区人民政府", "在保护范围显著位置和其他需要提示公众的地段设立古城墙保护标志", .require⟩
theorem cases_1c723a84d3c9_11 : Cases norm_1c723a84d3c9_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　姑苏区人民政府应当组织搜集散落的古城墙墙砖以及其他构件，用于古城墙的修复。 -/
def norm_1c723a84d3c9_18 : Norm := ⟨"姑苏区人民政府", "组织搜集散落的古城墙墙砖以及其他构件，用于古城墙的修复", .require⟩
theorem cases_1c723a84d3c9_18 : Cases norm_1c723a84d3c9_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　姑苏区人民政府应当按照古城墙保护的相关规划，组织开展古城墙保护研究，并会同相关部门、单位编制古城墙利用方案，明确与古城墙保护相适应的利用方式和要求，合理利用古城墙的历史文化资源，适度发展旅游观光、文化休闲等产业。 -/
def norm_1c723a84d3c9_20 : Norm := ⟨"姑苏区人民政府", "按照古城墙保护的相关规划，组织开展古城墙保护研究，并会同相关部门、单位编制古城墙利用方案，明确与古城墙保护相适应的利用方式和要求，合理利用古城墙的历史文化资源，适度发展旅游观光、文化休闲等产业", .require⟩
theorem cases_1c723a84d3c9_20 : Cases norm_1c723a84d3c9_20 .aligned .opposed := obligation _ _

/- 《苏州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dc71fa1905
-/
/- 原文节选　第四条　各级人民政府应当加强对古建筑保护工作的领导，将古建筑保护工作纳入国民经济和社会发展规划、国土空间规划。 -/
def norm_f7da12695197_4 : Norm := ⟨"各级人民政府", "加强对古建筑保护工作的领导，将古建筑保护工作纳入国民经济和社会发展规划、国土空间规划", .require⟩
theorem cases_f7da12695197_4 : Cases norm_f7da12695197_4 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当每年在财政预算内安排古建筑保护专项经费，用于古建筑的修缮、征购和古建筑保护奖励。 -/
def norm_f7da12695197_17 : Norm := ⟨"各级人民政府", "每年在财政预算内安排古建筑保护专项经费，用于古建筑的修缮、征购和古建筑保护奖励", .require⟩
theorem cases_f7da12695197_17 : Cases norm_f7da12695197_17 .aligned .opposed := obligation _ _

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
-/
/- 原文节选　第十一条　古村落所在地镇人民政府应当在古村落公布后一年内组织编制完成古村落保护规划。 -/
def norm_4b4dd3722bfd_11 : Norm := ⟨"古村落所在地镇人民政府", "在古村落公布后一年内组织编制完成古村落保护规划", .require⟩
theorem cases_4b4dd3722bfd_11 : Cases norm_4b4dd3722bfd_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　镇人民政府应当组织村民委员会对古村落内有损毁危险的古建筑进行普查登记，并将普查登记结果报文化部门。 -/
def norm_4b4dd3722bfd_18 : Norm := ⟨"镇人民政府", "组织村民委员会对古村落内有损毁危险的古建筑进行普查登记，并将普查登记结果报文化部门", .require⟩
theorem cases_4b4dd3722bfd_18 : Cases norm_4b4dd3722bfd_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　古村落所在地镇人民政府应当根据古村落保护规划和古建筑抢救修缮计划，制定古村落保护具体实施方案，按时完成古村落风貌整治和古建筑抢救修缮工作。 -/
def norm_4b4dd3722bfd_21 : Norm := ⟨"古村落所在地镇人民政府", "根据古村落保护规划和古建筑抢救修缮计划，制定古村落保护具体实施方案，按时完成古村落风貌整治和古建筑抢救修缮工作", .require⟩
theorem cases_4b4dd3722bfd_21 : Cases norm_4b4dd3722bfd_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市公安机关消防机构应当会同规划、文化、建设等部门，自本条例公布之日起一年内制定古村落消防安全管理规定和技术规范。 -/
def norm_4b4dd3722bfd_25 : Norm := ⟨"市公安机关消防机构", "会同规划、文化、建设等部门，自本条例公布之日起一年内制定古村落消防安全管理规定和技术规范", .require⟩
theorem cases_4b4dd3722bfd_25 : Cases norm_4b4dd3722bfd_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　镇人民政府应当统筹规划古村落内的生产经营活动。 -/
def norm_4b4dd3722bfd_26 : Norm := ⟨"镇人民政府", "统筹规划古村落内的生产经营活动", .require⟩
theorem cases_4b4dd3722bfd_26 : Cases norm_4b4dd3722bfd_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　规划部门应当会同文化、建设等部门建立古村落动态监测信息系统，对古村落的保护状况和规划实施进行动态监测，并对古村落保护利用情况进行年度评估。 -/
def norm_4b4dd3722bfd_28 : Norm := ⟨"规划部门", "会同文化、建设等部门建立古村落动态监测信息系统，对古村落的保护状况和规划实施进行动态监测，并对古村落保护利用情况进行年度评估", .require⟩
theorem cases_4b4dd3722bfd_28 : Cases norm_4b4dd3722bfd_28 .aligned .opposed := obligation _ _

/- 《苏州市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc08030c54
-/
/- 原文节选　第十条　各级人民政府应当每年安排一定经费用于古树名木的保护管理。 -/
def norm_1df5fb211bee_10 : Norm := ⟨"各级人民政府", "每年安排一定经费用于古树名木的保护管理", .require⟩
theorem cases_1df5fb211bee_10 : Cases norm_1df5fb211bee_10 .aligned .opposed := obligation _ _

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
-/
/- 原文节选　第二十四条　地名主管部门应当建立地名档案，加强对地名档案的管理。 -/
def norm_6990b51241d3_24 : Norm := ⟨"地名主管部门", "建立地名档案，加强对地名档案的管理", .require⟩
theorem cases_6990b51241d3_24 : Cases norm_6990b51241d3_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　地名主管部门应当加强地名信息化建设，建立地名数据库，并及时更新地名数据库信息。 -/
def norm_6990b51241d3_25 : Norm := ⟨"地名主管部门", "加强地名信息化建设，建立地名数据库，并及时更新地名数据库信息", .require⟩
theorem cases_6990b51241d3_25 : Cases norm_6990b51241d3_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　地名主管部门应当根据经济社会发展需要组织开发地名图书、地名查询系统、地名网站等地名公共服务产品，并向社会无偿提供地名信息查询服务。 -/
def norm_6990b51241d3_26 : Norm := ⟨"地名主管部门", "根据经济社会发展需要组织开发地名图书、地名查询系统、地名网站等地名公共服务产品，并向社会无偿提供地名信息查询服务", .require⟩
theorem cases_6990b51241d3_26 : Cases norm_6990b51241d3_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级地名委员会成员单位应当及时互通与地名有关的基础信息，实现资源共享，共同做好地名公共服务基础建设。 -/
def norm_6990b51241d3_27 : Norm := ⟨"各级地名委员会成员单位", "及时互通与地名有关的基础信息，实现资源共享，共同做好地名公共服务基础建设", .require⟩
theorem cases_6990b51241d3_27 : Cases norm_6990b51241d3_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市地名主管部门应当制定吴文化地名评定标准。 -/
def norm_6990b51241d3_30 : Norm := ⟨"市地名主管部门", "制定吴文化地名评定标准", .require⟩
theorem cases_6990b51241d3_30 : Cases norm_6990b51241d3_30 .aligned .opposed := obligation _ _

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
-/
/- 原文节选　第八条　市容环卫有关行业组织应当加强行业自律管理，参与制定并推动实施市容环卫管理标准、技术规范，开展行业培训和评价，共同推进市容环卫管理工作。 -/
def norm_de15729894bf_8 : Norm := ⟨"市容环卫有关行业组织", "加强行业自律管理，参与制定并推动实施市容环卫管理标准、技术规范，开展行业培训和评价，共同推进市容环卫管理工作", .require⟩
theorem cases_de15729894bf_8 : Cases norm_de15729894bf_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　本市各级人民政府应当结合本市季节性农副产品的实际情况，设置规划科学、数量合理的自产自销农副产品疏导点或者临时专业市场，供农民以及家庭农场、农民专业合作社等经营主体销售自产的农副产品。 -/
def norm_de15729894bf_22 : Norm := ⟨"本市各级人民政府", "结合本市季节性农副产品的实际情况，设置规划科学、数量合理的自产自销农副产品疏导点或者临时专业市场，供农民以及家庭农场、农民专业合作社等经营主体销售自产的农副产品", .require⟩
theorem cases_de15729894bf_22 : Cases norm_de15729894bf_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　环境卫生设施的管理和使用单位应当做好环境卫生设施的维修、保养工作。 -/
def norm_de15729894bf_30 : Norm := ⟨"环境卫生设施的管理和使用单位", "做好环境卫生设施的维修、保养工作", .require⟩
theorem cases_de15729894bf_30 : Cases norm_de15729894bf_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　城市管理行政主管部门应当明确城市管理行政执法岗位职责、事项清单、执法流程、行为规范，严格执行行政执法公示制度、执法全过程记录制度和重大执法决定法制审核制度，依法受理单位和个人的申请事项以及对有损市容环卫行为的投诉，依法查处违法行为。 -/
def norm_de15729894bf_41 : Norm := ⟨"城市管理行政主管部门", "明确城市管理行政执法岗位职责、事项清单、执法流程、行为规范，严格执行行政执法公示制度、执法全过程记录制度和重大执法决定法制审核制度，依法受理单位和个人的申请事项以及对有损市容环卫行为的投诉，依法查处违法行为", .require⟩
theorem cases_de15729894bf_41 : Cases norm_de15729894bf_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　城市管理行政主管部门应当建立健全网格化管理、常态化巡查机制。 -/
def norm_de15729894bf_42 : Norm := ⟨"城市管理行政主管部门", "建立健全网格化管理、常态化巡查机制", .require⟩
theorem cases_de15729894bf_42 : Cases norm_de15729894bf_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　城市管理行政主管部门应当建立健全市容环卫公众参与机制，畅通利益相关人以及公众的意见表达渠道，依法保障公众在市容环卫管理工作中的知情权、参与权、表达权和监督权。 -/
def norm_de15729894bf_44 : Norm := ⟨"城市管理行政主管部门", "建立健全市容环卫公众参与机制，畅通利益相关人以及公众的意见表达渠道，依法保障公众在市容环卫管理工作中的知情权、参与权、表达权和监督权", .require⟩
theorem cases_de15729894bf_44 : Cases norm_de15729894bf_44 .aligned .opposed := obligation _ _

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
-/
/- 原文节选　第九条　市人民政府应当组织住房和城乡建设、自然资源和规划、数据（政务服务）等部门建立全市统一的城市更新信息系统，完善数据共享机制，为城市更新政策咨询、需求征集、意愿表达、信息发布、项目推进、效果评估、指导监督等全生命周期管理提供服务保障。 -/
def norm_58fa8103b34b_9 : Norm := ⟨"市人民政府", "组织住房和城乡建设、自然资源和规划、数据（政务服务）等部门建立全市统一的城市更新信息系统，完善数据共享机制，为城市更新政策咨询、需求征集、意愿表达、信息发布、项目推进、效果评估、指导监督等全生命周期管理提供服务保障", .require⟩
theorem cases_58fa8103b34b_9 : Cases norm_58fa8103b34b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　住房和城乡建设部门应当会同自然资源和规划等部门编制城市更新专项规划，经同级人民政府批准后实施。 -/
def norm_58fa8103b34b_11 : Norm := ⟨"住房和城乡建设部门", "会同自然资源和规划等部门编制城市更新专项规划，经同级人民政府批准后实施", .require⟩
theorem cases_58fa8103b34b_11 : Cases norm_58fa8103b34b_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　住房和城乡建设部门应当根据城市更新专项规划和国土空间详细规划，建立城市更新项目库，并实行常态申报和动态调整。 -/
def norm_58fa8103b34b_13 : Norm := ⟨"住房和城乡建设部门", "根据城市更新专项规划和国土空间详细规划，建立城市更新项目库，并实行常态申报和动态调整", .require⟩
theorem cases_58fa8103b34b_13 : Cases norm_58fa8103b34b_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　住房和城乡建设部门应当会同有关部门以城市更新项目库为基础，编制城市更新年度实施计划，经同级人民政府批准后实施。 -/
def norm_58fa8103b34b_14 : Norm := ⟨"住房和城乡建设部门", "会同有关部门以城市更新项目库为基础，编制城市更新年度实施计划，经同级人民政府批准后实施", .require⟩
theorem cases_58fa8103b34b_14 : Cases norm_58fa8103b34b_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级市（区）人民政府应当统筹推进老旧住区自主更新工作，保障市政基础设施的改造资金。 -/
def norm_58fa8103b34b_27 : Norm := ⟨"县级市（区）人民政府", "统筹推进老旧住区自主更新工作，保障市政基础设施的改造资金", .require⟩
theorem cases_58fa8103b34b_27 : Cases norm_58fa8103b34b_27 .aligned .opposed := obligation _ _

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
-/
/- 原文节选　第十八条　市城市绿化行政主管部门应当根据国家和省有关规定，编制城市绿化设计建设养护规范、导则，并组织、指导实施，提高城市绿化设计建设养护水平。 -/
def norm_9df9532956e3_18 : Norm := ⟨"市城市绿化行政主管部门", "根据国家和省有关规定，编制城市绿化设计建设养护规范、导则，并组织、指导实施，提高城市绿化设计建设养护水平", .require⟩
theorem cases_9df9532956e3_18 : Cases norm_9df9532956e3_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城市绿化行政主管部门应当有计划地对城市绿地进行改造提升，增强绿地的开放性、便民性，拓展绿地服务功能和绿色共享空间。 -/
def norm_9df9532956e3_26 : Norm := ⟨"城市绿化行政主管部门", "有计划地对城市绿地进行改造提升，增强绿地的开放性、便民性，拓展绿地服务功能和绿色共享空间", .require⟩
theorem cases_9df9532956e3_26 : Cases norm_9df9532956e3_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　本市各级人民政府应当建立绿化废弃物收集、运输和处置体系，鼓励社会资本参与建设运行，提高绿化废弃物资源化利用率。 -/
def norm_9df9532956e3_34 : Norm := ⟨"本市各级人民政府", "建立绿化废弃物收集、运输和处置体系，鼓励社会资本参与建设运行，提高绿化废弃物资源化利用率", .require⟩
theorem cases_9df9532956e3_34 : Cases norm_9df9532956e3_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　城市绿化行政主管部门应当加强城市绿化资源调查、监测和监控，建立城市绿化管理信息系统，健全外来入侵物种、植物病虫害预测预报机制，制定城市绿化防灾应急预案。 -/
def norm_9df9532956e3_35 : Norm := ⟨"城市绿化行政主管部门", "加强城市绿化资源调查、监测和监控，建立城市绿化管理信息系统，健全外来入侵物种、植物病虫害预测预报机制，制定城市绿化防灾应急预案", .require⟩
theorem cases_9df9532956e3_35 : Cases norm_9df9532956e3_35 .aligned .opposed := obligation _ _

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
-/
/- 原文节选　第十五条　行政执法机关和刑事司法机关应当加强沟通、协作和配合，完善行政执法与刑事司法双向衔接制度。 -/
def norm_e1b40d7d1d8a_15 : Norm := ⟨"行政执法机关和刑事司法机关", "加强沟通、协作和配合，完善行政执法与刑事司法双向衔接制度", .require⟩
theorem cases_e1b40d7d1d8a_15 : Cases norm_e1b40d7d1d8a_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　国家工作人员应当带头尊法学法守法用法。 -/
def norm_e1b40d7d1d8a_31 : Norm := ⟨"国家工作人员", "带头尊法学法守法用法", .require⟩
theorem cases_e1b40d7d1d8a_31 : Cases norm_e1b40d7d1d8a_31 .aligned .opposed := obligation _ _

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
-/
/- 原文节选　第十一条　市人民政府应当根据国家、省相关规划，编制大运河文化保护传承利用实施规划，按照规定程序批准后公布并组织实施。 -/
def norm_f080900bd144_11 : Norm := ⟨"市人民政府", "根据国家、省相关规划，编制大运河文化保护传承利用实施规划，按照规定程序批准后公布并组织实施", .require⟩
theorem cases_f080900bd144_11 : Cases norm_f080900bd144_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市文化广电和旅游（文物）部门应当会同有关部门，根据国家、省相关规划，组织编制大运河文化遗产保护规划，报市人民政府批准后公布并组织实施，并报上级文物主管部门备案。 -/
def norm_f080900bd144_12 : Norm := ⟨"市文化广电和旅游（文物）部门", "会同有关部门，根据国家、省相关规划，组织编制大运河文化遗产保护规划，报市人民政府批准后公布并组织实施，并报上级文物主管部门备案", .require⟩
theorem cases_f080900bd144_12 : Cases norm_f080900bd144_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市自然资源和规划部门应当会同文化广电和旅游（文物）等部门，根据国家、省相关规划，组织编制大运河文化带空间发展规划，统筹安排大运河沿线的保护、开发和利用。 -/
def norm_f080900bd144_13 : Norm := ⟨"市自然资源和规划部门", "会同文化广电和旅游（文物）等部门，根据国家、省相关规划，组织编制大运河文化带空间发展规划，统筹安排大运河沿线的保护、开发和利用", .require⟩
theorem cases_f080900bd144_13 : Cases norm_f080900bd144_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市大运河文化保护传承利用议事协调机构应当按照国家、省相关规划，组织编制大运河国家文化公园建设保护实施规划，统筹大运河文化资源、旅游资源，集中展现大运河承载的历史文化和价值理念。 -/
def norm_f080900bd144_14 : Norm := ⟨"市大运河文化保护传承利用议事协调机构", "按照国家、省相关规划，组织编制大运河国家文化公园建设保护实施规划，统筹大运河文化资源、旅游资源，集中展现大运河承载的历史文化和价值理念", .require⟩
theorem cases_f080900bd144_14 : Cases norm_f080900bd144_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市文化广电和旅游（文物）部门应当会同水务、交通运输、生态环境等部门，落实大运河文化遗产监测管理规范和要求，完善大运河文化遗产监测预警管理平台，健全大运河文化遗产监测预警、巡查督办和社会监督机制。 -/
def norm_f080900bd144_23 : Norm := ⟨"市文化广电和旅游（文物）部门", "会同水务、交通运输、生态环境等部门，落实大运河文化遗产监测管理规范和要求，完善大运河文化遗产监测预警管理平台，健全大运河文化遗产监测预警、巡查督办和社会监督机制", .require⟩
theorem cases_f080900bd144_23 : Cases norm_f080900bd144_23 .aligned .opposed := obligation _ _

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
-/
/- 原文节选　第十二条　生产经营单位应当建立健全全员安全生产责任制，明确各层级、各岗位的责任人员、责任内容、责任范围和考核要求。 -/
def norm_a9176b608e05_12 : Norm := ⟨"生产经营单位", "建立健全全员安全生产责任制，明确各层级、各岗位的责任人员、责任内容、责任范围和考核要求", .require⟩
theorem cases_a9176b608e05_12 : Cases norm_a9176b608e05_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　生产经营单位应当按照规定，对本单位生产经营场所和有关设施设备以及相关危险作业活动，开展安全风险辨识、评估，确定安全风险等级，实施分级管控措施，编制安全风险管控清单，并对较大以上安全风险实行报告、公示制度。 -/
def norm_a9176b608e05_13 : Norm := ⟨"生产经营单位", "按照规定，对本单位生产经营场所和有关设施设备以及相关危险作业活动，开展安全风险辨识、评估，确定安全风险等级，实施分级管控措施，编制安全风险管控清单，并对较大以上安全风险实行报告、公示制度", .require⟩
theorem cases_a9176b608e05_13 : Cases norm_a9176b608e05_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　生产经营单位应当加强从业人员安全生产教育培训，引导从业人员遵守安全生产规章制度和操作规程，增强事故预防和自救互救的能力。 -/
def norm_a9176b608e05_14 : Norm := ⟨"生产经营单位", "加强从业人员安全生产教育培训，引导从业人员遵守安全生产规章制度和操作规程，增强事故预防和自救互救的能力", .require⟩
theorem cases_a9176b608e05_14 : Cases norm_a9176b608e05_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　生产经营单位应当结合本单位生产实际、岗位设置、行业特点等，科学编制安全管理制度、岗位操作、警示教育、应急处置等安全手册，督促从业人员对照安全手册进行操作，掌握本岗位的安全操作技能和应急处置措施。 -/
def norm_a9176b608e05_19 : Norm := ⟨"生产经营单位", "结合本单位生产实际、岗位设置、行业特点等，科学编制安全管理制度、岗位操作、警示教育、应急处置等安全手册，督促从业人员对照安全手册进行操作，掌握本岗位的安全操作技能和应急处置措施", .require⟩
theorem cases_a9176b608e05_19 : Cases norm_a9176b608e05_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　生产经营单位应当建立事故隐患内部报告奖励机制，对报告事故隐患的从业人员给予表扬、奖励。 -/
def norm_a9176b608e05_20 : Norm := ⟨"生产经营单位", "建立事故隐患内部报告奖励机制，对报告事故隐患的从业人员给予表扬、奖励", .require⟩
theorem cases_a9176b608e05_20 : Cases norm_a9176b608e05_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　涉爆粉尘企业应当按照相关标准、规定，安装通风除尘系统，使用防爆设施设备，采用控爆措施，及时清理作业现场积尘。 -/
def norm_a9176b608e05_22 : Norm := ⟨"涉爆粉尘企业", "按照相关标准、规定，安装通风除尘系统，使用防爆设施设备，采用控爆措施，及时清理作业现场积尘", .require⟩
theorem cases_a9176b608e05_22 : Cases norm_a9176b608e05_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　负有安全生产监督管理职责的部门应当相互配合、齐抓共管、信息共享、资源共用，深入推进重点行业、领域的全链条安全治理。 -/
def norm_a9176b608e05_35 : Norm := ⟨"负有安全生产监督管理职责的部门", "相互配合、齐抓共管、信息共享、资源共用，深入推进重点行业、领域的全链条安全治理", .require⟩
theorem cases_a9176b608e05_35 : Cases norm_a9176b608e05_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　生产经营单位应当结合本单位组织管理体系、生产规模和可能发生的事故特点，建立健全生产安全事故应急救援预案体系，按照规定编制综合应急预案、专项应急预案和现场处置方案，并组织应急预案演练和评估。 -/
def norm_a9176b608e05_41 : Norm := ⟨"生产经营单位", "结合本单位组织管理体系、生产规模和可能发生的事故特点，建立健全生产安全事故应急救援预案体系，按照规定编制综合应急预案、专项应急预案和现场处置方案，并组织应急预案演练和评估", .require⟩
theorem cases_a9176b608e05_41 : Cases norm_a9176b608e05_41 .aligned .opposed := obligation _ _

/- 《苏州市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60
-/
/- 原文节选　第三条　各级人民政府应当将文物保护经费列入本级财政预算，并随着财政收入增长而增加。 -/
def norm_2e2051e25932_3 : Norm := ⟨"各级人民政府", "将文物保护经费列入本级财政预算，并随着财政收入增长而增加", .require⟩
theorem cases_2e2051e25932_3 : Cases norm_2e2051e25932_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　各级人民政府及有关部门应当加强文物保护的宣传教育，增强全民文物保护意识。 -/
def norm_2e2051e25932_4 : Norm := ⟨"各级人民政府及有关部门", "加强文物保护的宣传教育，增强全民文物保护意识", .require⟩
theorem cases_2e2051e25932_4 : Cases norm_2e2051e25932_4 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　文物收藏单位应当对其收藏的文物区分等级。 -/
def norm_2e2051e25932_17 : Norm := ⟨"文物收藏单位", "对其收藏的文物区分等级", .require⟩
theorem cases_2e2051e25932_17 : Cases norm_2e2051e25932_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　文物收藏单位应当通过多种形式陈列、展示所收藏的文物。 -/
def norm_2e2051e25932_18 : Norm := ⟨"文物收藏单位", "通过多种形式陈列、展示所收藏的文物", .require⟩
theorem cases_2e2051e25932_18 : Cases norm_2e2051e25932_18 .aligned .opposed := obligation _ _

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
-/
/- 原文节选　第九条　客运出租汽车行业协会应当根据行业协会章程，加强行业自律，依法参与行业治理，规范和指导会员经营行为，预防和调解纠纷，维护会员合法权益和公共利益，提升行业服务质量。 -/
def norm_b777bb285ffe_9 : Norm := ⟨"客运出租汽车行业协会", "根据行业协会章程，加强行业自律，依法参与行业治理，规范和指导会员经营行为，预防和调解纠纷，维护会员合法权益和公共利益，提升行业服务质量", .require⟩
theorem cases_b777bb285ffe_9 : Cases norm_b777bb285ffe_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市交通运输部门应当建立完善全市统一的客运出租汽车运营监管平台，归集巡游车、网约车车辆和驾驶员基本信息、服务质量信息等，并保障信息安全。 -/
def norm_b777bb285ffe_27 : Norm := ⟨"市交通运输部门", "建立完善全市统一的客运出租汽车运营监管平台，归集巡游车、网约车车辆和驾驶员基本信息、服务质量信息等，并保障信息安全", .require⟩
theorem cases_b777bb285ffe_27 : Cases norm_b777bb285ffe_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　金融监管部门应当加强对保险机构的指导，鼓励保险机构开发、优化与本市客运出租汽车行业发展相适应的保险产品。 -/
def norm_b777bb285ffe_29 : Norm := ⟨"金融监管部门", "加强对保险机构的指导，鼓励保险机构开发、优化与本市客运出租汽车行业发展相适应的保险产品", .require⟩
theorem cases_b777bb285ffe_29 : Cases norm_b777bb285ffe_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　交通运输部门应当建立健全客运出租汽车经营服务投诉举报机制，公开服务监督方式，及时处理相关投诉举报。 -/
def norm_b777bb285ffe_33 : Norm := ⟨"交通运输部门", "建立健全客运出租汽车经营服务投诉举报机制，公开服务监督方式，及时处理相关投诉举报", .require⟩
theorem cases_b777bb285ffe_33 : Cases norm_b777bb285ffe_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　交通运输部门应当加强客运出租汽车市场评估和动态监测，对客运出租汽车行业开展服务质量信誉考核，并将考核情况定期向社会公布。 -/
def norm_b777bb285ffe_34 : Norm := ⟨"交通运输部门", "加强客运出租汽车市场评估和动态监测，对客运出租汽车行业开展服务质量信誉考核，并将考核情况定期向社会公布", .require⟩
theorem cases_b777bb285ffe_34 : Cases norm_b777bb285ffe_34 .aligned .opposed := obligation _ _

/- 《苏州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8cb4b09a3
-/
/- 原文节选　第十一条　市和县级市（区）人民政府应当根据国家和地方有关规范和标准，制定居家养老服务设施专项规划、计划，并组织实施。 -/
def norm_1eea07e43284_11 : Norm := ⟨"市和县级市（区）人民政府", "根据国家和地方有关规范和标准，制定居家养老服务设施专项规划、计划，并组织实施", .require⟩
theorem cases_1eea07e43284_11 : Cases norm_1eea07e43284_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　民政部门应当建立健全居家养老服务评估制度。 -/
def norm_1eea07e43284_14 : Norm := ⟨"民政部门", "建立健全居家养老服务评估制度", .require⟩
theorem cases_1eea07e43284_14 : Cases norm_1eea07e43284_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市和县级市（区）人民政府应当逐步建立居家老年人长期护理保障制度，为需要长期照顾的失能、半失能老年人提供基本生活照料和医疗护理服务。 -/
def norm_1eea07e43284_16 : Norm := ⟨"市和县级市（区）人民政府", "逐步建立居家老年人长期护理保障制度，为需要长期照顾的失能、半失能老年人提供基本生活照料和医疗护理服务", .require⟩
theorem cases_1eea07e43284_16 : Cases norm_1eea07e43284_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市和县级市（区）人民政府应当设立养老服务业发展引导基金。 -/
def norm_1eea07e43284_17 : Norm := ⟨"市和县级市（区）人民政府", "设立养老服务业发展引导基金", .require⟩
theorem cases_1eea07e43284_17 : Cases norm_1eea07e43284_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　政府应当通过用地保障、财政补贴、股权投资、购买服务等方式，鼓励社会力量开展居家养老服务。 -/
def norm_1eea07e43284_18 : Norm := ⟨"政府", "通过用地保障、财政补贴、股权投资、购买服务等方式，鼓励社会力量开展居家养老服务", .require⟩
theorem cases_1eea07e43284_18 : Cases norm_1eea07e43284_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　居家养老服务组织应当建立服务档案，公开服务项目、服务内容以及收费标准等，接受社会公众的监督。 -/
def norm_1eea07e43284_20 : Norm := ⟨"居家养老服务组织", "建立服务档案，公开服务项目、服务内容以及收费标准等，接受社会公众的监督", .require⟩
theorem cases_1eea07e43284_20 : Cases norm_1eea07e43284_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市和县级市（区）人民政府应当鼓励和支持有条件的社会福利机构、高等院校、中等职业学校和培训机构建立居家养老服务研发和实训基地，设立与居家养老服务相关的专业和培训项目。 -/
def norm_1eea07e43284_22 : Norm := ⟨"市和县级市（区）人民政府", "鼓励和支持有条件的社会福利机构、高等院校、中等职业学校和培训机构建立居家养老服务研发和实训基地，设立与居家养老服务相关的专业和培训项目", .require⟩
theorem cases_1eea07e43284_22 : Cases norm_1eea07e43284_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府应当自本条例施行之日起一年内，制定居家养老服务实施细则。 -/
def norm_1eea07e43284_27 : Norm := ⟨"市人民政府", "自本条例施行之日起一年内，制定居家养老服务实施细则", .require⟩
theorem cases_1eea07e43284_27 : Cases norm_1eea07e43284_27 .aligned .opposed := obligation _ _

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
-/
/- 原文节选　第四条　各级人民政府应当鼓励和支持市政设施科学技术研究，推广应用先进技术，提高市政设施管理的科学技术水平。 -/
def norm_8cac99031325_4 : Norm := ⟨"各级人民政府", "鼓励和支持市政设施科学技术研究，推广应用先进技术，提高市政设施管理的科学技术水平", .require⟩
theorem cases_8cac99031325_4 : Cases norm_8cac99031325_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市政设施行政主管部门应当会同有关部门建立市政设施管理信息系统，及时更新市政设施管理信息，实现资源共享。 -/
def norm_8cac99031325_6 : Norm := ⟨"市政设施行政主管部门", "会同有关部门建立市政设施管理信息系统，及时更新市政设施管理信息，实现资源共享", .require⟩
theorem cases_8cac99031325_6 : Cases norm_8cac99031325_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市政设施等行政主管部门应当会同规划行政主管部门，根据城市总体规划组织编制市政设施各专业规划，经同级人民政府批准后实施。 -/
def norm_8cac99031325_8 : Norm := ⟨"市政设施等行政主管部门", "会同规划行政主管部门，根据城市总体规划组织编制市政设施各专业规划，经同级人民政府批准后实施", .require⟩
theorem cases_8cac99031325_8 : Cases norm_8cac99031325_8 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　公安机关交通管理部门应当会同市政设施行政主管部门，根据交通状况和停车需求，依据综合交通规划、公共停车设施发展规划以及城市道路汽车停车泊位设置标准，在城市道路范围内施划停车泊位。 -/
def norm_8cac99031325_32 : Norm := ⟨"公安机关交通管理部门", "会同市政设施行政主管部门，根据交通状况和停车需求，依据综合交通规划、公共停车设施发展规划以及城市道路汽车停车泊位设置标准，在城市道路范围内施划停车泊位", .require⟩
theorem cases_8cac99031325_32 : Cases norm_8cac99031325_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　地下管线建设单位应当在竣工验收后向市政设施行政主管部门报送竣工资料。 -/
def norm_8cac99031325_48 : Norm := ⟨"地下管线建设单位", "在竣工验收后向市政设施行政主管部门报送竣工资料", .require⟩
theorem cases_8cac99031325_48 : Cases norm_8cac99031325_48 .aligned .opposed := obligation _ _

/- 《苏州市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873fb93eb0
-/
/- 原文节选　第五条　各级人民政府应当加强市民体育健身工作的领导，将市民体育健身工作纳入国民经济和社会发展计划，为公共体育健身设施的建设和管理提供资金保障，保证公共体育健身设施适应市民体育健身的基本需要。 -/
def norm_36d476ebea05_5 : Norm := ⟨"各级人民政府", "加强市民体育健身工作的领导，将市民体育健身工作纳入国民经济和社会发展计划，为公共体育健身设施的建设和管理提供资金保障，保证公共体育健身设施适应市民体育健身的基本需要", .require⟩
theorem cases_36d476ebea05_5 : Cases norm_36d476ebea05_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级各类体育社会团体应当依照国家社会团体管理的有关规定，在体育行政部门指导下，组织市民开展体育健身活动。 -/
def norm_36d476ebea05_6 : Norm := ⟨"各级各类体育社会团体", "依照国家社会团体管理的有关规定，在体育行政部门指导下，组织市民开展体育健身活动", .require⟩
theorem cases_36d476ebea05_6 : Cases norm_36d476ebea05_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　体育行政部门应当会同有关部门根据本地区社会事业发展规划，组织编制公共体育健身设施设置规划，经规划行政部门综合平衡后，纳入地区详细规划。 -/
def norm_36d476ebea05_8 : Norm := ⟨"体育行政部门", "会同有关部门根据本地区社会事业发展规划，组织编制公共体育健身设施设置规划，经规划行政部门综合平衡后，纳入地区详细规划", .require⟩
theorem cases_36d476ebea05_8 : Cases norm_36d476ebea05_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当按照国家对城镇公共体育设施用地定额指标规定和当地公共体育健身设施设置规划，建设公共体育健身设施，保证街道、镇均有一定规模的公共体育健身设施。 -/
def norm_36d476ebea05_9 : Norm := ⟨"各级人民政府", "按照国家对城镇公共体育设施用地定额指标规定和当地公共体育健身设施设置规划，建设公共体育健身设施，保证街道、镇均有一定规模的公共体育健身设施", .require⟩
theorem cases_36d476ebea05_9 : Cases norm_36d476ebea05_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当支持高等院校和科学研究机构开展体育健身科学研究，推广科学的体育健身项目和方法。 -/
def norm_36d476ebea05_11 : Norm := ⟨"各级人民政府", "支持高等院校和科学研究机构开展体育健身科学研究，推广科学的体育健身项目和方法", .require⟩
theorem cases_36d476ebea05_11 : Cases norm_36d476ebea05_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市体育行政部门应当根据国家体质测定标准，制订市民体质监测方案，会同有关部门组织实施，并每年向社会公布市民体质监测结果。 -/
def norm_36d476ebea05_12 : Norm := ⟨"市体育行政部门", "根据国家体质测定标准，制订市民体质监测方案，会同有关部门组织实施，并每年向社会公布市民体质监测结果", .require⟩
theorem cases_36d476ebea05_12 : Cases norm_36d476ebea05_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　学校必须开设体育课，开展广播操和课外体育活动，每年至少举行一次全校性的体育运动会。 -/
def norm_36d476ebea05_14 : Norm := ⟨"学校", "开设体育课，开展广播操和课外体育活动，每年至少举行一次全校性的体育运动会", .require⟩
theorem cases_36d476ebea05_14 : Cases norm_36d476ebea05_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　体育行政部门应当加强对公共体育健身设施的监督管理。 -/
def norm_36d476ebea05_19 : Norm := ⟨"体育行政部门", "加强对公共体育健身设施的监督管理", .require⟩
theorem cases_36d476ebea05_19 : Cases norm_36d476ebea05_19 .aligned .opposed := obligation _ _

/- 《苏州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
-/
/- 原文节选　第七条　民政部门应当多元化培育发展慈善组织。 -/
def norm_e5161a844eab_7 : Norm := ⟨"民政部门", "多元化培育发展慈善组织", .require⟩
theorem cases_e5161a844eab_7 : Cases norm_e5161a844eab_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　慈善组织应当依法向社会公开组织章程和决策、执行、监督机构成员信息以及国务院民政部门要求公开的其他信息，每年向社会公开其年度工作报告、财务会计报告。 -/
def norm_e5161a844eab_8 : Norm := ⟨"慈善组织", "依法向社会公开组织章程和决策、执行、监督机构成员信息以及国务院民政部门要求公开的其他信息，每年向社会公开其年度工作报告、财务会计报告", .require⟩
theorem cases_e5161a844eab_8 : Cases norm_e5161a844eab_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　慈善组织应当建立健全档案管理制度，根据国家有关规定做好慈善项目、活动、会计等档案资料的收集、整理、保管和应用工作。 -/
def norm_e5161a844eab_9 : Norm := ⟨"慈善组织", "建立健全档案管理制度，根据国家有关规定做好慈善项目、活动、会计等档案资料的收集、整理、保管和应用工作", .require⟩
theorem cases_e5161a844eab_9 : Cases norm_e5161a844eab_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　学校等教育机构应当将慈善文化纳入教育教学内容，通过多种形式宣传慈善文化，组织学生参加符合其身心特点的慈善活动，培育学生慈善理念。 -/
def norm_e5161a844eab_24 : Norm := ⟨"学校等教育机构", "将慈善文化纳入教育教学内容，通过多种形式宣传慈善文化，组织学生参加符合其身心特点的慈善活动，培育学生慈善理念", .require⟩
theorem cases_e5161a844eab_24 : Cases norm_e5161a844eab_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　民政部门应当会同人力资源和社会保障等部门，加强对慈善从业人员的职业技能培训。 -/
def norm_e5161a844eab_29 : Norm := ⟨"民政部门", "会同人力资源和社会保障等部门，加强对慈善从业人员的职业技能培训", .require⟩
theorem cases_e5161a844eab_29 : Cases norm_e5161a844eab_29 .aligned .opposed := obligation _ _

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
-/
/- 原文节选　第十八条　物业服务企业应当按照规定实施房屋装修登记制度。 -/
def norm_5d58f81c4c83_18 : Norm := ⟨"物业服务企业", "按照规定实施房屋装修登记制度", .require⟩
theorem cases_5d58f81c4c83_18 : Cases norm_5d58f81c4c83_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　白蚁防治管理机构应当建立白蚁防治监管网络和蚁害档案，及时向社会发布白蚁危害情况预报，定期进行白蚁危害检查并组织灭治。 -/
def norm_5d58f81c4c83_22 : Norm := ⟨"白蚁防治管理机构", "建立白蚁防治监管网络和蚁害档案，及时向社会发布白蚁危害情况预报，定期进行白蚁危害检查并组织灭治", .require⟩
theorem cases_5d58f81c4c83_22 : Cases norm_5d58f81c4c83_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市住房城乡建设部门应当建立房屋使用安全信息管理系统。 -/
def norm_5d58f81c4c83_26 : Norm := ⟨"市住房城乡建设部门", "建立房屋使用安全信息管理系统", .require⟩
theorem cases_5d58f81c4c83_26 : Cases norm_5d58f81c4c83_26 .aligned .opposed := obligation _ _

end LocalLaw.Duty
