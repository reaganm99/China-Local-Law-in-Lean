import Std

/- 《徐州市无偿献血条例》
徐州市人民代表大会常务委员会 · 索引公布日 2022-01-20，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市无偿献血条例»

/- 原文
第四条　市、县（市）、区人民政府领导本行政区域内的献血工作，将献血工作纳入精神文明建设内容，保证献血工作经费，建立献血工作联席会议制度，组织开展献血宣传教育，协调有关部门共同做好献血工作。
市人民政府以及设立采供血分支机构的县（市）、区人民政府应当根据采供血服务规模合理配备人员、设施和设备。
-/

/- 第二款的人员、设施和设备配置职责。市人民政府和设立采供血分支机构的县（市）、区人民政府承担按服务规模合理配置的职责 -/
def hasAllocationDuty (isMunicipalGovernment hasBranch : Bool) : Bool :=
  isMunicipalGovernment || hasBranch

theorem cityGovernmentAlwaysHasAllocationDuty (hasBranch : Bool) :
    hasAllocationDuty true hasBranch = true := by
  rfl

example : hasAllocationDuty false true = true := by decide
example : hasAllocationDuty false false = false := by decide

/- 原文
第九条　报刊、广播、电视、网络等媒体单位应当每年有计划地做好献血公益宣传，免费发布献血公益广告，普及献血法律、法规和科学知识，并积极宣传献血先进事迹。
车站、机场、广场、公园、旅游景区、医院等公共场所的管理单位，应当利用其设置的宣传栏、公共视听载体开展献血公益宣传。
-/

/- 第二款列举的公共场所公益宣传。公共场所管理单位应利用其设置的宣传栏和公共视听载体开展宣传，按两类载体各自是否已经设置判断 -/
inductive PublicityMedium where
  | noticeboard
  | audiovisual

def coveredPublicityMedium (managesPublicVenue hasNoticeboard hasAudiovisual : Bool) :
    PublicityMedium → Bool
  | .noticeboard => managesPublicVenue && hasNoticeboard
  | .audiovisual => managesPublicVenue && hasAudiovisual

theorem installedNoticeboardIsCovered (hasAudiovisual : Bool) :
    coveredPublicityMedium true true hasAudiovisual .noticeboard = true := by
  rfl

example : coveredPublicityMedium true false true .audiovisual = true := by decide
example : coveredPublicityMedium true true false .audiovisual = false := by decide
example : coveredPublicityMedium false true true .noticeboard = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市无偿献血条例»


/- 《徐州市无偿献血条例》
徐州市人民代表大会常务委员会 · 索引公布日 2022-01-20，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市无偿献血条例».Extra6

/- 原文
第六条　市采供血机构是不以营利为目的的公益性组织，具体组织实施献血工作，负责血液的采集、检验、分离、储存和供应等工作，保障采血、供血安全。
-/

/- 机构性质及职责。市采供血机构是公益性非营利组织，负责组织实施献血，承担条文所列采供血管理职责并保障安全。 -/
def cityBloodServiceMandate (publicBenefitOrganization nonprofit organizesDonation responsibleForCollectionTestingSeparationStorageAndSupply ensuresCollectionAndSupplySafety : Bool) : Bool :=
  publicBenefitOrganization && nonprofit && organizesDonation && responsibleForCollectionTestingSeparationStorageAndSupply && ensuresCollectionAndSupplySafety

theorem cityBloodServiceMandateIff (publicBenefitOrganization nonprofit organizesDonation responsibleForCollectionTestingSeparationStorageAndSupply ensuresCollectionAndSupplySafety : Bool) :
    cityBloodServiceMandate publicBenefitOrganization nonprofit organizesDonation responsibleForCollectionTestingSeparationStorageAndSupply ensuresCollectionAndSupplySafety = true ↔ publicBenefitOrganization = true ∧ nonprofit = true ∧ organizesDonation = true ∧ responsibleForCollectionTestingSeparationStorageAndSupply = true ∧ ensuresCollectionAndSupplySafety = true := by
  simp [cityBloodServiceMandate, Bool.and_eq_true, and_assoc]

example : cityBloodServiceMandate true true true true true = true := by decide
example : cityBloodServiceMandate false true true true true = false := by decide
example : cityBloodServiceMandate true false true true true = false := by decide
example : cityBloodServiceMandate true true false true true = false := by decide
example : cityBloodServiceMandate true true true false true = false := by decide
example : cityBloodServiceMandate true true true true false = false := by decide

/- 原文
第十四条　鼓励公民捐献单采血小板等成分血，采集量和间隔期按照国家卫生健康行政部门的规定执行。
-/

/- 行政规则节选。鼓励公民捐献成分血，数量及间隔依国家卫生健康行政部门规定。 -/
def componentDonationPolicy (citizenDonationEncouraged quantityFollowsNationalHealthRules intervalFollowsNationalHealthRules : Bool) : Bool :=
  citizenDonationEncouraged && quantityFollowsNationalHealthRules && intervalFollowsNationalHealthRules

theorem componentDonationPolicyIff (citizenDonationEncouraged quantityFollowsNationalHealthRules intervalFollowsNationalHealthRules : Bool) :
    componentDonationPolicy citizenDonationEncouraged quantityFollowsNationalHealthRules intervalFollowsNationalHealthRules = true ↔ citizenDonationEncouraged = true ∧ quantityFollowsNationalHealthRules = true ∧ intervalFollowsNationalHealthRules = true := by
  simp [componentDonationPolicy, Bool.and_eq_true, and_assoc]

