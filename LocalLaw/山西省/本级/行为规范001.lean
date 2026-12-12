import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《山西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501830d19fd831732
-/
/- 原文节选　第四条　县级以上人民政府应当将中医药事业纳入国民经济和社会发展规划，建立和完善符合中医药特点的管理体系、服务体系和保障体系，解决中医药发展中的重大问题，统筹推进中医药事业发展。 -/
def norm_bcead7c4429f_4 : Norm := ⟨"县级以上人民政府", "将中医药事业纳入国民经济和社会发展规划，建立和完善符合中医药特点的管理体系、服务体系和保障体系，解决中医药发展中的重大问题，统筹推进中医药事业发展", .require⟩
theorem cases_bcead7c4429f_4 : Cases norm_bcead7c4429f_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　中医药行业组织应当建立健全行业规范，加强行业自律和交流，依法开展服务，维护行业信誉和合法权益，促进行业健康发展。 -/
def norm_bcead7c4429f_6 : Norm := ⟨"中医药行业组织", "建立健全行业规范，加强行业自律和交流，依法开展服务，维护行业信誉和合法权益，促进行业健康发展", .require⟩
theorem cases_bcead7c4429f_6 : Cases norm_bcead7c4429f_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当推进中医药行业信用体系建设，建立守信激励、失信惩戒制度。 -/
def norm_bcead7c4429f_7 : Norm := ⟨"县级以上人民政府", "推进中医药行业信用体系建设，建立守信激励、失信惩戒制度", .require⟩
theorem cases_bcead7c4429f_7 : Cases norm_bcead7c4429f_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府及其有关部门应当加强中医药文化宣传，推进中医药文化传播。 -/
def norm_bcead7c4429f_8 : Norm := ⟨"县级以上人民政府及其有关部门", "加强中医药文化宣传，推进中医药文化传播", .require⟩
theorem cases_bcead7c4429f_8 : Cases norm_bcead7c4429f_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当将中医医疗机构建设纳入区域医疗卫生服务体系规划和医疗机构设置规划，按照国家有关规定设置中医医疗机构。 -/
def norm_bcead7c4429f_10 : Norm := ⟨"县级以上人民政府", "将中医医疗机构建设纳入区域医疗卫生服务体系规划和医疗机构设置规划，按照国家有关规定设置中医医疗机构", .require⟩
theorem cases_bcead7c4429f_10 : Cases norm_bcead7c4429f_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　登记机关应当及时向同级中医药主管部门推送核准登记的中医养生保健服务企业登记信息。 -/
def norm_bcead7c4429f_16 : Norm := ⟨"登记机关", "及时向同级中医药主管部门推送核准登记的中医养生保健服务企业登记信息", .require⟩
theorem cases_bcead7c4429f_16 : Cases norm_bcead7c4429f_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当发挥中医药在卫生应急工作中的作用，保障中医药应急物资、设备、设施、技术与人才资源储备。 -/
def norm_bcead7c4429f_17 : Norm := ⟨"县级以上人民政府", "发挥中医药在卫生应急工作中的作用，保障中医药应急物资、设备、设施、技术与人才资源储备", .require⟩
theorem cases_bcead7c4429f_17 : Cases norm_bcead7c4429f_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当组织中医药、农业农村、林业和草原等部门开展中药资源普查，建立中药资源数据库，加强野生中药材资源保护。 -/
def norm_bcead7c4429f_18 : Norm := ⟨"县级以上人民政府", "组织中医药、农业农村、林业和草原等部门开展中药资源普查，建立中药资源数据库，加强野生中药材资源保护", .require⟩
theorem cases_bcead7c4429f_18 : Cases norm_bcead7c4429f_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当组织农业农村、林业和草原等主管部门开展中药材种质资源调查收集评价工作。 -/
def norm_bcead7c4429f_19 : Norm := ⟨"县级以上人民政府", "组织农业农村、林业和草原等主管部门开展中药材种质资源调查收集评价工作", .require⟩
theorem cases_bcead7c4429f_19 : Cases norm_bcead7c4429f_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　省人民政府药品监督管理部门应当组织制定国家药品标准没有规定的，有本省炮制特色或者中医用药特点的饮片品规及其炮制技术规范。 -/
def norm_bcead7c4429f_22 : Norm := ⟨"省人民政府药品监督管理部门", "组织制定国家药品标准没有规定的，有本省炮制特色或者中医用药特点的饮片品规及其炮制技术规范", .require⟩
theorem cases_bcead7c4429f_22 : Cases norm_bcead7c4429f_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当利用本地中医药资源优势，发展中医药养生、休闲等特色健康产业，推动中医药与养生保健、养老、旅游、文化等产业的融合发展。 -/
def norm_bcead7c4429f_25 : Norm := ⟨"县级以上人民政府", "利用本地中医药资源优势，发展中医药养生、休闲等特色健康产业，推动中医药与养生保健、养老、旅游、文化等产业的融合发展", .require⟩
theorem cases_bcead7c4429f_25 : Cases norm_bcead7c4429f_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　省人民政府应当建立和健全中医药人才培养机制，推动医教协同，形成院校教育、毕业后教育、继续教育有机衔接，师承教育贯穿始终的中医药人才培养体系。 -/
def norm_bcead7c4429f_26 : Norm := ⟨"省人民政府", "建立和健全中医药人才培养机制，推动医教协同，形成院校教育、毕业后教育、继续教育有机衔接，师承教育贯穿始终的中医药人才培养体系", .require⟩
theorem cases_bcead7c4429f_26 : Cases norm_bcead7c4429f_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　省人民政府应当发展中医药高等教育和中等职业教育，支持中医药重点院校和重点学科建设，支持有条件的医学高等院校设立中医学等相关专业。 -/
def norm_bcead7c4429f_27 : Norm := ⟨"省人民政府", "发展中医药高等教育和中等职业教育，支持中医药重点院校和重点学科建设，支持有条件的医学高等院校设立中医学等相关专业", .require⟩
theorem cases_bcead7c4429f_27 : Cases norm_bcead7c4429f_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　省人民政府中医药主管部门应当发展中医药毕业后教育，完善中医住院医师规范化培训模式，支持中医住院医师规范化培训基地建设。 -/
def norm_bcead7c4429f_28 : Norm := ⟨"省人民政府中医药主管部门", "发展中医药毕业后教育，完善中医住院医师规范化培训模式，支持中医住院医师规范化培训基地建设", .require⟩
theorem cases_bcead7c4429f_28 : Cases norm_bcead7c4429f_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府中医药主管部门应当建立完善中医药继续教育制度，加强中医药从业人员培训和中医药学科带头人、中青年专业技术人才培养。 -/
def norm_bcead7c4429f_29 : Norm := ⟨"县级以上人民政府中医药主管部门", "建立完善中医药继续教育制度，加强中医药从业人员培训和中医药学科带头人、中青年专业技术人才培养", .require⟩
theorem cases_bcead7c4429f_29 : Cases norm_bcead7c4429f_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府中医药主管部门应当发展中医药师承教育，支持中医药师承教育基地建设。 -/
def norm_bcead7c4429f_30 : Norm := ⟨"县级以上人民政府中医药主管部门", "发展中医药师承教育，支持中医药师承教育基地建设", .require⟩
theorem cases_bcead7c4429f_30 : Cases norm_bcead7c4429f_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府中医药主管部门应当建立中医药适宜技术推广培训基地，推广应用中医药适宜技术。 -/
def norm_bcead7c4429f_31 : Norm := ⟨"县级以上人民政府中医药主管部门", "建立中医药适宜技术推广培训基地，推广应用中医药适宜技术", .require⟩
theorem cases_bcead7c4429f_31 : Cases norm_bcead7c4429f_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府及其知识产权部门应当加强中医药知识产权保护，为申请中医药专利、地理标志产品、中药新品种、注册商标等知识产权保护提供指导和帮助。 -/
def norm_bcead7c4429f_34 : Norm := ⟨"县级以上人民政府及其知识产权部门", "加强中医药知识产权保护，为申请中医药专利、地理标志产品、中药新品种、注册商标等知识产权保护提供指导和帮助", .require⟩
theorem cases_bcead7c4429f_34 : Cases norm_bcead7c4429f_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府中医药主管部门应当搜集整理中医药经典名方、民间验方、秘方和传统疗法，做好传统制药、鉴定、炮制技术以及老药工经验的挖掘整理、研究利用。 -/
def norm_bcead7c4429f_35 : Norm := ⟨"县级以上人民政府中医药主管部门", "搜集整理中医药经典名方、民间验方、秘方和传统疗法，做好传统制药、鉴定、炮制技术以及老药工经验的挖掘整理、研究利用", .require⟩
theorem cases_bcead7c4429f_35 : Cases norm_bcead7c4429f_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府有关部门应当加强对中医药文化遗产的保护，重点保护和扶持中医药老字号、驰名商标、地理标志、列入非物质文化遗产项目的中医药和确有疗效的民间诊疗技术。 -/
def norm_bcead7c4429f_36 : Norm := ⟨"县级以上人民政府有关部门", "加强对中医药文化遗产的保护，重点保护和扶持中医药老字号、驰名商标、地理标志、列入非物质文化遗产项目的中医药和确有疗效的民间诊疗技术", .require⟩
theorem cases_bcead7c4429f_36 : Cases norm_bcead7c4429f_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当支持建设中医药博物馆、中医药文化馆、药用植物园等宣传教育基地，鼓励创作中医药文化和科普作品，推动中医药知识普及。 -/
def norm_bcead7c4429f_37 : Norm := ⟨"县级以上人民政府", "支持建设中医药博物馆、中医药文化馆、药用植物园等宣传教育基地，鼓励创作中医药文化和科普作品，推动中医药知识普及", .require⟩
theorem cases_bcead7c4429f_37 : Cases norm_bcead7c4429f_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府应当完善中医药管理体系，明确中医药管理职责，配备专门的中医药管理人员，健全中医药管理考核体系，将中医药管理工作纳入政府绩效考核。 -/
def norm_bcead7c4429f_39 : Norm := ⟨"县级以上人民政府", "完善中医药管理体系，明确中医药管理职责，配备专门的中医药管理人员，健全中医药管理考核体系，将中医药管理工作纳入政府绩效考核", .require⟩
theorem cases_bcead7c4429f_39 : Cases norm_bcead7c4429f_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当统筹安排中医药事业发展经费，建立中医药发展多元投入机制。 -/
def norm_bcead7c4429f_40 : Norm := ⟨"县级以上人民政府", "统筹安排中医药事业发展经费，建立中医药发展多元投入机制", .require⟩
theorem cases_bcead7c4429f_40 : Cases norm_bcead7c4429f_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府医疗保障行政部门应当将符合条件的中医医疗机构纳入基本医疗保险定点医疗机构范围，将符合条件的中医诊疗项目、中药饮片、中成药和医疗机构中药制剂纳入基本医疗保险基金支付范围。 -/
def norm_bcead7c4429f_41 : Norm := ⟨"县级以上人民政府医疗保障行政部门", "将符合条件的中医医疗机构纳入基本医疗保险定点医疗机构范围，将符合条件的中医诊疗项目、中药饮片、中成药和医疗机构中药制剂纳入基本医疗保险基金支付范围", .require⟩
theorem cases_bcead7c4429f_41 : Cases norm_bcead7c4429f_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　省人民政府医疗保障行政部门应当根据中医药主管部门发布的中医优势病种目录，建立符合中医药特点的医保支付方式。 -/
def norm_bcead7c4429f_42 : Norm := ⟨"省人民政府医疗保障行政部门", "根据中医药主管部门发布的中医优势病种目录，建立符合中医药特点的医保支付方式", .require⟩
theorem cases_bcead7c4429f_42 : Cases norm_bcead7c4429f_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　省人民政府应当制定基层中医药人才扶持政策，在薪酬待遇、职称评定、进修培养等方面给予保障。 -/
def norm_bcead7c4429f_43 : Norm := ⟨"省人民政府", "制定基层中医药人才扶持政策，在薪酬待遇、职称评定、进修培养等方面给予保障", .require⟩
theorem cases_bcead7c4429f_43 : Cases norm_bcead7c4429f_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府应当建立中医药人才引进机制，通过招募招聘、购买服务等方式为基层引进中医药人才。 -/
def norm_bcead7c4429f_44 : Norm := ⟨"县级以上人民政府", "建立中医药人才引进机制，通过招募招聘、购买服务等方式为基层引进中医药人才", .require⟩
theorem cases_bcead7c4429f_44 : Cases norm_bcead7c4429f_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　省人民政府人力资源和社会保障主管部门应当建立中医药优秀人才评价和激励机制。 -/
def norm_bcead7c4429f_45 : Norm := ⟨"省人民政府人力资源和社会保障主管部门", "建立中医药优秀人才评价和激励机制", .require⟩
theorem cases_bcead7c4429f_45 : Cases norm_bcead7c4429f_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府应当组织有关部门加强中药材质量监督管理，建立健全中药材追溯体系，加强信息化建设，规范中药材种植养殖、生产、流通、使用全过程管理。 -/
def norm_bcead7c4429f_46 : Norm := ⟨"县级以上人民政府", "组织有关部门加强中药材质量监督管理，建立健全中药材追溯体系，加强信息化建设，规范中药材种植养殖、生产、流通、使用全过程管理", .require⟩
theorem cases_bcead7c4429f_46 : Cases norm_bcead7c4429f_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　省人民政府中医药主管部门应当会同药品监督管理部门制定中药饮片代煎服务质量管理规范，明确中药饮片代煎服务遵循的煎制方法和工艺流程，加强对代煎服务质量的监督管理。 -/
def norm_bcead7c4429f_47 : Norm := ⟨"省人民政府中医药主管部门", "会同药品监督管理部门制定中药饮片代煎服务质量管理规范，明确中药饮片代煎服务遵循的煎制方法和工艺流程，加强对代煎服务质量的监督管理", .require⟩
theorem cases_bcead7c4429f_47 : Cases norm_bcead7c4429f_47 .aligned .opposed := obligation _ _

