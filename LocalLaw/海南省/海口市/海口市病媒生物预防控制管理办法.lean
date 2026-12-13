import Std

/- 《海口市病媒生物预防控制管理办法》
海口市人民代表大会常务委员会 · 索引公布日 2022-12-02，施行日 2022-12-02
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9
-/

namespace LocalLaw.«海南省».«海口市».«海口市病媒生物预防控制管理办法»

/- 原文
第一条　为了预防控制病媒生物的孳生和扩散，改善城乡卫生环境，防止疾病传播，保障公民身体健康，根据《中华人民共和国传染病防治法》《海南省爱国卫生管理条例》等有关法律法规，结合本市实际，制定本办法。
-/

/- 立法目的。包括改善城乡卫生环境、防止疾病传播及保障健康 -/
def hasHealthAndSanitationPurposes (sanitation diseasePrevention healthProtection : Bool) : Bool :=
  sanitation && diseasePrevention && healthProtection

theorem hasHealthAndSanitationPurposesExamples : hasHealthAndSanitationPurposes true true true = true ∧ hasHealthAndSanitationPurposes true false true = false := by decide

example : hasHealthAndSanitationPurposes true true true = true := by decide
example : hasHealthAndSanitationPurposes true false true = false := by decide

/- 原文
第二条　本市行政区域内病媒生物的预防控制、监督管理等活动适用本办法。
-/

/- 适用范围。本市行政区域内预防控制和监督管理活动适用 -/
def isWithinRegulatoryScope (withinCity preventionControl supervision : Bool) : Bool :=
  withinCity && (preventionControl || supervision)

theorem isWithinRegulatoryScopeExamples : isWithinRegulatoryScope true false true = true ∧ isWithinRegulatoryScope false false true = false := by decide

example : isWithinRegulatoryScope true false true = true := by decide
example : isWithinRegulatoryScope false false true = false := by decide

/- 原文
第三条　本办法所称病媒生物是指能够将病原体从人或者其他动物传播给人的蚊、蝇、蟑螂、鼠以及省爱国卫生运动委员会（以下简称爱卫会）规定的其他病媒生物。
-/

/- 法定列举及补充类别。法定列举对象及省爱卫会补充规定对象纳入分类 -/
def isListedVectorCategory (enumerated designatedByProvincialCommittee : Bool) : Bool :=
  enumerated || designatedByProvincialCommittee

theorem isListedVectorCategoryExamples : isListedVectorCategory false true = true ∧ isListedVectorCategory false false = false := by decide

example : isListedVectorCategory false true = true := by decide
example : isListedVectorCategory false false = false := by decide

/- 原文
第十一条　市、区人民政府对在病媒生物预防控制工作中取得显著成绩的单位和个人给予表彰奖励。
-/

/- 表彰奖励。市、区人民政府表彰奖励取得显著成绩的单位和个人 -/
def recognitionRequired (significantAchievement organization individual : Bool) : Bool :=
  significantAchievement && (organization || individual)

theorem recognitionRequiredExamples : recognitionRequired true false true = true ∧ recognitionRequired false false true = false := by decide

example : recognitionRequired true false true = true := by decide
example : recognitionRequired false false true = false := by decide

/- 原文
第十二条　病媒生物预防控制工作实行单位责任制。各单位的生产、经营、办公、教学、生活等区域内的病媒生物预防控制工作，由本单位负责。
机关、社会组织、企业事业单位和居民委员会、村民委员会等单位应当建立日常的病媒生物预防控制制度，采取有效措施，控制病媒生物密度，清除病媒生物孳生地，防止病媒生物孳生、繁殖和扩散，避免和减少病媒生物危害的发生。
下列病媒生物预防控制重点场所的经营管理单位除应当遵守前款的规定外，还应当指定专人负责病媒生物的预防控制工作，进行经常性病媒生物消杀，并设置病媒生物预防控制设施,定期自行检查，建立工作档案：
（一）医疗卫生机构、学校、单位食堂、饭店、宾馆、机场、港口、火车站、汽车站、重点景区、公共交通工具等人员集中的场所；
（二）文物保护单位、历史建筑、历史文化街区等需要重点保护的场所；
（三）食品生产（加工）经营场所、农贸市场、粮库、建筑工地、建筑物管线、市政管井、下水道系统、公共厕所、废品收购站、垃圾转运站、垃圾处理场等易孳生病媒生物的场所。
-/

/- 重点场所管理程序。经营管理单位须指定专人、定期自查并建立档案 -/
def keySiteManagementRecords (designatedStaff regularSelfChecks workRecords : Bool) : Bool :=
  designatedStaff && regularSelfChecks && workRecords

theorem keySiteManagementRecordsExamples : keySiteManagementRecords true true true = true ∧ keySiteManagementRecords true true false = false := by decide

example : keySiteManagementRecords true true true = true := by decide
example : keySiteManagementRecords true true false = false := by decide

