import Std

/- 《咸阳市促进中医药发展若干规定》
咸阳市人民代表大会常务委员会 · 索引公布日 2025-03-27，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa29b4a52d12
-/

namespace LocalLaw.«陕西省».«咸阳市».«咸阳市促进中医药发展若干规定»

/- 原文
第一条　为了促进中医药传承创新发展，建设中医药强市，保护人民健康，根据《中华人民共和国中医药法》《陕西省中医药条例》等法律法规，结合本市实际，制定本规定。
-/

/- 立法目的。用独立标志表示促进传承创新发展、建设中医药强市和保护人民健康三个目标。 -/
def states_all_purposes (inheritanceAndInnovation strongCity publicHealth : Bool) : Bool :=
  inheritanceAndInnovation && strongCity && publicHealth

theorem states_all_purposes_requires_publicHealth (inheritanceAndInnovation strongCity : Bool) :
    states_all_purposes inheritanceAndInnovation strongCity false = false := by
  simp [states_all_purposes]

example : states_all_purposes true true true = true := by decide
example : states_all_purposes true true false = false := by decide

/- 原文
第五条　支持在咸省属中医药大学创建国家双一流大学，发挥在咸省属中医药大学及其附属医院、中医药博物馆优势，建设中医药产业园、中医药科技园、中医药文化产业园，支持符合条件的县（市、区）建设健康产业园等中医药产业集群。
聚焦中药材种植养殖加工、中药制造、中医医疗、中医药科研和人才培养，推进政校企院联动，打造一批有影响力的名企、名药、名院、名科、名医及文化宣传教育基地，构建咸阳中医药特色品牌。
-/

/- 县级产业园建设支持。用县级辖区和符合条件标志识别条文明确列举的支持对象。 -/
def is_county_park_support_target (countyLevel qualified : Bool) : Bool :=
  countyLevel && qualified

theorem is_county_park_support_target_requires_qualified (countyLevel : Bool) :
    is_county_park_support_target countyLevel false = false := by
  simp [is_county_park_support_target]

example : is_county_park_support_target true true = true := by decide
example : is_county_park_support_target true false = false := by decide

/- 原文
第六条　卫生健康主管部门应当会同发展改革、财政等部门采取下列措施，完善中医药服务体系，加强中医药服务能力建设：
（一）支持县（市、区）中医医院改善办院条件，培育中医优势专科，提升急诊急救能力，加强老年病科、康复科、治未病科等科室建设，推动县级中医医院逐步达到二级甲等以上水平；
（二）支持政府举办的综合医院、专科医院、妇幼保健机构和有条件的专科医院建立中西医协同发展机制和多学科诊疗体系，设置中医床位和中药房，加强其他临床科室中医药服务能力建设；
（三）支持镇卫生院和社区卫生服务中心申报建设示范中医馆；
（四）支持有条件的村卫生室、社区卫生服务站申报建设中医阁（堂）；
（五）支持民营特色医疗机构建设中医学术流派传承工作室，加入中医药学会等组织，开展交流合作；
（六）法律、法规规定的其他措施。
-/

/- 中医阁申报建设支持。条文第四项将有条件的村卫生室和社区卫生服务站列为支持对象。这里由输入标识机构属于这两类之一。 -/
def is_declaration_support_target (listedPrimaryCareSite qualified : Bool) : Bool :=
  listedPrimaryCareSite && qualified

theorem is_declaration_support_target_requires_qualified (listedPrimaryCareSite : Bool) :
    is_declaration_support_target listedPrimaryCareSite false = false := by
  simp [is_declaration_support_target]

example : is_declaration_support_target true true = true := by decide
example : is_declaration_support_target true false = false := by decide

/- 原文
第十一条　农业农村主管部门应当会同林业、自然资源、科学技术、财政、发展改革、市场监督管理等部门采取下列措施，促进中药材种植养殖发展：
（一）科学利用符合规定的林地、荒山、荒坡、园地、草地等土质资源发展中药材生态种植，探索粮药、果药、林药、药药间作套种模式，结合当地水土、气候和市场需求，扩大中药材种植面积；
（二）培育丹参、连翘、荆芥、金银花、柴胡等优势种植品种，支持申请国家农产品地理标志、申报国家地理标志保护产品，注册地理标志商标，打造咸阳特色秦药品牌；
（三）支持建设中药材良种繁育基地、种植养殖基地和初加工基地，加强基地基础设施建设，推广采用绿色、有机农产品标准进行种植养殖，推进中药材种植养殖和加工标准化、规模化、集约化；
（四）支持成立中药材种植养殖行业协会，指导科学种植养殖，适时采收，如法加工，合理储运；
（五）支持与大专院校和科研院所开展技术合作，培养中药材标准化种植养殖能手、产地初加工实用技术骨干，培育农业科技特派员；
（六）法律、法规规定的其他措施。
-/