/- 《山西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf068de39c1
-/
/- 原文节选　第五条　各级人民政府及有关部门应当采取多种形式，广泛宣传乡村振兴促进相关法律法规和政策，总结、推广先进工作经验。 -/
def norm_49e682f66b74_5 : Norm := ⟨"各级人民政府及有关部门", "采取多种形式，广泛宣传乡村振兴促进相关法律法规和政策，总结、推广先进工作经验", .require⟩
theorem cases_49e682f66b74_5 : Cases norm_49e682f66b74_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当坚持以农民为主体，以乡村特色优势资源为依托，因地制宜扶持发展种植业、养殖业、农产品加工以及商贸流通、乡村旅游等产业，促进农村一二三产业融合发展，推动建立现代农业产业体系、生产体系和经营体系。 -/
def norm_49e682f66b74_7 : Norm := ⟨"各级人民政府", "坚持以农民为主体，以乡村特色优势资源为依托，因地制宜扶持发展种植业、养殖业、农产品加工以及商贸流通、乡村旅游等产业，促进农村一二三产业融合发展，推动建立现代农业产业体系、生产体系和经营体系", .require⟩
theorem cases_49e682f66b74_7 : Cases norm_49e682f66b74_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当落实农用地分类管理制度，严格保护耕地，严格控制农用地转为建设用地，严格控制耕地转为林地、园地等其他类型农用地。 -/
def norm_49e682f66b74_8 : Norm := ⟨"各级人民政府", "落实农用地分类管理制度，严格保护耕地，严格控制农用地转为建设用地，严格控制耕地转为林地、园地等其他类型农用地", .require⟩
theorem cases_49e682f66b74_8 : Cases norm_49e682f66b74_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当加强农业种质资源保护利用，支持农作物和畜禽等良种培育、育种关键技术攻关和制繁种基地建设，推广优良品种。 -/
def norm_49e682f66b74_9 : Norm := ⟨"县级以上人民政府", "加强农业种质资源保护利用，支持农作物和畜禽等良种培育、育种关键技术攻关和制繁种基地建设，推广优良品种", .require⟩
theorem cases_49e682f66b74_9 : Cases norm_49e682f66b74_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当严格落实粮食安全责任制，加强粮食生产、储备、流通、加工以及应急保障能力建设，健全种粮农民收益保障机制，提升粮食综合生产能力。 -/
def norm_49e682f66b74_10 : Norm := ⟨"各级人民政府", "严格落实粮食安全责任制，加强粮食生产、储备、流通、加工以及应急保障能力建设，健全种粮农民收益保障机制，提升粮食综合生产能力", .require⟩
theorem cases_49e682f66b74_10 : Cases norm_49e682f66b74_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当立足资源禀赋，实施农业特优战略，支持杂粮、畜禽、蔬菜、鲜干果、中药材等特色产业发展，推动产业集群建设，培育特色农产品知名品牌，推进绿色食品、有机农产品、农产品地理标志认证，提升农产品附加值，增加优质特色农产品供给。 -/
def norm_49e682f66b74_11 : Norm := ⟨"各级人民政府", "立足资源禀赋，实施农业特优战略，支持杂粮、畜禽、蔬菜、鲜干果、中药材等特色产业发展，推动产业集群建设，培育特色农产品知名品牌，推进绿色食品、有机农产品、农产品地理标志认证，提升农产品附加值，增加优质特色农产品供给", .require⟩
theorem cases_49e682f66b74_11 : Cases norm_49e682f66b74_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当完善有机旱作农业技术体系，推广土壤培肥、旱作节水、农机农艺融合等技术模式，培育有机旱作省域农业品牌，推动有机旱作农业高质量发展。 -/
def norm_49e682f66b74_12 : Norm := ⟨"各级人民政府", "完善有机旱作农业技术体系，推广土壤培肥、旱作节水、农机农艺融合等技术模式，培育有机旱作省域农业品牌，推动有机旱作农业高质量发展", .require⟩
theorem cases_49e682f66b74_12 : Cases norm_49e682f66b74_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当支持农村电子商务平台建设，培育壮大农村电子商务市场，促进电子商务企业与农业经营主体和农产品加工、流通企业合作，推动农村地区寄递物流体系建设，推进冷链物流服务网络向农村延伸。 -/
def norm_49e682f66b74_13 : Norm := ⟨"县级以上人民政府", "支持农村电子商务平台建设，培育壮大农村电子商务市场，促进电子商务企业与农业经营主体和农产品加工、流通企业合作，推动农村地区寄递物流体系建设，推进冷链物流服务网络向农村延伸", .require⟩
theorem cases_49e682f66b74_13 : Cases norm_49e682f66b74_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府应当结合当地实际，依托红色资源、文化资源、自然资源和乡俗风情、非物质文化遗产等特色资源，推动农业与文化、旅游、康养等产业融合发展。 -/
def norm_49e682f66b74_14 : Norm := ⟨"各级人民政府", "结合当地实际，依托红色资源、文化资源、自然资源和乡俗风情、非物质文化遗产等特色资源，推动农业与文化、旅游、康养等产业融合发展", .require⟩
theorem cases_49e682f66b74_14 : Cases norm_49e682f66b74_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当因地制宜发展农业新质生产力，完善现代农业产业技术研发和推广体系，健全合作创新模式，加强农业应用基础研究、实用技术研发、创新成果转化，促进农业新品种、新技术、新装备、新产品推广应用。 -/
def norm_49e682f66b74_15 : Norm := ⟨"县级以上人民政府", "因地制宜发展农业新质生产力，完善现代农业产业技术研发和推广体系，健全合作创新模式，加强农业应用基础研究、实用技术研发、创新成果转化，促进农业新品种、新技术、新装备、新产品推广应用", .require⟩
theorem cases_49e682f66b74_15 : Cases norm_49e682f66b74_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当推进主要农作物生产全程机械化，因地制宜推广丘陵山区小型农机装备和设施农业、杂粮、中药材、林果业等专用机具，提高农业机械化水平。 -/
def norm_49e682f66b74_16 : Norm := ⟨"县级以上人民政府", "推进主要农作物生产全程机械化，因地制宜推广丘陵山区小型农机装备和设施农业、杂粮、中药材、林果业等专用机具，提高农业机械化水平", .require⟩
theorem cases_49e682f66b74_16 : Cases norm_49e682f66b74_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当引导和支持发展数字农业，加强农业信息综合服务和监测预警，促进信息技术与种植业、畜牧业、农产品加工业等融合应用。 -/
def norm_49e682f66b74_17 : Norm := ⟨"县级以上人民政府", "引导和支持发展数字农业，加强农业信息综合服务和监测预警，促进信息技术与种植业、畜牧业、农产品加工业等融合应用", .require⟩
theorem cases_49e682f66b74_17 : Cases norm_49e682f66b74_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当鼓励和支持发展多种形式适度规模经营，培育家庭农场、农民专业合作社、农业专业化社会化服务组织等新型农业经营主体，支持新型农业经营主体开展农业技术推广、农业生产托管、农产品精深加工、物流等农业生产性服务。 -/
def norm_49e682f66b74_18 : Norm := ⟨"各级人民政府", "鼓励和支持发展多种形式适度规模经营，培育家庭农场、农民专业合作社、农业专业化社会化服务组织等新型农业经营主体，支持新型农业经营主体开展农业技术推广、农业生产托管、农产品精深加工、物流等农业生产性服务", .require⟩
theorem cases_49e682f66b74_18 : Cases norm_49e682f66b74_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当建立健全有利于农民收入稳定增长的机制，鼓励和支持农民拓宽增收渠道。 -/
def norm_49e682f66b74_19 : Norm := ⟨"各级人民政府", "建立健全有利于农民收入稳定增长的机制，鼓励和支持农民拓宽增收渠道", .require⟩
theorem cases_49e682f66b74_19 : Cases norm_49e682f66b74_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级人民政府及有关部门应当鼓励、支持和引导人民团体、社会组织、企事业单位和个人等，通过多种方式参与、服务乡村振兴促进相关活动。 -/
def norm_49e682f66b74_21 : Norm := ⟨"各级人民政府及有关部门", "鼓励、支持和引导人民团体、社会组织、企事业单位和个人等，通过多种方式参与、服务乡村振兴促进相关活动", .require⟩
theorem cases_49e682f66b74_21 : Cases norm_49e682f66b74_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当采取措施支持和引导农民参与地方劳务品牌建设，加强物业服务、家政服务、文化艺术等职业技能培训，培养种植养殖、经营管理、电子商务、文化旅游等方面的高素质农民和农村实用人才、创新创业带头人。 -/
def norm_49e682f66b74_23 : Norm := ⟨"各级人民政府", "采取措施支持和引导农民参与地方劳务品牌建设，加强物业服务、家政服务、文化艺术等职业技能培训，培养种植养殖、经营管理、电子商务、文化旅游等方面的高素质农民和农村实用人才、创新创业带头人", .require⟩
theorem cases_49e682f66b74_23 : Cases norm_49e682f66b74_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当坚持以社会主义核心价值观为引领，发展社会主义先进文化，弘扬革命文化，传承中华优秀传统文化，促进乡村社会文明。 -/
def norm_49e682f66b74_24 : Norm := ⟨"各级人民政府", "坚持以社会主义核心价值观为引领，发展社会主义先进文化，弘扬革命文化，传承中华优秀传统文化，促进乡村社会文明", .require⟩
theorem cases_49e682f66b74_24 : Cases norm_49e682f66b74_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府应当完善乡村公共文化基础设施，拓展乡村文化服务渠道，增加优秀乡村文化产品和服务供给。 -/
def norm_49e682f66b74_26 : Norm := ⟨"各级人民政府", "完善乡村公共文化基础设施，拓展乡村文化服务渠道，增加优秀乡村文化产品和服务供给", .require⟩
theorem cases_49e682f66b74_26 : Cases norm_49e682f66b74_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当保护农业文化遗产和非物质文化遗产，传承特色民俗文化、农耕文化、传统手工技艺等。 -/
def norm_49e682f66b74_27 : Norm := ⟨"各级人民政府", "保护农业文化遗产和非物质文化遗产，传承特色民俗文化、农耕文化、传统手工技艺等", .require⟩
theorem cases_49e682f66b74_27 : Cases norm_49e682f66b74_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府应当践行绿水青山就是金山银山理念，统筹山水林田湖草沙系统治理，推进生态优先、节约集约、绿色低碳发展，依法开展矿山生态修复和采煤沉陷区、淤地坝、坡耕地、小流域等综合治理，加强黄土高原塬面保护和治理，改善乡村生态环境。 -/
def norm_49e682f66b74_28 : Norm := ⟨"各级人民政府", "践行绿水青山就是金山银山理念，统筹山水林田湖草沙系统治理，推进生态优先、节约集约、绿色低碳发展，依法开展矿山生态修复和采煤沉陷区、淤地坝、坡耕地、小流域等综合治理，加强黄土高原塬面保护和治理，改善乡村生态环境", .require⟩
theorem cases_49e682f66b74_28 : Cases norm_49e682f66b74_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府应当加强农业面源污染综合防治，引导农药、肥料、农用薄膜等农业投入品科学合理使用，促进农作物秸秆、畜禽粪污的资源化利用，发展生态循环农业。 -/
def norm_49e682f66b74_29 : Norm := ⟨"各级人民政府", "加强农业面源污染综合防治，引导农药、肥料、农用薄膜等农业投入品科学合理使用，促进农作物秸秆、畜禽粪污的资源化利用，发展生态循环农业", .require⟩
theorem cases_49e682f66b74_29 : Cases norm_49e682f66b74_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当加强农村人居环境整治，建立政府、村级组织、企业、农民等共同参与机制，系统改善农村环境，建设美丽乡村。 -/
def norm_49e682f66b74_30 : Norm := ⟨"各级人民政府", "加强农村人居环境整治，建立政府、村级组织、企业、农民等共同参与机制，系统改善农村环境，建设美丽乡村", .require⟩
theorem cases_49e682f66b74_30 : Cases norm_49e682f66b74_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当整合法律服务资源，健全农村公共法律服务体系，做好农村法律服务工作。 -/
def norm_49e682f66b74_34 : Norm := ⟨"县级以上人民政府", "整合法律服务资源，健全农村公共法律服务体系，做好农村法律服务工作", .require⟩
theorem cases_49e682f66b74_34 : Cases norm_49e682f66b74_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当结合实际，统筹规划城乡基础设施建设，建立一体化发展规划建设管护机制，推进道路交通、供水、供电、供气、信息网络、广播电视等设施建设。 -/
def norm_49e682f66b74_35 : Norm := ⟨"县级以上人民政府", "结合实际，统筹规划城乡基础设施建设，建立一体化发展规划建设管护机制，推进道路交通、供水、供电、供气、信息网络、广播电视等设施建设", .require⟩
theorem cases_49e682f66b74_35 : Cases norm_49e682f66b74_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　各级人民政府应当加强乡村便民服务体系建设，提升乡村公共服务数字化智能化水平，优化乡镇政务服务流程，推进一窗式受理、一站式办理，增强乡镇便民服务能力。 -/
def norm_49e682f66b74_36 : Norm := ⟨"各级人民政府", "加强乡村便民服务体系建设，提升乡村公共服务数字化智能化水平，优化乡镇政务服务流程，推进一窗式受理、一站式办理，增强乡镇便民服务能力", .require⟩
theorem cases_49e682f66b74_36 : Cases norm_49e682f66b74_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当建立健全优质均衡的基本公共教育服务体系，支持开展网络远程教育，推进义务教育城乡学校共同体建设，改善农村义务教育基本办学条件，推动学前教育普及普惠安全优质发展，推进特殊教育融合发展。 -/
def norm_49e682f66b74_37 : Norm := ⟨"县级以上人民政府", "建立健全优质均衡的基本公共教育服务体系，支持开展网络远程教育，推进义务教育城乡学校共同体建设，改善农村义务教育基本办学条件，推动学前教育普及普惠安全优质发展，推进特殊教育融合发展", .require⟩
theorem cases_49e682f66b74_37 : Cases norm_49e682f66b74_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府应当落实城乡统筹的社会保障制度，支持农民按照规定参加城乡居民基本养老保险、基本医疗保险，提高农村特困人员供养等社会救助水平，加强对农村留守儿童、妇女和老年人以及残疾人、困境儿童等群体的关爱服务，支持发展农村普惠型养老服务和互助性养老。 -/
def norm_49e682f66b74_39 : Norm := ⟨"县级以上人民政府", "落实城乡统筹的社会保障制度，支持农民按照规定参加城乡居民基本养老保险、基本医疗保险，提高农村特困人员供养等社会救助水平，加强对农村留守儿童、妇女和老年人以及残疾人、困境儿童等群体的关爱服务，支持发展农村普惠型养老服务和互助性养老", .require⟩
theorem cases_49e682f66b74_39 : Cases norm_49e682f66b74_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当将推进支持乡村振兴资金纳入本级财政预算，建立健全乡村振兴财政投入与乡村振兴目标任务相适应的机制，统筹使用涉农资金，全面实施预算绩效管理，提高财政资金使用效益。 -/
def norm_49e682f66b74_41 : Norm := ⟨"县级以上人民政府", "将推进支持乡村振兴资金纳入本级财政预算，建立健全乡村振兴财政投入与乡村振兴目标任务相适应的机制，统筹使用涉农资金，全面实施预算绩效管理，提高财政资金使用效益", .require⟩
theorem cases_49e682f66b74_41 : Cases norm_49e682f66b74_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府应当落实中央政策性农业保险制度，采取保费补贴等措施，提高农业保险保障水平。 -/
def norm_49e682f66b74_42 : Norm := ⟨"县级以上人民政府", "落实中央政策性农业保险制度，采取保费补贴等措施，提高农业保险保障水平", .require⟩
theorem cases_49e682f66b74_42 : Cases norm_49e682f66b74_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府应当完善农村新增建设用地保障机制，依法安排新增建设用地指标，保障乡村产业、公共服务设施和农民住宅用地合理需求。 -/
def norm_49e682f66b74_43 : Norm := ⟨"县级以上人民政府", "完善农村新增建设用地保障机制，依法安排新增建设用地指标，保障乡村产业、公共服务设施和农民住宅用地合理需求", .require⟩
theorem cases_49e682f66b74_43 : Cases norm_49e682f66b74_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　各级人民政府及农业农村主管部门应当建立健全农村集体资源、资产、资金等集体财产的监督管理服务体系，加强对集体财产的监督管理。 -/
def norm_49e682f66b74_44 : Norm := ⟨"各级人民政府及农业农村主管部门", "建立健全农村集体资源、资产、资金等集体财产的监督管理服务体系，加强对集体财产的监督管理", .require⟩
theorem cases_49e682f66b74_44 : Cases norm_49e682f66b74_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　各级人民政府应当完善覆盖农村人口的常态化防止返贫致贫机制，建立农村低收入人口、欠发达地区分层分类帮扶制度，持续推进脱贫地区发展。 -/
def norm_49e682f66b74_45 : Norm := ⟨"各级人民政府", "完善覆盖农村人口的常态化防止返贫致贫机制，建立农村低收入人口、欠发达地区分层分类帮扶制度，持续推进脱贫地区发展", .require⟩
theorem cases_49e682f66b74_45 : Cases norm_49e682f66b74_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府应当对下级人民政府实施乡村振兴战略的目标完成情况等进行考核，考核结果作为人民政府及其负责人综合考核评价的重要内容。 -/
def norm_49e682f66b74_46 : Norm := ⟨"县级以上人民政府", "对下级人民政府实施乡村振兴战略的目标完成情况等进行考核，考核结果作为人民政府及其负责人综合考核评价的重要内容", .require⟩
theorem cases_49e682f66b74_46 : Cases norm_49e682f66b74_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府应当向本级人民代表大会或者其常务委员会报告乡村振兴促进工作情况。 -/
def norm_49e682f66b74_47 : Norm := ⟨"县级以上人民政府", "向本级人民代表大会或者其常务委员会报告乡村振兴促进工作情况", .require⟩
theorem cases_49e682f66b74_47 : Cases norm_49e682f66b74_47 .aligned .opposed := obligation _ _

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
-/
/- 原文节选　第三十一条　常务委员会及其组成人员应当采取多种形式，加强同省人民代表大会代表和人民群众的联系，听取代表和人民群众的意见，接受代表和人民群众的监督。 -/
def norm_091aa65d4696_31 : Norm := ⟨"常务委员会及其组成人员", "采取多种形式，加强同省人民代表大会代表和人民群众的联系，听取代表和人民群众的意见，接受代表和人民群众的监督", .require⟩
theorem cases_091aa65d4696_31 : Cases norm_091aa65d4696_31 .aligned .opposed := obligation _ _