example : componentDonationPolicy true true true = true := by decide
example : componentDonationPolicy false true true = false := by decide
example : componentDonationPolicy true false true = false := by decide
example : componentDonationPolicy true true false = false := by decide

/- 原文
第二十条　献血的血液应当用于医疗临床，不得买卖。
-/

/- 用途与禁买卖。献血血液应当用于医疗临床，禁止买卖。 -/
def donatedBloodUse (clinicalUse boughtOrSold : Bool) : Bool :=
  clinicalUse && !boughtOrSold

theorem donatedBloodUseIff (clinicalUse boughtOrSold : Bool) :
    donatedBloodUse clinicalUse boughtOrSold = true ↔ clinicalUse = true ∧ boughtOrSold = false := by
  cases clinicalUse <;> cases boughtOrSold <;> decide

example : donatedBloodUse true false = true := by decide
example : donatedBloodUse true true = false := by decide

/- 原文
第二十三条　符合本条例第二十二条规定条件的，按照下列规定办理免费临床用血手续：
（一）本人临床用血的，凭本人有效身份证件、无偿献血证，在就诊的医疗机构核销用血费用；
（二）配偶、父母、子女、兄弟姐妹及配偶的父母临床用血的，还须提供用血者的有效身份证件以及用血者与献血者之间亲属关系的有效证明，在就诊的医疗机构核销用血费用；
（三）本人、配偶、父母、子女、兄弟姐妹及配偶的父母临床用血，未在就诊医疗机构核销用血费用或者医疗机构不具备核销用血费用条件的，可以凭相应有效证件（证明）、医疗机构用血收据和用血明细单，在市采供血机构报销临床用血费用；
（四）在非本市医疗机构就诊临床用血的，可以按照第三项规定在市采供血机构报销临床用血费用。
-/

/- 免费用血手续。第二十二条资格作为前提；本地医疗机构核销凭本人证件和献血证，亲属另加用血人身份与亲属关系证明；未核销、无法核销或市外就诊时，可持相应身份关系材料、收据与明细到市采供血机构报销。 -/
inductive BloodFeePatient where
  | donor | spouse | parent | child | sibling | spousesParent | other
  deriving DecidableEq

def bloodFeeDocuments (patient : BloodFeePatient)
    (donorId donorCertificate patientId relationshipProof : Bool) : Bool :=
  match patient with
  | .donor => donorId && donorCertificate
  | .spouse | .parent | .child | .sibling | .spousesParent =>
    donorId && donorCertificate && patientId && relationshipProof
  | .other => false

def hospitalBloodFeeSettlement (eligible isLocal documents : Bool) : Bool :=
  eligible && isLocal && documents

def cityBloodAgencyReimbursement
    (eligible isLocal alreadySettled hospitalCanSettle documents receipt detailedBill : Bool) : Bool :=
  eligible && (!isLocal || !alreadySettled || !hospitalCanSettle) && documents && receipt && detailedBill

theorem relativeHospitalSettlementDocuments (donorId donorCertificate patientId relationshipProof : Bool) :
    bloodFeeDocuments .spouse donorId donorCertificate patientId relationshipProof = true ↔
      donorId = true ∧ donorCertificate = true ∧ patientId = true ∧ relationshipProof = true := by
  simp [bloodFeeDocuments, Bool.and_eq_true, and_assoc]

example : hospitalBloodFeeSettlement true true (bloodFeeDocuments .donor true true false false) = true := by decide
example : hospitalBloodFeeSettlement true true (bloodFeeDocuments .parent true true true false) = false := by decide
example : cityBloodAgencyReimbursement true false false false true true true = true := by decide
example : cityBloodAgencyReimbursement true false false false true false true = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市无偿献血条例».Extra6


/- 《徐州市无偿献血条例》
徐州市人民代表大会常务委员会 · 索引公布日 2022-01-20，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市无偿献血条例».Extra12

/- 原文
第十二条　采供血机构对献血者每次采集全血量一般为二百毫升，最多不得超过四百毫升，两次采集间隔不得少于六个月。
-/

/- 第十二条所列的一般数额与强制界限。仅比较两次全血记录的条文上限和最小间隔，已确认的正数毫升量及完整月间隔由外部提供。一般数额单独标记，不作为最低量。结果不判断个体适格性或给出医疗建议。 -/
def ordinaryAmount (ml : Nat) : Bool := ml == 200

def withinStatutoryBounds (ml elapsedMonths : Nat) : Bool :=
  decide (ml ≤ 400 ∧ 6 ≤ elapsedMonths)

theorem outsideStatutoryBounds (ml elapsedMonths : Nat) :
    withinStatutoryBounds ml elapsedMonths = false ↔ 400 < ml ∨ elapsedMonths < 6 := by
  simp only [withinStatutoryBounds, decide_eq_false_iff_not]
  omega

example : ordinaryAmount 200 = true := by decide
example : ordinaryAmount 400 = false ∧ withinStatutoryBounds 400 6 = true := by decide
example : withinStatutoryBounds 401 6 = false := by decide
example : withinStatutoryBounds 200 5 = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市无偿献血条例».Extra12