/- 特色秦药品牌的地理标志支持。本条只表示对优势种植品种申请地理标志保护产品的支持事项。 -/
def is_gi_application_support_item (advantageousVariety seeksProtectedProduct : Bool) : Bool :=
  advantageousVariety && seeksProtectedProduct

theorem is_gi_application_support_item_requires_seeksProtectedProduct (advantageousVariety : Bool) :
    is_gi_application_support_item advantageousVariety false = false := by
  simp [is_gi_application_support_item]

example : is_gi_application_support_item true true = true := by decide
example : is_gi_application_support_item true false = false := by decide

/- 原文
第十二条　市、县（市、区）人民政府及其有关部门应当采取下列措施，促进中医药产业发展：
（一）支持中药企业采用协议委托、定向采购或者牵头组建中药材种植养殖专业合作社等方式，开展定制化生产、订单化销售，向中药材产地延伸产业链；
（二）鼓励高等院校、科研机构、医疗机构、中药生产企业运用现代科学技术和传统中药研究方法，开展中药材、中药饮片、中成药的研究开发和临床应用，支持中药生产企业生产中药配方颗粒，支持运用传统工艺炮制中药饮片；
（三）支持中医药企业自主研发或者基于中医经典名方、名老中医经验方、医疗机构中药制剂等研发中药新药，运用新技术、新工艺、新剂型改良已上市中药品种，开展中医医疗器械和中药制药设备研发；
（四）鼓励以中药材为原材料的药膳、食品、化妆品、保健品、中兽药等新产品的研究开发和市场推广，延伸中医药产业链；
（五）加强中药资源循环利用研究，对医疗机构、中药工业等产生的非药用部位、废弃物、副产物等实现高值化利用，推进中药产业绿色发展；
（六）鼓励挖掘中医药文化旅游资源，开发旬邑、永寿、彬州等县（市、区）的中药材观赏、康养保健、科普研学等项目，推动中医药旅游与乡村旅游、研学旅游融合发展；
（七）法律、法规规定的其他措施。
-/

/- 文化旅游资源开发。用康养、观赏、研学等项目是否属于第六项所述文化旅游项目，以及是否以中医药文化旅游资源为基础两个标志识别该项。 -/
def is_cultural_tourism_item (usesCulturalResources listedTourismProject : Bool) : Bool :=
  usesCulturalResources && listedTourismProject

theorem is_cultural_tourism_item_requires_listedTourismProject (usesCulturalResources : Bool) :
    is_cultural_tourism_item usesCulturalResources false = false := by
  simp [is_cultural_tourism_item]

example : is_cultural_tourism_item true true = true := by decide
example : is_cultural_tourism_item true false = false := by decide

/- 原文
第十三条　科学技术、工业和信息化、财政等主管部门应当加快中药科技型企业培育，对新建成的科研平台按照有关规定给予奖励。
对新认定的省级“工业精品”以及通过国家级两化融合贯标认证并获得证书和通过国家级数据能力成熟度评估贯标三级、二级认证并获得证书等的中药企业按照有关规定给予奖励。
对新认定的国家级和省级技术创新示范企业、质量标杆企业、工业品牌培育试点示范企业、服务型制造试点示范企业、工业设计中心和省级专精特新中小企业、民营经济转型升级示范企业等中药企业按照有关规定给予奖励。
-/

/- 认证相关奖励类型。第二款列举取得国家级两化融合贯标认证证书的中药企业，实际奖励依照有关规定。 -/
def is_integration_certification_reward_type (medicineEnterprise hasNationalIntegrationCertificate : Bool) : Bool :=
  medicineEnterprise && hasNationalIntegrationCertificate

theorem is_integration_certification_reward_type_requires_hasNationalIntegrationCertificate (medicineEnterprise : Bool) :
    is_integration_certification_reward_type medicineEnterprise false = false := by
  simp [is_integration_certification_reward_type]

example : is_integration_certification_reward_type true true = true := by decide
example : is_integration_certification_reward_type true false = false := by decide

/- 原文
第十五条　科学技术主管部门应当支持高校科研院所产学研合作，建设中医药实验室、中药创新共性技术研发平台、中医药医工交叉研究院、现代中医药概念验证中心及中试基地、“一带一路”中医药科研合作平台和国际交流项目，支持中药资源产业化协同创新中心与中医药企业开展协同创新，推动校院企合作创新，提升中医药产业发展水平。
科学技术、卫生健康等主管部门应当支持高等院校、科研机构、医疗机构、企业等围绕基础研究、临床研究、中医康养等方面加强中医药科研工作，推动中医药科技成果转化。
-/