/- 《山西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec56893d6295b
-/
/- 原文节选　第四条　常委会组成人员应当坚持以人民为中心，全心全意为人民服务，坚定中国特色社会主义道路自信、理论自信、制度自信、文化自信，不断推进社会主义民主法治建设。 -/
def norm_a752b9a72230_4 : Norm := ⟨"常委会组成人员", "坚持以人民为中心，全心全意为人民服务，坚定中国特色社会主义道路自信、理论自信、制度自信、文化自信，不断推进社会主义民主法治建设", .require⟩
theorem cases_a752b9a72230_4 : Cases norm_a752b9a72230_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　常委会组成人员应当学习中国特色社会主义理论体系，熟悉宪法、法律和法规，掌握正确行使职权所必备的知识。 -/
def norm_a752b9a72230_5 : Norm := ⟨"常委会组成人员", "学习中国特色社会主义理论体系，熟悉宪法、法律和法规，掌握正确行使职权所必备的知识", .require⟩
theorem cases_a752b9a72230_5 : Cases norm_a752b9a72230_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　常委会组成人员应当模范遵守宪法、法律和法规，自觉践行社会主义核心价值观。 -/
def norm_a752b9a72230_6 : Norm := ⟨"常委会组成人员", "模范遵守宪法、法律和法规，自觉践行社会主义核心价值观", .require⟩
theorem cases_a752b9a72230_6 : Cases norm_a752b9a72230_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　常委会组成人员应当全程出席常委会会议。 -/
def norm_a752b9a72230_8 : Norm := ⟨"常委会组成人员", "全程出席常委会会议", .require⟩
theorem cases_a752b9a72230_8 : Cases norm_a752b9a72230_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　常委会组成人员应当积极参加常委会组织的视察、调查和检查等活动。 -/
def norm_a752b9a72230_12 : Norm := ⟨"常委会组成人员", "积极参加常委会组织的视察、调查和检查等活动", .require⟩
theorem cases_a752b9a72230_12 : Cases norm_a752b9a72230_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　常委会组成人员应当严守国家秘密。 -/
def norm_a752b9a72230_14 : Norm := ⟨"常委会组成人员", "严守国家秘密", .require⟩
theorem cases_a752b9a72230_14 : Cases norm_a752b9a72230_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　常委会组成人员应当遵守廉洁从政从业规定，保持清正廉洁。 -/
def norm_a752b9a72230_18 : Norm := ⟨"常委会组成人员", "遵守廉洁从政从业规定，保持清正廉洁", .require⟩
theorem cases_a752b9a72230_18 : Cases norm_a752b9a72230_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　常委会组成人员应当接受纪检监察部门对其履职情况的监督。 -/
def norm_a752b9a72230_20 : Norm := ⟨"常委会组成人员", "接受纪检监察部门对其履职情况的监督", .require⟩
theorem cases_a752b9a72230_20 : Cases norm_a752b9a72230_20 .aligned .opposed := obligation _ _

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
-/
/- 原文节选　第十七条　常务委员会组成人员应当按时出席常务委员会会议，认真审议各项议案和报告并严格遵守会议纪律。 -/
def norm_b7c33371cae0_17 : Norm := ⟨"常务委员会组成人员", "按时出席常务委员会会议，认真审议各项议案和报告并严格遵守会议纪律", .require⟩
theorem cases_b7c33371cae0_17 : Cases norm_b7c33371cae0_17 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　出席会议的常务委员会组成人员应当参加表决。 -/
def norm_b7c33371cae0_52 : Norm := ⟨"出席会议的常务委员会组成人员", "参加表决", .require⟩
theorem cases_b7c33371cae0_52 : Cases norm_b7c33371cae0_52 .aligned .opposed := obligation _ _

/- 《山西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2
-/
/- 原文节选　第三条　县级以上人民政府应当建立由工业经济综合管理、发展改革、价格、财政、审计、监察、公安、交通、商务、建设、中小企业等部门参加的企业权益保护工作联席会议制度，负责企业权益保护的工作指导、监督检查和组织协调。 -/
def norm_375bd5577111_3 : Norm := ⟨"县级以上人民政府", "建立由工业经济综合管理、发展改革、价格、财政、审计、监察、公安、交通、商务、建设、中小企业等部门参加的企业权益保护工作联席会议制度，负责企业权益保护的工作指导、监督检查和组织协调", .require⟩
theorem cases_375bd5577111_3 : Cases norm_375bd5577111_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　行政机关应当依法履行职责，保护各类企业参与公平竞争与公平交易的权利，为企业创造公平的竞争环境。 -/
def norm_375bd5577111_5 : Norm := ⟨"行政机关", "依法履行职责，保护各类企业参与公平竞争与公平交易的权利，为企业创造公平的竞争环境", .require⟩
theorem cases_375bd5577111_5 : Cases norm_375bd5577111_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　行政机关应当推行政务公开，简化办事程序，为企业提供政策、信息等咨询和服务。 -/
def norm_375bd5577111_6 : Norm := ⟨"行政机关", "推行政务公开，简化办事程序，为企业提供政策、信息等咨询和服务", .require⟩
theorem cases_375bd5577111_6 : Cases norm_375bd5577111_6 .aligned .opposed := obligation _ _

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
-/
/- 原文节选　第三条　企业应当建立民主管理制度。 -/
def norm_eae9ad3893a9_3 : Norm := ⟨"企业", "建立民主管理制度", .require⟩
theorem cases_eae9ad3893a9_3 : Cases norm_eae9ad3893a9_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　企业应当保障职工民主管理活动的开展，办理职工（代表）大会依照法律、法规规定审议、通过、决定的事项。 -/
def norm_eae9ad3893a9_5 : Norm := ⟨"企业", "保障职工民主管理活动的开展，办理职工（代表）大会依照法律、法规规定审议、通过、决定的事项", .require⟩
theorem cases_eae9ad3893a9_5 : Cases norm_eae9ad3893a9_5 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　企业应当按照国家有关规定，设立企务公开领导机构。 -/
def norm_eae9ad3893a9_33 : Norm := ⟨"企业", "按照国家有关规定，设立企务公开领导机构", .require⟩
theorem cases_eae9ad3893a9_33 : Cases norm_eae9ad3893a9_33 .aligned .opposed := obligation _ _

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
-/
/- 原文节选　第三条　县级以上人民政府应当将农民专业合作社的发展纳入国民经济和社会发展计划，将扶持农民专业合作社的资金列入本级财政预算，并随着本级财政收入的增长逐步增加。 -/
def norm_ea300d78147b_3 : Norm := ⟨"县级以上人民政府", "将农民专业合作社的发展纳入国民经济和社会发展计划，将扶持农民专业合作社的资金列入本级财政预算，并随着本级财政收入的增长逐步增加", .require⟩
theorem cases_ea300d78147b_3 : Cases norm_ea300d78147b_3 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府有关部门应当依法加强对财政补助资金使用情况的监督。 -/
def norm_ea300d78147b_14 : Norm := ⟨"县级以上人民政府有关部门", "依法加强对财政补助资金使用情况的监督", .require⟩
theorem cases_ea300d78147b_14 : Cases norm_ea300d78147b_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当安排资金，扶持农民专业合作社开展信息、培训、农产品质量标准与认证、农业生产基础设施建设、市场营销和技术推广等服务。 -/
def norm_ea300d78147b_18 : Norm := ⟨"县级以上人民政府", "安排资金，扶持农民专业合作社开展信息、培训、农产品质量标准与认证、农业生产基础设施建设、市场营销和技术推广等服务", .require⟩
theorem cases_ea300d78147b_18 : Cases norm_ea300d78147b_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当支持农民专业合作社建立农产品销售市场。 -/
def norm_ea300d78147b_23 : Norm := ⟨"县级以上人民政府", "支持农民专业合作社建立农产品销售市场", .require⟩
theorem cases_ea300d78147b_23 : Cases norm_ea300d78147b_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　农村合作金融机构应当把农民专业合作社纳入信用评定范围，在授信额度内为其提供信贷便利和优惠。 -/
def norm_ea300d78147b_25 : Norm := ⟨"农村合作金融机构", "把农民专业合作社纳入信用评定范围，在授信额度内为其提供信贷便利和优惠", .require⟩
theorem cases_ea300d78147b_25 : Cases norm_ea300d78147b_25 .aligned .opposed := obligation _ _

/- 《山西省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128020d2d439c
-/
/- 原文节选　第三条　县级以上人民政府应当将地方志工作纳入国民经济和社会发展规划，地方志工作经费列入本级财政预算。 -/
def norm_9b2b97be4d2e_3 : Norm := ⟨"县级以上人民政府", "将地方志工作纳入国民经济和社会发展规划，地方志工作经费列入本级财政预算", .require⟩
theorem cases_9b2b97be4d2e_3 : Cases norm_9b2b97be4d2e_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　省人民政府应当制定省地方志编纂总体工作规划。 -/
def norm_9b2b97be4d2e_5 : Norm := ⟨"省人民政府", "制定省地方志编纂总体工作规划", .require⟩
theorem cases_9b2b97be4d2e_5 : Cases norm_9b2b97be4d2e_5 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　编纂单位应当在地方志出版后三个月内向本级和上级人民政府负责地方志工作的机构报送样书，并依照国家有关规定向参与编纂的人员支付稿酬或者报酬。 -/
def norm_9b2b97be4d2e_13 : Norm := ⟨"编纂单位", "在地方志出版后三个月内向本级和上级人民政府负责地方志工作的机构报送样书，并依照国家有关规定向参与编纂的人员支付稿酬或者报酬", .require⟩
theorem cases_9b2b97be4d2e_13 : Cases norm_9b2b97be4d2e_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当将地方志工作信息化建设纳入本级人民政府信息化建设规划。 -/
def norm_9b2b97be4d2e_14 : Norm := ⟨"县级以上人民政府", "将地方志工作信息化建设纳入本级人民政府信息化建设规划", .require⟩
theorem cases_9b2b97be4d2e_14 : Cases norm_9b2b97be4d2e_14 .aligned .opposed := obligation _ _

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
-/
/- 原文节选　第三十二条　外商投资企业应当按照《中华人民共和国工会法》的规定，为工会办公和开展活动提供必要的场所和设施。 -/
def norm_0fb94d727ff2_32 : Norm := ⟨"外商投资企业", "按照《中华人民共和国工会法》的规定，为工会办公和开展活动提供必要的场所和设施", .require⟩
theorem cases_0fb94d727ff2_32 : Cases norm_0fb94d727ff2_32 .aligned .opposed := obligation _ _

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
-/
/- 原文节选　第六条　县级以上人民政府应当制定义务教育发展规划，将义务教育事业纳入国民经济和社会发展规划，依法保障实施义务教育所需的经费、师资、校舍及设施设备等，并建立义务教育工作目标责任制。 -/
def norm_2a9cad52974b_6 : Norm := ⟨"县级以上人民政府", "制定义务教育发展规划，将义务教育事业纳入国民经济和社会发展规划，依法保障实施义务教育所需的经费、师资、校舍及设施设备等，并建立义务教育工作目标责任制", .require⟩
theorem cases_2a9cad52974b_6 : Cases norm_2a9cad52974b_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　任何组织和个人不得利用宗教进行妨碍义务教育实施的活动。 -/
def norm_2a9cad52974b_11 : Norm := ⟨"任何组织和个人", "利用宗教进行妨碍义务教育实施的活动", .forbid⟩
theorem cases_2a9cad52974b_11 : Cases norm_2a9cad52974b_11 .opposed .aligned := prohibition _ _

