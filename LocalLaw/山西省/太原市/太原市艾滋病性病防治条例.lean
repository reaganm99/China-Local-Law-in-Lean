import Std

/- 《太原市艾滋病性病防治条例》
太原市人民代表大会常务委员会 · 索引公布日 2017-12-04，施行日 2017-12-04
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
-/

namespace LocalLaw.«山西省».«太原市».«太原市艾滋病性病防治条例»

/- 原文
第三十九条　农业、民政、财政等有关部门以及工会、共青团、妇联等社会团体应当扶持有劳动能力的艾滋病病毒感染者和艾滋病病人，从事力所能及的生产劳动。
-/

/- 有关部门及社会团体的生产劳动扶持。条文所列部门及团体应扶持有劳动能力的艾滋病病毒感染者及病人从事力所能及的生产劳动 -/
def workSupportRequired
    (listedBody hasHiv hasAids canWork : Bool) : Bool :=
  listedBody && (hasHiv || hasAids) && canWork

theorem workSupportDutyApplies
    (listedBody hasHiv hasAids canWork : Bool)
    (body : listedBody = true) (status : (hasHiv || hasAids) = true)
    (ability : canWork = true) :
    workSupportRequired listedBody hasHiv hasAids canWork = true := by
  simp [workSupportRequired, body, status, ability]

example : workSupportRequired true false true true = true := by decide
example : workSupportRequired true true false false = false := by decide

/- 原文
第四十一条　任何单位和个人不得歧视艾滋病病毒感染者和艾滋病病人及其家属，不得侵犯艾滋病病毒感染者、艾滋病病人及其家属依法享有的医疗服务、劳动就业、学习和参加社会活动的权利。
-/

/- 依法享有的社会活动权利。任何单位和个人均不得侵犯艾滋病病毒感染者、病人或其家属依法享有的参加社会活动的权利 -/
def socialParticipationInfringementProhibited
    (hasHiv hasAids familyMember lawfulRight infringes : Bool) : Bool :=
  (hasHiv || hasAids || familyMember) && lawfulRight && infringes

theorem socialParticipationRightProtected
    (hasHiv hasAids familyMember lawfulRight infringes : Bool)
    (covered : (hasHiv || hasAids || familyMember) = true)
    (right : lawfulRight = true) (act : infringes = true) :
    socialParticipationInfringementProhibited
      hasHiv hasAids familyMember lawfulRight infringes = true := by
  simp [socialParticipationInfringementProhibited, covered, right, act]

example : socialParticipationInfringementProhibited false false true true true = true := by decide
example : socialParticipationInfringementProhibited false false true false true = false := by decide

end LocalLaw.«山西省».«太原市».«太原市艾滋病性病防治条例»


/- 《太原市艾滋病性病防治条例》
太原市人民代表大会常务委员会 · 索引公布日 2017-12-04，施行日 2017-12-04
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
-/

namespace LocalLaw.«山西省».«太原市».«太原市艾滋病性病防治条例».Extra3

/- 原文
第三条　本条例所称艾滋病，是指人类免疫缺陷病毒（艾滋病病毒）引起的获得性免疫缺陷综合征。
本条例所称性病，是指除艾滋病之外的淋病、梅毒、非淋菌性尿道炎、尖锐湿疣、软下疳、生殖器疱疹、性病性淋巴肉芽肿以及国家规定的其他性传播疾病。
-/

/- 法律定义。艾滋病系法定综合征；性病为艾滋病之外的法定列举疾病。 -/
def diseaseClassification3 (aidsSyndrome linkedToHiv otherCaseIsAids listedOrNationalSti : Bool) : Bool := (aidsSyndrome && linkedToHiv) || (!otherCaseIsAids && listedOrNationalSti)
theorem diseaseClassification3Positive : diseaseClassification3 false false false true = true := rfl
example : diseaseClassification3 false false false true = true := rfl
example : diseaseClassification3 false false true false = false := rfl

/- 原文
第十八条　医疗机构和采供血机构应当对人体组织、器官、骨髓、细胞、精液、血液的捐献者和受捐者进行艾滋病病毒抗体检测。
艾滋病病毒感染者和艾滋病病人不得捐献人体组织、器官、骨髓、细胞、精液或者血液。但是，用于艾滋病防治科研、教学的除外。
-/

