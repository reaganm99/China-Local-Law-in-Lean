import Std

/- 《南阳市文明行为促进条例》
南阳市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
-/

namespace LocalLaw.«河南省».«南阳市».«南阳市文明行为促进条例»

/- 原文
第三十五条　市、县（市、区）精神文明建设指导委员会办事机构应当在每年3月第一周依法组织开展新时代文明实践推动周活动。
市、县（市、区）精神文明建设指导委员会办事机构应当会同新闻媒体及有关部门对社会反响强烈、群众反映集中的不文明行为予以曝光，但涉及未成年人个人信息、个人隐私、国家秘密、商业秘密及法律规定不得曝光的信息除外。
-/

/- 曝光义务及信息例外。限于该条第二款，合取两项社会反映条件，并逐项检查五类不得曝光的信息例外。 -/
def disclosureRequired
    (strongPublicReaction concentratedReports minorsInformation privacy
      stateSecret tradeSecret otherwiseProtected : Bool) : Bool :=
  strongPublicReaction && concentratedReports &&
    !(minorsInformation || privacy || stateSecret || tradeSecret || otherwiseProtected)

theorem minorsInformationPrecludesDisclosureDuty
    (privacy stateSecret tradeSecret otherwiseProtected : Bool) :
    disclosureRequired true true true privacy stateSecret tradeSecret otherwiseProtected = false := rfl

example : disclosureRequired true true false false false false false = true := rfl
example : disclosureRequired true false false false false false false = false := rfl
example : disclosureRequired true true false false false true false = false := rfl

/- 原文
第三十六条　行政审批、公共资源交易、公用事业以及金融、邮政、通信、医院、交通、宾馆、商业等服务行业应当将文明行为促进工作纳入本行业窗口服务承诺，增强文明服务意识，提升服务质量。
-/

/- 窗口服务承诺。判断行政审批、公共资源交易、公用事业及条文列举的其他行业或同属适用范围的服务行业，是否将文明行为促进工作纳入窗口服务承诺。 -/
def windowCommitmentCompliant
    (administrativeApproval publicResourceTrading publicUtility otherCoveredService
      includesCivilConductPromotion : Bool) : Bool :=
  !(administrativeApproval || publicResourceTrading || publicUtility || otherCoveredService) ||
    includesCivilConductPromotion

theorem coveredWindowServiceNeedsCommitment
    (approval trading utility otherService : Bool)
    (covered : (approval || trading || utility || otherService) = true) :
    windowCommitmentCompliant approval trading utility otherService false = false := by
  unfold windowCommitmentCompliant
  rw [covered]
  rfl

example : windowCommitmentCompliant true false false false true = true := rfl
example : windowCommitmentCompliant false true false false false = false := rfl
example : windowCommitmentCompliant false false false false false = true := rfl

end LocalLaw.«河南省».«南阳市».«南阳市文明行为促进条例»


/- 《南阳市文明行为促进条例》
南阳市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
-/

namespace LocalLaw.«河南省».«南阳市».«南阳市文明行为促进条例».Extra43

/- 原文
第四十三条　城乡一体化示范区、高新技术产业开发区、官庄工区、鸭河工区和卧龙综合保税区等管委会根据市人民政府的授权，依据本条例做好本辖区文明行为促进工作。
-/

/- 城乡一体化示范区、高新技术产业开发区、官庄工区、鸭河工区和卧龙综合保税区等管委会。有关管委会根据市人民政府授权，依本条例在本辖区开展文明行为促进工作。 -/
inductive ZoneCommittee where
  | urbanRuralDemonstration
  | highTechDevelopment
  | guanzhuang
  | yahe
  | wolongBonded
  | otherCovered

def localPromotionImplemented (_committee : ZoneCommittee)
    (cityAuthorization ownJurisdiction followsRegulation : Bool) : Bool :=
  cityAuthorization && ownJurisdiction && followsRegulation

theorem committeeNeedsCityAuthorization (committee : ZoneCommittee) :
    localPromotionImplemented committee false true true = false := rfl

example : localPromotionImplemented .guanzhuang true true true = true := by decide
example : localPromotionImplemented .yahe true false true = false := by decide

end LocalLaw.«河南省».«南阳市».«南阳市文明行为促进条例».Extra43


/- 《南阳市文明行为促进条例》
南阳市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
-/

namespace LocalLaw.«河南省».«南阳市».«南阳市文明行为促进条例».Extra24

/- 原文
第二十四条　鼓励公民无偿献血，捐献造血干细胞、遗体、人体器官（组织），依法保障捐献者的合法权益。
-/

/- 全文。鼓励公民无偿献血及捐献造血干细胞、遗体、人体器官或组织，并依法保障捐献者合法权益。 -/
inductive DonationKind24 where
  | blood | hematopoieticCells | body | organOrTissue | other

def donationEncouraged24 (citizen unpaid : Bool) (kind : DonationKind24) : Bool :=
  citizen && (match kind with
    | .blood => unpaid
    | .hematopoieticCells | .body | .organOrTissue => true
    | .other => false)

def protectDonorRight24 (qualifiesAsDonor rightIsLawful : Bool) : Bool :=
  qualifiesAsDonor && rightIsLawful

theorem unpaidBloodEncouraged24 : donationEncouraged24 true true .blood = true := rfl
example : donationEncouraged24 true false .blood = false := rfl
example : donationEncouraged24 true false .body = true := rfl
example : protectDonorRight24 true true = true := rfl
example : protectDonorRight24 true false = false := rfl

end LocalLaw.«河南省».«南阳市».«南阳市文明行为促进条例».Extra24