/- 原文节选　第十二条　县级以上人民政府及其教育行政部门应当定期公布义务教育实施情况，接受社会监督。 -/
def norm_2a9cad52974b_12 : Norm := ⟨"县级以上人民政府及其教育行政部门", "定期公布义务教育实施情况，接受社会监督", .require⟩
theorem cases_2a9cad52974b_12 : Cases norm_2a9cad52974b_12 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　任何组织和个人应当依法维护义务教育阶段学校正常的教育教学秩序。 -/
def norm_2a9cad52974b_19 : Norm := ⟨"任何组织和个人", "依法维护义务教育阶段学校正常的教育教学秩序", .require⟩
theorem cases_2a9cad52974b_19 : Cases norm_2a9cad52974b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府教育行政部门应当采取措施加强对教师的管理，提高教师职业道德水平，整合和充分利用现代教育手段和教师继续教育资源，制定教师培训计划，定期组织培训，提高教师职业素质。 -/
def norm_2a9cad52974b_24 : Norm := ⟨"县级以上人民政府教育行政部门", "采取措施加强对教师的管理，提高教师职业道德水平，整合和充分利用现代教育手段和教师继续教育资源，制定教师培训计划，定期组织培训，提高教师职业素质", .require⟩
theorem cases_2a9cad52974b_24 : Cases norm_2a9cad52974b_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当采取措施完善教师工资和社会保障制度，依法保障教师的工资福利和社会保险待遇。 -/
def norm_2a9cad52974b_25 : Norm := ⟨"县级以上人民政府", "采取措施完善教师工资和社会保障制度，依法保障教师的工资福利和社会保险待遇", .require⟩
theorem cases_2a9cad52974b_25 : Cases norm_2a9cad52974b_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当组织教育、发展和改革、财政、住房和城乡建设、自然资源等有关部门，根据城乡规划、土地利用总体规划及本行政区域内适龄儿童、少年分布状况和变动趋势，科学预测，充分征求群众意见，适时制定、调整义务教育学校设置规划，并组织实施。 -/
def norm_2a9cad52974b_31 : Norm := ⟨"县级以上人民政府", "组织教育、发展和改革、财政、住房和城乡建设、自然资源等有关部门，根据城乡规划、土地利用总体规划及本行政区域内适龄儿童、少年分布状况和变动趋势，科学预测，充分征求群众意见，适时制定、调整义务教育学校设置规划，并组织实施", .require⟩
theorem cases_2a9cad52974b_31 : Cases norm_2a9cad52974b_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　新建的学校应当符合学校设置规划，并达到国家和省规定的办学标准。 -/
def norm_2a9cad52974b_32 : Norm := ⟨"新建的学校", "符合学校设置规划，并达到国家和省规定的办学标准", .require⟩
theorem cases_2a9cad52974b_32 : Cases norm_2a9cad52974b_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　任何组织和个人不得侵占、破坏学校的校舍、场地和教育教学设施。 -/
def norm_2a9cad52974b_33 : Norm := ⟨"任何组织和个人", "侵占、破坏学校的校舍、场地和教育教学设施", .forbid⟩
theorem cases_2a9cad52974b_33 : Cases norm_2a9cad52974b_33 .opposed .aligned := prohibition _ _

/- 原文节选　第三十五条　县级以上人民政府及其教育行政部门不得将学校分为或者变相分为重点学校和非重点学校。 -/
def norm_2a9cad52974b_35 : Norm := ⟨"县级以上人民政府及其教育行政部门", "将学校分为或者变相分为重点学校和非重点学校", .forbid⟩
theorem cases_2a9cad52974b_35 : Cases norm_2a9cad52974b_35 .opposed .aligned := prohibition _ _

/- 原文节选　第三十六条　学校应当建立健全安全制度，制定地震、气象灾害、火灾、公共卫生等突发事件的应急预案，加强对学生的安全教育，定期组织演练，及时消除隐患，预防事故发生。 -/
def norm_2a9cad52974b_36 : Norm := ⟨"学校", "建立健全安全制度，制定地震、气象灾害、火灾、公共卫生等突发事件的应急预案，加强对学生的安全教育，定期组织演练，及时消除隐患，预防事故发生", .require⟩
theorem cases_2a9cad52974b_36 : Cases norm_2a9cad52974b_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当建立学校校舍安全长效机制，定期组织教育等有关部门对学校校舍安全进行检查，对需要维修、改造的，及时予以维修、改造。 -/
def norm_2a9cad52974b_37 : Norm := ⟨"县级以上人民政府", "建立学校校舍安全长效机制，定期组织教育等有关部门对学校校舍安全进行检查，对需要维修、改造的，及时予以维修、改造", .require⟩
theorem cases_2a9cad52974b_37 : Cases norm_2a9cad52974b_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　学校不得开除学生或者以责令学生停课、转学、退学等方式剥夺其接受义务教育的权利。 -/
def norm_2a9cad52974b_40 : Norm := ⟨"学校", "开除学生或者以责令学生停课、转学、退学等方式剥夺其接受义务教育的权利", .forbid⟩
theorem cases_2a9cad52974b_40 : Cases norm_2a9cad52974b_40 .opposed .aligned := prohibition _ _

/- 原文节选　第四十一条　任何组织和个人不得向学校摊派或者非法收取费用。 -/
def norm_2a9cad52974b_41 : Norm := ⟨"任何组织和个人", "向学校摊派或者非法收取费用", .forbid⟩
theorem cases_2a9cad52974b_41 : Cases norm_2a9cad52974b_41 .opposed .aligned := prohibition _ _

/- 原文节选　第四十三条　县级以上人民政府教育行政部门应当推进实施素质教育，建立科学的义务教育质量评价体系和学生综合素质评价体系，定期对学校进行考核。 -/
def norm_2a9cad52974b_43 : Norm := ⟨"县级以上人民政府教育行政部门", "推进实施素质教育，建立科学的义务教育质量评价体系和学生综合素质评价体系，定期对学校进行考核", .require⟩
theorem cases_2a9cad52974b_43 : Cases norm_2a9cad52974b_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府教育行政部门和学校应当加强教学研究队伍建设，提升教育教学研究水平。 -/
def norm_2a9cad52974b_44 : Norm := ⟨"县级以上人民政府教育行政部门和学校", "加强教学研究队伍建设，提升教育教学研究水平", .require⟩
theorem cases_2a9cad52974b_44 : Cases norm_2a9cad52974b_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府教育行政部门和学校应当根据国家和省有关义务教育课程的规定，配齐各学科教师，保证授课课程和课时，遵守本省关于中小学学期、寒暑假和作息时间的规定。 -/
def norm_2a9cad52974b_45 : Norm := ⟨"县级以上人民政府教育行政部门和学校", "根据国家和省有关义务教育课程的规定，配齐各学科教师，保证授课课程和课时，遵守本省关于中小学学期、寒暑假和作息时间的规定", .require⟩
theorem cases_2a9cad52974b_45 : Cases norm_2a9cad52974b_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　学校应当坚持育人为本、德育为先，寓德育于教育教学之中，以学生日常行为规范教育为基础，进行社会公德、传统美德、生命、心理健康教育和法制宣传教育，培养学生良好的思想品德和行为习惯，形成健康的人格。 -/
def norm_2a9cad52974b_47 : Norm := ⟨"学校", "坚持育人为本、德育为先，寓德育于教育教学之中，以学生日常行为规范教育为基础，进行社会公德、传统美德、生命、心理健康教育和法制宣传教育，培养学生良好的思想品德和行为习惯，形成健康的人格", .require⟩
theorem cases_2a9cad52974b_47 : Cases norm_2a9cad52974b_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　学校应当按照素质教育的要求，组织学生开展体育、文艺、科技和社会实践活动，有计划地组织学生参观博物馆、科技馆、纪念馆、展览馆等场馆。 -/
def norm_2a9cad52974b_48 : Norm := ⟨"学校", "按照素质教育的要求，组织学生开展体育、文艺、科技和社会实践活动，有计划地组织学生参观博物馆、科技馆、纪念馆、展览馆等场馆", .require⟩
theorem cases_2a9cad52974b_48 : Cases norm_2a9cad52974b_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上人民政府教育行政部门应当加强对教科书选用的管理监督。 -/
def norm_2a9cad52974b_49 : Norm := ⟨"县级以上人民政府教育行政部门", "加强对教科书选用的管理监督", .require⟩
theorem cases_2a9cad52974b_49 : Cases norm_2a9cad52974b_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府应当将义务教育经费在本级财政预算中单列，按照教职工编制标准、工资标准和学校建设标准、学生人均公用经费标准等,及时足额拨付教育行政部门或者学校，主要用于学校的正常运转、校舍安全和教职工工资发放。 -/
def norm_2a9cad52974b_51 : Norm := ⟨"县级以上人民政府", "将义务教育经费在本级财政预算中单列，按照教职工编制标准、工资标准和学校建设标准、学生人均公用经费标准等,及时足额拨付教育行政部门或者学校，主要用于学校的正常运转、校舍安全和教职工工资发放", .require⟩
theorem cases_2a9cad52974b_51 : Cases norm_2a9cad52974b_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　省人民政府应当根据经济、社会发展状况和办学成本等，制定学生人均公用经费标准，并适时调整，以满足教育教学需要。 -/
def norm_2a9cad52974b_52 : Norm := ⟨"省人民政府", "根据经济、社会发展状况和办学成本等，制定学生人均公用经费标准，并适时调整，以满足教育教学需要", .require⟩
theorem cases_2a9cad52974b_52 : Cases norm_2a9cad52974b_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县级以上人民政府应当将上级人民政府的义务教育转移支付资金按照规定用于义务教育。 -/
def norm_2a9cad52974b_53 : Norm := ⟨"县级以上人民政府", "将上级人民政府的义务教育转移支付资金按照规定用于义务教育", .require⟩
theorem cases_2a9cad52974b_53 : Cases norm_2a9cad52974b_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　县级以上人民政府应当根据实际需要，设立义务教育发展专项资金，重点扶持农村地区实施义务教育。 -/
def norm_2a9cad52974b_54 : Norm := ⟨"县级以上人民政府", "根据实际需要，设立义务教育发展专项资金，重点扶持农村地区实施义务教育", .require⟩
theorem cases_2a9cad52974b_54 : Cases norm_2a9cad52974b_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　任何组织和个人不得侵占、截留、挪用义务教育经费和专项资金。 -/
def norm_2a9cad52974b_55 : Norm := ⟨"任何组织和个人", "侵占、截留、挪用义务教育经费和专项资金", .forbid⟩
theorem cases_2a9cad52974b_55 : Cases norm_2a9cad52974b_55 .opposed .aligned := prohibition _ _

/- 原文节选　第五十六条　县级以上人民政府应当保障义务教育学校的用水、用电、用气和取暖。 -/
def norm_2a9cad52974b_56 : Norm := ⟨"县级以上人民政府", "保障义务教育学校的用水、用电、用气和取暖", .require⟩
theorem cases_2a9cad52974b_56 : Cases norm_2a9cad52974b_56 .aligned .opposed := obligation _ _

/- 《山西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407
-/
/- 原文节选　第六条　县级以上人民政府应当鼓励和支持高等学校、科研机构、社会团体等组织和个人开展国家通用语言文字的科学研究。 -/
def norm_9d43749ef6bb_6 : Norm := ⟨"县级以上人民政府", "鼓励和支持高等学校、科研机构、社会团体等组织和个人开展国家通用语言文字的科学研究", .require⟩
theorem cases_9d43749ef6bb_6 : Cases norm_9d43749ef6bb_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　国家机关应当以普通话和规范汉字为工作用语用字。 -/
def norm_9d43749ef6bb_8 : Norm := ⟨"国家机关", "以普通话和规范汉字为工作用语用字", .require⟩
theorem cases_9d43749ef6bb_8 : Cases norm_9d43749ef6bb_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　学校及其他教育机构应当以普通话和规范汉字为基本的教育教学用语用字。 -/
def norm_9d43749ef6bb_9 : Norm := ⟨"学校及其他教育机构", "以普通话和规范汉字为基本的教育教学用语用字", .require⟩
theorem cases_9d43749ef6bb_9 : Cases norm_9d43749ef6bb_9 .aligned .opposed := obligation _ _

/- 《山西省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d092a5e41
-/
/- 原文节选　第十三条　高级中学和相当于高级中学的学校应当对学生进行比较系统的国防教育，使其掌握必需的国防知识与技能:（一）在有关课程中安排专门的国防教育内容;（二）开展军事训练，时间为7至14日，成绩记入学籍档案。 -/
def norm_f9f04e62cf01_13 : Norm := ⟨"高级中学和相当于高级中学的学校", "对学生进行比较系统的国防教育，使其掌握必需的国防知识与技能:（一）在有关课程中安排专门的国防教育内容;（二）开展军事训练，时间为7至14日，成绩记入学籍档案", .require⟩
theorem cases_f9f04e62cf01_13 : Cases norm_f9f04e62cf01_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　高等学校应当对学生进行全面系统的国防教育，开展主题鲜明、形式多样的国防教育活动，使其掌握基本的国防知识与技能。 -/
def norm_f9f04e62cf01_14 : Norm := ⟨"高等学校", "对学生进行全面系统的国防教育，开展主题鲜明、形式多样的国防教育活动，使其掌握基本的国防知识与技能", .require⟩
theorem cases_f9f04e62cf01_14 : Cases norm_f9f04e62cf01_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　基层群众性自治组织应当将国防教育纳入社会主义精神文明建设的内容，结合征兵教育、拥军优属以及重大节日、纪念日活动，对居民、村民进行国防教育。 -/
def norm_f9f04e62cf01_17 : Norm := ⟨"基层群众性自治组织", "将国防教育纳入社会主义精神文明建设的内容，结合征兵教育、拥军优属以及重大节日、纪念日活动，对居民、村民进行国防教育", .require⟩
theorem cases_f9f04e62cf01_17 : Cases norm_f9f04e62cf01_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当将国防教育作为目标责任制考核和评比双拥模范城（县）的内容。 -/
def norm_f9f04e62cf01_22 : Norm := ⟨"县级以上人民政府", "将国防教育作为目标责任制考核和评比双拥模范城（县）的内容", .require⟩
theorem cases_f9f04e62cf01_22 : Cases norm_f9f04e62cf01_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当对在国防教育工作中做出突出贡献的组织和个人，给予表彰和奖励。 -/
def norm_f9f04e62cf01_23 : Norm := ⟨"县级以上人民政府", "对在国防教育工作中做出突出贡献的组织和个人，给予表彰和奖励", .require⟩
theorem cases_f9f04e62cf01_23 : Cases norm_f9f04e62cf01_23 .aligned .opposed := obligation _ _

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
-/
/- 原文节选　第十五条　县级以上人民政府必须将财政负担的教师工资全额列入财政预算。 -/
def norm_5f6d882f3b18_15 : Norm := ⟨"县级以上人民政府", "将财政负担的教师工资全额列入财政预算", .require⟩
theorem cases_5f6d882f3b18_15 : Cases norm_5f6d882f3b18_15 .aligned .opposed := obligation _ _

