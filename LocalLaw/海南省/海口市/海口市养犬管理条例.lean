import Std

/- 《海口市养犬管理条例》
海口市人民代表大会常务委员会 · 索引公布日 2020-08-04，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
-/

namespace LocalLaw.«海南省».«海口市».«海口市养犬管理条例»

/- 原文
第二条　本市行政区域内犬只的免疫、登记、饲养、经营、收容以及相关管理活动，适用本条例。
军事机关、公安机关、消防救援机构以及动物园、专业表演团队和科研机构等饲养的特定用途犬只的管理，不适用本条例。
-/

/- 适用范围。本市行政区域内的列举及相关管理活动适用，排除特定用途犬只管理 -/
def dogActivityInScope (withinCity coveredActivity excludedSpecialPurposeManagement : Bool) : Bool :=
  withinCity && coveredActivity && !excludedSpecialPurposeManagement

theorem dogActivityInScopeExamples : dogActivityInScope true true false = true ∧ dogActivityInScope true true true = false := by decide

example : dogActivityInScope true true false = true := by decide
example : dogActivityInScope true true true = false := by decide

/- 原文
第十条　本市养犬按照禁止养犬区、重点管理区和一般管理区实行分区域管理。
禁止养犬区是指机关办公区、医院、幼儿园、学校教学区、学生宿舍区、单位员工共同居住的集体宿舍区，以及由市公安机关划定并报市人民政府批准后向社会公布的其他禁止养犬区域。
重点管理区是指本市建成区以及由市公安机关划定并报市人民政府批准后向社会公布的其他区域。
一般管理区是指禁止养犬区和重点管理区以外的区域。
-/

/- 增划区域的审批公布程序。由市公安机关划定并报市政府批准后向社会公布 -/
def additionalZoneDulyDesignated (policeDesignation governmentApproval announcedAfterApproval : Bool) : Bool :=
  policeDesignation && governmentApproval && announcedAfterApproval

theorem additionalZoneDulyDesignatedExamples : additionalZoneDulyDesignated true true true = true ∧ additionalZoneDulyDesignated true false true = false := by decide

example : additionalZoneDulyDesignated true true true = true := by decide
example : additionalZoneDulyDesignated true false true = false := by decide

/- 原文
第十一条　禁止养犬区不得饲养、繁殖、携带、经营任何犬只。盲人、肢体重残人士等携带导盲犬等扶助犬的除外。
-/

/- 扶助犬例外。符合条件人士携带扶助犬适用例外 -/
def carryingExceptionApplies (eligiblePerson assistanceDog : Bool) : Bool :=
  eligiblePerson && assistanceDog

theorem carryingExceptionAppliesExamples : carryingExceptionApplies true true = true ∧ carryingExceptionApplies true false = false := by decide

example : carryingExceptionApplies true true = true := by decide
example : carryingExceptionApplies true false = false := by decide

/- 原文
第十二条　重点管理区实行犬只狂犬病强制免疫和养犬登记制度。
重点管理区内每户限养一只,超出限养数量的犬只不予办理登记。
重点管理区内不得饲养、繁殖、携带、经营禁养犬只。禁养犬只名录由市公安机关会同市农业农村部门确定，报市人民政府批准后向社会公布。盲人、肢体重残人士等饲养、携带导盲犬等扶助犬的除外。
-/

/- 重点管理区限养登记。超出每户一只限养数量的犬只不予登记 -/
def withinHouseholdLimit (dogCount : Nat) : Bool := decide (dogCount ≤ 1)

theorem householdDogLimitBoundary :
    withinHouseholdLimit 1 = true ∧ withinHouseholdLimit 2 = false := by decide

example : withinHouseholdLimit 1 = true := by decide
example : withinHouseholdLimit 2 = false := by decide

/- 原文
第十三条　一般管理区实行犬只狂犬病强制免疫制度。未经狂犬病免疫的犬只，不得饲养。
-/

/- 一般管理区饲养资格。一般管理区内饲养应满足免疫条件 -/
def meetsGeneralZoneKeepingRequirement (generalZone immunized : Bool) : Bool :=
  generalZone && immunized

theorem meetsGeneralZoneKeepingRequirementExamples : meetsGeneralZoneKeepingRequirement true true = true ∧ meetsGeneralZoneKeepingRequirement true false = false := by decide

example : meetsGeneralZoneKeepingRequirement true true = true := by decide
example : meetsGeneralZoneKeepingRequirement true false = false := by decide

/- 原文
第十五条　养犬人应当在犬只出生满九十日起十五日内，携带犬只至农业农村部门设置或者委托的免疫点注射狂犬病疫苗，取得犬类免疫证明；已取得犬类免疫证明的，养犬人应当在免疫有效期届满前，再次对犬只进行免疫。
-/

