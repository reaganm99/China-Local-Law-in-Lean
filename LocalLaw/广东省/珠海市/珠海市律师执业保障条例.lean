import Std

/- 《珠海市律师执业保障条例》
珠海市人民代表大会常务委员会 · 索引公布日 2003-12-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c
-/

namespace LocalLaw.«广东省».«珠海市».«珠海市律师执业保障条例»

/- 原文
第六条　律师有依法参与管理国家和社会事务的权利，为地方立法、政府决策和社会事务的管理提出意见和建议。
-/

/- 地方治理建议。律师可依法为地方立法、政府决策或社会事务管理提出建议。 -/
def mayAdvise (lawyer lawful legislation governmentDecision socialManagement : Bool) : Bool :=
  lawyer && lawful && (legislation || governmentDecision || socialManagement)

theorem lawyerMayAdviseOnLegislation (governmentDecision socialManagement : Bool) :
    mayAdvise true true true governmentDecision socialManagement = true := rfl

example : mayAdvise true true false false true = true := rfl
example : mayAdvise true true false false false = false := rfl

/- 原文
第十条　律师办理诉讼、仲裁代理或者非诉讼业务，可以向工商、公安、国土、建设、税务、海关、劳动和社会保障、卫生、技术监督等部门以及房产、车辆等管理单位调查与所承办业务有关的情况，查阅、摘抄、复制与所承办业务有关的材料，有关单位和经办人员应当给予配合和协助，但涉及法律、法规、规章规定的个人隐私、商业秘密、国家秘密、国家安全等不宜公开的材料除外。对获取的材料，律师不得在该委托业务之外使用。
律师要求确认所复制的材料来源的，有关单位应当予以确认。
-/

/- 材料调查与用途。承办业务范围内的调查和资料请求触发协助义务，但依法不宜公开的材料除外。获取的材料不得在该委托之外使用。 -/
def mustAssist (coveredBusiness relevant legallyNonpublic : Bool) : Bool :=
  coveredBusiness && relevant && !legallyNonpublic

def outsideMandateProhibited (obtainedForCase withinEntrustment : Bool) : Bool :=
  obtainedForCase && !withinEntrustment

theorem restrictedMaterialExcluded : mustAssist true true true = false := rfl

example : mustAssist true true false = true := rfl
example : outsideMandateProhibited true false = true := rfl
example : outsideMandateProhibited true true = false := rfl

/- 原文
第十一条　律师向有关单位调查时只需出示下列证件：
（一）授权委托书；
（二）律师执业证书；
（三）律师事务所介绍信。
-/

/- 调查证件。证件须包括授权委托书、律师执业证书及律师事务所介绍信。 -/
def investigationDocuments (authorization license introduction : Bool) : Bool :=
  authorization && license && introduction

theorem missingIntroductionFails (authorization license : Bool) :
    investigationDocuments authorization license false = false := by
  simp [investigationDocuments]

example : investigationDocuments true true true = true := rfl
example : investigationDocuments true false true = false := rfl

end LocalLaw.«广东省».«珠海市».«珠海市律师执业保障条例»


/- 《珠海市律师执业保障条例》
珠海市人民代表大会常务委员会 · 索引公布日 2003-12-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c
-/

namespace LocalLaw.«广东省».«珠海市».«珠海市律师执业保障条例».Extra12

/- 原文
第十二条　律师在刑事案件犯罪嫌疑人被侦查机关讯问后或者采取强制措施之日起，可以接受犯罪嫌疑人的聘请，为其提供法律咨询，代理申诉、控告，为被逮捕的犯罪嫌疑人申请取保候审。
-/

/- 全条。刑事案件中，嫌疑人经讯问后或自采取强制措施之日起可聘请律师，服务包括法律咨询、代理申诉控告及为已被逮捕的嫌疑人申保 -/
inductive CriminalLegalService where
  | consultation | complaintRepresentation | accusationRepresentation | bailApplication
  deriving DecidableEq

def criminalRetainerAllowed (criminalCase alreadyInterrogated
    coerciveMeasureInEffectByDate : Bool) : Bool :=
  criminalCase && (alreadyInterrogated || coerciveMeasureInEffectByDate)

def serviceUnderArticle12 (criminalCase alreadyInterrogated
    coerciveMeasureInEffectByDate suspectArrested : Bool) (service : CriminalLegalService) :
    Bool :=
  criminalRetainerAllowed criminalCase alreadyInterrogated coerciveMeasureInEffectByDate &&
    (service != .bailApplication || suspectArrested)

theorem bailApplicationRequiresArrest (criminal interrogated coercive : Bool) :
    serviceUnderArticle12 criminal interrogated coercive false .bailApplication = false := by
  simp [serviceUnderArticle12]

example : serviceUnderArticle12 true false true true .bailApplication = true := rfl
example : serviceUnderArticle12 true false false false .consultation = false := rfl

/- 原文
第十三条　对侦查阶段已办理委托手续的案件，受委托律师可以向犯罪嫌疑人提供法律咨询，包括解释、说明刑事诉讼法律及刑事法律的有关规定；附带民事诉讼的，解释、说明民事诉讼法律及民事法律的有关规定。
-/

/- 全条。侦查阶段已经办理委托手续时律师可提供法律咨询，说明刑事诉讼法和刑事法律，附带民事诉讼时还可说明民事诉讼法和民事法律 -/
inductive ConsultationSubject where
  | criminalProcedure | criminalLaw | civilProcedure | civilLaw
  deriving DecidableEq

