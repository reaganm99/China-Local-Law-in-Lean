import Std

/- 《兰州市药品和医疗器械流通监督管理条例》
兰州市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161280b78d44c58
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州市药品和医疗器械流通监督管理条例»

/- 原文
第一条　为了加强药品和医疗器械流通监督管理，保证药品和医疗器械质量，保障人体健康和生命安全，根据《中华人民共和国药品管理法》、《医疗器械监督管理条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的覆盖流通监督、质量保障和健康生命安全保障。立法目的覆盖流通监督、质量保障和健康生命安全保障 -/
def coversCirculationPurposes (oversight quality healthSafety : Bool) : Bool := oversight && quality && healthSafety
theorem coversCirculationPurposesExamples : coversCirculationPurposes true true true = true ∧ coversCirculationPurposes true false true = false := by decide
example : coversCirculationPurposes true true true = true := by decide
example : coversCirculationPurposes true false true = false := by decide

/- 原文
第十六条　药品使用单位向患者提供药品应当凭医师的处方，不得以开放式柜台自选、试用、义诊、义卖、咨询等方式销售或者变相销售药品。
药品使用单位的内设机构及人员不得私自采购、使用药品。
-/

/- 使用单位向患者供药须凭处方且禁止变相销售，内部不得私采私用。使用单位向患者供药须凭处方且禁止变相销售，内部不得私采私用 -/
def supplyMeetsControls (prescribed disguisedSale privatePurchase privateUse : Bool) : Bool := prescribed && !disguisedSale && !privatePurchase && !privateUse
theorem supplyMeetsControlsExamples : supplyMeetsControls true false false false = true ∧ supplyMeetsControls true true false false = false := by decide
example : supplyMeetsControls true false false false = true := by decide
example : supplyMeetsControls true true false false = false := by decide

/- 原文
第二十八条　药品和医疗器械经营企业和使用单位的从业人员应当符合有关法律法规的规定，具有相应的学历或者技术职称，参加有关行政主管部门组织的业务考核，其中直接接触药品和医疗器械的从业人员必须每年进行健康检查。
-/

/- 从业人员学历或技术职称及业务考核要求。从业人员学历或技术职称及业务考核要求 -/
def meetsPersonnelQualifications (education technicalTitle assessment : Bool) : Bool := (education || technicalTitle) && assessment
theorem meetsPersonnelQualificationsExamples : meetsPersonnelQualifications false true true = true ∧ meetsPersonnelQualifications true false false = false := by decide
example : meetsPersonnelQualifications false true true = true := by decide
example : meetsPersonnelQualifications true false false = false := by decide

/- 原文
第二十九条　药品和医疗器械的经营、使用不得有以下行为：
（一）出租、出借、转让经营许可和质量认证文件；
（二）采用搭售等方式向公众赠送处方药或者甲类非处方药；
（三）采用邮售、互联网交易的方式向公众销售处方药；
（四）不凭处方销售处方药；
（五）为从业人员或者他人以本企业的名义经营药品和医疗器械提供场所或者资质证明文件及票据等便利条件；
（六）以举办培训班和医疗保健讲座等方式，进行药品和医疗器械异地现货销售活动；
（七）以食品、保健品以及消毒、灭菌用品等非药品冒充药品销售使用；
（八）法律、法规禁止的其他行为。
-/

/- 第一项所列许可或认证文件不得出租、出借、转让。第一项所列许可或认证文件不得出租、出借、转让 -/
def prohibitedCredentialDisposal (licensedDocument rented lent transferred : Bool) : Bool := licensedDocument && (rented || lent || transferred)
theorem prohibitedCredentialDisposalExamples : prohibitedCredentialDisposal true false true false = true ∧ prohibitedCredentialDisposal false false true false = false := by decide
example : prohibitedCredentialDisposal true false true false = true := by decide
example : prohibitedCredentialDisposal false false true false = false := by decide

/- 原文
第三十二条　发布药品和医疗器械广告应当依法取得广告批准文号，广告内容应当以法定部门批准的说明书为准，不得擅自篡改。
-/