/- 《山西省实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188
-/
/- 原文节选　第五条　各级人民政府应当根据科学技术发展规划，加强对科普工作的领导，将科普工作纳入国民经济和社会发展计划，采取有效措施，确保科普事业健康发展。 -/
def norm_af2c12cd3728_5 : Norm := ⟨"各级人民政府", "根据科学技术发展规划，加强对科普工作的领导，将科普工作纳入国民经济和社会发展计划，采取有效措施，确保科普事业健康发展", .require⟩
theorem cases_af2c12cd3728_5 : Cases norm_af2c12cd3728_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当建立由科学技术、教育、发展和改革、财政、新闻出版、广播电视等行政主管部门和科学技术协会等社会团体组成的科普工作联席会议制度。 -/
def norm_af2c12cd3728_6 : Norm := ⟨"县级以上人民政府", "建立由科学技术、教育、发展和改革、财政、新闻出版、广播电视等行政主管部门和科学技术协会等社会团体组成的科普工作联席会议制度", .require⟩
theorem cases_af2c12cd3728_6 : Cases norm_af2c12cd3728_6 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　学校和其他教育机构应当把科普作为素质教育的重要内容，配备必要的科普设施，有计划地组织学生参加科普活动，开展科技发明、科技制作、科技论文撰写、科技考察等科普活动。 -/
def norm_af2c12cd3728_15 : Norm := ⟨"学校和其他教育机构", "把科普作为素质教育的重要内容，配备必要的科普设施，有计划地组织学生参加科普活动，开展科技发明、科技制作、科技论文撰写、科技考察等科普活动", .require⟩
theorem cases_af2c12cd3728_15 : Cases norm_af2c12cd3728_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　企业应当根据自身特点开展科普宣传，组织职工进行技术创新和发明活动，提高职工科学文化素质。 -/
def norm_af2c12cd3728_16 : Norm := ⟨"企业", "根据自身特点开展科普宣传，组织职工进行技术创新和发明活动，提高职工科学文化素质", .require⟩
theorem cases_af2c12cd3728_16 : Cases norm_af2c12cd3728_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　乡（镇）人民政府应当根据当地实际采取措施，引导农民移风易俗，革除陋习，反对愚昧迷信活动;组织农民学习先进实用的种植、养殖和农产品加工技术，引导农民学习商品生产、市场营销和经营管理等方面的知识。 -/
def norm_af2c12cd3728_18 : Norm := ⟨"乡（镇）人民政府", "根据当地实际采取措施，引导农民移风易俗，革除陋习，反对愚昧迷信活动;组织农民学习先进实用的种植、养殖和农产品加工技术，引导农民学习商品生产、市场营销和经营管理等方面的知识", .require⟩
theorem cases_af2c12cd3728_18 : Cases norm_af2c12cd3728_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当将科普经费列入财政预算，其中，省级财政投入不低于人均0.30元，设区的市、县（市、区）财政各投入不低于人均0.20元，并随着经济社会的发展逐步增加。 -/
def norm_af2c12cd3728_21 : Norm := ⟨"县级以上人民政府", "将科普经费列入财政预算，其中，省级财政投入不低于人均0.30元，设区的市、县（市、区）财政各投入不低于人均0.20元，并随着经济社会的发展逐步增加", .require⟩
theorem cases_af2c12cd3728_21 : Cases norm_af2c12cd3728_21 .aligned .opposed := obligation _ _

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
-/
/- 原文节选　第五条　县级以上人民政府应当将家庭教育发展规划纳入本级国民经济和社会发展规划，建立城乡家庭教育指导服务体系，并将家庭教育事业发展经费纳入本级财政预算。 -/
def norm_0ca0daf1bf8e_5 : Norm := ⟨"县级以上人民政府", "将家庭教育发展规划纳入本级国民经济和社会发展规划，建立城乡家庭教育指导服务体系，并将家庭教育事业发展经费纳入本级财政预算", .require⟩
theorem cases_0ca0daf1bf8e_5 : Cases norm_0ca0daf1bf8e_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　家庭成员应当相互尊重、相互学习、相互关爱，传承良好家风，共同培养健康的家庭文化，维护平等、和睦、文明的家庭关系。 -/
def norm_0ca0daf1bf8e_8 : Norm := ⟨"家庭成员", "相互尊重、相互学习、相互关爱，传承良好家风，共同培养健康的家庭文化，维护平等、和睦、文明的家庭关系", .require⟩
theorem cases_0ca0daf1bf8e_8 : Cases norm_0ca0daf1bf8e_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当建立政府领导、部门联动、社会广泛参与的家庭教育工作机制。 -/
def norm_0ca0daf1bf8e_14 : Norm := ⟨"县级以上人民政府", "建立政府领导、部门联动、社会广泛参与的家庭教育工作机制", .require⟩
theorem cases_0ca0daf1bf8e_14 : Cases norm_0ca0daf1bf8e_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级人民政府应当制定农村留守儿童关爱保护措施，组织开展针对农村留守儿童的关爱教育、心理辅导等活动。 -/
def norm_0ca0daf1bf8e_15 : Norm := ⟨"各级人民政府", "制定农村留守儿童关爱保护措施，组织开展针对农村留守儿童的关爱教育、心理辅导等活动", .require⟩
theorem cases_0ca0daf1bf8e_15 : Cases norm_0ca0daf1bf8e_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府教育行政部门应当将家庭教育工作纳入综合督导评估体系。 -/
def norm_0ca0daf1bf8e_17 : Norm := ⟨"县级以上人民政府教育行政部门", "将家庭教育工作纳入综合督导评估体系", .require⟩
theorem cases_0ca0daf1bf8e_17 : Cases norm_0ca0daf1bf8e_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府民政部门应当做好城乡社区家庭教育指导服务工作，加强对家庭教育服务类社会组织的规范管理，监督寄养、助养家庭履行家庭教育义务。 -/
def norm_0ca0daf1bf8e_18 : Norm := ⟨"县级以上人民政府民政部门", "做好城乡社区家庭教育指导服务工作，加强对家庭教育服务类社会组织的规范管理，监督寄养、助养家庭履行家庭教育义务", .require⟩
theorem cases_0ca0daf1bf8e_18 : Cases norm_0ca0daf1bf8e_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府卫生健康行政部门应当推进0-3岁儿童早期家庭教育指导服务。 -/
def norm_0ca0daf1bf8e_20 : Norm := ⟨"县级以上人民政府卫生健康行政部门", "推进0-3岁儿童早期家庭教育指导服务", .require⟩
theorem cases_0ca0daf1bf8e_20 : Cases norm_0ca0daf1bf8e_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府有关部门应当将从事家庭教育社会服务的心理咨询、教育咨询、文化咨询等机构的注册信息和行政处罚信息向社会公示。 -/
def norm_0ca0daf1bf8e_23 : Norm := ⟨"县级以上人民政府有关部门", "将从事家庭教育社会服务的心理咨询、教育咨询、文化咨询等机构的注册信息和行政处罚信息向社会公示", .require⟩
theorem cases_0ca0daf1bf8e_23 : Cases norm_0ca0daf1bf8e_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　妇幼保健机构应当开展儿童早期家庭教育知识宣传普及。 -/
def norm_0ca0daf1bf8e_31 : Norm := ⟨"妇幼保健机构", "开展儿童早期家庭教育知识宣传普及", .require⟩
theorem cases_0ca0daf1bf8e_31 : Cases norm_0ca0daf1bf8e_31 .aligned .opposed := obligation _ _

/- 《山西省家庭暴力预防和处置办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017858da49bd7907
-/
/- 原文节选　第三条　县级以上人民政府应当加强对反家庭暴力工作的组织领导，将反家庭暴力工作纳入城乡基层治理体系，所需工作经费列入本级财政预算。 -/
def norm_81c2dab4fc19_3 : Norm := ⟨"县级以上人民政府", "加强对反家庭暴力工作的组织领导，将反家庭暴力工作纳入城乡基层治理体系，所需工作经费列入本级财政预算", .require⟩
theorem cases_81c2dab4fc19_3 : Cases norm_81c2dab4fc19_3 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当将反家庭暴力法律法规宣传纳入普法工作规划，组织开展反家庭暴力宣传教育。 -/
def norm_81c2dab4fc19_8 : Norm := ⟨"各级人民政府", "将反家庭暴力法律法规宣传纳入普法工作规划，组织开展反家庭暴力宣传教育", .require⟩
theorem cases_81c2dab4fc19_8 : Cases norm_81c2dab4fc19_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　人民调解组织应当依法调解家庭矛盾纠纷，预防和减少家庭暴力发生。 -/
def norm_81c2dab4fc19_9 : Norm := ⟨"人民调解组织", "依法调解家庭矛盾纠纷，预防和减少家庭暴力发生", .require⟩
theorem cases_81c2dab4fc19_9 : Cases norm_81c2dab4fc19_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当支持社会组织和个人参与反家庭暴力工作。 -/
def norm_81c2dab4fc19_10 : Norm := ⟨"各级人民政府", "支持社会组织和个人参与反家庭暴力工作", .require⟩
theorem cases_81c2dab4fc19_10 : Cases norm_81c2dab4fc19_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　医疗机构应当做好家庭暴力受害人的诊疗记录。 -/
def norm_81c2dab4fc19_21 : Norm := ⟨"医疗机构", "做好家庭暴力受害人的诊疗记录", .require⟩
theorem cases_81c2dab4fc19_21 : Cases norm_81c2dab4fc19_21 .aligned .opposed := obligation _ _

