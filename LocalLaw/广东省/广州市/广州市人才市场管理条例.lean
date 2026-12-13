import Std

/- 《广州市人才市场管理条例》
广州市人民代表大会常务委员会 · 索引公布日 1999-06-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a548169c
-/

namespace LocalLaw.«广东省».«广州市».«广州市人才市场管理条例»

/- 原文
第一条　为了加强人才市场管理，维护人才和用人单位的合法权益，规范人才市场行为，实现人才合理、有序的流动和人才资源的合理开发、配置，促进经济建设和社会发展，根据本市的实际情况，制定本条例。
-/

/- 立法目的。识别加强市场管理与维护人才和用人单位合法权益的并列目的。 -/
def statesTalentMarketAims (management protectsRights : Bool) : Bool :=
  management && protectsRights

theorem statesTalentMarketAimsPositiveCase : statesTalentMarketAims true true = true := by decide

example : statesTalentMarketAims true true = true := by decide
example : statesTalentMarketAims true false = false := by decide

/- 原文
第四条　市人事行政管理部门是本市人才市场的主管部门，负责本条例的组织实施。
区人事行政管理部门，按照各自管理权限，负责本辖区内人才市场的管理。
工商、劳动、公安、价格、计划等行政管理部门，按各自职责协助实施本条例。
2.  中介机构
-/

/- 区级管理。区人事行政管理部门在本辖区且在管理权限内负责管理。 -/
def districtManagesMarket (withinDistrict withinCompetence : Bool) : Bool :=
  withinDistrict && withinCompetence

theorem districtManagesMarketPositiveCase : districtManagesMarket true true = true := by decide

example : districtManagesMarket true true = true := by decide
example : districtManagesMarket true false = false := by decide

/- 原文
第十二条　中介服务收费项目及标准应当按照国家和省的有关规定执行。人才中介机构不得擅自增加收费项目，不得擅自提高收费标准。
人才中介机构提供中介服务应当公开服务项目和收费标准。
3.  人才招聘
-/

/- 收费公开。中介提供服务时须同时公开服务项目和收费标准。 -/
def intermediaryDisclosuresComplete (servicesPublished ratesPublished : Bool) : Bool :=
  servicesPublished && ratesPublished

theorem intermediaryDisclosuresCompletePositiveCase : intermediaryDisclosuresComplete true true = true := by decide

example : intermediaryDisclosuresComplete true true = true := by decide
example : intermediaryDisclosuresComplete true false = false := by decide

/- 原文
第十七条　用人单位招聘人才，不得向应聘者收取任何费用，不得以任何手段谋取不正当利益。
4.  人才求职
-/

/- 招聘费用。用人单位招聘时向应聘者收取任何费用均落入禁止范围。 -/
def applicantChargeProhibited (employerRecruitment : Bool) (charge : Nat) : Bool :=
  employerRecruitment && decide (charge > 0)

theorem applicantChargeProhibitedPositiveCase : applicantChargeProhibited true 1 = true := by decide

example : applicantChargeProhibited true 1 = true := by decide
example : applicantChargeProhibited true 0 = false := by decide

/- 原文
第十八条　人才求职可通过人才中介机构、新闻媒体、信息网络、人才交流会等方式进行。
-/

/- 求职渠道。中介、新闻媒体、网络和交流会均是条文明列的方式。 -/
def expresslyListedJobChannel (channel : Nat) : Bool :=
  decide (channel < 4)

theorem expresslyListedJobChannelPositiveCase : expresslyListedJobChannel 3 = true := by decide

example : expresslyListedJobChannel 3 = true := by decide
example : expresslyListedJobChannel 4 = false := by decide

/- 原文
第二十条　专业技术人员、管理人员应在依法解除或终止与原单位的聘用关系后，方可与新的用人单位签订聘用合同。
-/

/- 聘用合同。专业技术人员或管理人员在原聘用关系依法解除或终止后方可签约。 -/
def newEmploymentContractAllowed (lawfullyReleased lawfullyTerminated : Bool) : Bool :=
  lawfullyReleased || lawfullyTerminated

theorem newEmploymentContractAllowedPositiveCase : newEmploymentContractAllowed false true = true := by decide

example : newEmploymentContractAllowed false true = true := by decide
example : newEmploymentContractAllowed false false = false := by decide

/- 原文
第二十二条　下列人员不得求职或应聘：
（一）从事国家机密工作，未经单位批准的；
（二）国家和省、市重点工程、重点科研项目的主要技术人员在完成规定任务前，未经单位许可的；
（三）由主管部门任命或委派的专业技术人员和管理人员在任期内，未经主管部门许可的；
（四）法律、法规、规章规定的其他人员。
5.  法律责任
-/

/- 任期内求职。主管部门任命或委派的专业技术人员或管理人员，任期内未经该主管部门许可不得求职应聘。 -/
def appointedStaffApplicationBarred (appointed withinTerm permitted : Bool) : Bool :=
  appointed && withinTerm && !permitted

theorem appointedStaffApplicationBarredPositiveCase : appointedStaffApplicationBarred true true false = true := by decide

example : appointedStaffApplicationBarred true true false = true := by decide
example : appointedStaffApplicationBarred true true true = false := by decide

/- 原文
第二十七条　违反本条例的下列行为，当事人应当按规定承担民事责任；构成犯罪的，依法追究刑事责任：
（一）用人单位在招聘活动中侵犯其他单位和求职人员的合法权益，造成经济损失的；
（二）求职人员向招聘单位提供虚假情况和证件，给招聘单位造成损失的；
（三）求职人员擅自离职或者泄露原单位商业、技术秘密，损害原单位的合法权益，给原单位造成损失的；
（四）人才中介机构及其工作人员在服务活动中侵犯用人单位和求职人员的合法权益，造成经济损失的。
-/

/- 虚假求职材料。求职人向招聘单位提供虚假资料且造成损失时触发本项民事责任。 -/
def falseApplicantInformationTriggersLiability (falseInformation employerLoss : Bool) : Bool :=
  falseInformation && employerLoss

theorem falseApplicantInformationTriggersLiabilityPositiveCase : falseApplicantInformationTriggersLiability true true = true := by decide

example : falseApplicantInformationTriggersLiability true true = true := by decide
example : falseApplicantInformationTriggersLiability true false = false := by decide

/- 原文
第二十八条　人事行政管理部门工作人员，玩忽职守、滥用职权、徇私舞弊的，由其所在单位或上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任。
6.  附则
-/

/- 行政处分主体。人事行政管理部门工作人员出现所列失职行为时，其所在单位或上级主管部门可作出处分。 -/
def discipliningBodySpecified (misconduct ownUnit supervisingAuthority : Bool) : Bool :=
  misconduct && (ownUnit || supervisingAuthority)

theorem discipliningBodySpecifiedPositiveCase : discipliningBodySpecified true false true = true := by decide

example : discipliningBodySpecified true false true = true := by decide
example : discipliningBodySpecified true false false = false := by decide

end LocalLaw.«广东省».«广州市».«广州市人才市场管理条例»
