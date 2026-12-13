import Std

/- 《青岛市实施《中华人民共和国消防法》若干规定》
青岛市人民代表大会常务委员会 · 索引公布日 2004-05-27
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880c19a3a40
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市实施《中华人民共和国消防法》若干规定»

/- 原文
第一条　为预防火灾和减少火灾危害,保护公民人身、公共财产和公民财产安全,维护公共安全,根据《中华人民共和国消防法》和《山东省消防条例》等法律、法规,结合本市实际,制定本规定。
-/

/- 立法目的。火灾预防与减少火灾危害是条文所列目的。 -/
def firePreventionPurpose (preventsFire reducesFireHarm : Bool) : Bool :=
  preventsFire && reducesFireHarm
theorem firePreventionPurposeRule : firePreventionPurpose true false = false := by decide
example : firePreventionPurpose true true = true := by decide
example : firePreventionPurpose false true = false := by decide

/- 原文
第二条　市人民政府统一领导全市的消防工作,各区(市)及乡镇人民政府负责领导本辖区内的消防工作,街道办事处负责组织、指导、督促本辖区内的单位和个人做好消防工作。
市和各区(市)公安机关对本行政区域内的消防工作实施监督管理,并由本级公安消防机构具体实施。
公安派出所负责对管区内居民住宅区的管理单位、居民委员会、村民委员会和上级公安机关授权管理的单位履行消防安全职责的情况进行消防监督检查。
-/

/- 区市及乡镇政府领导职责。区市或者乡镇政府负责领导辖区内消防工作。 -/
def localGovernmentLeads (districtOrTownGovernment withinJurisdiction : Bool) : Bool :=
  districtOrTownGovernment && withinJurisdiction
theorem localGovernmentLeadsRule : localGovernmentLeads true false = false := by decide
example : localGovernmentLeads true true = true := by decide
example : localGovernmentLeads false true = false := by decide

/- 原文
第三条　交通、建设、规划、卫生、供水、供电、供气、通讯、铁路、港口、民航、林业、园林等部门和单位与公安消防机构应当建立紧急联系网络,确保重大灭火抢险行动的统一调动和指挥。
-/

/- 部门联络义务。列明部门或单位应与公安消防机构建立紧急联络。 -/
def emergencyLiaisonDuty (listedDepartmentOrUnit counterpartyIsFireAgency : Bool) : Bool :=
  listedDepartmentOrUnit && counterpartyIsFireAgency
theorem emergencyLiaisonDutyRule : emergencyLiaisonDuty true false = false := by decide
example : emergencyLiaisonDuty true true = true := by decide
example : emergencyLiaisonDuty false true = false := by decide

/- 原文
第四条　城市新区建设和旧城改造,应当按照城市消防专业规划的要求,同时建设消防站和其他公共消防设施。
-/

/- 公共设施配套规划。新区建设和旧城改造均适用消防专业规划下的配套建设要求。 -/
def fireFacilityPlanningApplies (newDistrictConstruction oldDistrictRenewal : Bool) : Bool :=
  newDistrictConstruction || oldDistrictRenewal
theorem fireFacilityPlanningAppliesRule : fireFacilityPlanningApplies true false = true := by decide
example : fireFacilityPlanningApplies false true = true := by decide
example : fireFacilityPlanningApplies false false = false := by decide

/- 原文
第七条　按照国家规定需要进行消防设计的新建、改建、扩建、内部装修工程项目和改变原建筑用途、变更消防设计的,建设单位应当将消防设计图纸及有关资料报送公安消防机构审核。未经审核或审核不合格的,建设行政主管部门和其他有关部门不得发给施工许可证和再装修许可证,建设单位不得施工。
建筑工程竣工后,须经公安消防机构消防验收合格,方可投入使用。
-/

/- 竣工工程投入使用。已竣工的工程应经验收合格方可投入使用。 -/
def mayPutBuildingIntoUse (constructionComplete passedFireAcceptance : Bool) : Bool :=
  constructionComplete && passedFireAcceptance
theorem mayPutBuildingIntoUseRule : mayPutBuildingIntoUse true false = false := by decide
example : mayPutBuildingIntoUse true true = true := by decide
example : mayPutBuildingIntoUse false true = false := by decide

/- 原文
第九条　凡按规定应当设置自动消防设施的建筑工程,其建设单位、施工单位、消防产品供货单位应当与公安消防机构签订建筑自动消防工程责任书,明确各方在建筑消防设施建设中的责任。
-/

/- 责任书签订义务。按规定应设置自动消防设施的工程，其所列参与单位负有签订责任书义务。 -/
def mustSignResponsibilityStatement (facilitiesRequired listedParticipant : Bool) : Bool :=
  facilitiesRequired && listedParticipant
