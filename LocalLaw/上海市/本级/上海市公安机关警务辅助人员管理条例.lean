import Std

/- 《上海市公安机关警务辅助人员管理条例》
上海市人民代表大会常务委员会 · 索引公布日 2022-06-22，施行日 2022-08-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e007d4bc477d
-/

namespace LocalLaw.«上海市».«本级».«上海市公安机关警务辅助人员管理条例»

/- 原文
第一条　为了规范本市公安机关警务辅助人员履行职责行为，强化监督管理，保障警务辅助人员合法权益，根据有关法律、行政法规的规定，结合本市实际，制定本条例。
-/

/- 立法依据和本市实际。条例以有关法律行政法规为依据，并结合本市实际制定 -/
def auxiliaryPoliceLegalBasis (usesLegalBasis accountsForShanghai : Bool) : Bool := usesLegalBasis && accountsForShanghai

theorem auxiliaryPoliceLegalBasisRule (usesLegalBasis : Bool) : auxiliaryPoliceLegalBasis usesLegalBasis false = false := by simp [auxiliaryPoliceLegalBasis]

example : auxiliaryPoliceLegalBasis true true = true := by decide
example : auxiliaryPoliceLegalBasis true false = false := by decide

/- 原文
第二条　本市公安机关警务辅助人员的招聘、工作职责与规范、监督管理、职业保障等，适用本条例。
-/

/- 招聘事项的适用范围。本市公安机关警务辅助人员的招聘适用条例 -/
def recruitmentCovered (localPoliceAgency auxiliaryRecruitment : Bool) : Bool := localPoliceAgency && auxiliaryRecruitment

theorem recruitmentCoveredRule (localPoliceAgency : Bool) : recruitmentCovered localPoliceAgency false = false := by simp [recruitmentCovered]

example : recruitmentCovered true true = true := by decide
example : recruitmentCovered true false = false := by decide

/- 原文
第三条　本条例所称公安机关警务辅助人员（以下简称辅警），是指根据本市社会治安形势和公安工作实际需要，面向社会招聘，为公安机关日常运作和警务活动提供辅助支持的非人民警察身份人员。
-/

/- 辅警人员定义中的招聘及身份。辅警面向社会招聘，提供辅助支持且不具有人民警察身份 -/
def auxiliaryPersonnel (publiclyRecruited suppliesSupport isPeoplePolice : Bool) : Bool := publiclyRecruited && suppliesSupport && !isPeoplePolice

theorem auxiliaryPersonnelRule (publiclyRecruited suppliesSupport : Bool) : auxiliaryPersonnel publiclyRecruited suppliesSupport true = false := by simp [auxiliaryPersonnel]

example : auxiliaryPersonnel true true false = true := by decide
example : auxiliaryPersonnel true true true = false := by decide

/- 原文
第七条　辅警应当在公安机关及其人民警察的管理、指挥和监督下，依法开展警务辅助工作。辅警履行职责行为的后果，由所在公安机关承担。
辅警依法履行职责的行为受法律保护。公民、法人和其他组织应当支持和配合辅警依法履行职责。
-/

/- 履职后果的承担。辅警履行职责行为的后果由所在公安机关承担 -/
def agencyBearsConsequences (conductInPerformanceOfDuties isEmployingAgency : Bool) : Bool := conductInPerformanceOfDuties && isEmployingAgency

theorem agencyBearsConsequencesRule (conductInPerformanceOfDuties : Bool) : agencyBearsConsequences conductInPerformanceOfDuties false = false := by simp [agencyBearsConsequences]

example : agencyBearsConsequences true true = true := by decide
example : agencyBearsConsequences true false = false := by decide

/- 原文
第九条　本市根据经济社会发展和社会治安形势，按照总量控制、倾斜基层、动态调整、分类使用的原则，科学配置辅警人员额度。
辅警人员额度确定的标准和程序，按照本市有关规定执行。
-/

/- 人员额度标准和程序。人员额度确定的标准和程序均应依本市有关规定执行 -/
def staffingQuotaProcedure (followsLocalStandard followsLocalProcedure : Bool) : Bool := followsLocalStandard && followsLocalProcedure

theorem staffingQuotaProcedureRule (followsLocalStandard : Bool) : staffingQuotaProcedure followsLocalStandard false = false := by simp [staffingQuotaProcedure]

example : staffingQuotaProcedure true true = true := by decide
example : staffingQuotaProcedure true false = false := by decide