/- 原文
第十三条　居民住宅及庭院内的病媒生物预防控制工作，由房屋所有人或者使用人负责。
住宅小区内公共场所的病媒生物预防控制工作，由业主委托的物业服务企业负责实施；未聘请物业服务企业的，由居委会负责组织产权单位或者小区居民实施。
农村村民居住区内公共场所的病媒生物预防控制工作，由村民委员会组织实施。
-/

/- 住宅小区公共场所。由业主委托的物业公司负责小区公共场所相关工作 -/
def propertyServiceCompanyResponsible (commonArea entrustedPropertyCompany : Bool) : Bool :=
  commonArea && entrustedPropertyCompany

theorem propertyServiceCompanyResponsibleExamples : propertyServiceCompanyResponsible true true = true ∧ propertyServiceCompanyResponsible true false = false := by decide

example : propertyServiceCompanyResponsible true true = true := by decide
example : propertyServiceCompanyResponsible true false = false := by decide

/- 原文
第十七条　新城区开发建设和旧城区改造，应当同时规划建设病媒生物防范和杀灭设施。
建筑物管线、市政管井和下水道系统要设有防范病媒生物侵害的设施。
-/

/- 规划建设时序。新城区开发建设或旧城区改造均触发相关设施的同步规划建设要求 -/
def concurrentPlanningRequired (newDevelopment oldDistrictRenovation : Bool) : Bool :=
  newDevelopment || oldDistrictRenovation

theorem concurrentPlanningRequiredExamples : concurrentPlanningRequired false true = true ∧ concurrentPlanningRequired false false = false := by decide

example : concurrentPlanningRequired false true = true := by decide
example : concurrentPlanningRequired false false = false := by decide

/- 原文
第十八条　病媒生物的消杀工作在安全有效的前提下可以由各责任主体自行组织消杀；有条件的可以委托从事病媒生物预防控制有偿服务的单位进行专业消杀。
-/

/- 委托方式。有条件的责任主体可以委托有偿服务单位 -/
def canCommissionPaidService (canCommission paidServiceProvider : Bool) : Bool :=
  canCommission && paidServiceProvider

theorem canCommissionPaidServiceExamples : canCommissionPaidService true true = true ∧ canCommissionPaidService true false = false := by decide

example : canCommissionPaidService true true = true := by decide
example : canCommissionPaidService true false = false := by decide

/- 原文
第十九条　市爱卫办应当定期组织镇人民政府、街道办事处、居民委员会、村民委员会、有关单位从事病媒生物预防控制工作的人员以及居民，进行相关业务知识及技能的培训，提高病媒生物预防控制工作效果和药物使用安全性。
-/

/- 培训组织。市爱卫办承担定期组织相关业务知识及技能培训的职责 -/
def municipalOfficeTrainingProcedure (municipalOfficeOrganizes regularTraining : Bool) : Bool :=
  municipalOfficeOrganizes && regularTraining

theorem municipalOfficeTrainingProcedureExamples : municipalOfficeTrainingProcedure true true = true ∧ municipalOfficeTrainingProcedure true false = false := by decide

example : municipalOfficeTrainingProcedure true true = true := by decide
example : municipalOfficeTrainingProcedure true false = false := by decide

/- 原文
第二十条　病媒生物预防控制应当采用科学方法，使用安全、环保、高效低毒低残留的防治病媒生物药剂，减少对人体健康和自然环境的影响。
病媒生物预防控制禁止使用国家明令禁止或者假冒伪劣的药剂和器械。
-/

/- 禁止使用的产品类别。国家明令禁止或者假冒伪劣的药剂和器械不得使用 -/
def isProhibitedProduct (expresslyBanned counterfeitOrSubstandard : Bool) : Bool :=
  expresslyBanned || counterfeitOrSubstandard

theorem isProhibitedProductExamples : isProhibitedProduct false true = true ∧ isProhibitedProduct false false = false := by decide

example : isProhibitedProduct false true = true := by decide
example : isProhibitedProduct false false = false := by decide

/- 原文
第二十一条　销售病媒生物预防控制药剂和器械，应当符合产品质量的有关规范和标准，具有国家批准的药剂批号和质量合格证明，附具安全使用说明书和安全标签。
-/

/- 销售随附文件。相关销售要求包括质量合格证明、安全使用说明书和安全标签 -/
def saleDocumentationComplete (qualityCertificate instructions safetyLabel : Bool) : Bool :=
  qualityCertificate && instructions && safetyLabel

theorem saleDocumentationCompleteExamples : saleDocumentationComplete true true true = true ∧ saleDocumentationComplete true false true = false := by decide

example : saleDocumentationComplete true true true = true := by decide
example : saleDocumentationComplete true false true = false := by decide

/- 原文
第二十三条　市、区疾病预防控制机构应当积极协助同级爱卫办开展对病媒生物预防控制工作的技术指导和专业培训，组织开展病媒生物种群分布、密度和抗药性监测，重点开展登革热、疟疾等病媒生物传染病的媒介监测评估工作，建立病媒生物监测网络，定期开展风险评估、风险报告和控制效果评价，并将监测结果及时向同级爱卫办报告。
任何单位和个人无正当理由不得拒绝市、区疾病预防控制机构的监测，不得挪动、损坏监测器具。
-/