theorem mustSignResponsibilityStatementRule : mustSignResponsibilityStatement true false = false := by decide
example : mustSignResponsibilityStatement true true = true := by decide
example : mustSignResponsibilityStatement false true = false := by decide

/- 原文
第十条　建筑物和构筑物的自动消防设施应当与城市火灾自动报警监控系统联网。建筑物、构筑物的产权人、使用人和管理单位应当落实自动消防设施的管理和值班人员,保证自动消防设施的正常使用。
-/

/- 管理和值班人员。产权人、使用人或者管理单位应当落实管理和值班人员。 -/
def hasFireStaffingDuty (ownerOrUser managementEntity : Bool) : Bool :=
  ownerOrUser || managementEntity
theorem hasFireStaffingDutyRule : hasFireStaffingDuty true false = true := by decide
example : hasFireStaffingDuty false true = true := by decide
example : hasFireStaffingDuty false false = false := by decide

/- 原文
第十一条　高层建筑、地下工程、大型商场、室内公共娱乐场所等人员密集场所及易燃易爆场所应按规定配备宾客避难自救器具,制定灭火、应急、疏散方案并每年至少组织一次消防演练。
-/

/- 消防演练频次。所列场所每年至少组织一次消防演练。 -/
def annualDrillRequirementMet (drillCount : Nat) : Bool :=
  decide (1 ≤ drillCount)
theorem annualDrillRequirementMetRule : annualDrillRequirementMet 0 = false := by decide
example : annualDrillRequirementMet 1 = true := by decide
example : annualDrillRequirementMet 0 = false := by decide

/- 原文
第十二条　单位法定代表人是本单位消防安全第一责任人,对本单位防火安全负责。
两个以上单位共有或共同使用的建筑物,产权人、共同使用人和管理单位必须组成消防领导组织,确定消防安全第一责任人,对该建筑物的消防安全负责。
-/

/- 共用建筑领导组织。两个以上单位共有或共同使用时，应组成消防领导组织。 -/
def needsJointFireLeadership (unitCount : Nat) : Bool :=
  decide (2 ≤ unitCount)
theorem needsJointFireLeadershipRule : needsJointFireLeadership 2 = true := by decide
example : needsJointFireLeadership 3 = true := by decide
example : needsJointFireLeadership 1 = false := by decide

/- 原文
第十三条　居民委员会、村民委员会和居民住宅区管理单位负责管区内居民的日常防火工作,应当对居民进行经常性防火宣传教育,开展防火检查。
居民应当遵守电气、燃气安全使用规定和室内装修防火安全规定,不得在住宅内储存易燃易爆物品,楼梯、走道、安全出口等部位不得擅自封闭和堆放物品。提倡居民家庭配备小型灭火器。
-/

/- 日常防火管理。居委会、村委会和居民住宅区管理单位负责日常防火工作。 -/
def hasResidentialFireDuty (residentsOrVillageCommittee residentialManagementUnit : Bool) : Bool :=
  residentsOrVillageCommittee || residentialManagementUnit
theorem hasResidentialFireDutyRule : hasResidentialFireDuty true false = true := by decide
example : hasResidentialFireDuty false true = true := by decide
example : hasResidentialFireDuty false false = false := by decide

/- 原文
第十五条　年生产总值超过亿元的乡镇、村和火灾危险性较大、距公安消防站较远的中型企业,可以建立专(兼)职消防组织。
-/

/- 乡镇或村设立消防组织。乡镇和村年生产总值超过一亿元，可以建立专职或兼职消防组织。 -/
def mayFormVillageFireOrganization (townOrVillage : Bool) (annualOutput : Nat) : Bool :=
  townOrVillage && decide (100000000 < annualOutput)
theorem mayFormVillageFireOrganizationRule : mayFormVillageFireOrganization true 100000000 = false := by decide
example : mayFormVillageFireOrganization true 100000001 = true := by decide
example : mayFormVillageFireOrganization false 100000001 = false := by decide

/- 原文
第十六条　单位的法定代表人或负责人应当接受消防培训。
进行电焊、气焊等具有火灾危险性的作业人员和自动消防设施的操作人员,应当持证上岗,并严格遵守消防安全操作规程。
-/

/- 负责人培训。单位法定代表人或者负责人应接受消防培训。 -/
def requiresFireTraining (legalRepresentative unitHead : Bool) : Bool :=
  legalRepresentative || unitHead
theorem requiresFireTrainingRule : requiresFireTraining true false = true := by decide
example : requiresFireTraining false true = true := by decide
example : requiresFireTraining false false = false := by decide

