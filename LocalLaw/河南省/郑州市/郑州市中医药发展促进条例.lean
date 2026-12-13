import Std

/- 《郑州市中医药发展促进条例》
郑州市人民代表大会常务委员会 · 索引公布日 2025-12-23，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市中医药发展促进条例»

/- 原文
第一条　为了促进中医药传承创新发展，建设中医药强市，发挥中医药独特优势和作用，提升人民健康水平，根据《中华人民共和国中医药法》、《河南省中医药条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的中的中医药传承创新和强市建设。立法目的中的中医药传承创新和强市建设，按条文所列条件判断。 -/
def supportsLocalDevelopment (inheritance : Bool) (innovation : Bool) (strongerCity : Bool) : Bool := inheritance && innovation && strongerCity

theorem supportsLocalDevelopmentApplies : supportsLocalDevelopment true true true = true := by decide

example : supportsLocalDevelopment true true true = true := supportsLocalDevelopmentApplies
example : supportsLocalDevelopment true false true = false := by decide

/- 原文
第二条　本市行政区域内中医药服务、产业发展、教育科研、文化传承及保障监督等活动，适用本条例。
本条例未作规定的，适用有关法律、法规的规定。
-/

/- 本市行政区域内的条例列举活动。本市行政区域内的条例列举活动，按条文所列条件判断。 -/
def localScope (inCity : Bool) (listedActivity : Bool) : Bool := inCity && listedActivity

theorem localScopeApplies : localScope true true = true := by decide

example : localScope true true = true := localScopeApplies
example : localScope false true = false := by decide

/- 原文
第三条　发展中医药事业应当遵循中医药发展规律，坚持传承和创新、保护和发展相结合，运用现代科学解读中医药学原理，发挥中医药特色优势，提升中医药防病治病能力和水平，满足人民群众日益增长的美好生活需求。
-/

/- 中医药发展中的传承创新和保护发展并重。中医药发展中的传承创新和保护发展并重，按条文所列条件判断。 -/
def developmentPrinciples (inheritance : Bool) (innovation : Bool) (protection : Bool) (development : Bool) : Bool := inheritance && innovation && protection && development

theorem developmentPrinciplesApplies : developmentPrinciples true true true true = true := by decide

example : developmentPrinciples true true true true = true := developmentPrinciplesApplies
example : developmentPrinciples true true false true = false := by decide

/- 原文
第九条　支持国家医学中心（中医类）建设，打造以中医特色诊疗技术为引领的针灸中心、转化中心、制剂中心等医教研基地。
支持中医医疗机构承接国家、省级优质医疗资源平台建设，鼓励发展中医优势专科。改善中医专科诊疗设施，推广实施中医优势病种诊疗方案和临床路径，提高重大疑难疾病专科诊疗能力和疗效水平。
-/

/- 支持中医医疗机构承接国家级或省级优质医疗资源平台。支持中医医疗机构承接国家级或省级优质医疗资源平台，按条文所列条件判断。 -/
def platformSupported (institution : Bool) (national : Bool) (provincial : Bool) : Bool := institution && (national || provincial)

theorem platformSupportedApplies : platformSupported true false true = true := by decide

example : platformSupported true false true = true := platformSupportedApplies
example : platformSupported true false false = false := by decide

/- 原文
第十条　市、县（市）、区公立中医医疗机构应当发挥中医药特色优势，在硬件建设、人员配备、科研创新等方面增加投入，结合自身优势牵头组建紧密型城市医疗集团、县域医疗卫生共同体。
社区卫生服务中心和乡镇卫生院应当设置中医馆，社区卫生服务站和村卫生室应当设立中医阁，提升基层医疗机构中医药服务能力。
-/

/- 社区卫生服务中心和乡镇卫生院设置中医馆。社区卫生服务中心和乡镇卫生院设置中医馆，按条文所列条件判断。 -/
def communityHallRequired (communityCenter : Bool) (townshipCenter : Bool) : Bool := communityCenter || townshipCenter

theorem communityHallRequiredApplies : communityHallRequired false true = true := by decide

example : communityHallRequired false true = true := communityHallRequiredApplies
example : communityHallRequired false false = false := by decide