def consultationUnderArticle13 (investigation engaged ancillaryCivilAction : Bool)
    (subject : ConsultationSubject) : Bool :=
  investigation && engaged && (match subject with
    | .criminalProcedure | .criminalLaw => true
    | .civilProcedure | .civilLaw => ancillaryCivilAction)

theorem criminalConsultationAvailableWithoutCivilClaim :
    consultationUnderArticle13 true true false .criminalLaw = true := rfl

example : consultationUnderArticle13 true true true .civilProcedure = true := rfl
example : consultationUnderArticle13 true true false .civilLaw = false := rfl

/- 原文
第十四条　侦查阶段已办理委托手续的案件，受委托律师可以向犯罪嫌疑人了解案件情况，包括犯罪嫌疑人的基本情况，犯罪嫌疑人是否实施或者参与以及怎样实施或者参与所涉嫌的犯罪、办案程序是否合法、其人身权利是否受到侵犯等内容。
-/

/- 全条中的列明事项。侦查阶段已办理委托的律师可向嫌疑人询问其基本情况、是否和如何实施或参与涉嫌犯罪、程序是否合法及人身权利是否被侵犯 -/
inductive StatedInquiryTopic where
  | suspectBackground | participationInAllegedCrime | mannerOfAllegedParticipation
  | legalityOfProcedure | infringementOfPersonalRights

def canAskAboutCase (investigation representationFormalitiesComplete : Bool)
    (_topic : StatedInquiryTopic) : Bool :=
  investigation && representationFormalitiesComplete

theorem inquiryRequiresRepresentationFormalities (investigation : Bool)
    (topic : StatedInquiryTopic) : canAskAboutCase investigation false topic = false := by
  simp [canAskAboutCase]

example : canAskAboutCase true true .legalityOfProcedure = true := rfl
example : canAskAboutCase false true .suspectBackground = false := rfl

/- 原文
第十六条　在侦查阶段，律师会见在押的犯罪嫌疑人，侦查机关根据案件情况和需要可以派员在场，但不得妨碍律师依法会见。在审查起诉和审判阶段，辩护律师会见在押的犯罪嫌疑人、被告人时，人民检察院、人民法院不派员在场。
-/

/- 全条。侦查机关可依案情和需要派员参加律师会见在押嫌疑人，但不得妨碍依法会见；审查起诉和审判阶段，辩护律师会见在押嫌疑人或被告人时，检察院和法院不派员在场 -/
inductive MeetingAuthority where
  | investigativeAgency | procuratorate | court
  deriving DecidableEq

inductive ProceedingStage where
  | investigation | prosecutionReview | trial
  deriving DecidableEq

def investigationAttendancePermitted (authority : MeetingAuthority) (stage : ProceedingStage)
    (detainedSuspect caseCircumstancesAndNeed obstructsLawfulMeeting : Bool) : Bool :=
  (authority == .investigativeAgency && stage == .investigation) &&
    detainedSuspect && caseCircumstancesAndNeed && !obstructsLawfulMeeting

def attendanceBarred (authority : MeetingAuthority) (stage : ProceedingStage)
    (defenceLawyer detainedSuspectOrDefendant : Bool) : Bool :=
  (stage == .prosecutionReview || stage == .trial) &&
    (authority == .procuratorate || authority == .court) &&
    defenceLawyer && detainedSuspectOrDefendant

theorem investigativeAttendanceCannotObstructMeeting :
    investigationAttendancePermitted .investigativeAgency .investigation true true true =
      false := rfl

example : investigationAttendancePermitted .investigativeAgency .investigation true true false =
    true := rfl
example : attendanceBarred .court .trial true true = true := rfl
example : attendanceBarred .procuratorate .investigation true true = false := rfl

/- 原文
第二十三条　在法庭审理过程中，辩护律师有理由认为在侦查、审查起诉阶段公安机关、人民检察院收集的证明被告无罪或者罪轻的证据材料需要在法庭上出示的，可以申请人民法院向人民检察院调取该证据材料。
-/

/- 全条。审理过程中辩护律师有理由认为公安或检察机关在侦查或审查起诉阶段收集的无罪或罪轻证据需当庭出示时，可申请法院向检察院调取 -/
inductive EvidenceCollector where
  | publicSecurity | procuratorate | other
  deriving DecidableEq

inductive CollectionStage where
  | investigation | prosecutionReview | trial
  deriving DecidableEq

inductive Article23Showing where
  | innocence | lesserCulpability | other
  deriving DecidableEq

def mayAskCourtToObtainFromProcuratorate (duringTrial defenceLawyer
    reasonForCourtPresentation : Bool) (collector : EvidenceCollector)
    (stage : CollectionStage) (showing : Article23Showing) : Bool :=
  duringTrial && defenceLawyer && reasonForCourtPresentation &&
    (collector == .publicSecurity || collector == .procuratorate) &&
    (stage == .investigation || stage == .prosecutionReview) &&
    (showing == .innocence || showing == .lesserCulpability)

theorem mitigatingEvidenceSupportsRequest :
    mayAskCourtToObtainFromProcuratorate true true true .publicSecurity
      .investigation .lesserCulpability = true := rfl

example : mayAskCourtToObtainFromProcuratorate true true true .procuratorate
    .prosecutionReview .innocence = true := rfl
example : mayAskCourtToObtainFromProcuratorate true true false .procuratorate
    .prosecutionReview .innocence = false := rfl

end LocalLaw.«广东省».«珠海市».«珠海市律师执业保障条例».Extra12