/- 《山西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a5f776d331b28
-/
/- 原文节选　第四条　县级以上人民政府应当将平安建设工作纳入国民经济和社会发展规划，所需经费列入本级财政预算。 -/
def norm_2398f0b83a2f_4 : Norm := ⟨"县级以上人民政府", "将平安建设工作纳入国民经济和社会发展规划，所需经费列入本级财政预算", .require⟩
theorem cases_2398f0b83a2f_4 : Cases norm_2398f0b83a2f_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府应当按照属地管理和谁主管、谁负责的原则，建立领导责任制和目标管理责任制，加强本行政区域的平安建设工作。 -/
def norm_2398f0b83a2f_5 : Norm := ⟨"各级人民政府", "按照属地管理和谁主管、谁负责的原则，建立领导责任制和目标管理责任制，加强本行政区域的平安建设工作", .require⟩
theorem cases_2398f0b83a2f_5 : Cases norm_2398f0b83a2f_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级国家机关应当建立健全平安建设工作机制，履行平安建设职责，推动平安建设工作，向同级平安建设管理机构报告平安建设履职情况。 -/
def norm_2398f0b83a2f_8 : Norm := ⟨"各级国家机关", "建立健全平安建设工作机制，履行平安建设职责，推动平安建设工作，向同级平安建设管理机构报告平安建设履职情况", .require⟩
theorem cases_2398f0b83a2f_8 : Cases norm_2398f0b83a2f_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当坚持社会主义先进文化前进方向，培育和践行社会主义核心价值观，防范和抵制不良文化的影响，维护意识形态安全。 -/
def norm_2398f0b83a2f_11 : Norm := ⟨"各级人民政府", "坚持社会主义先进文化前进方向，培育和践行社会主义核心价值观，防范和抵制不良文化的影响，维护意识形态安全", .require⟩
theorem cases_2398f0b83a2f_11 : Cases norm_2398f0b83a2f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当加强国家安全人民防线建设，开展反间谍安全防范宣传教育，动员、组织群众依法防范、制止间谍行为和其他危害政治安全的行为。 -/
def norm_2398f0b83a2f_12 : Norm := ⟨"各级人民政府", "加强国家安全人民防线建设，开展反间谍安全防范宣传教育，动员、组织群众依法防范、制止间谍行为和其他危害政治安全的行为", .require⟩
theorem cases_2398f0b83a2f_12 : Cases norm_2398f0b83a2f_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　有关国家机关应当依法防范和惩治各种渗透颠覆破坏活动、暴力恐怖活动、民族分裂活动、宗教极端活动、邪教活动以及其他危害政治安全活动的违法犯罪行为。 -/
def norm_2398f0b83a2f_13 : Norm := ⟨"有关国家机关", "依法防范和惩治各种渗透颠覆破坏活动、暴力恐怖活动、民族分裂活动、宗教极端活动、邪教活动以及其他危害政治安全活动的违法犯罪行为", .require⟩
theorem cases_2398f0b83a2f_13 : Cases norm_2398f0b83a2f_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　公安机关应当会同有关部门加强社会面治安防控网、重点行业治安防控网、乡镇（街道）和村（社区）治安防控网、机关和企业事业单位内部安全防控网、信息网络防控网建设，构建社会治安防控体系。 -/
def norm_2398f0b83a2f_14 : Norm := ⟨"公安机关", "会同有关部门加强社会面治安防控网、重点行业治安防控网、乡镇（街道）和村（社区）治安防控网、机关和企业事业单位内部安全防控网、信息网络防控网建设，构建社会治安防控体系", .require⟩
theorem cases_2398f0b83a2f_14 : Cases norm_2398f0b83a2f_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　有关国家机关应当坚持专门工作与群众路线相结合，坚持专项治理与系统治理相结合、与反腐败相结合、与加强基层组织建设相结合，惩防并举，标本兼治，推进常态化扫黑除恶斗争。 -/
def norm_2398f0b83a2f_16 : Norm := ⟨"有关国家机关", "坚持专门工作与群众路线相结合，坚持专项治理与系统治理相结合、与反腐败相结合、与加强基层组织建设相结合，惩防并举，标本兼治，推进常态化扫黑除恶斗争", .require⟩
theorem cases_2398f0b83a2f_16 : Cases norm_2398f0b83a2f_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　应急管理部门应当会同有关部门建立健全安全生产责任制，坚持安全第一、预防为主，常态化治理安全生产隐患，健全预防与应急准备、灾害事故风险隐患调查及监测预警、应急处置与救援救灾等工作机制，推动应急管理体系和安全能力建设。 -/
def norm_2398f0b83a2f_20 : Norm := ⟨"应急管理部门", "会同有关部门建立健全安全生产责任制，坚持安全第一、预防为主，常态化治理安全生产隐患，健全预防与应急准备、灾害事故风险隐患调查及监测预警、应急处置与救援救灾等工作机制，推动应急管理体系和安全能力建设", .require⟩
theorem cases_2398f0b83a2f_20 : Cases norm_2398f0b83a2f_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市场监管部门应当会同有关部门建立健全食品药品监督管理工作机制和信息共享机制，依法开展食品药品安全监督管理工作以及突发事件应对工作。 -/
def norm_2398f0b83a2f_21 : Norm := ⟨"市场监管部门", "会同有关部门建立健全食品药品监督管理工作机制和信息共享机制，依法开展食品药品安全监督管理工作以及突发事件应对工作", .require⟩
theorem cases_2398f0b83a2f_21 : Cases norm_2398f0b83a2f_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　教育部门应当会同有关部门建立健全校园平安建设工作机制，防范校园欺凌，开展校园及周边综合整治。 -/
def norm_2398f0b83a2f_23 : Norm := ⟨"教育部门", "会同有关部门建立健全校园平安建设工作机制，防范校园欺凌，开展校园及周边综合整治", .require⟩
theorem cases_2398f0b83a2f_23 : Cases norm_2398f0b83a2f_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当组织做好预防未成年人犯罪工作。 -/
def norm_2398f0b83a2f_24 : Norm := ⟨"各级人民政府", "组织做好预防未成年人犯罪工作", .require⟩
theorem cases_2398f0b83a2f_24 : Cases norm_2398f0b83a2f_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　铁路沿线各级人民政府应当组织开展铁路护路联防工作，加强铁路护路联防队伍建设，开展铁路沿线安全隐患排查和治安整治，防范和制止危害铁路安全的行为。 -/
def norm_2398f0b83a2f_25 : Norm := ⟨"铁路沿线各级人民政府", "组织开展铁路护路联防工作，加强铁路护路联防队伍建设，开展铁路沿线安全隐患排查和治安整治，防范和制止危害铁路安全的行为", .require⟩
theorem cases_2398f0b83a2f_25 : Cases norm_2398f0b83a2f_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　有关国家机关应当建立完善网络综合治理体系，加强网络空间治理，依法惩治危害网络安全、扰乱网络秩序和利用网络实施违法犯罪等行为。 -/
def norm_2398f0b83a2f_26 : Norm := ⟨"有关国家机关", "建立完善网络综合治理体系，加强网络空间治理，依法惩治危害网络安全、扰乱网络秩序和利用网络实施违法犯罪等行为", .require⟩
theorem cases_2398f0b83a2f_26 : Cases norm_2398f0b83a2f_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　有关国家机关应当相互配合，加强对电信企业、金融机构、互联网企业的监督管理，开展防范电信网络诈骗宣传教育，依法惩治电信网络诈骗及其关联违法犯罪行为。 -/
def norm_2398f0b83a2f_27 : Norm := ⟨"有关国家机关", "相互配合，加强对电信企业、金融机构、互联网企业的监督管理，开展防范电信网络诈骗宣传教育，依法惩治电信网络诈骗及其关联违法犯罪行为", .require⟩
theorem cases_2398f0b83a2f_27 : Cases norm_2398f0b83a2f_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府以及有关部门应当建立健全社会稳定风险防范工作协调机制，定期分析社会稳定形势，加强风险隐患治理和处置。 -/
def norm_2398f0b83a2f_30 : Norm := ⟨"各级人民政府以及有关部门", "建立健全社会稳定风险防范工作协调机制，定期分析社会稳定形势，加强风险隐患治理和处置", .require⟩
theorem cases_2398f0b83a2f_30 : Cases norm_2398f0b83a2f_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　各级人民政府以及有关部门应当完善社会矛盾纠纷多元预防调处化解机制，促进社会矛盾纠纷化解。 -/
def norm_2398f0b83a2f_32 : Norm := ⟨"各级人民政府以及有关部门", "完善社会矛盾纠纷多元预防调处化解机制，促进社会矛盾纠纷化解", .require⟩
theorem cases_2398f0b83a2f_32 : Cases norm_2398f0b83a2f_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　各级人民政府应当建立健全网格化服务管理机制，规范网格工作事项，加强网格员队伍建设，发挥网格化服务管理在平安建设工作中的基础性作用。 -/
def norm_2398f0b83a2f_35 : Norm := ⟨"各级人民政府", "建立健全网格化服务管理机制，规范网格工作事项，加强网格员队伍建设，发挥网格化服务管理在平安建设工作中的基础性作用", .require⟩
theorem cases_2398f0b83a2f_35 : Cases norm_2398f0b83a2f_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府以及有关部门应当支持群防群治队伍建设，加强对群防群治队伍的业务指导和培训。 -/
def norm_2398f0b83a2f_36 : Norm := ⟨"县级以上人民政府以及有关部门", "支持群防群治队伍建设，加强对群防群治队伍的业务指导和培训", .require⟩
theorem cases_2398f0b83a2f_36 : Cases norm_2398f0b83a2f_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　平安建设管理机构应当建立健全基层平安创建工作机制，按照国家有关规定因地制宜开展地区平安创建、行业平安创建和单位平安创建活动。 -/
def norm_2398f0b83a2f_37 : Norm := ⟨"平安建设管理机构", "建立健全基层平安创建工作机制，按照国家有关规定因地制宜开展地区平安创建、行业平安创建和单位平安创建活动", .require⟩
theorem cases_2398f0b83a2f_37 : Cases norm_2398f0b83a2f_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　卫生健康部门应当会同有关部门建立健全社会心理服务体系，完善社会心理服务人才培养机制，加强心理健康知识宣传、指导、咨询服务等工作。 -/
def norm_2398f0b83a2f_38 : Norm := ⟨"卫生健康部门", "会同有关部门建立健全社会心理服务体系，完善社会心理服务人才培养机制，加强心理健康知识宣传、指导、咨询服务等工作", .require⟩
theorem cases_2398f0b83a2f_38 : Cases norm_2398f0b83a2f_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府应当整合律师、公证、司法鉴定、调解、仲裁、法律援助等公共法律服务资源，推进公共法律服务体系建设，提升公共法律服务能力和水平。 -/
def norm_2398f0b83a2f_39 : Norm := ⟨"县级以上人民政府", "整合律师、公证、司法鉴定、调解、仲裁、法律援助等公共法律服务资源，推进公共法律服务体系建设，提升公共法律服务能力和水平", .require⟩
theorem cases_2398f0b83a2f_39 : Cases norm_2398f0b83a2f_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　村（居）民委员会应当建立健全村（社区）平安建设工作制度，将平安建设的内容纳入村规民约、居民公约，组织和引导村（居）民参与平安建设。 -/
def norm_2398f0b83a2f_40 : Norm := ⟨"村（居）民委员会", "建立健全村（社区）平安建设工作制度，将平安建设的内容纳入村规民约、居民公约，组织和引导村（居）民参与平安建设", .require⟩
theorem cases_2398f0b83a2f_40 : Cases norm_2398f0b83a2f_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　公民应当遵守法律、法规，尊重社会公德，自觉维护社会治安秩序，加强自身和家庭的安全防范，参与平安建设。 -/
def norm_2398f0b83a2f_41 : Norm := ⟨"公民", "遵守法律、法规，尊重社会公德，自觉维护社会治安秩序，加强自身和家庭的安全防范，参与平安建设", .require⟩
theorem cases_2398f0b83a2f_41 : Cases norm_2398f0b83a2f_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　省平安建设管理机构应当建立健全平安建设考核评价机制，制定考核评价标准和量化指标体系，推动落实平安建设领导责任制和目标管理责任制。 -/
def norm_2398f0b83a2f_42 : Norm := ⟨"省平安建设管理机构", "建立健全平安建设考核评价机制，制定考核评价标准和量化指标体系，推动落实平安建设领导责任制和目标管理责任制", .require⟩
theorem cases_2398f0b83a2f_42 : Cases norm_2398f0b83a2f_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　各级平安建设管理机构对在平安建设工作中成绩显著的组织和个人应当按照有关规定给予表彰奖励。 -/
def norm_2398f0b83a2f_43 : Norm := ⟨"各级平安建设管理机构对在平安建设工作中成绩显著的组织和个人", "按照有关规定给予表彰奖励", .require⟩
theorem cases_2398f0b83a2f_43 : Cases norm_2398f0b83a2f_43 .aligned .opposed := obligation _ _

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
-/
/- 原文节选　第十五条　开发区管理机构应当按照国家和省有关规定，制定并公布权力清单、责任清单。 -/
def norm_ce976d69f611_15 : Norm := ⟨"开发区管理机构", "按照国家和省有关规定，制定并公布权力清单、责任清单", .require⟩
theorem cases_ce976d69f611_15 : Cases norm_ce976d69f611_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　开发区管理机构及其所属事业单位应当在核定的编制内设置岗位，自主聘用工作人员。 -/
def norm_ce976d69f611_21 : Norm := ⟨"开发区管理机构及其所属事业单位", "在核定的编制内设置岗位，自主聘用工作人员", .require⟩
theorem cases_ce976d69f611_21 : Cases norm_ce976d69f611_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当支持开发区加快发展先进制造业和现代服务业，重点发展科技服务、现代物流、现代金融、商务服务等生产性服务业，推动现代服务业与先进制造业融合发展。 -/
def norm_ce976d69f611_26 : Norm := ⟨"县级以上人民政府", "支持开发区加快发展先进制造业和现代服务业，重点发展科技服务、现代物流、现代金融、商务服务等生产性服务业，推动现代服务业与先进制造业融合发展", .require⟩
theorem cases_ce976d69f611_26 : Cases norm_ce976d69f611_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当支持开发区依法开展招商引资，规范开发区招商引资行为。 -/
def norm_ce976d69f611_27 : Norm := ⟨"县级以上人民政府", "支持开发区依法开展招商引资，规范开发区招商引资行为", .require⟩
theorem cases_ce976d69f611_27 : Cases norm_ce976d69f611_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　开发区管理机构应当实行企业投资项目承诺制，推行信息化政务服务，向企业和公众提供优质、便捷的服务。 -/
def norm_ce976d69f611_30 : Norm := ⟨"开发区管理机构", "实行企业投资项目承诺制，推行信息化政务服务，向企业和公众提供优质、便捷的服务", .require⟩
theorem cases_ce976d69f611_30 : Cases norm_ce976d69f611_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当支持开发区建设配套服务设施，为开发区从业人员提供便利生活环境。 -/
def norm_ce976d69f611_34 : Norm := ⟨"县级以上人民政府", "支持开发区建设配套服务设施，为开发区从业人员提供便利生活环境", .require⟩
theorem cases_ce976d69f611_34 : Cases norm_ce976d69f611_34 .aligned .opposed := obligation _ _