/- 原文
第十一条　政府举办的综合医院、妇幼保健机构、专科医院应当按照标准设置中医临床科室和中药房，合理配备中医医师、中医床位，提供中西医并重的诊疗、护理、康复、临床营养等全链条、全周期服务。二级以上综合医院应当设置国医苑，开展中西医协同旗舰医院、旗舰科室和中西医结合试点单位建设，促进中西医协同发展。
中医药主管部门应当建立中西医协同发展体系，科学配置中西医资源，推动医疗机构中西医联合诊疗、临床协作；完善西医学习中医制度，将中医药理论和临床应用等内容纳入非中医类别的执业医师继续教育和全科医师转岗培训内容，培养高层次中西医结合人才。
-/

/- 二级以上综合医院设置国医苑。二级以上综合医院设置国医苑，按条文所列条件判断。 -/
def academyRequired (generalHospital : Bool) (grade : Nat) : Bool := generalHospital && decide (2 ≤ grade)

theorem academyRequiredApplies : academyRequired true 2 = true := by decide

example : academyRequired true 2 = true := academyRequiredApplies
example : academyRequired true 1 = false := by decide

/- 原文
第十二条　支持社会力量举办中医医疗机构，鼓励品牌化、连锁化发展。
社会力量举办的中医医疗机构在准入、执业、基本医疗保险、科研教学、医务人员职称评定等方面享有与政府举办的中医医疗机构同等的权利。
-/

/- 社会力量举办的中医医疗机构享有同等准入权利。社会力量举办的中医医疗机构享有同等准入权利，按条文所列条件判断。 -/
def equalRights (socialSponsor : Bool) (chineseMedicineInstitution : Bool) : Bool := socialSponsor && chineseMedicineInstitution

theorem equalRightsApplies : equalRights true true = true := by decide

example : equalRights true true = true := equalRightsApplies
example : equalRights true false = false := by decide

/- 原文
第十三条　市、县（市）、区人民政府应当将中医医疗机构纳入传染病防治和突发公共卫生事件应急体系，加强中医药人才、设备、设施、应急药品与技术储备，建立完善中西医协同防治机制。
发生突发公共卫生事件时，市中医药主管部门应当在市突发公共卫生事件应急指挥机构的统一领导下，第一时间组织中医药专家研究制定防治方案，选派中医药专业技术人员参与医学救援，深度介入预防、治疗和康复全过程。
-/

/- 地方政府将中医医疗机构纳入突发公共卫生事件应急体系。地方政府将中医医疗机构纳入突发公共卫生事件应急体系，按条文所列条件判断。 -/
def includeInstitution (localGovernment : Bool) (chineseMedicineInstitution : Bool) : Bool := localGovernment && chineseMedicineInstitution

theorem includeInstitutionApplies : includeInstitution true true = true := by decide

example : includeInstitution true true = true := includeInstitutionApplies
example : includeInstitution true false = false := by decide

/- 原文
第二十一条　鼓励研制中药新药和生产来源于古代经典名方的中药复方制剂。支持药品生产企业运用现代技术和工艺研发传统中成药，鼓励进行二次开发研究，提高药品质量和疗效，培育具有竞争力的中药品牌。
-/

/- 中药产业发展政策以培育具有竞争力的中药品牌为目标。中药产业发展政策以培育具有竞争力的中药品牌为目标，按条文所列条件判断。 -/
def brandPolicyObjective (medicineBrand : Bool) (competitive : Bool) : Bool := medicineBrand && competitive

theorem brandPolicyObjectiveApplies : brandPolicyObjective true true = true := by decide

example : brandPolicyObjective true true = true := brandPolicyObjectiveApplies
example : brandPolicyObjective true false = false := by decide

/- 原文
第二十二条　支持建设区域中药制剂中心，推动区域中药制剂规模化、标准化发展。
区域中药制剂中心应当建立健全质量管理体系，推动医疗机构中药制剂科研、生产、教学协调发展。
-/

/- 区域中药制剂中心的质量管理体系义务。区域中药制剂中心的质量管理体系义务，按条文所列条件判断。 -/
def qualitySystemRequired (regional : Bool) (preparationCenter : Bool) : Bool := regional && preparationCenter

theorem qualitySystemRequiredApplies : qualitySystemRequired true true = true := by decide

example : qualitySystemRequired true true = true := qualitySystemRequiredApplies
example : qualitySystemRequired false true = false := by decide