/- 原文
第十条　市公安机关在市公务员主管部门的指导下，遵循公开平等、竞争择优的原则，按照统一的标准和程序，招聘辅警。
-/

/- 招聘标准和程序。市公安机关招聘辅警应按统一的标准和程序 -/
def recruitmentProcedure (usesUniformStandard usesUniformProcedure : Bool) : Bool := usesUniformStandard && usesUniformProcedure

theorem recruitmentProcedureRule (usesUniformStandard : Bool) : recruitmentProcedure usesUniformStandard false = false := by simp [recruitmentProcedure]

example : recruitmentProcedure true true = true := by decide
example : recruitmentProcedure true false = false := by decide

/- 原文
第十四条　辅警按照岗位职责分为文职辅警和勤务辅警。
文职辅警依法协助公安机关人民警察开展行政管理、技术支持、警务保障等工作。
勤务辅警依法协助公安机关人民警察开展执法执勤和其他勤务活动。
-/

/- 文职辅警行政协助。文职辅警可以依法协助人民警察开展行政管理工作 -/
def civilianAdministrativeSupport (isCivilianAuxiliary lawfulAdministrativeAssistance : Bool) : Bool := isCivilianAuxiliary && lawfulAdministrativeAssistance

theorem civilianAdministrativeSupportRule (isCivilianAuxiliary : Bool) : civilianAdministrativeSupport isCivilianAuxiliary false = false := by simp [civilianAdministrativeSupport]

example : civilianAdministrativeSupport true true = true := by decide
example : civilianAdministrativeSupport true false = false := by decide

/- 原文
第十五条　文职辅警根据公安机关的安排，可以开展下列警务辅助工作：
（一）文书档案管理、接线查询、窗口服务、证件办理、信息采集与录入等行政管理工作；
（二）心理咨询、医疗、翻译、计算机网络维护、数据分析、软件研发、安全监测、通讯保障、资金分析、非涉密财务管理、实验室分析、现场勘查、检验鉴定等技术支持工作；
（三）除武器、警械外的警用装备保管和维护保养，后勤服务等警务保障工作；
（四）国家规定可以开展的其他警务辅助工作。
-/

/- 档案管理。文职辅警根据公安机关安排可以开展文书档案管理 -/
def civilianRecordsWork (isCivilianAuxiliary assignedByPoliceAgency : Bool) : Bool := isCivilianAuxiliary && assignedByPoliceAgency

theorem civilianRecordsWorkRule (isCivilianAuxiliary : Bool) : civilianRecordsWork isCivilianAuxiliary false = false := by simp [civilianRecordsWork]

example : civilianRecordsWork true true = true := by decide
example : civilianRecordsWork true false = false := by decide

/- 原文
第十六条　勤务辅警根据公安机关的安排，可以开展下列警务辅助工作：
（一）治安巡逻、值守；
（二）疏导交通；
（三）指导当事人自行协商处理轻微交通事故；
（四）预防违法犯罪活动，发现违法犯罪行为及时制止或者向公安机关报告；
（五）维护案（事）件现场秩序，保护案（事）件现场，救助受伤受困人员；
（六）社会治安防范、交通安全、禁毒等宣传教育；
（七）国家规定可以开展的其他警务辅助工作。
-/

/- 交通事故协商指导。勤务辅警依公安机关安排可指导当事人自行协商处理轻微交通事故 -/
def minorCollisionSettlementGuidance (isMinorTrafficAccident assignedByPoliceAgency : Bool) : Bool := isMinorTrafficAccident && assignedByPoliceAgency

theorem minorCollisionSettlementGuidanceRule (isMinorTrafficAccident : Bool) : minorCollisionSettlementGuidance isMinorTrafficAccident false = false := by simp [minorCollisionSettlementGuidance]

example : minorCollisionSettlementGuidance true true = true := by decide
example : minorCollisionSettlementGuidance true false = false := by decide

/- 原文
第十七条　勤务辅警根据公安机关的安排，在人民警察的带领下，可以协助开展下列工作：
（一）治安检查，以及对人员聚集场所进行安全检查；
（二）日常消防监督检查；
（三）劝阻、纠正交通安全违法行为，采集交通违法信息；
（四）对易制毒化学品企业进行检查，公开查缉毒品，以及对戒毒人员进行日常管理；
（五）公安监管场所的管理勤务；
（六）盘查、堵控、监控、看管违法犯罪嫌疑人；
（七）对严重危害社会治安秩序或者危害公共安全、他人人身安全的行为，或者重大突发案件现场，采取相应的临时性措施；
（八）参加自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件应对处置工作；
（九）接报案、受案登记、接受证据、信息采集、文书送达、调解等行政案件办理工作；
（十）国家规定可以协助开展的其他工作。
公安机关安排人民警察带领辅警从事前款工作的，应当符合法律、法规和规章关于人民警察人数的要求。
-/