/- 免疫证明续期时序。已取得免疫证明的养犬人应在有效期届满前再次免疫 -/
def certificateRenewalTimely (hasCertificate renewedBeforeExpiry : Bool) : Bool :=
  hasCertificate && renewedBeforeExpiry

theorem certificateRenewalTimelyExamples : certificateRenewalTimely true true = true ∧ certificateRenewalTimely true false = false := by decide

example : certificateRenewalTimely true true = true := by decide
example : certificateRenewalTimely true false = false := by decide

/- 原文
第十七条　养犬登记遵循便民原则，公安机关应当利用在线政务服务平台为办理养犬登记、延续、变更、注销等手续提供便利，并会同农业农村部门实行免疫、登记的一站式便捷服务。
-/

/- 政务服务方式。公安机关提供在线平台便利，并会同农业农村部门提供一站式服务 -/
def dogRegistrationConvenience (onlinePlatform jointOneStopService : Bool) : Bool :=
  onlinePlatform && jointOneStopService

theorem dogRegistrationConvenienceExamples : dogRegistrationConvenience true true = true ∧ dogRegistrationConvenience true false = false := by decide

example : dogRegistrationConvenience true true = true := by decide
example : dogRegistrationConvenience true false = false := by decide

/- 原文
第十九条　个人申请养犬登记，应当携犬到公安机关办理，并提供以下材料：
（一）有效的犬类免疫证明；
（二）犬只近期正面、侧身彩色照片；
（三）养犬人身份证明；
（四）养犬人住所证明。
盲人、肢体重残人士等申请办理饲养导盲犬等扶助犬登记的，还应当提供公安机关要求提供的其他材料。
-/

/- 个人登记基础材料。携犬到公安机关并提供有效证明、照片、身份证明及住所证明 -/
def personalRegistrationMaterialsComplete (dogPresented certificate photos identity addressProof : Bool) : Bool :=
  dogPresented && certificate && photos && identity && addressProof

theorem personalRegistrationMaterialsCompleteExamples : personalRegistrationMaterialsComplete true true true true true = true ∧ personalRegistrationMaterialsComplete true true true true false = false := by decide

example : personalRegistrationMaterialsComplete true true true true true = true := by decide
example : personalRegistrationMaterialsComplete true true true true false = false := by decide

/- 原文
第二十二条　禁止冒用、伪造、变造、买卖与养犬和从事犬只经营活动相关的证件、证明。
以伪造、变造的犬类检疫合格证明、犬类免疫证明或者其他方式骗取公安机关作出的养犬登记无效。
-/

/- 骗取登记效力。以欺骗方式取得公安机关所作养犬登记无效 -/
def registrationInvalidForFraud (registrationIssued fraudulentAcquisition : Bool) : Bool :=
  registrationIssued && fraudulentAcquisition

theorem registrationInvalidForFraudExamples : registrationInvalidForFraud true true = true ∧ registrationInvalidForFraud true false = false := by decide

example : registrationInvalidForFraud true true = true := by decide
example : registrationInvalidForFraud true false = false := by decide

/- 原文
第二十三条　养犬登记证有效期为一年。期满需要继续养犬的，养犬人应当在有效期届满前三十日内持养犬登记证、有效的犬类免疫证明以及公安机关要求提供的其他材料办理养犬登记延续手续。
养犬人及其饲养犬只的客观情况发生变化，已不符合养犬条件或者养犬登记要求的，公安机关不予办理养犬登记延续手续，并注销其养犬登记，收回智能犬牌。
-/

/- 续办拒绝与注销条件。客观情况变化导致不符合养犬条件或登记要求的，不予延续并注销登记 -/
def renewalDeniedForChangedCircumstances (circumstancesChanged keepingEligible registrationEligible : Bool) : Bool :=
  circumstancesChanged && (!keepingEligible || !registrationEligible)

theorem renewalDeniedForChangedCircumstancesExamples : renewalDeniedForChangedCircumstances true true false = true ∧ renewalDeniedForChangedCircumstances true true true = false := by decide

example : renewalDeniedForChangedCircumstances true true false = true := by decide
example : renewalDeniedForChangedCircumstances true true true = false := by decide

/- 原文
第二十六条　公安机关应当建立养犬管理电子档案，记载下列信息：
（一）养犬人姓名、住址、联系方式、照片；
（二）犬只的品种、性别、出生时间、主要体貌特征和照片；
（三）养犬登记证、智能犬牌和电子识别标识的编号，及其发放、换发、补发、补植等情况；
（四）养犬登记延续、变更、注销等情况；
（五）犬只检疫、免疫情况；
（六）犬只绝育情况；
（七）养犬人因违法养犬行为受到的行政处罚记录；
（八）犬只伤人记录；
（九）需要记载的其他信息。
公安机关应当与农业农村、综合行政执法等部门实现犬只登记、免疫和监管等信息的共享，为社会公众提供相关管理和服务信息。
-/