/- 原文
第二十三条　支持医疗机构建设符合中药制剂生产规范的制剂室，推动医疗机构中药制剂共享和研发转化。
医疗机构配制的中药制剂品种，应当依法取得制剂批准文号。仅应用传统工艺配制的中药制剂品种，按照国家有关规定向省药品监督管理部门备案后即可配制，不需要取得制剂批准文号。
医疗机构配制的中药制剂，依法经省药品监督管理部门批准，可以在指定的医疗机构之间调剂使用。
-/

/- 省药监部门批准后在指定医疗机构间调剂的行政许可。省药监部门批准后在指定医疗机构间调剂的行政许可，按条文所列条件判断。 -/
def transferPermitted (approved : Bool) (designatedInstitutions : Bool) : Bool := approved && designatedInstitutions

theorem transferPermittedApplies : transferPermitted true true = true := by decide

example : transferPermitted true true = true := transferPermittedApplies
example : transferPermitted true false = false := by decide

/- 原文
第二十七条　文化广电和旅游、中医药主管部门应当挖掘整合自然资源、中医药资源，支持企业开发医疗康复、养生保健、文化体验等以岐黄文化为特色的旅游项目。
-/

/- 主管部门支持企业开发具有岐黄文化特色的旅游项目。主管部门支持企业开发具有岐黄文化特色的旅游项目，按条文所列条件判断。 -/
def tourismSupport (enterprise : Bool) (tourism : Bool) (culturalTheme : Bool) : Bool := enterprise && tourism && culturalTheme

theorem tourismSupportApplies : tourismSupport true true true = true := by decide

example : tourismSupport true true true = true := tourismSupportApplies
example : tourismSupport true true false = false := by decide

/- 原文
第三十六条　支持研发中医预防、保健、监测、检测、诊断、治疗、康复系列设备和中药生产、流通、使用、评价等环节的智能设备，创新开发可穿戴、数字化、新型智能化的中医医疗器械，以及中医健康辨识与干预设备。
-/

/- 支持中药流通环节智能设备研发。支持中药流通环节智能设备研发，按条文所列条件判断。 -/
def smartEquipmentSupport (circulation : Bool) (intelligentEquipment : Bool) (research : Bool) : Bool := circulation && intelligentEquipment && research

theorem smartEquipmentSupportApplies : smartEquipmentSupport true true true = true := by decide

example : smartEquipmentSupport true true true = true := smartEquipmentSupportApplies
example : smartEquipmentSupport true false true = false := by decide

/- 原文
第四十六条　提供中医养生保健服务的非医疗机构及其人员，不得开展中医医疗活动，不得进行带有中医医疗性质的宣传，不得假借中医药理论和术语开展虚假宣传，欺骗和误导消费者，牟取不正当利益。
市场监督管理部门应当会同中医药主管部门等有关部门，加强对中医养生保健机构的监督管理，依法查处养生保健服务中的虚假宣传和欺诈等行为。
-/

/- 非医疗机构提供养生保健服务时禁止带有中医医疗性质的宣传。非医疗机构提供养生保健服务时禁止带有中医医疗性质的宣传，按条文所列条件判断。 -/
def promotionProhibited (nonMedical : Bool) (wellnessService : Bool) (medicalPromotion : Bool) : Bool := nonMedical && wellnessService && medicalPromotion

theorem promotionProhibitedApplies : promotionProhibited true true true = true := by decide

example : promotionProhibited true true true = true := promotionProhibitedApplies
example : promotionProhibited true true false = false := by decide

/- 原文
第四十七条　中医药主管部门和其他有关部门未依照本条例规定履行职责的，由本级人民政府或者上级人民政府有关部门责令改正；情节严重的，对负有责任的领导人员和直接责任人员，依法给予处分。
-/

/- 主管部门严重不履职时对责任人员依法处分。主管部门严重不履职时对责任人员依法处分，按条文所列条件判断。 -/
def disciplineRequired (failedDuty : Bool) (serious : Bool) (responsible : Bool) : Bool := failedDuty && serious && responsible

theorem disciplineRequiredApplies : disciplineRequired true true true = true := by decide

example : disciplineRequired true true true = true := disciplineRequiredApplies
example : disciplineRequired true false true = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市中医药发展促进条例»
