import Std

/- 《重庆市反间谍工作条例》
重庆市人民代表大会常务委员会 · 索引公布日 2023-07-27，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d98dafb25fb8
-/

namespace LocalLaw.«重庆市».«本级».«重庆市反间谍工作条例»

/- 原文
第一条　为了加强和规范反间谍工作，防范、制止和惩治间谍行为，维护国家安全，保护人民利益，根据《中华人民共和国国家安全法》《中华人民共和国反间谍法》等法律、行政法规，结合本市实际，制定本条例。
-/

/- 立法依据和目的。制定依据包括国家安全法、反间谍法等，立法目的包括维护国家安全和保护人民利益 -/
def legislativeBasisAndPublicInterest (hasLegalBasis localContext publicInterestPurpose : Bool) : Bool :=
  hasLegalBasis && localContext && publicInterestPurpose

theorem legislativeBasisAndPublicInterestRequiresPublicinterestpurpose (publicInterestPurpose : Bool) :
    legislativeBasisAndPublicInterest true true publicInterestPurpose = publicInterestPurpose := by
  cases publicInterestPurpose <;> rfl

example : legislativeBasisAndPublicInterest true true true = true := by decide
example : legislativeBasisAndPublicInterest true true false = false := by decide

/- 原文
第四条　市、区县（自治县）人民政府管理本行政区域内的反间谍安全防范工作，研究解决反间谍安全防范工作中的重大问题，支持国家安全机关依法履行反间谍工作职责，在财政经费、基础建设等方面落实相关保障责任，将反间谍安全防范工作纳入考核。
市国家安全机关主管本市行政区域内的反间谍工作。市国家安全机关派出机构在其管辖区域内依法承担反间谍工作职责。
网信、台办、保密、国防科工、发展改革、教育、科技、民族宗教、公安、民政、规划自然资源、住房城乡建设、商务、退役军人事务、外事、邮政管理、文化旅游等单位按照职责分工，密切配合，依法开展有关工作。
-/

/- 政府保障与考核。本级政府负责经费基础建设方面保障，并将工作纳入考核 -/
def governmentSupportAssessment (fundingSupport infrastructureSupport includedInAssessment : Bool) : Bool :=
  fundingSupport && infrastructureSupport && includedInAssessment

theorem governmentSupportAssessmentRequiresIncludedinassessment (includedInAssessment : Bool) :
    governmentSupportAssessment true true includedInAssessment = includedInAssessment := by
  cases includedInAssessment <;> rfl

example : governmentSupportAssessment true true true = true := by decide
example : governmentSupportAssessment true true false = false := by decide

/- 原文
第五条　国家机关、人民团体、企业事业组织和其他社会组织承担本单位反间谍安全防范工作的主体责任，落实反间谍安全防范措施。
国家安全机关依法协调指导、监督检查反间谍安全防范工作，会同有关部门和单位建立健全反间谍安全防范协作机制。
-/

/- 单位责任归属。国家机关等组织承担本单位工作的主体责任 -/
def organizationOwnResponsibility (coveredOrganization ownOrganizationWork : Bool) : Bool :=
  coveredOrganization && ownOrganizationWork

theorem organizationOwnResponsibilityRequiresOwnorganizationwork (ownOrganizationWork : Bool) :
    organizationOwnResponsibility true ownOrganizationWork = ownOrganizationWork := by
  cases ownOrganizationWork <;> rfl

example : organizationOwnResponsibility true true = true := by decide
example : organizationOwnResponsibility true false = false := by decide

/- 原文
第十条　反间谍安全防范重点单位应当采取下列防范措施：
（一）建立健全反间谍安全防范工作制度，明确承担反间谍安全防范职责的机构和人员；
（二）按照反间谍技术安全防范标准，配备必要的设备、设施，落实有关技术安全防范措施；
（三）加强对涉密事项、场所、载体、数据、岗位和人员的日常安全防范管理，对涉密人员实行上岗前反间谍安全防范审查，与涉密人员签订安全防范承诺书，对离岗离职人员脱密期内履行反间谍安全防范义务的情况进行监督检查；
（四）加强涉外交流合作中的反间谍安全防范工作，开展反间谍安全防范行前教育、境外管理和境外返回访谈工作；
（五）定期对本单位反间谍安全防范工作进行自查，及时发现和消除安全隐患；
（六）国家规定的其他应当采取的反间谍安全防范措施。
-/

/- 重点单位的职责设置。重点单位建立健全工作制度并明确职责承担的机构和人员 -/
def designatedOrganizationRoles (hasInternalRules designatesOffice designatesPersonnel : Bool) : Bool :=
  hasInternalRules && designatesOffice && designatesPersonnel

theorem designatedOrganizationRolesRequiresDesignatespersonnel (designatesPersonnel : Bool) :
    designatedOrganizationRoles true true designatesPersonnel = designatesPersonnel := by
  cases designatesPersonnel <;> rfl