/- 行政案件文书送达协助。勤务辅警依公安机关安排并在人民警察带领下可以协助行政案件文书送达 -/
def administrativeDocumentService (assignedByPoliceAgency ledByPeoplePolice : Bool) : Bool := assignedByPoliceAgency && ledByPeoplePolice

theorem administrativeDocumentServiceRule (assignedByPoliceAgency : Bool) : administrativeDocumentService assignedByPoliceAgency false = false := by simp [administrativeDocumentService]

example : administrativeDocumentService true true = true := by decide
example : administrativeDocumentService true false = false := by decide

/- 原文
第十八条　辅警不得从事下列工作：
（一）从事涉及国家秘密的工作，办理涉及国家秘密的事项；
（二）出具鉴定报告，认定交通事故责任；
（三）作出行政许可、行政强制、行政处罚等行政处理决定；
（四）执行刑事、行政强制措施；
（五）开展案件调查取证、审核工作；
（六）保管武器、警械；
（七）国家规定不得从事的其他工作。
公安机关及其人民警察不得安排辅警从事只能由公安机关人民警察从事的工作，或者其他超越辅警职责范围的工作。
-/

/- 行政处理决定。辅警不得作出行政许可、行政强制、行政处罚等行政处理决定 -/
def administrativeDecisionProhibited (auxiliary issuingDecision : Bool) : Bool := auxiliary && issuingDecision

theorem administrativeDecisionProhibitedRule : administrativeDecisionProhibited true true = true := by simp [administrativeDecisionProhibited]

example : administrativeDecisionProhibited true true = true := by decide
example : administrativeDecisionProhibited true false = false := by decide

/- 原文
第十九条　辅警应当遵守下列纪律要求：
（一）遵守宪法、法律、法规和规章；
（二）服从公安机关管理，听从人民警察指挥；
（三）忠于职守，文明履职；
（四）保守国家秘密和工作秘密，对在履行职责中知悉的商业秘密、个人隐私和个人信息予以保密；
（五）国家和本市规定的其他纪律要求。
-/

/- 履职所获个人信息的保密。辅警对履行职责中知悉的个人信息负有保密义务 -/
def personalInformationConfidentiality (personalInformation learnedInPerformanceOfDuties : Bool) : Bool := personalInformation && learnedInPerformanceOfDuties

theorem personalInformationConfidentialityRule (personalInformation : Bool) : personalInformationConfidentiality personalInformation false = false := by simp [personalInformationConfidentiality]

example : personalInformationConfidentiality true true = true := by decide
example : personalInformationConfidentiality true false = false := by decide

/- 原文
第二十三条　辅警履行职责，遇有下列情形之一的，应当回避；当事人或者其法定代理人也有权要求其回避：
（一）是案件的当事人或者当事人的近亲属的；
（二）本人或者其近亲属与案件有利害关系的；
（三）本人与案件当事人有其他关系，可能影响公正履职的。
前款规定的回避，由辅警所在公安机关决定。
-/

/- 回避事由。当事人或其近亲属、本人或近亲属与案件有利害关系，以及其他可能影响公正履职的关系均触发回避 -/
def auxiliaryRecusal (partyOrRelative caseInterest otherRelationship affectsImpartiality : Bool) : Bool := partyOrRelative || caseInterest || (otherRelationship && affectsImpartiality)

theorem auxiliaryRecusalRule (otherRelationship affectsImpartiality : Bool) : auxiliaryRecusal false true otherRelationship affectsImpartiality = true := by simp [auxiliaryRecusal]

example : auxiliaryRecusal false true false false = true := by decide
example : auxiliaryRecusal false false true false = false := by decide

/- 原文
第二十六条　辅警实行层级化管理，由高至低设置为一至七级。
公安机关应当综合辅警思想政治素质、工作业绩、业务能力、履职年限、考核奖励等情况，按照规定标准和程序，对辅警层级进行评定或者升降。
-/