/- 电子档案及部门共享。公安机关应建电子档案并与农业农村、综合行政执法等部门共享相关信息 -/
def recordsAndSharingComplete (electronicRecords interdepartmentalSharing : Bool) : Bool :=
  electronicRecords && interdepartmentalSharing

theorem recordsAndSharingCompleteExamples : recordsAndSharingComplete true true = true ∧ recordsAndSharingComplete true false = false := by decide

example : recordsAndSharingComplete true true = true := by decide
example : recordsAndSharingComplete true false = false := by decide

/- 原文
第三十七条　任何单位和个人发现犬只患有或者疑似患有狂犬病等犬类疫病的，应当立即向农业农村部门或者动物疫病预防控制机构报告；发现人员患有或者疑似患有狂犬病等人畜共患传染性疫病的，应当立即向卫生健康部门或者疾病预防控制机构报告。
接到报告的单位应当会同公安机关按照有关法律、法规的规定采取处理措施，防止疫情扩散。
-/

/- 疑似犬病报告受理机关。犬类疫病报告可以向农业农村部门或动物疫病预防控制机构提交 -/
def dogReportRecipient (agriculturalAuthority animalDiseaseControlAgency : Bool) : Bool :=
  agriculturalAuthority || animalDiseaseControlAgency

theorem dogReportRecipientExamples : dogReportRecipient false true = true ∧ dogReportRecipient false false = false := by decide

example : dogReportRecipient false true = true := by decide
example : dogReportRecipient false false = false := by decide

/- 原文
第四十条　违反本条例规定，在重点管理区内饲养犬只超过限养数量的，由公安机关责令限期改正，给予警告；逾期不改正的，没收超养犬只，每超养一只并处二千元的罚款。
-/

/- 逾期不改正罚款。在重点管理区超限饲养且逾期未改正，每超养一只并处罚款二千元 -/
def lateExcessFine (excessDogs : Nat) (uncorrectedAfterDeadline : Bool) : Nat :=
  if uncorrectedAfterDeadline then excessDogs * 2000 else 0

theorem lateExcessFineTest :
    lateExcessFine 2 true = 4000 ∧ lateExcessFine 2 false = 0 := by decide

example : lateExcessFine 2 true = 4000 := by decide
example : lateExcessFine 2 false = 0 := by decide

/- 原文
第四十二条　违反本条例规定，养犬人未对犬只进行狂犬病免疫或者无有效犬类免疫证明的，由农业农村部门依照动物防疫法律、法规的规定进行处罚。
-/

/- 处罚主管部门条件。未免疫或无有效免疫证明时，由农业农村部门依有关规定处罚 -/
def agriculturalAuthorityPenaltyReferral (immunized validCertificate : Bool) : Bool :=
  !immunized || !validCertificate

theorem agriculturalAuthorityPenaltyReferralExamples : agriculturalAuthorityPenaltyReferral true false = true ∧ agriculturalAuthorityPenaltyReferral true true = false := by decide

example : agriculturalAuthorityPenaltyReferral true false = true := by decide
example : agriculturalAuthorityPenaltyReferral true true = false := by decide

/- 原文
第五十一条　违法行为人未按照本条例规定履行行政处罚决定的，有关部门可以将其违法信息录入本市公共信用信息服务平台。
-/

/- 信用信息平台记录。未履行依条例作出的行政处罚决定时，有关部门可录入违法信息 -/
def creditEntryAuthorized (decisionUnderOrdinance performed : Bool) : Bool :=
  decisionUnderOrdinance && !performed

theorem creditEntryAuthorizedExamples : creditEntryAuthorized true false = true ∧ creditEntryAuthorized true true = false := by decide

example : creditEntryAuthorized true false = true := by decide
example : creditEntryAuthorized true true = false := by decide

/- 原文
第五十四条　本条例自2021年1月1日起施行，2008年2月9日海口市第十四届人民代表大会常务委员会第十一次会议通过的《海口市城市养犬管理条例》同时废止。
-/

/- 施行日。自2021年1月1日起施行且原条例同日废止，日期以年月日整数表示。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def dogOrdinanceCommencement (date : Nat) : Bool := decide (20210101 ≤ date)

theorem dogOrdinanceCommencementBoundary : dogOrdinanceCommencement 20210101 = true ∧ dogOrdinanceCommencement 20201231 = false := by decide

example : dogOrdinanceCommencement 20210101 = true := by decide
example : dogOrdinanceCommencement 20201231 = false := by decide

end LocalLaw.«海南省».«海口市».«海口市养犬管理条例»