/- 广告须有批准文号并符合批准说明书且不得擅自篡改。广告须有批准文号并符合批准说明书且不得擅自篡改 -/
def advertisementMeetsControls (approval matchesInstructions unauthorizedAlteration : Bool) : Bool := approval && matchesInstructions && !unauthorizedAlteration
theorem advertisementMeetsControlsExamples : advertisementMeetsControls true true false = true ∧ advertisementMeetsControls true false false = false := by decide
example : advertisementMeetsControls true true false = true := by decide
example : advertisementMeetsControls true false false = false := by decide

/- 原文
第三十五条　药品和医疗器械经营企业同时经营其他商品的，应当将药品和医疗器械与其他商品隔离，并将药品和医疗器械分区域、分柜台储存、陈列，并设置明显标识。
-/

/- 兼营时隔离其他商品、分区分柜台储存陈列及设置明显标识。兼营时隔离其他商品、分区分柜台储存陈列及设置明显标识 -/
def meetsDisplaySeparation (otherGoods separated zones counters labels : Bool) : Bool := !otherGoods || (separated && zones && counters && labels)
theorem meetsDisplaySeparationExamples : meetsDisplaySeparation true true true true true = true ∧ meetsDisplaySeparation true true true false true = false := by decide
example : meetsDisplaySeparation true true true true true = true := by decide
example : meetsDisplaySeparation true true true false true = false := by decide

/- 原文
第四十八条　违反本条例第二十四条的规定，重复使用一次性医疗器械的，或者对应当销毁却未进行销毁的，由县级以上药监部门依照《医疗器械监督管理条例》第四十三条的规定处罚。
-/

/- 第二十四条所涉两类违规的处罚机关范围。第二十四条所涉两类违规的处罚机关范围 -/
def article48Enforcement (reuse failedRequiredDisposal countyOrAboveDrugRegulator : Bool) : Bool := (reuse || failedRequiredDisposal) && countyOrAboveDrugRegulator
theorem article48EnforcementExamples : article48Enforcement false true true = true ∧ article48Enforcement true false false = false := by decide
example : article48Enforcement false true true = true := by decide
example : article48Enforcement true false false = false := by decide

/- 原文
第四十九条　违反本条例第二十五条规定的，由县级以上药监部门责令停止经营和使用经检验不符合标准的医疗器械，限期改正；逾期不改正的，依照《医疗器械监督管理条例》第三十九条、第四十二条的规定处罚。
-/

/- 违反第二十五条且逾期未改才进入本条引用的处罚分支。违反第二十五条且逾期未改才进入本条引用的处罚分支 -/
def proceedsToArticle49Penalty (violation deadlinePassed corrected : Bool) : Bool := violation && deadlinePassed && !corrected
theorem proceedsToArticle49PenaltyExamples : proceedsToArticle49Penalty true true false = true ∧ proceedsToArticle49Penalty true true true = false := by decide
example : proceedsToArticle49Penalty true true false = true := by decide
example : proceedsToArticle49Penalty true true true = false := by decide

/- 原文
第五十二条　违反本条例第二十九条第（一）项、第（五）项规定的，依照《药品管理法》第八十二条的规定予以处罚。
-/

/- 第二十九条第一项或第五项违规触发援引的处罚。第二十九条第一项或第五项违规触发援引的处罚 -/
def article52PenaltyReferral (violatesFirst violatesFifth : Bool) : Bool := violatesFirst || violatesFifth
theorem article52PenaltyReferralExamples : article52PenaltyReferral false true = true ∧ article52PenaltyReferral false false = false := by decide
example : article52PenaltyReferral false true = true := by decide
example : article52PenaltyReferral false false = false := by decide

/- 原文
第五十九条　违反本条例第三十七条的规定，一年内不良从业记录五次以上的，由县级以上药监部门责令停业整顿。
-/

/- 因第三十七条违规一年内不良从业记录达到五次时责令停业整顿。因第三十七条违规一年内不良从业记录达到五次时责令停业整顿 -/
def poorRecordSuspension (violation : Bool) (annualRecords : Nat) : Bool := violation && decide (5 ≤ annualRecords)
theorem poorRecordSuspensionExamples : poorRecordSuspension true 5 = true ∧ poorRecordSuspension true 4 = false := by decide
example : poorRecordSuspension true 5 = true := by decide
example : poorRecordSuspension true 4 = false := by decide

