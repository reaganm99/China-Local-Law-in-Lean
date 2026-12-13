import Std

/- 《呼和浩特市社会治安综合治理条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2010-12-20，施行日 2010-12-20
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a465528d7
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市社会治安综合治理条例»

/- 原文
第十四条　街道办事处、乡镇人民政府要建立健全人民调解组织，充分发挥人民调解组织的作用。
基层人民法院要加强对人民调解组织的业务指导。
-/

/- 人民调解的组织职责和业务指导。街道办事处、乡镇人民政府负责建立健全和发挥调解组织作用，基层人民法院负责业务指导 -/
inductive MediationAuthority where
  | streetOffice
  | townshipGovernment
  | basicCourt

def fulfillsMediationDuty (authority : MediationAuthority)
    (organizationEstablished organizationEffective guidanceStrengthened : Bool) : Bool :=
  match authority with
  | .streetOffice | .townshipGovernment => organizationEstablished && organizationEffective
  | .basicCourt => guidanceStrengthened

theorem townshipSetupRequired (effective : Bool) :
    fulfillsMediationDuty .townshipGovernment false effective true = false := rfl

example : fulfillsMediationDuty .streetOffice true true false = true := rfl
example : fulfillsMediationDuty .basicCourt true true false = false := rfl

/- 原文
第二十五条　执法机关人员，必须严格依法办事，不得徇私舞弊，要各司其职，相互配合，保护公民合法权益，维护社会治安。
-/

/- 依法履职、协作与公民权益保护。抽取执法人员依法办事、不徇私舞弊、各司其职、相互配合及保护公民合法权益 -/
def fulfillsSelectedOfficialDuties (actsLawfully engagesInFavoritism
    performsAssignedRole cooperates protectsRights : Bool) : Bool :=
  actsLawfully && !engagesInFavoritism && performsAssignedRole && cooperates && protectsRights

theorem favoritismDefeatsDuties (lawful assigned cooperation rights : Bool) :
    fulfillsSelectedOfficialDuties lawful true assigned cooperation rights = false := by
  cases lawful <;> rfl

example : fulfillsSelectedOfficialDuties true false true true true = true := rfl
example : fulfillsSelectedOfficialDuties true false true true false = false := rfl

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市社会治安综合治理条例»


/- 《呼和浩特市社会治安综合治理条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2010-12-20，施行日 2010-12-20
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a465528d7
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市社会治安综合治理条例».Extra2

/- 原文
第二条　社会治安综合治理是全社会的责任，各级人民政府要组织社会各方面的力量，依靠广大人民群众，运用政治、经济、行政、法律、文化、教育等手段，通过打击、防范、教育、管理、建设、改造等方面的工作，整治社会治安，预防和减少犯罪，创造稳定的社会环境。
-/

/- 治理手段。各级政府应组织社会各方力量、依靠群众，可运用政治、经济、行政、法律、文化和教育手段。 -/
inductive Category2 where
  | political
  | economic
  | administrative
  | legal
  | cultural
  | educational
  | inventoryAudit

def coveredByArticle2 : Category2 → Bool
  | .political => true
  | .economic => true
  | .administrative => true
  | .legal => true
  | .cultural => true
  | .educational => true
  | .inventoryAudit => false

theorem article2CoversListedCases : coveredByArticle2 .political = true ∧ coveredByArticle2 .economic = true ∧ coveredByArticle2 .administrative = true ∧ coveredByArticle2 .legal = true ∧ coveredByArticle2 .cultural = true ∧ coveredByArticle2 .educational = true ∧ coveredByArticle2 .inventoryAudit = false := by decide

example : coveredByArticle2 .political = true := rfl
example : coveredByArticle2 .inventoryAudit = false := rfl

/- 原文
第三条　社会治安综合治理，要实行谁主管谁负责；打防并举，标本兼治，重在治本；条块结合，以块为主，属地管理的原则。
-/