example : designatedOrganizationRoles true true true = true := by decide
example : designatedOrganizationRoles true true false = false := by decide

/- 原文
第十六条　安全控制区域的划定应当统筹发展和安全，坚持科学合理、确有必要的原则，由国家安全机关会同发展改革、规划自然资源、住房城乡建设、保密、国防科工等部门以及军队有关部门，在重要国家机关、军事设施、国防军工单位和其他重要涉密单位周边一定范围内共同划定，报市人民政府批准后实施。安全控制区实行动态管理。
国家安全机关应当根据国家有关规定对安全控制区域内的新建、改建、扩建建设项目实施涉及国家安全事项的建设项目许可。
规划自然资源部门编制或者修改涉及安全控制区域的国土空间规划，应当书面征求国家安全机关的意见；编制或者修改涉及机场、邮政快递枢纽、电信枢纽、出入境口岸、铁路枢纽、重要港口等建设项目的国土空间规划，应当充分考虑国家安全因素，书面征求国家安全机关的意见。
拟出让、划拨涉及安全控制区域内国有土地使用权的，规划自然资源部门应当在编制用地规划条件时书面征求国家安全机关的意见。
-/

/- 区域划定报批。区域划定报市政府批准后实施 -/
def areaDesignationApproval (municipalApproval approvalPrecedesImplementation : Bool) : Bool :=
  municipalApproval && approvalPrecedesImplementation

theorem areaDesignationApprovalRequiresApprovalprecedesimplementation (approvalPrecedesImplementation : Bool) :
    areaDesignationApproval true approvalPrecedesImplementation = approvalPrecedesImplementation := by
  cases approvalPrecedesImplementation <;> rfl

example : areaDesignationApproval true true = true := by decide
example : areaDesignationApproval true false = false := by decide

/- 原文
第十九条　国家安全机关根据反间谍工作需要，按照反间谍技术防范标准，指导有关单位落实反间谍技术防范措施。国家安全机关经过严格的批准手续，可以对有关单位的信息安全产品、重要信息网络和系统、数据处理活动等开展反间谍技术防范检查和检测，发现存在安全隐患或者漏洞的，应当及时提出处置意见，督促整改落实。
-/

/- 检查审批手续。有关机关开展条文所列检查检测须履行严格批准手续 -/
def inspectionApprovalProcedure (competentAuthority priorApproval : Bool) : Bool :=
  competentAuthority && priorApproval

theorem inspectionApprovalProcedureRequiresPriorapproval (priorApproval : Bool) :
    inspectionApprovalProcedure true priorApproval = priorApproval := by
  cases priorApproval <;> rfl

example : inspectionApprovalProcedure true true = true := by decide
example : inspectionApprovalProcedure true false = false := by decide

/- 原文
第二十二条　国家安全机关工作人员因执行紧急任务需要，经出示工作证件，享有优先乘坐公共交通工具、优先通行等通行便利。
国家安全机关用于执行侦查等特殊任务的车辆，按照警车管理规定享有道路通行权。
-/

/- 公共交通优先适用条件。工作人员执行紧急任务需要并出示工作证件时享有优先乘坐公共交通工具的便利 -/
def priorityTransitConditions (agencyEmployee urgentAssignment credentialsShown : Bool) : Bool :=
  agencyEmployee && urgentAssignment && credentialsShown

theorem priorityTransitConditionsRequiresCredentialsshown (credentialsShown : Bool) :
    priorityTransitConditions true true credentialsShown = credentialsShown := by
  cases credentialsShown <;> rfl

example : priorityTransitConditions true true true = true := by decide
example : priorityTransitConditions true true false = false := by decide

/- 原文
第二十四条　违反本条例规定新建、改建、扩建建设项目，有下列情形之一的，由国家安全机关予以警告，责令限期改正；拒不改正或者情节严重的，责令停止建设或者使用，暂扣或者吊销许可证件，或者建议有关主管部门依法予以处理：
（一）未通过涉及国家安全事项建设项目许可而擅自开建；
（二）未按照涉及国家安全事项建设项目许可的要求落实国家安全防范措施；
（三）国家安全防范设施未通过国家安全机关检查，擅自投入使用；
（四）擅自变更、损毁、拆除或者停止使用国家安全防范设施。
-/

/- 责令改正后的处分条件。条文所列建设项目违法情形被责令改正后，拒不改正或情节严重时才进入进一步处置的条件判断 -/
def furtherProjectDisposition (coveredViolation refusalOrSeriousness : Bool) : Bool :=
  coveredViolation && refusalOrSeriousness

theorem furtherProjectDispositionRequiresRefusalorseriousness (refusalOrSeriousness : Bool) :
    furtherProjectDisposition true refusalOrSeriousness = refusalOrSeriousness := by
  cases refusalOrSeriousness <;> rfl

example : furtherProjectDisposition true true = true := by decide
example : furtherProjectDisposition true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市反间谍工作条例»