/- 原文
第六十条　违反本条例规定，一年内被处以三次以上罚款的，由县级以上药监部门责令停业整顿。
-/

/- 因违反本条例一年内罚款达到三次时责令停业整顿。因违反本条例一年内罚款达到三次时责令停业整顿 -/
def repeatFineSuspension (violation : Bool) (annualFines : Nat) : Bool := violation && decide (3 ≤ annualFines)
theorem repeatFineSuspensionExamples : repeatFineSuspension true 3 = true ∧ repeatFineSuspension true 2 = false := by decide
example : repeatFineSuspension true 3 = true := by decide
example : repeatFineSuspension true 2 = false := by decide

/- 原文
第六十一条　药品和医疗器械经营企业和使用单位及其从业人员对药监部门作出的行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼，逾期不申请行政复议或者提起行政诉讼，又不履行行政处罚决定的，由作出行政处罚决定的机关申请人民法院强制执行。
-/

/- 复议诉讼期限届满且均未申请或提起又不履行时由原决定机关申请法院强制执行。复议诉讼期限届满且均未申请或提起又不履行时由原决定机关申请法院强制执行 -/
def maySeekCourtEnforcement (overdue reviewFiled suitFiled complied issuingBody : Bool) : Bool := overdue && !reviewFiled && !suitFiled && !complied && issuingBody
theorem maySeekCourtEnforcementExamples : maySeekCourtEnforcement true false false false true = true ∧ maySeekCourtEnforcement true false true false true = false := by decide
example : maySeekCourtEnforcement true false false false true = true := by decide
example : maySeekCourtEnforcement true false true false true = false := by decide

/- 原文
第六十二条　药监部门、其他有关部门及其工作人员，在药品和医疗器械流通监督管理工作中有下列行为的，由其上级主管机关或者监察机关依法给予行政处分；构成犯罪的，追究刑事责任：
（一）违反本条例第四十二条的规定，滥用本条例第二十七条职权的；
（二）违反本条例第三十一条、第三十二条的规定，对价格违法行为和广告违法行为查处不力的；
（三）违反本条例第三十七条、第四十一条的规定，对不良从业行为监管不力、对投诉举报处理不力的；
（四）其他滥用职权、徇私舞弊、玩忽职守的。
-/

/- 列举违规由上级主管机关或监察机关处分。列举违规由上级主管机关或监察机关处分 -/
def hasDisciplinaryJurisdiction (listedMisconduct superiorAuthority supervisoryBody : Bool) : Bool := listedMisconduct && (superiorAuthority || supervisoryBody)
theorem hasDisciplinaryJurisdictionExamples : hasDisciplinaryJurisdiction true false true = true ∧ hasDisciplinaryJurisdiction true false false = false := by decide
example : hasDisciplinaryJurisdiction true false true = true := by decide
example : hasDisciplinaryJurisdiction true false false = false := by decide

/- 原文
第六十三条　本条例所称的药品和医疗器械经营企业，是指依法成立并经营药品和医疗器械的批发企业和零售企业。
本条例所称的药品和医疗器械使用单位，是指依法成立并使用药品和医疗器械的医疗机构、计划生育技术服务机构、采供血机构、疾病预防控制机构、医疗美容保健机构和戒毒机构。
-/

/- 经营企业为依法成立且经营药品和医疗器械的批发或零售企业。经营企业为依法成立且经营药品和医疗器械的批发或零售企业 -/
def isCoveredDealer (lawfullyFormed tradesDrugsAndDevices wholesale retail : Bool) : Bool := lawfullyFormed && tradesDrugsAndDevices && (wholesale || retail)
theorem isCoveredDealerExamples : isCoveredDealer true true false true = true ∧ isCoveredDealer false true true false = false := by decide
example : isCoveredDealer true true false true = true := by decide
example : isCoveredDealer false true true false = false := by decide

end LocalLaw.«甘肃省».«兰州市».«兰州市药品和医疗器械流通监督管理条例»