/- 《山西省政务数据管理与应用办法》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177d7ffd3a45f54
-/
/- 原文节选　第四条　县级以上人民政府应当加强对政务数据管理与应用工作的领导，建立健全工作机制，解决政务数据管理与应用中的重大问题。 -/
def norm_85f02f3fc469_4 : Norm := ⟨"县级以上人民政府", "加强对政务数据管理与应用工作的领导，建立健全工作机制，解决政务数据管理与应用中的重大问题", .require⟩
theorem cases_85f02f3fc469_4 : Cases norm_85f02f3fc469_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　省人民政府政务信息管理部门应当会同有关部门制定政务数据资源管理总体规划，统筹推进政务云平台、数据共享交换平台、政务数据开放平台等基础支撑体系的建设、运行和标准制定等工作，建立政务信息效能考核评估机制。 -/
def norm_85f02f3fc469_5 : Norm := ⟨"省人民政府政务信息管理部门", "会同有关部门制定政务数据资源管理总体规划，统筹推进政务云平台、数据共享交换平台、政务数据开放平台等基础支撑体系的建设、运行和标准制定等工作，建立政务信息效能考核评估机制", .require⟩
theorem cases_85f02f3fc469_5 : Cases norm_85f02f3fc469_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民政府政务信息管理部门应当依托省级政务云平台、省数据共享交换平台，整合全省政务数据，形成人口、法人单位、公共信用、宏观经济、空间地理和电子证照六大基础信息资源库，并会同有关部门编制基础信息资源目录。 -/
def norm_85f02f3fc469_9 : Norm := ⟨"省人民政府政务信息管理部门", "依托省级政务云平台、省数据共享交换平台，整合全省政务数据，形成人口、法人单位、公共信用、宏观经济、空间地理和电子证照六大基础信息资源库，并会同有关部门编制基础信息资源目录", .require⟩
theorem cases_85f02f3fc469_9 : Cases norm_85f02f3fc469_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　政务服务实施机构应当保障政务数据质量，做好政务数据维护，确保数据准确及时。 -/
def norm_85f02f3fc469_11 : Norm := ⟨"政务服务实施机构", "保障政务数据质量，做好政务数据维护，确保数据准确及时", .require⟩
theorem cases_85f02f3fc469_11 : Cases norm_85f02f3fc469_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　政务服务实施机构应当按照政务数据开放目录，通过统一的政务数据开放平台，向社会免费开放经过脱敏和标准化处理、可机器读取的数据。 -/
def norm_85f02f3fc469_15 : Norm := ⟨"政务服务实施机构", "按照政务数据开放目录，通过统一的政务数据开放平台，向社会免费开放经过脱敏和标准化处理、可机器读取的数据", .require⟩
theorem cases_85f02f3fc469_15 : Cases norm_85f02f3fc469_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府确定的政务信息管理部门应当加强对政务数据采集、存储、传输、处理、开放、利用等环节全生命周期管理，确保政务数据的真实性、完整性、可用性。 -/
def norm_85f02f3fc469_20 : Norm := ⟨"县级以上人民政府确定的政务信息管理部门", "加强对政务数据采集、存储、传输、处理、开放、利用等环节全生命周期管理，确保政务数据的真实性、完整性、可用性", .require⟩
theorem cases_85f02f3fc469_20 : Cases norm_85f02f3fc469_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　政务信息管理部门和政务服务实施机构应当加强国家秘密、商业秘密和公民个人信息的保护，防止被非法获取或者泄露。 -/
def norm_85f02f3fc469_22 : Norm := ⟨"政务信息管理部门和政务服务实施机构", "加强国家秘密、商业秘密和公民个人信息的保护，防止被非法获取或者泄露", .require⟩
theorem cases_85f02f3fc469_22 : Cases norm_85f02f3fc469_22 .aligned .opposed := obligation _ _

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
-/
/- 原文节选　第三条　各级人民政府应当加强对残疾人工作的领导，将残疾人事业纳入国民经济和社会发展规划，制定本行政区域的残疾人事业发展规划和年度计划，研究解决残疾人工作的重大问题。 -/
def norm_1f7b732711b3_3 : Norm := ⟨"各级人民政府", "加强对残疾人工作的领导，将残疾人事业纳入国民经济和社会发展规划，制定本行政区域的残疾人事业发展规划和年度计划，研究解决残疾人工作的重大问题", .require⟩
theorem cases_1f7b732711b3_3 : Cases norm_1f7b732711b3_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府残疾人工作委员会成员单位应当做好职责范围内的残疾人工作。 -/
def norm_1f7b732711b3_5 : Norm := ⟨"县级以上人民政府残疾人工作委员会成员单位", "做好职责范围内的残疾人工作", .require⟩
theorem cases_1f7b732711b3_5 : Cases norm_1f7b732711b3_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上国家机关应当采取措施，依法保障残疾人通过各种途径和形式，参与管理国家事务、经济和文化事业以及社会事务。 -/
def norm_1f7b732711b3_7 : Norm := ⟨"县级以上国家机关", "采取措施，依法保障残疾人通过各种途径和形式，参与管理国家事务、经济和文化事业以及社会事务", .require⟩
theorem cases_1f7b732711b3_7 : Cases norm_1f7b732711b3_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府和有关部门应当对在社会主义建设中取得显著成绩的残疾人和发展残疾人事业、为残疾人服务、维护残疾人合法权益方面做出突出贡献的单位和个人，给予表彰、奖励。 -/
def norm_1f7b732711b3_9 : Norm := ⟨"各级人民政府和有关部门", "对在社会主义建设中取得显著成绩的残疾人和发展残疾人事业、为残疾人服务、维护残疾人合法权益方面做出突出贡献的单位和个人，给予表彰、奖励", .require⟩
theorem cases_1f7b732711b3_9 : Cases norm_1f7b732711b3_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当有计划地开展残疾人康复工作，宣传、普及康复知识，建立和完善残疾人康复服务体系，并按计划将残疾人康复经费纳入财政预算。 -/
def norm_1f7b732711b3_13 : Norm := ⟨"各级人民政府", "有计划地开展残疾人康复工作，宣传、普及康复知识，建立和完善残疾人康复服务体系，并按计划将残疾人康复经费纳入财政预算", .require⟩
theorem cases_1f7b732711b3_13 : Cases norm_1f7b732711b3_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府应当建立健全残疾人统计调查制度，开展残疾人状况的统计调查和分析研究，建立残疾报告制度，加强信息收集和动态监测。 -/
def norm_1f7b732711b3_14 : Norm := ⟨"各级人民政府", "建立健全残疾人统计调查制度，开展残疾人状况的统计调查和分析研究，建立残疾报告制度，加强信息收集和动态监测", .require⟩
theorem cases_1f7b732711b3_14 : Cases norm_1f7b732711b3_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级人民政府应当组织实施重点康复项目，对贫困残疾人康复训练、辅助器具适配等基本康复需求给予补贴，帮助残疾人恢复或者补偿功能，增强其生活、生产能力。 -/
def norm_1f7b732711b3_15 : Norm := ⟨"各级人民政府", "组织实施重点康复项目，对贫困残疾人康复训练、辅助器具适配等基本康复需求给予补贴，帮助残疾人恢复或者补偿功能，增强其生活、生产能力", .require⟩
theorem cases_1f7b732711b3_15 : Cases norm_1f7b732711b3_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府和有关部门应当有计划地建立残疾人康复机构，在医疗机构设立康复医学科室，在社区卫生服务中心、乡镇卫生院设立康复室，特殊教育学校（班）、社会福利机构以及其他残疾人集中的机构设置康复训练场所，为残疾人提供康复服务。 -/
def norm_1f7b732711b3_16 : Norm := ⟨"各级人民政府和有关部门", "有计划地建立残疾人康复机构，在医疗机构设立康复医学科室，在社区卫生服务中心、乡镇卫生院设立康复室，特殊教育学校（班）、社会福利机构以及其他残疾人集中的机构设置康复训练场所，为残疾人提供康复服务", .require⟩
theorem cases_1f7b732711b3_16 : Cases norm_1f7b732711b3_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当将残疾人教育纳入教育事业发展总体规划，并根据需要设立专项补助款用于发展残疾人教育，保障残疾人享有平等接受教育的权利。 -/
def norm_1f7b732711b3_17 : Norm := ⟨"各级人民政府", "将残疾人教育纳入教育事业发展总体规划，并根据需要设立专项补助款用于发展残疾人教育，保障残疾人享有平等接受教育的权利", .require⟩
theorem cases_1f7b732711b3_17 : Cases norm_1f7b732711b3_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当建立残疾儿童、少年教育救助制度，对接受义务教育的残疾学生和贫困残疾人家庭的学生提供免费教科书，并给予寄宿生活费等费用补助;对接受义务教育以外其他教育的残疾学生和贫困残疾人家庭的学生，按照国家有关规定采取助学金等多种方式给予资助、减免费用。 -/
def norm_1f7b732711b3_18 : Norm := ⟨"各级人民政府", "建立残疾儿童、少年教育救助制度，对接受义务教育的残疾学生和贫困残疾人家庭的学生提供免费教科书，并给予寄宿生活费等费用补助;对接受义务教育以外其他教育的残疾学生和贫困残疾人家庭的学生，按照国家有关规定采取助学金等多种方式给予资助、减免费用", .require⟩
theorem cases_1f7b732711b3_18 : Cases norm_1f7b732711b3_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当将残疾人职业教育纳入职业教育发展总体规划，设立残疾人职业教育培训机构或者在普通职业教育机构设置教育点，对残疾人进行技能培训，提高其就业和创业能力。 -/
def norm_1f7b732711b3_21 : Norm := ⟨"县级以上人民政府", "将残疾人职业教育纳入职业教育发展总体规划，设立残疾人职业教育培训机构或者在普通职业教育机构设置教育点，对残疾人进行技能培训，提高其就业和创业能力", .require⟩
theorem cases_1f7b732711b3_21 : Cases norm_1f7b732711b3_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当对残疾人劳动就业进行统筹规划，建立残疾人就业服务体系，拓宽残疾人就业渠道，发布残疾人就业信息，保障残疾人的劳动权利。 -/
def norm_1f7b732711b3_23 : Norm := ⟨"各级人民政府", "对残疾人劳动就业进行统筹规划，建立残疾人就业服务体系，拓宽残疾人就业渠道，发布残疾人就业信息，保障残疾人的劳动权利", .require⟩
theorem cases_1f7b732711b3_23 : Cases norm_1f7b732711b3_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当增加和设置适合残疾人就业的公益性岗位，为乡级残联、村（社区）残协选聘残疾人专职委员，安排条件适宜的残疾人从事农村、社区公共管理和保洁、护林、护路、文化站管理等工作。 -/
def norm_1f7b732711b3_26 : Norm := ⟨"县级以上人民政府", "增加和设置适合残疾人就业的公益性岗位，为乡级残联、村（社区）残协选聘残疾人专职委员，安排条件适宜的残疾人从事农村、社区公共管理和保洁、护林、护路、文化站管理等工作", .require⟩
theorem cases_1f7b732711b3_26 : Cases norm_1f7b732711b3_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当鼓励、扶持兴办残疾人福利企业、盲人按摩机构和其他集中安置残疾人就业的福利性单位，并依照有关规定减免税、费。 -/
def norm_1f7b732711b3_27 : Norm := ⟨"各级人民政府", "鼓励、扶持兴办残疾人福利企业、盲人按摩机构和其他集中安置残疾人就业的福利性单位，并依照有关规定减免税、费", .require⟩
theorem cases_1f7b732711b3_27 : Cases norm_1f7b732711b3_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府应当加大对残疾人文化体育事业的经费投入，拓展残疾人文化体育活动场所，组织开展残疾人文化体育活动，不断满足残疾人精神文化需求。 -/
def norm_1f7b732711b3_29 : Norm := ⟨"各级人民政府", "加大对残疾人文化体育事业的经费投入，拓展残疾人文化体育活动场所，组织开展残疾人文化体育活动，不断满足残疾人精神文化需求", .require⟩
theorem cases_1f7b732711b3_29 : Cases norm_1f7b732711b3_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　各级人民政府应当将残疾人白内障复明手术、精神病入院治疗、残疾儿童医疗康复等项目纳入城镇职工基本医疗保险、城镇居民基本医疗保险和新型农村合作医疗范围;对基本医疗卫生制度尚不能解决的贫困残疾人的基本医疗、康复服务、必要的辅助器具的配置和更换，按照国家和省的有关规定给予救助。 -/
def norm_1f7b732711b3_35 : Norm := ⟨"各级人民政府", "将残疾人白内障复明手术、精神病入院治疗、残疾儿童医疗康复等项目纳入城镇职工基本医疗保险、城镇居民基本医疗保险和新型农村合作医疗范围;对基本医疗卫生制度尚不能解决的贫困残疾人的基本医疗、康复服务、必要的辅助器具的配置和更换，按照国家和省的有关规定给予救助", .require⟩
theorem cases_1f7b732711b3_35 : Cases norm_1f7b732711b3_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　各级人民政府应当对无劳动能力、无扶养人或者扶养人不具有扶养能力、无生活来源的残疾人按照规定予以供养。 -/
def norm_1f7b732711b3_37 : Norm := ⟨"各级人民政府", "对无劳动能力、无扶养人或者扶养人不具有扶养能力、无生活来源的残疾人按照规定予以供养", .require⟩
theorem cases_1f7b732711b3_37 : Cases norm_1f7b732711b3_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府应当将残疾人综合服务设施建设纳入城乡公益性建设项目，并在立项、规划、资金、土地征收、城市基础设施配套费和税费减免等方面，按照规定给予支持。 -/
def norm_1f7b732711b3_38 : Norm := ⟨"县级以上人民政府", "将残疾人综合服务设施建设纳入城乡公益性建设项目，并在立项、规划、资金、土地征收、城市基础设施配套费和税费减免等方面，按照规定给予支持", .require⟩
theorem cases_1f7b732711b3_38 : Cases norm_1f7b732711b3_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　医疗机构应当对凭残疾人证挂号、缴费、化验、取药、住院等的残疾人予以优先，并按照相关规定减免有关费用。 -/
def norm_1f7b732711b3_40 : Norm := ⟨"医疗机构", "对凭残疾人证挂号、缴费、化验、取药、住院等的残疾人予以优先，并按照相关规定减免有关费用", .require⟩
theorem cases_1f7b732711b3_40 : Cases norm_1f7b732711b3_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　各级人民政府应当统筹规划无障碍环境建设，加强无障碍设施的日常维护和管理。 -/
def norm_1f7b732711b3_43 : Norm := ⟨"各级人民政府", "统筹规划无障碍环境建设，加强无障碍设施的日常维护和管理", .require⟩
theorem cases_1f7b732711b3_43 : Cases norm_1f7b732711b3_43 .aligned .opposed := obligation _ _

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
-/
/- 原文节选　第六条　企业事业单位和其他生产经营者应当采取有效措施，防止、减少环境污染和生态破坏，节约集约利用资源，控制温室气体排放，履行绿色低碳发展义务，对所造成的损害依法承担责任。 -/
def norm_56943767deaf_6 : Norm := ⟨"企业事业单位和其他生产经营者", "采取有效措施，防止、减少环境污染和生态破坏，节约集约利用资源，控制温室气体排放，履行绿色低碳发展义务，对所造成的损害依法承担责任", .require⟩
theorem cases_56943767deaf_6 : Cases norm_56943767deaf_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当鼓励、引导社会资本参与环境治理、生态保护与修复，逐步建立政府、企业、其他社会组织和个人共同参与的多元化生态环境保护投融资机制。 -/
def norm_56943767deaf_7 : Norm := ⟨"县级以上人民政府", "鼓励、引导社会资本参与环境治理、生态保护与修复，逐步建立政府、企业、其他社会组织和个人共同参与的多元化生态环境保护投融资机制", .require⟩
theorem cases_56943767deaf_7 : Cases norm_56943767deaf_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当加强生态环境保护宣传工作，按照国家和本省有关规定，利用全国生态日、世界环境日等重要时间节点，加强生态环境保护宣传教育活动。 -/
def norm_56943767deaf_8 : Norm := ⟨"各级人民政府", "加强生态环境保护宣传工作，按照国家和本省有关规定，利用全国生态日、世界环境日等重要时间节点，加强生态环境保护宣传教育活动", .require⟩
theorem cases_56943767deaf_8 : Cases norm_56943767deaf_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省人民政府生态环境主管部门应当会同有关部门，根据不同区域功能、经济社会发展需要和环境质量标准，编制本省环境功能区划，报省人民政府批准后公布实施。 -/
def norm_56943767deaf_13 : Norm := ⟨"省人民政府生态环境主管部门", "会同有关部门，根据不同区域功能、经济社会发展需要和环境质量标准，编制本省环境功能区划，报省人民政府批准后公布实施", .require⟩
theorem cases_56943767deaf_13 : Cases norm_56943767deaf_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省人民政府应当根据生态环境保护需要，依法制定地方环境质量标准、污染物排放标准和生态环境风险管控标准并适时修订，报国务院生态环境主管部门备案。 -/
def norm_56943767deaf_15 : Norm := ⟨"省人民政府", "根据生态环境保护需要，依法制定地方环境质量标准、污染物排放标准和生态环境风险管控标准并适时修订，报国务院生态环境主管部门备案", .require⟩
theorem cases_56943767deaf_15 : Cases norm_56943767deaf_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　省人民政府应当将国务院下达的环境质量目标和污染物排放总量控制指标分解落实到设区的市。 -/
def norm_56943767deaf_16 : Norm := ⟨"省人民政府", "将国务院下达的环境质量目标和污染物排放总量控制指标分解落实到设区的市", .require⟩
theorem cases_56943767deaf_16 : Cases norm_56943767deaf_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　省人民政府能源主管部门应当按照有关规定，在大气污染防治重点区域实施煤炭消费总量控制，落实国家确定的煤炭消费总量控制目标。 -/
def norm_56943767deaf_19 : Norm := ⟨"省人民政府能源主管部门", "按照有关规定，在大气污染防治重点区域实施煤炭消费总量控制，落实国家确定的煤炭消费总量控制目标", .require⟩
theorem cases_56943767deaf_19 : Cases norm_56943767deaf_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上生态环境主管部门和其他有关部门应当将企业事业单位和其他生产经营者的生态环境违法信息记入信用记录，纳入省信用信息共享平台。 -/
def norm_56943767deaf_21 : Norm := ⟨"县级以上生态环境主管部门和其他有关部门", "将企业事业单位和其他生产经营者的生态环境违法信息记入信用记录，纳入省信用信息共享平台", .require⟩
theorem cases_56943767deaf_21 : Cases norm_56943767deaf_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上生态环境主管部门应当定期公布本行政区域生态环境质量状况信息。 -/
def norm_56943767deaf_23 : Norm := ⟨"县级以上生态环境主管部门", "定期公布本行政区域生态环境质量状况信息", .require⟩
theorem cases_56943767deaf_23 : Cases norm_56943767deaf_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当建立健全突发环境事件预防、监测、预警、响应、处置等全过程管理机制和环境应急物资储备保障制度，制定突发环境事件应急预案。 -/
def norm_56943767deaf_24 : Norm := ⟨"县级以上人民政府", "建立健全突发环境事件预防、监测、预警、响应、处置等全过程管理机制和环境应急物资储备保障制度，制定突发环境事件应急预案", .require⟩
theorem cases_56943767deaf_24 : Cases norm_56943767deaf_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府应当每年向上一级人民政府报告生态环境保护工作目标、任务的完成情况。 -/
def norm_56943767deaf_29 : Norm := ⟨"各级人民政府", "每年向上一级人民政府报告生态环境保护工作目标、任务的完成情况", .require⟩
theorem cases_56943767deaf_29 : Cases norm_56943767deaf_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当安排资金，加强农村清洁取暖改造、农村饮用水水源地保护、生活污水治理、生活垃圾收集转运处置和其他废弃物处理、农业面源污染防治、畜禽养殖和屠宰污染防治、土壤污染防治和农村工矿污染治理，推动农村环境综合整治。 -/
def norm_56943767deaf_35 : Norm := ⟨"县级以上人民政府", "安排资金，加强农村清洁取暖改造、农村饮用水水源地保护、生活污水治理、生活垃圾收集转运处置和其他废弃物处理、农业面源污染防治、畜禽养殖和屠宰污染防治、土壤污染防治和农村工矿污染治理，推动农村环境综合整治", .require⟩
theorem cases_56943767deaf_35 : Cases norm_56943767deaf_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府应当加强重污染天气应急响应，依据重污染天气预警等级及时启动应急预案，根据需要采取差异化分级管控等措施。 -/
def norm_56943767deaf_38 : Norm := ⟨"县级以上人民政府", "加强重污染天气应急响应，依据重污染天气预警等级及时启动应急预案，根据需要采取差异化分级管控等措施", .require⟩
theorem cases_56943767deaf_38 : Cases norm_56943767deaf_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　施工单位应当制定施工扬尘污染防治实施方案，实行施工工地封闭管理，采用硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、清洗地面和车辆等有效防尘降尘措施。 -/
def norm_56943767deaf_40 : Norm := ⟨"施工单位", "制定施工扬尘污染防治实施方案，实行施工工地封闭管理，采用硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、清洗地面和车辆等有效防尘降尘措施", .require⟩
theorem cases_56943767deaf_40 : Cases norm_56943767deaf_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府应当采取措施，组织排查、治理本行政区域黑臭水体，向社会公布黑臭水体名称、治理责任人及达标期限。 -/
def norm_56943767deaf_42 : Norm := ⟨"县级以上人民政府", "采取措施，组织排查、治理本行政区域黑臭水体，向社会公布黑臭水体名称、治理责任人及达标期限", .require⟩
theorem cases_56943767deaf_42 : Cases norm_56943767deaf_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府应当开展入河排污口排查、溯源和整治，推动入河排污口规范化建设，确保达标排放。 -/
def norm_56943767deaf_43 : Norm := ⟨"县级以上人民政府", "开展入河排污口排查、溯源和整治，推动入河排污口规范化建设，确保达标排放", .require⟩
theorem cases_56943767deaf_43 : Cases norm_56943767deaf_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　省人民政府生态环境主管部门应当会同有关部门加强煤炭开采、非常规天然气开发等行业水污染防治的监督管理，建立健全相关行业排水管理规范和技术标准体系，推广先进适用的废水处理、回用和处置工艺技术。 -/
def norm_56943767deaf_45 : Norm := ⟨"省人民政府生态环境主管部门", "会同有关部门加强煤炭开采、非常规天然气开发等行业水污染防治的监督管理，建立健全相关行业排水管理规范和技术标准体系，推广先进适用的废水处理、回用和处置工艺技术", .require⟩
theorem cases_56943767deaf_45 : Cases norm_56943767deaf_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府应当落实农用地分类管理制度，加强建设用地准入管理，管控农用地和建设用地污染风险。 -/
def norm_56943767deaf_47 : Norm := ⟨"县级以上人民政府", "落实农用地分类管理制度，加强建设用地准入管理，管控农用地和建设用地污染风险", .require⟩
theorem cases_56943767deaf_47 : Cases norm_56943767deaf_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　省人民政府应当组织有关部门制定大宗工业固体废物源头减量、综合利用和消纳处置的相关政策，提高大宗工业固体废物利用和处置的管理水平。 -/
def norm_56943767deaf_48 : Norm := ⟨"省人民政府", "组织有关部门制定大宗工业固体废物源头减量、综合利用和消纳处置的相关政策，提高大宗工业固体废物利用和处置的管理水平", .require⟩
theorem cases_56943767deaf_48 : Cases norm_56943767deaf_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上人民政府应当统筹安排建设城乡生活垃圾收集、运输、处理设施，提高生活垃圾的综合利用和无害化处置水平，促进生活垃圾收集、处理的产业化发展，建立完善生活垃圾污染环境防治的社会服务体系。 -/
def norm_56943767deaf_49 : Norm := ⟨"县级以上人民政府", "统筹安排建设城乡生活垃圾收集、运输、处理设施，提高生活垃圾的综合利用和无害化处置水平，促进生活垃圾收集、处理的产业化发展，建立完善生活垃圾污染环境防治的社会服务体系", .require⟩
theorem cases_56943767deaf_49 : Cases norm_56943767deaf_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　排放噪声的单位和个人应当按照法律、法规和国家有关规定，采取有效措施使其排放的噪声符合规定的标准，防止、减轻噪声污染。 -/
def norm_56943767deaf_50 : Norm := ⟨"排放噪声的单位和个人", "按照法律、法规和国家有关规定，采取有效措施使其排放的噪声符合规定的标准，防止、减轻噪声污染", .require⟩
theorem cases_56943767deaf_50 : Cases norm_56943767deaf_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县级以上人民政府应当建立新污染物治理协调机制，统筹推进新污染物治理工作。 -/
def norm_56943767deaf_53 : Norm := ⟨"县级以上人民政府", "建立新污染物治理协调机制，统筹推进新污染物治理工作", .require⟩
theorem cases_56943767deaf_53 : Cases norm_56943767deaf_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　排污单位应当按照排污许可证规定和有关标准规范开展自行监测，如实公开自行监测数据，保存原始监测记录和管理台账，并对自行监测数据的真实性、准确性负责。 -/
def norm_56943767deaf_54 : Norm := ⟨"排污单位", "按照排污许可证规定和有关标准规范开展自行监测，如实公开自行监测数据，保存原始监测记录和管理台账，并对自行监测数据的真实性、准确性负责", .require⟩
theorem cases_56943767deaf_54 : Cases norm_56943767deaf_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　县级以上人民政府应当加强生态保护和修复的统筹协调，组织发展改革、财政、自然资源、生态环境、住房和城乡建设、水行政、农业农村、林业和草原等主管部门协同推进生态保护和修复工作。 -/
def norm_56943767deaf_56 : Norm := ⟨"县级以上人民政府", "加强生态保护和修复的统筹协调，组织发展改革、财政、自然资源、生态环境、住房和城乡建设、水行政、农业农村、林业和草原等主管部门协同推进生态保护和修复工作", .require⟩
theorem cases_56943767deaf_56 : Cases norm_56943767deaf_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　省人民政府水行政主管部门应当会同有关部门制定重点河湖生态系统保护规划或者方案，加强水源涵养区、河湖水域及其缓冲带等重要水生态空间管理。 -/
def norm_56943767deaf_58 : Norm := ⟨"省人民政府水行政主管部门", "会同有关部门制定重点河湖生态系统保护规划或者方案，加强水源涵养区、河湖水域及其缓冲带等重要水生态空间管理", .require⟩
theorem cases_56943767deaf_58 : Cases norm_56943767deaf_58 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　县级以上人民政府及其有关部门应当加强生物多样性保护工作，开展生物多样性本底调查，加大生态系统多样性、物种多样性和遗传多样性保护力度，加强濒危野生动植物保护，强化生物安全管理，防范和应对外来物种入侵。 -/
def norm_56943767deaf_59 : Norm := ⟨"县级以上人民政府及其有关部门", "加强生物多样性保护工作，开展生物多样性本底调查，加大生态系统多样性、物种多样性和遗传多样性保护力度，加强濒危野生动植物保护，强化生物安全管理，防范和应对外来物种入侵", .require⟩
theorem cases_56943767deaf_59 : Cases norm_56943767deaf_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　各级人民政府应当严格保护森林资源，加大植树造林力度，提高林木成活率，优化森林结构，推进防护林体系建设，增强森林生态功能。 -/
def norm_56943767deaf_60 : Norm := ⟨"各级人民政府", "严格保护森林资源，加大植树造林力度，提高林木成活率，优化森林结构，推进防护林体系建设，增强森林生态功能", .require⟩
theorem cases_56943767deaf_60 : Cases norm_56943767deaf_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　县级以上人民政府应当加强湿地保护和修复，因地制宜采取水体治理、土地整治、植被恢复、动物保护等措施，增强湿地生态功能。 -/
def norm_56943767deaf_61 : Norm := ⟨"县级以上人民政府", "加强湿地保护和修复，因地制宜采取水体治理、土地整治、植被恢复、动物保护等措施，增强湿地生态功能", .require⟩
theorem cases_56943767deaf_61 : Cases norm_56943767deaf_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　县级以上人民政府应当加强对矿区生态修复工作的统筹和监督，保障矿区生态修复与污染防治、水土保持、植被恢复等协同实施。 -/
def norm_56943767deaf_62 : Norm := ⟨"县级以上人民政府", "加强对矿区生态修复工作的统筹和监督，保障矿区生态修复与污染防治、水土保持、植被恢复等协同实施", .require⟩
theorem cases_56943767deaf_62 : Cases norm_56943767deaf_62 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　县级以上人民政府及其有关部门应当统筹推动煤炭、火力发电、化工、钢铁、有色金属、建材等传统产业绿色低碳转型，构建区域绿色低碳循环产业体系。 -/
def norm_56943767deaf_65 : Norm := ⟨"县级以上人民政府及其有关部门", "统筹推动煤炭、火力发电、化工、钢铁、有色金属、建材等传统产业绿色低碳转型，构建区域绿色低碳循环产业体系", .require⟩
theorem cases_56943767deaf_65 : Cases norm_56943767deaf_65 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　县级以上人民政府及其有关部门应当建立资源节约集约利用制度体系和绿色消费激励机制，采取措施推动各类资源节约集约循环利用，减少污染物和温室气体的产生、排放。 -/
def norm_56943767deaf_66 : Norm := ⟨"县级以上人民政府及其有关部门", "建立资源节约集约利用制度体系和绿色消费激励机制，采取措施推动各类资源节约集约循环利用，减少污染物和温室气体的产生、排放", .require⟩
theorem cases_56943767deaf_66 : Cases norm_56943767deaf_66 .aligned .opposed := obligation _ _

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
-/
/- 原文节选　第五条　私营企业应当尊重工会的合法权益，支持工会开展工作。 -/
def norm_8ebf19f43179_5 : Norm := ⟨"私营企业", "尊重工会的合法权益，支持工会开展工作", .require⟩
theorem cases_8ebf19f43179_5 : Cases norm_8ebf19f43179_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　私营企业应当支持职工从开业之日起依法建立工会。 -/
def norm_8ebf19f43179_7 : Norm := ⟨"私营企业", "支持职工从开业之日起依法建立工会", .require⟩
theorem cases_8ebf19f43179_7 : Cases norm_8ebf19f43179_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　私营企业应当执行劳动法律、法规，私营企业工会对企业执行劳动法律、法规的情况进行监督。 -/
def norm_8ebf19f43179_16 : Norm := ⟨"私营企业", "执行劳动法律、法规，私营企业工会对企业执行劳动法律、法规的情况进行监督", .require⟩
theorem cases_8ebf19f43179_16 : Cases norm_8ebf19f43179_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　私营企业应当为工会提供必要的办公用房和设施。 -/
def norm_8ebf19f43179_27 : Norm := ⟨"私营企业", "为工会提供必要的办公用房和设施", .require⟩
theorem cases_8ebf19f43179_27 : Cases norm_8ebf19f43179_27 .aligned .opposed := obligation _ _

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
-/
/- 原文节选　第四条　县级以上人民政府应当加强对科技创新促进工作的领导，制定科技创新规划和政策，加大科技创新投入，加强科技管理队伍建设，完善创新驱动考核评价体系和表彰奖励制度。 -/
def norm_e0be0ffad8fe_4 : Norm := ⟨"县级以上人民政府", "加强对科技创新促进工作的领导，制定科技创新规划和政策，加大科技创新投入，加强科技管理队伍建设，完善创新驱动考核评价体系和表彰奖励制度", .require⟩
theorem cases_e0be0ffad8fe_4 : Cases norm_e0be0ffad8fe_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当加强科技创新人才队伍建设，制定和完善科技创新人才的培养、引进政策和以增加知识价值为导向的分配政策，为科技创新人才在企业设立、项目申报、科研条件保障、岗位聘用、职称晋升以及出入境、户口或者居住证办理、住房、配偶安置、子女入学等方面提供优惠或者便利条件。 -/
def norm_e0be0ffad8fe_6 : Norm := ⟨"县级以上人民政府", "加强科技创新人才队伍建设，制定和完善科技创新人才的培养、引进政策和以增加知识价值为导向的分配政策，为科技创新人才在企业设立、项目申报、科研条件保障、岗位聘用、职称晋升以及出入境、户口或者居住证办理、住房、配偶安置、子女入学等方面提供优惠或者便利条件", .require⟩
theorem cases_e0be0ffad8fe_6 : Cases norm_e0be0ffad8fe_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省人民政府应当建立科技创新人才分类评价机制。 -/
def norm_e0be0ffad8fe_7 : Norm := ⟨"省人民政府", "建立科技创新人才分类评价机制", .require⟩
theorem cases_e0be0ffad8fe_7 : Cases norm_e0be0ffad8fe_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府科学技术行政主管部门应当建立和完善科技资源共享平台，向社会提供科技资源共享服务。 -/
def norm_e0be0ffad8fe_13 : Norm := ⟨"县级以上人民政府科学技术行政主管部门", "建立和完善科技资源共享平台，向社会提供科技资源共享服务", .require⟩
theorem cases_e0be0ffad8fe_13 : Cases norm_e0be0ffad8fe_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当将科技资金纳入本级财政预算，并建立稳定的投入增长机制。 -/
def norm_e0be0ffad8fe_29 : Norm := ⟨"县级以上人民政府", "将科技资金纳入本级财政预算，并建立稳定的投入增长机制", .require⟩
theorem cases_e0be0ffad8fe_29 : Cases norm_e0be0ffad8fe_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　国有企业应当按照有关规定安排一定比例的资金用于研究开发。 -/
def norm_e0be0ffad8fe_30 : Norm := ⟨"国有企业", "按照有关规定安排一定比例的资金用于研究开发", .require⟩
theorem cases_e0be0ffad8fe_30 : Cases norm_e0be0ffad8fe_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当鼓励和引导企业、高等学校、研究开发机构以及其他组织，通过共建新型研发机构、协同创新中心和产业技术创新战略联盟等方式，开展产学研合作。 -/
def norm_e0be0ffad8fe_31 : Norm := ⟨"县级以上人民政府", "鼓励和引导企业、高等学校、研究开发机构以及其他组织，通过共建新型研发机构、协同创新中心和产业技术创新战略联盟等方式，开展产学研合作", .require⟩
theorem cases_e0be0ffad8fe_31 : Cases norm_e0be0ffad8fe_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当保障企业按照规定享受研发费用加计扣除、高新技术企业所得税优惠、技术开发和转让等税收优惠政策。 -/
def norm_e0be0ffad8fe_33 : Norm := ⟨"县级以上人民政府", "保障企业按照规定享受研发费用加计扣除、高新技术企业所得税优惠、技术开发和转让等税收优惠政策", .require⟩
theorem cases_e0be0ffad8fe_33 : Cases norm_e0be0ffad8fe_33 .aligned .opposed := obligation _ _

end LocalLaw.Duty