/- 产学研合作支持。以高校科研院所产学研合作及项目属于本条所列建设方向作为该类科研建设支持的标志。 -/
def is_research_cooperation_item (universityInstituteCollaboration listedProject : Bool) : Bool :=
  universityInstituteCollaboration && listedProject

theorem is_research_cooperation_item_requires_listedProject (universityInstituteCollaboration : Bool) :
    is_research_cooperation_item universityInstituteCollaboration false = false := by
  simp [is_research_cooperation_item]

example : is_research_cooperation_item true true = true := by decide
example : is_research_cooperation_item true false = false := by decide

/- 原文
第十八条　卫生健康、人力资源和社会保障等主管部门应当采取下列措施，发挥我市名中医优势，促进名中医学术经验传承：
（一）支持特色中医学术流派传承工作室建设，依法保护中医流派知识产权；
（二）培育新建一批中医学术流派传承工作室，鼓励、支持传承人开展传承活动，收集整理并妥善保存有关学术资料，培养后继人才；
（三）支持中、省名中医在各级医疗机构设立工作站；
（四）开展市级名中医评选工作，建设市级名中医工作室；
（五）建立县（市、区）中医医院基层名老中医药专家工作室；
（六）建立健全卫生健康主管部门统筹，各医疗机构和中医药学会领办、基层医疗机构广泛参与的名中医学术经验传承机制。
-/

/- 市级名中医传承措施。将市级名中医评选和建设市级名中医工作室识别为第四项的措施。 -/
def is_municipal_inheritance_measure (municipalSelection municipalStudio : Bool) : Bool :=
  municipalSelection || municipalStudio

theorem is_municipal_inheritance_measure_accepts_municipalStudio (municipalSelection : Bool) :
    is_municipal_inheritance_measure municipalSelection true = true := by
  simp [is_municipal_inheritance_measure]

example : is_municipal_inheritance_measure false true = true := by decide
example : is_municipal_inheritance_measure false false = false := by decide

/- 原文
第十九条　卫生健康主管部门应当会同科学技术、教育、文化和旅游等部门和在咸省属中医药大学采取下列措施，弘扬中医药文化：
（一）支持符合条件的中医药博物馆创建国家一级博物馆；
（二）支持建设中医药文化宣传教育基地，建设中医药健康旅游示范基地；
（三）支持社会力量建设中医药特色博物馆、展览馆、纪念馆、科普馆、药用植物园等中医药文化宣传教育基地，开设网络课程，开展中医药相关科普作品创作；
（四）指导中小学校开展通俗易懂的中医药知识科普教育，支持创建省级、市级中医药文化传播示范学校，推进中医药文化进校园，支持高等院校、职业学校、老年大学等加强中医药文化素质教育，推广中医传统体育保健项目；
（五）支持建设中医药文化体验街区，每年立春、立夏、立秋、立冬等节气开展千名中医下基层、中医药文化集市、中医药膏方节等各类中医药主题活动；
（六）加强中医药海外中心建设，吸引优质留学生生源，拓展与“一带一路”沿线国家中医药合作，推动中医药文化国际交流；
（七）法律、法规规定的其他措施。
-/

/- 博物馆创建支持。第一项支持符合条件的中医药博物馆创建国家一级博物馆。 -/
def is_museum_upgrade_support_item (eligibleMedicineMuseum seeksNationalFirstGrade : Bool) : Bool :=
  eligibleMedicineMuseum && seeksNationalFirstGrade

theorem is_museum_upgrade_support_item_requires_seeksNationalFirstGrade (eligibleMedicineMuseum : Bool) :
    is_museum_upgrade_support_item eligibleMedicineMuseum false = false := by
  simp [is_museum_upgrade_support_item]

example : is_museum_upgrade_support_item true true = true := by decide
example : is_museum_upgrade_support_item true false = false := by decide

/- 原文
第二十四条　违反本规定的其他行为，依照《中华人民共和国中医药法》及相关法律、法规的规定处罚。
-/

/- 其他违法行为处罚依据。对违反本规定的其他行为，条文指向中医药法及相关法律法规。此处判定是否落入该转致条款。 -/
def uses_external_penalty_rules (violatesProvisions isOtherViolation : Bool) : Bool :=
  violatesProvisions && isOtherViolation

theorem uses_external_penalty_rules_requires_isOtherViolation (violatesProvisions : Bool) :
    uses_external_penalty_rules violatesProvisions false = false := by
  simp [uses_external_penalty_rules]

example : uses_external_penalty_rules true true = true := by decide
example : uses_external_penalty_rules true false = false := by decide

end LocalLaw.«陕西省».«咸阳市».«咸阳市促进中医药发展若干规定»