/- 责任与属地原则。主管者负责，打防并举，标本兼治且重在治本，并实行条块结合、以块为主、属地管理。 -/
inductive Category3 where
  | supervisorAccountability
  | enforcementAndPrevention
  | symptomsAndCauses
  | priorityToCauses
  | functionalTerritorialCoordination
  | territorialPriority
  | territorialAdministration
  | centralizedOnly

def coveredByArticle3 : Category3 → Bool
  | .supervisorAccountability => true
  | .enforcementAndPrevention => true
  | .symptomsAndCauses => true
  | .priorityToCauses => true
  | .functionalTerritorialCoordination => true
  | .territorialPriority => true
  | .territorialAdministration => true
  | .centralizedOnly => false

theorem article3CoversListedCases : coveredByArticle3 .supervisorAccountability = true ∧ coveredByArticle3 .enforcementAndPrevention = true ∧ coveredByArticle3 .symptomsAndCauses = true ∧ coveredByArticle3 .priorityToCauses = true ∧ coveredByArticle3 .functionalTerritorialCoordination = true ∧ coveredByArticle3 .territorialPriority = true ∧ coveredByArticle3 .territorialAdministration = true ∧ coveredByArticle3 .centralizedOnly = false := by decide

example : coveredByArticle3 .supervisorAccountability = true := rfl
example : coveredByArticle3 .centralizedOnly = false := rfl

/- 原文
第四条　国家机关、社会团体、企业事业单位，要建立、健全内部安全责任制。责任制要同责任人的政治荣誉、经济利益相结合，作为考核政绩、评选先进、晋级的重要内容。
-/

/- 考核用途。单位将责任制与责任人政治荣誉和经济利益相结合，纳入政绩考核、评先和晋级。 -/
inductive Category4 where
  | performanceAssessment
  | modelSelection
  | promotion
  | publicProcurement

def coveredByArticle4 : Category4 → Bool
  | .performanceAssessment => true
  | .modelSelection => true
  | .promotion => true
  | .publicProcurement => false

theorem article4CoversListedCases : coveredByArticle4 .performanceAssessment = true ∧ coveredByArticle4 .modelSelection = true ∧ coveredByArticle4 .promotion = true ∧ coveredByArticle4 .publicProcurement = false := by decide

example : coveredByArticle4 .performanceAssessment = true := rfl
example : coveredByArticle4 .publicProcurement = false := rfl

/- 原文
第七条　公安司法部门要依法打击危害社会治安的刑事犯罪分子，查处、取缔卖淫嫖娼、制作贩卖传播淫秽物品、拐卖妇女儿童、种吸贩毒品、聚众赌博和利用封建迷信骗财害人的犯罪活动，加强法制宣传、安全预防、治安管理和罪犯改造等工作。
-/

/- 法制宣传。公安司法部门应加强法制宣传。 -/
inductive Category7 where
  | publicSecurity
  | justiceDepartment
  | privateBusiness

def coveredByArticle7 : Category7 → Bool
  | .publicSecurity => true
  | .justiceDepartment => true
  | .privateBusiness => false

theorem article7CoversListedCases : coveredByArticle7 .publicSecurity = true ∧ coveredByArticle7 .justiceDepartment = true ∧ coveredByArticle7 .privateBusiness = false := by decide

example : coveredByArticle7 .publicSecurity = true := rfl
example : coveredByArticle7 .privateBusiness = false := rfl

/- 原文
第十条　家长或者监护人要加强对未成年人和被监护人的教育、管理，认真履行家长和监护人的责任。
-/

/- 教育管理责任。家长或监护人应加强对未成年人和被监护人的教育、管理，履行相应责任。 -/
inductive Category10 where
  | parent
  | guardian
  | unrelatedPerson

def coveredByArticle10 : Category10 → Bool
  | .parent => true
  | .guardian => true
  | .unrelatedPerson => false

theorem article10CoversListedCases : coveredByArticle10 .parent = true ∧ coveredByArticle10 .guardian = true ∧ coveredByArticle10 .unrelatedPerson = false := by decide

example : coveredByArticle10 .parent = true := rfl
example : coveredByArticle10 .unrelatedPerson = false := rfl