/- 监测结果报送。监测结果应及时报送同级爱卫办 -/
def resultReportingProcedure (timely sameLevelOffice : Bool) : Bool :=
  timely && sameLevelOffice

theorem resultReportingProcedureExamples : resultReportingProcedure true true = true ∧ resultReportingProcedure true false = false := by decide

example : resultReportingProcedure true true = true := by decide
example : resultReportingProcedure true false = false := by decide

/- 原文
第二十六条　从事病媒生物预防控制有偿服务的单位提供服务时，应当使用符合国家有关规定的药剂和器械，服务收费明码标价，建立服务档案，确保病媒生物预防控制质量；其从业人员应当培训合格。
-/

/- 有偿服务行政要求。明码标价、建立服务档案且从业人员应当培训合格 -/
def serviceAdministrativeRequirements (pricesDisplayed recordsKept qualifiedTraining : Bool) : Bool :=
  pricesDisplayed && recordsKept && qualifiedTraining

theorem serviceAdministrativeRequirementsExamples : serviceAdministrativeRequirements true true true = true ∧ serviceAdministrativeRequirements true false true = false := by decide

example : serviceAdministrativeRequirements true true true = true := by decide
example : serviceAdministrativeRequirements true false true = false := by decide

/- 原文
第二十七条　鼓励从事病媒生物预防控制有偿服务的单位加入行业协会，制定行业规范，加强行业自律。
-/

/- 行业协会。从事有偿服务的单位属于鼓励加入行业协会的对象 -/
def associationMembershipEncouraged (organization paidService : Bool) : Bool :=
  organization && paidService

theorem associationMembershipEncouragedExamples : associationMembershipEncouraged true true = true ∧ associationMembershipEncouraged true false = false := by decide

example : associationMembershipEncouraged true true = true := by decide
example : associationMembershipEncouraged true false = false := by decide

/- 原文
第二十九条　病媒生物预防控制工作实行部门监督与社会监督相结合、定期检查与随机抽查相结合的检查监督制度。
-/

/- 检查监督制度。结合部门和社会监督，并结合定期检查和随机抽查 -/
def supervisionCombinesModes (departmental publicOversight scheduled randomChecks : Bool) : Bool :=
  departmental && publicOversight && scheduled && randomChecks

theorem supervisionCombinesModesExamples : supervisionCombinesModes true true true true = true ∧ supervisionCombinesModes true true true false = false := by decide

example : supervisionCombinesModes true true true true = true := by decide
example : supervisionCombinesModes true true true false = false := by decide

/- 原文
第三十一条　市、区爱卫办应当采取下列措施加强病媒生物预防控制工作的监督检查：
（一）组织对各有关单位落实病媒生物预防控制责任的情况进行检查，并适时予以通报；
（二）组织有关部门和专家对病媒生物预防控制重点场所是否设置病媒生物防范和消杀设施，是否进行经常性病媒生物消杀等情况进行检查和评估，发现问题责令限期整改；
（三）督促本辖区内的单位和个人做好病媒生物预防控制工作，定期开展预防控制效果检查，并向社会公布检查情况。
-/

/- 检查及公布。定期开展预防控制效果检查并向社会公布检查情况 -/
def inspectionResultsDisclosureProcedure (regularEffectivenessCheck publicDisclosure : Bool) : Bool :=
  regularEffectivenessCheck && publicDisclosure

theorem inspectionResultsDisclosureProcedureExamples : inspectionResultsDisclosureProcedure true true = true ∧ inspectionResultsDisclosureProcedure true false = false := by decide

example : inspectionResultsDisclosureProcedure true true = true := by decide
example : inspectionResultsDisclosureProcedure true false = false := by decide

/- 原文
第三十七条　违反本办法的行为，本办法未设定处罚但其他法律法规已设定处罚规定的，由有关行政主管部门依照有关法律法规的规定处罚。
-/

/- 处罚衔接。本办法未设处罚且其他法律法规已规定处罚时适用其他规定 -/
def otherLawPenaltyApplies (violation localPenalty otherPenalty : Bool) : Bool :=
  violation && !localPenalty && otherPenalty

theorem otherLawPenaltyAppliesExamples : otherLawPenaltyApplies true false true = true ∧ otherLawPenaltyApplies true true true = false := by decide

example : otherLawPenaltyApplies true false true = true := by decide
example : otherLawPenaltyApplies true true true = false := by decide

/- 原文
第四十条　本办法自2012年3月1日起施行。
PAGE
25
-/

/- 施行日。以正文2012年3月1日为起点，日期以年月日整数表示。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveFromTextDate (date : Nat) : Bool := decide (20120301 ≤ date)

theorem effectiveFromTextDateBoundary : effectiveFromTextDate 20120301 = true ∧ effectiveFromTextDate 20120229 = false := by decide

example : effectiveFromTextDate 20120301 = true := by decide
example : effectiveFromTextDate 20120229 = false := by decide

end LocalLaw.«海南省».«海口市».«海口市病媒生物预防控制管理办法»