/- 层级范围。辅警由高至低设一至七级 -/
def validAuxiliaryGrade (grade : Nat) : Bool := decide (1 ≤ grade ∧ grade ≤ 7)

theorem validAuxiliaryGradeRule : validAuxiliaryGrade 8 = false := by simp [validAuxiliaryGrade]

example : validAuxiliaryGrade 7 = true := by decide
example : validAuxiliaryGrade 8 = false := by decide

/- 原文
第二十八条　公安机关应当建立健全辅警违纪违规惩戒机制，对辅警违反纪律要求或者相关规章制度、妨碍公安机关正常工作秩序、损害公安机关声誉等行为，视情节轻重，给予相应惩戒。
-/

/- 对应惩戒。公安机关针对辅警的违纪违规等行为须按情节轻重给予相应惩戒 -/
def disciplinaryResponse (addressesMisconduct proportionateToSeverity : Bool) : Bool := addressesMisconduct && proportionateToSeverity

theorem disciplinaryResponseRule (addressesMisconduct : Bool) : disciplinaryResponse addressesMisconduct false = false := by simp [disciplinaryResponse]

example : disciplinaryResponse true true = true := by decide
example : disciplinaryResponse true false = false := by decide

/- 原文
第二十九条　辅警履行职责应当接受社会监督。对辅警的违纪违规行为，任何单位和个人有权向公安机关举报、投诉。
公安机关应当建立健全举报投诉受理和反馈机制，依法依规处理有关辅警的举报、投诉，并将处理结果告知举报人、投诉人。
-/

/- 举报投诉处理结果告知。公安机关依法依规处理举报投诉并告知举报人或投诉人处理结果 -/
def complaintFollowUp (processedUnderApplicableRules notifiedComplainant : Bool) : Bool := processedUnderApplicableRules && notifiedComplainant

theorem complaintFollowUpRule (processedUnderApplicableRules : Bool) : complaintFollowUp processedUnderApplicableRules false = false := by simp [complaintFollowUp]

example : complaintFollowUp true true = true := by decide
example : complaintFollowUp true false = false := by decide

/- 原文
第三十一条　辅警依法享有基本养老保险、基本医疗保险、工伤保险、失业保险、生育保险等社会保险和住房公积金等社会保障待遇，以及体检、慰问、补助等福利待遇。
-/

/- 社会保障待遇。辅警依法享有基本养老保险和住房公积金待遇 -/
def auxiliarySocialBenefits (basicPensionInsurance housingProvidentFund : Bool) : Bool := basicPensionInsurance && housingProvidentFund

theorem auxiliarySocialBenefitsRule (basicPensionInsurance : Bool) : auxiliarySocialBenefits basicPensionInsurance false = false := by simp [auxiliarySocialBenefits]

example : auxiliarySocialBenefits true true = true := by decide
example : auxiliarySocialBenefits true false = false := by decide

/- 原文
第三十三条　辅警依法参加工会组织，享有相关权利，承担相应义务。
-/

/- 工会参加的法律效果。辅警依法参加工会组织并享有相关权利、承担相应义务 -/
def auxiliaryUnionParticipation (enjoysUnionRights assumesUnionDuties : Bool) : Bool := enjoysUnionRights && assumesUnionDuties

theorem auxiliaryUnionParticipationRule (enjoysUnionRights : Bool) : auxiliaryUnionParticipation enjoysUnionRights false = false := by simp [auxiliaryUnionParticipation]

example : auxiliaryUnionParticipation true true = true := by decide
example : auxiliaryUnionParticipation true false = false := by decide

/- 原文
第三十六条　经市公务员主管部门批准，公安机关可以从特别优秀的辅警中定向招录人民警察。
-/

/- 定向招录。经市公务员主管部门批准，公安机关可以从特别优秀的辅警中定向招录人民警察 -/
def targetedRecruitmentEligible (exceptionallyOutstandingAuxiliary municipalCivilServiceApproval : Bool) : Bool := exceptionallyOutstandingAuxiliary && municipalCivilServiceApproval

theorem targetedRecruitmentEligibleRule (exceptionallyOutstandingAuxiliary : Bool) : targetedRecruitmentEligible exceptionallyOutstandingAuxiliary false = false := by simp [targetedRecruitmentEligible]

example : targetedRecruitmentEligible true true = true := by decide
example : targetedRecruitmentEligible true false = false := by decide

end LocalLaw.«上海市».«本级».«上海市公安机关警务辅助人员管理条例»