/- 原文
第十七条　公安消防机构在对具有火灾危险性的场所定期检查时,被检查单位应当提供电气设备、设施的消防安全检测报告。
高层宾馆饭店和具有火灾危险性的其他餐饮场所的厨房油气烟道,应当由专业防火清理单位定期清理。
在具有火灾危险性的场所设置固定火源或明火作业,应当事先经本单位负责消防安全的部门审批。
-/

/- 例行检查材料。公安消防机构定期检查有火灾危险性场所时，被检查单位应提供消防安全检测报告。 -/
def mustProvideFireReport (periodicFireInspection fireHazardPremises : Bool) : Bool :=
  periodicFireInspection && fireHazardPremises
theorem mustProvideFireReportRule : mustProvideFireReport true false = false := by decide
example : mustProvideFireReport true true = true := by decide
example : mustProvideFireReport false true = false := by decide

/- 原文
第十八条　设置民用燃气代灌点、柴油经营点、燃气车加气站及流动加油车等,必须经当地公安消防机构审查合格后,方可办理其他有关手续。
单位和个人不得倾倒液化石油气残液、不得擅自倒灌液化石油气和在公共场所使用可燃性气体填充的气球。
-/

/- 消防审查程序。列明的供油供气经营点等应经当地公安消防机构审查合格，方可办理其他手续。 -/
def mayProceedWithOtherFormalities (listedOperation passedLocalFireReview : Bool) : Bool :=
  listedOperation && passedLocalFireReview
theorem mayProceedWithOtherFormalitiesRule : mayProceedWithOtherFormalities true false = false := by decide
example : mayProceedWithOtherFormalities true true = true := by decide
example : mayProceedWithOtherFormalities false true = false := by decide

/- 原文
第二十八条　对责令停产停业、停止使用、停止施工等处罚拒不执行的,由公安消防机构予以查封。
责令停产停业,对经济和社会生活影响较大的,由公安消防机构报请当地人民政府依法决定,由公安消防机构执行。
-/

/- 重大影响的停产停业决定。责令停产停业对经济和社会生活影响较大的，应报请当地人民政府决定。 -/
def requiresGovernmentDecision (suspendsBusinessOrProduction majorEconomicSocialImpact : Bool) : Bool :=
  suspendsBusinessOrProduction && majorEconomicSocialImpact
theorem requiresGovernmentDecisionRule : requiresGovernmentDecision true false = false := by decide
example : requiresGovernmentDecision true true = true := by decide
example : requiresGovernmentDecision false true = false := by decide

/- 原文
第二十九条　当事人对公安消防机构的行政处罚决定不服,可以依法申请行政复议。当事人不服复议决定,或复议机关逾期不作决定,可依法向人民法院提起诉讼。
当事人逾期不申请行政复议,也不提起诉讼,又不履行行政处罚决定的,由作出处罚决定的机关依法强制执行或申请人民法院强制执行。
-/

/- 复议后的行政诉讼。当事人不服复议决定或复议机关逾期不作决定，可以依法提起行政诉讼。 -/
def mayLitigateAfterReconsideration (disputesReconsiderationDecision decisionOverdue : Bool) : Bool :=
  disputesReconsiderationDecision || decisionOverdue
theorem mayLitigateAfterReconsiderationRule : mayLitigateAfterReconsideration true false = true := by decide
example : mayLitigateAfterReconsideration false true = true := by decide
example : mayLitigateAfterReconsideration false false = false := by decide

/- 原文
第三十条　公安消防机构工作人员在消防工作中滥用职权,玩忽职守,徇私舞弊,索贿受贿的,由有关部门给予行政处分;构成犯罪的,依法追究刑事责任。
-/

/- 行政处分。在消防工作中实施所列滥权、失职等行为的公安消防机构工作人员，由有关部门给予行政处分。 -/
def administrativeDisciplineApplies (fireAgencyStaff listedMisconductInFireWork : Bool) : Bool :=
  fireAgencyStaff && listedMisconductInFireWork
theorem administrativeDisciplineAppliesRule : administrativeDisciplineApplies true false = false := by decide
example : administrativeDisciplineApplies true true = true := by decide
example : administrativeDisciplineApplies false true = false := by decide

/- 原文
第三十一条　本规定自公布之日起施行。
-/

/- 施行日。自2004年5月27日起施行，按档案日期验证起点及前一日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveFireRules (day : Nat) : Bool :=
  decide (20040527 ≤ day)
theorem effectiveFireRulesRule : effectiveFireRules 20040527 = true := by decide
example : effectiveFireRules 20040527 = true := by decide
example : effectiveFireRules 20040526 = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市实施《中华人民共和国消防法》若干规定»