/- 第二款行政限制。感染者和病人不得捐献所列人体材料，依法用于科研教学的除外。 -/
def donationAdministrativeBan18 (infectedPerson aidsPatient coveredDonation aidsResearchOrEducation : Bool) : Bool := (infectedPerson || aidsPatient) && coveredDonation && !aidsResearchOrEducation
theorem donationAdministrativeBan18Positive : donationAdministrativeBan18 false true true false = true := rfl
example : donationAdministrativeBan18 false true true false = true := rfl
example : donationAdministrativeBan18 false true true true = false := rfl

/- 原文
第二十条　艾滋病病毒感染者、艾滋病病人登记结婚的，应当向对方说明患病或者感染的事实，并到医疗保健机构接受医学指导。
-/

/- 行政告知义务。登记结婚时告知对方并到医疗保健机构接受指导。 -/
def marriageHealthDisclosure20 (infectedPerson aidsPatient marriageRegistration disclosure healthGuidance : Bool) : Bool := (infectedPerson || aidsPatient) && marriageRegistration && disclosure && healthGuidance
theorem marriageHealthDisclosure20Positive : marriageHealthDisclosure20 false true true true true = true := rfl
example : marriageHealthDisclosure20 false true true true true = true := rfl
example : marriageHealthDisclosure20 false true true false true = false := rfl

/- 原文
第二十一条　医疗机构、疾病预防控制机构、科学研究机构对用于艾滋病诊断治疗研究的检验、医疗器械应当按规定消毒，做好污染物品的消毒处理。
-/

/- 行政主体与合规。列举机构依法履行艾滋病诊疗研究器械和污染物的消毒管理义务。 -/
def facilityDisinfectionDuty21 (medicalInstitution diseaseControl researchOrganization coveredEquipment regulatoryTreatment : Bool) : Bool := (medicalInstitution || diseaseControl || researchOrganization) && coveredEquipment && regulatoryTreatment
theorem facilityDisinfectionDuty21Positive : facilityDisinfectionDuty21 false false true true true = true := rfl
example : facilityDisinfectionDuty21 false false true true true = true := rfl
example : facilityDisinfectionDuty21 false false true true false = false := rfl

/- 原文
第三十条　医疗机构、采供血机构发现艾滋病病毒感染者、艾滋病病人和性病病人，应当依法及时向当地疾病预防控制机构报告。
-/

/- 全文。发现法定病例，医疗及采供血机构依法及时报当地疾控。 -/
def localHealthReporting30 (medicalInstitution bloodService coveredDiagnosisFound promptlyReportedToLocalDiseaseControl : Bool) : Bool := (medicalInstitution || bloodService) && coveredDiagnosisFound && promptlyReportedToLocalDiseaseControl
theorem localHealthReporting30Positive : localHealthReporting30 false true true true = true := rfl
example : localHealthReporting30 false true true true = true := rfl
example : localHealthReporting30 false true true false = false := rfl

/- 原文
第三十七条　对自愿进行艾滋病病毒抗体检测的人员实行免费咨询。对自愿并以实名进行艾滋病病毒抗体检测的人员予以免费。
-/

/- 检测免费资格。自愿检测享免费咨询，实名自愿检测者免检测费。 -/
def voluntaryHealthFeeWaiver37 (voluntary namedApplicant coveredTest : Bool) : Bool := voluntary && namedApplicant && coveredTest
def voluntaryHealthConsultationFree37 (voluntary coveredTest : Bool) : Bool :=
  voluntary && coveredTest

example : voluntaryHealthConsultationFree37 true true = true := rfl
example : voluntaryHealthConsultationFree37 false true = false := rfl

theorem voluntaryHealthFeeWaiver37Positive : voluntaryHealthFeeWaiver37 true true true = true := rfl
example : voluntaryHealthFeeWaiver37 true true true = true := rfl
example : voluntaryHealthFeeWaiver37 true false true = false := rfl

end LocalLaw.«山西省».«太原市».«太原市艾滋病性病防治条例».Extra3
