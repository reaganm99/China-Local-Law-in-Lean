import Std

/- 《太原市动物和动物产品检疫条例》
太原市人民代表大会常务委员会 · 索引公布日 2025-04-02，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
-/

namespace LocalLaw.«山西省».«太原市».«太原市动物和动物产品检疫条例»

/- 原文
第六条　市、县（市、区）人民政府应当对在动物、动物产品检疫工作中做出突出成绩和贡献的单位、个人，以及提供动物、动物产品检疫重大违法案件线索或者证据的举报人，按照国家有关规定给予表彰和奖励。
-/

/- 表彰奖励对象。单位或个人在检疫工作中做出突出成绩和贡献，或者举报人提供重大违法案件的线索或证据时，属于按国家有关规定予以表彰奖励的对象 -/
def recognitionEligible (unitOrIndividual outstandingPerformance outstandingContribution
    reporter majorCase clue evidence : Bool) : Bool :=
  (unitOrIndividual && outstandingPerformance && outstandingContribution) ||
    (reporter && majorCase && (clue || evidence))

theorem recognitionEligible_iff
    (unitOrIndividual outstandingPerformance outstandingContribution reporter majorCase clue evidence : Bool) :
    recognitionEligible unitOrIndividual outstandingPerformance outstandingContribution
      reporter majorCase clue evidence = true ↔
      (unitOrIndividual = true ∧ outstandingPerformance = true ∧ outstandingContribution = true) ∨
      (reporter = true ∧ majorCase = true ∧ (clue = true ∨ evidence = true)) := by
  simp [recognitionEligible, and_assoc]

example : recognitionEligible false false false true true false true = true := by decide
example : recognitionEligible true true false true false true true = false := by decide

/- 原文
第八条　市、县（市、区）人民政府农业农村主管部门应当加强动物检疫申报点的建设，制定动物检疫申报点建设计划，经本级人民政府批准后实施。
乡（镇）人民政府、街道办事处按照动物检疫申报点建设计划，做好相关工作。
-/

/- 申报点建设计划审批。市县农业农村主管部门制定的建设计划须经本级人民政府批准后实施 -/
def implementationPrerequisites (planPrepared approvedBySameLevelGovernment : Bool) : Bool :=
  planPrepared && approvedBySameLevelGovernment

theorem implementationPrerequisites_iff (prepared approved : Bool) :
    implementationPrerequisites prepared approved = true ↔
      prepared = true ∧ approved = true := by
  simp [implementationPrerequisites]

example : implementationPrerequisites true true = true := by decide
example : implementationPrerequisites true false = false := by decide

end LocalLaw.«山西省».«太原市».«太原市动物和动物产品检疫条例»


/- 《太原市动物和动物产品检疫条例》
太原市人民代表大会常务委员会 · 索引公布日 2025-04-02，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
-/

namespace LocalLaw.«山西省».«太原市».«太原市动物和动物产品检疫条例».Extra10

/- 原文
第十条　动物检疫申报点应当建立申报检疫档案，真实完整记录申报检疫情况。
-/

/- 全文。检疫申报点建档并真实完整记录。 -/
def quarantineStationRecords10 (quarantineApplicationStation recordsKept truthful complete : Bool) : Bool := quarantineApplicationStation && recordsKept && truthful && complete
theorem quarantineStationRecords10Positive : quarantineStationRecords10 true true true true = true := rfl
example : quarantineStationRecords10 true true true true = true := rfl
example : quarantineStationRecords10 true true true false = false := rfl

/- 原文
第十二条　申报检疫的，应当提交检疫申报单以及国家、省规定的其他材料，并对申报材料的真实性负责。
申报检疫采取在申报点填报或者通过传真、电子数据交换等方式申报。
-/

/- 全文。检疫申报须交表及其他法定材料，对真实性负责。 -/
def quarantineSubmission12 (quarantineApplicant applicationForm otherRequiredMaterials truthfulness : Bool) : Bool := quarantineApplicant && applicationForm && otherRequiredMaterials && truthfulness
theorem quarantineSubmission12Positive : quarantineSubmission12 true true true true = true := rfl
example : quarantineSubmission12 true true true true = true := rfl
example : quarantineSubmission12 true true true false = false := rfl

/- 原文
第十四条　出售或者运输的动物、动物产品，经所在地市、县（市、区）动物卫生监督机构的官方兽医检疫合格后，方可离开产地。
-/

/- 全文。出售运输的动物动物产品须所在地机构官方兽医检疫合格才离开产地。 -/
def originRelease14 (animalOrAnimalProduct soldOrTransported officialLocalVeterinarian passedQuarantine : Bool) : Bool := (animalOrAnimalProduct && soldOrTransported) && officialLocalVeterinarian && passedQuarantine
theorem originRelease14Positive : originRelease14 true true true true = true := rfl
example : originRelease14 true true true true = true := rfl
example : originRelease14 true true false true = false := rfl