/- 原文
第十一条　国家机关、社会团体、企业事业单位、居民委员会、村民委员会要建立健全治安保卫组织，制定治安防范措施，做好防盗、防火、防破坏、防治安灾害事故等工作。
人民武装部门和民兵组织要参与维护社会治安工作。
-/

/- 组织建设职责。国家机关、社会团体、企事业单位、居委会及村委会应建立健全治安保卫组织。 -/
inductive Category11 where
  | stateOrgan
  | socialGroup
  | enterprise
  | publicInstitution
  | residentsCommittee
  | villagersCommittee
  | individualResident

def coveredByArticle11 : Category11 → Bool
  | .stateOrgan => true
  | .socialGroup => true
  | .enterprise => true
  | .publicInstitution => true
  | .residentsCommittee => true
  | .villagersCommittee => true
  | .individualResident => false

theorem article11CoversListedCases : coveredByArticle11 .stateOrgan = true ∧ coveredByArticle11 .socialGroup = true ∧ coveredByArticle11 .enterprise = true ∧ coveredByArticle11 .publicInstitution = true ∧ coveredByArticle11 .residentsCommittee = true ∧ coveredByArticle11 .villagersCommittee = true ∧ coveredByArticle11 .individualResident = false := by decide

example : coveredByArticle11 .stateOrgan = true := rfl
example : coveredByArticle11 .individualResident = false := rfl

/- 原文
第十二条　街道办事处、乡镇人民政府要充分发挥居民委员会、村民委员会在维护社会治安工作中的作用。
-/

/- 基层委员会参与。街道办事处和乡镇政府应充分发挥居委会、村委会在维护治安中的作用。 -/
inductive Category12 where
  | subdistrictOffice
  | townshipGovernment
  | townGovernment
  | privateEmployer

def coveredByArticle12 : Category12 → Bool
  | .subdistrictOffice => true
  | .townshipGovernment => true
  | .townGovernment => true
  | .privateEmployer => false

theorem article12CoversListedCases : coveredByArticle12 .subdistrictOffice = true ∧ coveredByArticle12 .townshipGovernment = true ∧ coveredByArticle12 .townGovernment = true ∧ coveredByArticle12 .privateEmployer = false := by decide

example : coveredByArticle12 .subdistrictOffice = true := rfl
example : coveredByArticle12 .privateEmployer = false := rfl

/- 原文
第十三条　公安派出所会同居民委员会，根据居民住宅区的实际情况，划分责任区，采取有效看护办法，预防刑事、治安案件的发生。
-/

/- 住宅区工作协作主体。公安派出所会同居委会承担本条住宅区预防工作。 -/
inductive Category13 where
  | policeStation
  | residentsCommittee
  | propertyDeveloper

def coveredByArticle13 : Category13 → Bool
  | .policeStation => true
  | .residentsCommittee => true
  | .propertyDeveloper => false

theorem article13CoversListedCases : coveredByArticle13 .policeStation = true ∧ coveredByArticle13 .residentsCommittee = true ∧ coveredByArticle13 .propertyDeveloper = false := by decide

example : coveredByArticle13 .policeStation = true := rfl
example : coveredByArticle13 .propertyDeveloper = false := rfl

/- 原文
第十五条　加强治安防范，建立、健全防范网络：
（一）公安机关负责主要街道巡逻和重点公共场所的治安保卫工作；
（二）街道办事处组织管区内的治安防范工作，并配合公安派出所加强街巷巡逻；
（三）居民委员会应配合公安派出所，组织居民区（院）的治安防范工作；
（四）村民委员会配合公安派出所组织本村的治安防范工作。
-/

/- 社区组织分工。街道办事处、居委会和村委会分别组织管区、居民区和本村的治安防范工作。 -/
inductive Category15 where
  | officeJurisdiction
  | committeeResidentialArea
  | committeeVillage
  | committeeOtherVillage

def coveredByArticle15 : Category15 → Bool
  | .officeJurisdiction => true
  | .committeeResidentialArea => true
  | .committeeVillage => true
  | .committeeOtherVillage => false