/- 原文
第十五条　出售或者运输的动物，经检疫符合下列条件的，出具动物检疫合格证明：
（一）来自非封锁区及未发生相关动物疫情的饲养场（户）；
（二）来自符合风险分级管理有关规定的饲养场（户）；
（三）申报材料符合检疫规程规定；
（四）畜禽标识符合规定；
（五）按照规定已进行强制免疫，并在有效保护期内；
（六）临床检查健康；
（七）需要进行实验室疫病检测的，检测结果合格。
出售、运输的种用动物精液、卵、胚胎、种蛋，经检疫其种用动物饲养场符合第一款第一项规定，申报材料符合第一款第三项规定，供体动物符合第一款第四项、第五项、第六项、第七项规定的，出具动物检疫合格证明。
出售、运输的生皮、原毛、绒、血液、角等产品，经检疫其饲养场（户）符合第一款第一项规定，申报材料符合第一款第三项规定，供体动物符合第一款第四项、第五项、第六项、第七项规定，且按规定消毒合格的，出具动物检疫合格证明。
-/

/- 第一款证明资格。出售运输动物符合来源、材料、标识、免疫保护期及法定合格条件后出具证明。 -/
def animalQuarantineCertificate15 (soldOrTransportedAnimal authorizedOrigin riskTierCompliance validDocuments markingCompliance legalImmunizationProof clinicalClearance laboratoryTestRequired laboratoryTestPassed : Bool) : Bool := soldOrTransportedAnimal && authorizedOrigin && riskTierCompliance && validDocuments && markingCompliance && legalImmunizationProof && clinicalClearance && (!laboratoryTestRequired || laboratoryTestPassed)
theorem animalQuarantineCertificate15Positive : animalQuarantineCertificate15 true true true true true true true false false = true := rfl
example : animalQuarantineCertificate15 true true true true true true true false false = true := rfl
example : animalQuarantineCertificate15 true true true true true true true true false = false := rfl
example : animalQuarantineCertificate15 true true true true true true true true true = true := rfl
example : animalQuarantineCertificate15 true true true false true true true false false = false := rfl

/- 原文
第十七条　官方兽医应当做好产地检疫记录档案，详细登记货主姓名、地址、检疫申报时间、检疫时间、检疫地点、检疫动物种类、数量及用途、检疫处理、检疫证明编号等，并由货主签名。
-/

/- 全文。官方兽医记录产地检疫法定信息并由货主签名。 -/
def quarantineRecordSignature17 (officialVeterinarian originRecord statutoryRecordFields ownerSignature : Bool) : Bool := officialVeterinarian && originRecord && statutoryRecordFields && ownerSignature
theorem quarantineRecordSignature17Positive : quarantineRecordSignature17 true true true true = true := rfl
example : quarantineRecordSignature17 true true true true = true := rfl
example : quarantineRecordSignature17 true true true false = false := rfl

/- 原文
第十八条　经航空、铁路、道路运出产地的动物、动物产品，托运人托运时应当提供动物卫生监督机构出具的动物检疫合格证明。没有动物检疫合格证明的，承运人不得承运。
-/

/- 全文。动物及产品航空铁路公路托运须提供检疫证，否则禁止承运。 -/
def carrierQuarantineCondition18 (air rail road animalOrAnimalProduct quarantineCertificate : Bool) : Bool := (air || rail || road) && animalOrAnimalProduct && quarantineCertificate
theorem carrierQuarantineCondition18Positive : carrierQuarantineCondition18 false false true true true = true := rfl
example : carrierQuarantineCondition18 false false true true true = true := rfl
example : carrierQuarantineCondition18 false false true true false = false := rfl

/- 原文
第二十一条　进入屠宰加工场所的动物应当附有动物检疫合格证明，并佩戴畜禽标识。
-/

/- 全文。入屠宰加工场所须动物检疫证明及畜禽标识。 -/
def slaughterEntryDocuments21 (animalsEnterSlaughterSite animalQuarantineCertificate livestockMarking : Bool) : Bool := animalsEnterSlaughterSite && animalQuarantineCertificate && livestockMarking
theorem slaughterEntryDocuments21Positive : slaughterEntryDocuments21 true true true = true := rfl
example : slaughterEntryDocuments21 true true true = true := rfl
example : slaughterEntryDocuments21 true true false = false := rfl

/- 原文
第二十二条　屠宰加工场所应当执行动物入场查验登记、待宰巡查等制度，查验动物检疫合格证明和畜禽标识，开展动物疫病、违禁药品、非法添加物、肉品水分等检测，并接受驻场官方兽医监督。
-/

/- 行政检查和监督。加工场执行入场查验、证牌核对并接受官方兽医监督。 -/
def slaughterDocumentation22 (slaughterFacility entryVerificationRecords certificateAndMarkChecked acceptsOfficialOversight : Bool) : Bool := slaughterFacility && entryVerificationRecords && certificateAndMarkChecked && acceptsOfficialOversight
theorem slaughterDocumentation22Positive : slaughterDocumentation22 true true true true = true := rfl
example : slaughterDocumentation22 true true true true = true := rfl
example : slaughterDocumentation22 true true true false = false := rfl

/- 原文
第三十七条　官方兽医实施动物、动物产品检疫工作时，应当持有官方兽医证，并对检疫结果负责。
-/

/- 全文。官方兽医检疫须持证对结果负责。 -/
def veterinarianCredentials37 (officialVeterinarian conductsQuarantine credentialHeld responsibleForOutcome : Bool) : Bool := officialVeterinarian && conductsQuarantine && credentialHeld && responsibleForOutcome
theorem veterinarianCredentials37Positive : veterinarianCredentials37 true true true true = true := rfl
example : veterinarianCredentials37 true true true true = true := rfl
example : veterinarianCredentials37 true true false true = false := rfl

end LocalLaw.«山西省».«太原市».«太原市动物和动物产品检疫条例».Extra10