theorem article15CoversListedCases : coveredByArticle15 .officeJurisdiction = true ∧ coveredByArticle15 .committeeResidentialArea = true ∧ coveredByArticle15 .committeeVillage = true ∧ coveredByArticle15 .committeeOtherVillage = false := by decide

example : coveredByArticle15 .officeJurisdiction = true := rfl
example : coveredByArticle15 .committeeOtherVillage = false := rfl

/- 原文
第十六条　宾馆、饭店、舞厅、旅游点、放像馆、影剧院、商场、火车站、汽车站、民航机场等公共场所，都要配备专职、兼职保卫人员或者保安服务人员，维护社会治安和公共秩序。
-/

/- 公共场所人员选项。条文列举的公共场所应配备专职或兼职保卫人员，或者保安服务人员。 -/
inductive Category16 where
  | fullTimeSecurityStaff
  | partTimeSecurityStaff
  | securityServiceStaff
  | ordinaryCustomer

def coveredByArticle16 : Category16 → Bool
  | .fullTimeSecurityStaff => true
  | .partTimeSecurityStaff => true
  | .securityServiceStaff => true
  | .ordinaryCustomer => false

theorem article16CoversListedCases : coveredByArticle16 .fullTimeSecurityStaff = true ∧ coveredByArticle16 .partTimeSecurityStaff = true ∧ coveredByArticle16 .securityServiceStaff = true ∧ coveredByArticle16 .ordinaryCustomer = false := by decide

example : coveredByArticle16 .fullTimeSecurityStaff = true := rfl
example : coveredByArticle16 .ordinaryCustomer = false := rfl

/- 原文
第十七条　商业网点集中的街道、集贸市场、大型商场等地域，由公安部门负责、工商、税务、物价、标准计量、卫生防疫、城管等部门参加，组成联防组织，共同维护市场秩序。
-/

/- 协调分工。市场秩序协调由公安负责，工商、税务、物价、标准计量、卫生防疫和城管等部门参加。 -/
inductive Category17 where
  | publicSecurityLead
  | commerceParticipant
  | taxParticipant
  | priceParticipant
  | metrologyParticipant
  | publicHealthParticipant
  | urbanManagementParticipant
  | publicHealthLead

def coveredByArticle17 : Category17 → Bool
  | .publicSecurityLead => true
  | .commerceParticipant => true
  | .taxParticipant => true
  | .priceParticipant => true
  | .metrologyParticipant => true
  | .publicHealthParticipant => true
  | .urbanManagementParticipant => true
  | .publicHealthLead => false

theorem article17CoversListedCases : coveredByArticle17 .publicSecurityLead = true ∧ coveredByArticle17 .commerceParticipant = true ∧ coveredByArticle17 .taxParticipant = true ∧ coveredByArticle17 .priceParticipant = true ∧ coveredByArticle17 .metrologyParticipant = true ∧ coveredByArticle17 .publicHealthParticipant = true ∧ coveredByArticle17 .urbanManagementParticipant = true ∧ coveredByArticle17 .publicHealthLead = false := by decide

example : coveredByArticle17 .publicSecurityLead = true := rfl
example : coveredByArticle17 .publicHealthLead = false := rfl

/- 原文
第十九条　加强单位内部治安保卫工作，确保公共财产安全和生产经营活动的正常进行：
（一）坚持门卫、值班、夜间巡逻制度；
（二）严格执行枪支弹药和管制刀具的管理制度；
（三）严格执行易燃、易爆、剧毒、放射源等危险物品的生产、贮存、运输、使用、保管、销售的有关管理规定；
（四）严格执行现金、票证的管理、使用规定；
（五）严格执行稀有金属材料、贵重非金属材料及其产品的管理制度；
（六）严格执行国家文物管理制度；
（七）严格执行废旧金属收购管理制度；
（八）财政、金融、保险等部门要加强护卫力量，要害部位应安装安全技术防范设施；
（九）配备设置相应的消防器材、设备和设施，消除火险隐患，预防火灾事故的发生；
（十）加强职工思想政治工作，调解内部纠纷，化解内部矛盾，预防违法犯罪。
-/

/- 单位内部民事管理。单位应遵守现金票证、稀有金属及贵重非金属材料及产品、文物和废旧金属收购管理规定，并开展职工思想政治工作及内部纠纷调解。 -/
inductive Category19 where
  | cashAndVouchers
  | rareAndValuableMaterials
  | culturalRelics
  | scrapMetalPurchasing
  | staffEducation
  | internalDisputeMediation
  | consumerProductPricing

def coveredByArticle19 : Category19 → Bool
  | .cashAndVouchers => true
  | .rareAndValuableMaterials => true
  | .culturalRelics => true
  | .scrapMetalPurchasing => true
  | .staffEducation => true
  | .internalDisputeMediation => true
  | .consumerProductPricing => false

theorem article19CoversListedCases : coveredByArticle19 .cashAndVouchers = true ∧ coveredByArticle19 .rareAndValuableMaterials = true ∧ coveredByArticle19 .culturalRelics = true ∧ coveredByArticle19 .scrapMetalPurchasing = true ∧ coveredByArticle19 .staffEducation = true ∧ coveredByArticle19 .internalDisputeMediation = true ∧ coveredByArticle19 .consumerProductPricing = false := by decide

example : coveredByArticle19 .cashAndVouchers = true := rfl
example : coveredByArticle19 .consumerProductPricing = false := rfl

/- 原文
第二十三条　报纸、广播、电视等新闻部门，要及时宣传报道勇于同违法犯罪分子作斗争和维护社会治安的先进人物的事迹。
-/

/- 及时报道责任。新闻部门应及时报道勇于与违法犯罪分子作斗争和维护社会治安的先进人物事迹。 -/
inductive Category23 where
  | newspaper
  | radio
  | television
  | privateDiary

def coveredByArticle23 : Category23 → Bool
  | .newspaper => true
  | .radio => true
  | .television => true
  | .privateDiary => false

theorem article23CoversListedCases : coveredByArticle23 .newspaper = true ∧ coveredByArticle23 .radio = true ∧ coveredByArticle23 .television = true ∧ coveredByArticle23 .privateDiary = false := by decide

example : coveredByArticle23 .newspaper = true := rfl
example : coveredByArticle23 .privateDiary = false := rfl

/- 原文
第二十七条　对与违法犯罪分子作斗争受伤的公民，各医疗单位必须积极抢救治疗。
-/

/- 医疗单位的救助义务。医疗单位应积极救助治疗因与违法犯罪分子作斗争而受伤的公民。 -/
def article27Duty (medicalUnit citizen injured dueToIntervention : Bool) : Bool :=
  medicalUnit && citizen && injured && dueToIntervention

theorem article27RequiresCausalInjury (unit citizen injury cause : Bool)
    (duty : article27Duty unit citizen injury cause = true) :
    injury = true ∧ cause = true := by
  cases unit <;> cases citizen <;> cases injury <;> cases cause <;> simp_all [article27Duty]

example : article27Duty true true true true = true := rfl
example : article27Duty true true true false = false := rfl

/- 原文
第二十八条　对见义勇为受伤致残的公民，各级人民政府及有关部门根据致残程度和有关规定，妥善解决其工作、医疗和生活等问题。
-/

/- 致残后的政府协调事项。各级政府及有关部门依致残程度和有关规定妥善解决见义勇为致残公民的工作、医疗、生活等问题。 -/
inductive Category28 where
  | work
  | medicalCare
  | dailyLiving
  | propertyTransfer

def coveredByArticle28 : Category28 → Bool
  | .work => true
  | .medicalCare => true
  | .dailyLiving => true
  | .propertyTransfer => false

theorem article28CoversListedCases : coveredByArticle28 .work = true ∧ coveredByArticle28 .medicalCare = true ∧ coveredByArticle28 .dailyLiving = true ∧ coveredByArticle28 .propertyTransfer = false := by decide

example : coveredByArticle28 .work = true := rfl
example : coveredByArticle28 .propertyTransfer = false := rfl

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市社会治安综合治理条例».Extra2
