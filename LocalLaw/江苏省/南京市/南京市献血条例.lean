import Std

/- 《南京市献血条例》
南京市人民代表大会常务委员会 · 索引公布日 2022-08-08，施行日 2022-08-08
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
-/

namespace LocalLaw.«江苏省».«南京市».«南京市献血条例»

/- 原文
第四条　医疗临床用血除按照国家规定标准收取血液采集、储存、分离、检验等费用（以下称临床用血费用）以外，不得收取其他任何费用。
-/

/- 临床用血收费。仅允许按国家规定标准收取规定项目费用，禁止其他费用。 -/
def bloodFeeComplies (listedFee chargedAtNationalStandard otherFee : Bool) : Bool :=
  (!listedFee || chargedAtNationalStandard) && !otherFee

theorem additionalFeeDisallowed (listedFee chargedAtNationalStandard : Bool) :
    bloodFeeComplies listedFee chargedAtNationalStandard true = false := by
  simp [bloodFeeComplies]

example : bloodFeeComplies true true false = true := by decide
example : bloodFeeComplies true false false = false := by decide
example : bloodFeeComplies false false false = true := by decide

/- 原文
第十八条　血站应当建立采供血信息公示制度，定期向社会公布下列信息：
（一）采血量、供血量和血液库存量；
（二）临床用血费用免交数额；
（三）采血点服务时间、地址和联系方式；
（四）举报投诉受理方式及其程序。
-/

/- 血站定期公示。定期公示须包含采血量、供血量及库存量，费用免交数额，服务时间、地址及联系方式，以及举报投诉受理方式及程序。 -/
def bloodStationDisclosureComplete
    (periodic collectionVolume supplyVolume inventory waivedAmount serviceTime
      address contact complaintMethod complaintProcedure : Bool) : Bool :=
  periodic && collectionVolume && supplyVolume && inventory && waivedAmount &&
    serviceTime && address && contact && complaintMethod && complaintProcedure

theorem missingComplaintProcedure :
    bloodStationDisclosureComplete true true true true true true true true true false =
      false := by decide

example : bloodStationDisclosureComplete true true true true true true true true true true =
    true := by decide
example : bloodStationDisclosureComplete false true true true true true true true true true =
    false := by decide

end LocalLaw.«江苏省».«南京市».«南京市献血条例»


/- 《南京市献血条例》
南京市人民代表大会常务委员会 · 索引公布日 2022-08-08，施行日 2022-08-08
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
-/

namespace LocalLaw.«江苏省».«南京市».«南京市献血条例».Extra2

/- 原文
第二条　本市行政区域内献血、采血、供血、医疗临床用血及其监督管理活动，适用本条例。
-/

/- 在本市行政区域内的献血、采血、供血、临床用血及其监督管理适用本条例。。在本市行政区域内的献血、采血、供血、临床用血及其监督管理适用本条例。 -/
def ordinanceApplies (inCity donation collection supply clinicalUse supervision : Bool) : Bool := inCity && (donation || collection || supply || clinicalUse || supervision)
theorem ordinanceApplies_criteria (inCity donation collection supply clinicalUse supervision : Bool) : ordinanceApplies inCity donation collection supply clinicalUse supervision = (inCity && (donation || collection || supply || clinicalUse || supervision)) := rfl
example : ordinanceApplies true false false false false true = true := by decide
example : ordinanceApplies false true false false false false = false := by decide

/- 原文
第十七条　禁止未经批准的任何单位和个人从事采集、提供医疗临床用血活动。
-/

/- 禁止未经批准的单位或个人从事采集或提供医疗临床用血。。禁止未经批准的单位或个人从事采集或提供医疗临床用血。 -/
def unapprovedActivity (approved collection provision : Bool) : Bool := !approved && (collection || provision)
theorem unapprovedActivity_criteria (approved collection provision : Bool) : unapprovedActivity approved collection provision = (!approved && (collection || provision)) := rfl
example : unapprovedActivity false false true = true := by decide
example : unapprovedActivity true true false = false := by decide

/- 原文
第二十条　血站应当按照国家《献血者健康检查要求》和本条例第十三条规定对献血者进行检查和血液检测。检查不符合条件的，血站不得采血，并应当向献血者说明情况。采血后检测血液不合格的，血站应当向献血者告知血液检测情况，并建议其到医疗机构作进一步检查。
-/

/- 献血者检查不符合条件时说明情况。献血后检测不合格时告知检测情况并建议进一步检查。。献血者检查不符合条件时说明情况。献血后检测不合格时告知检测情况并建议进一步检查。 -/
def notificationRequired (ineligibleCheck postDonationFailure : Bool) : Bool :=
  ineligibleCheck || postDonationFailure
theorem notificationDuties (ineligibleCheck : Bool) :
    notificationRequired ineligibleCheck true = true := by
  simp [notificationRequired]
example : notificationRequired true false = true := by decide
example : notificationRequired false false = false := by decide

/- 原文
第二十七条　库存血液不足或者临床急需用血时，经市卫生健康行政主管部门批准，血站可以组织献血预备人员自愿献血。需要从外地调剂医疗临床用血的，按照国家和省有关规定执行。
-/

/- 需要从外地调剂临床用血时，依照国家和省有关规定执行。。需要从外地调剂临床用血时，依照国家和省有关规定执行。 -/
inductive SupplyRules where
  | nationalAndProvincial
  | unspecifiedHere
  deriving DecidableEq
def requiredSupplyRules (needsExternalSupply : Bool) : SupplyRules :=
  if needsExternalSupply then .nationalAndProvincial else .unspecifiedHere
theorem externalSupplyRules :
    requiredSupplyRules true = .nationalAndProvincial := rfl
example : requiredSupplyRules true = .nationalAndProvincial := by decide
example : requiredSupplyRules false ≠ .nationalAndProvincial := by decide

/- 原文
第二十八条　鼓励医疗机构按照国家规定推行自体输血等新型医疗技术，采用血液保护和患者血液管理等方法提高科学用血水平。
患者自体输血产生的费用纳入基本医疗保险支付范围。
-/

/- 患者自体输血产生的费用纳入基本医疗保险支付范围。。患者自体输血产生的费用纳入基本医疗保险支付范围。 -/
def insuranceCoverage (patientExpense autologousTransfusion : Bool) : Bool := patientExpense && autologousTransfusion
theorem insuranceCoverage_criteria (patientExpense autologousTransfusion : Bool) : insuranceCoverage patientExpense autologousTransfusion = (patientExpense && autologousTransfusion) := rfl
example : insuranceCoverage true true = true := by decide
example : insuranceCoverage true false = false := by decide

/- 原文
第二十九条　《中华人民共和国献血法》和《江苏省献血条例》对在本市献血的献血者或者成功捐献造血干细胞的捐献者及其亲属已有优待规定的，从其规定。
-/

/- 已有优待规定适用于本市献血者或成功捐献造血干细胞者及其亲属的，从其规定。。已有优待规定适用于本市献血者或成功捐献造血干细胞者及其亲属的，从其规定。 -/
def existingPreference (priorRule localDonation successfulDonation : Bool) : Bool := priorRule && (localDonation || successfulDonation)
theorem existingPreference_criteria (priorRule localDonation successfulDonation : Bool) : existingPreference priorRule localDonation successfulDonation = (priorRule && (localDonation || successfulDonation)) := rfl
example : existingPreference true false true = true := by decide
example : existingPreference false true false = false := by decide

/- 原文
第三十一条　献血者及其亲属的临床用血费用由医疗机构通过献血工作信息平台直接核销。医疗机构暂不具备直接核销条件的，由血站核销。
-/

/- 具备条件的医疗机构直接核销献血者及其亲属的临床用血费用。。具备条件的医疗机构直接核销献血者及其亲属的临床用血费用。 -/
def institutionSettlement (eligiblePerson clinicalExpense directAvailable : Bool) : Bool := eligiblePerson && clinicalExpense && directAvailable
theorem institutionSettlement_criteria (eligiblePerson clinicalExpense directAvailable : Bool) : institutionSettlement eligiblePerson clinicalExpense directAvailable = (eligiblePerson && clinicalExpense && directAvailable) := rfl
example : institutionSettlement true true true = true := by decide
example : institutionSettlement true true false = false := by decide

def bloodStationSettles (eligiblePerson clinicalExpense directAvailable : Bool) : Bool :=
  eligiblePerson && clinicalExpense && !directAvailable
theorem bloodStationSettlesWhenDirectUnavailable (eligiblePerson clinicalExpense : Bool) :
    bloodStationSettles eligiblePerson clinicalExpense false = (eligiblePerson && clinicalExpense) := by
  simp [bloodStationSettles]
example : bloodStationSettles true true false = true := by decide
example : bloodStationSettles true true true = false := by decide

/- 原文
第三十八条　外国公民，华侨，香港、澳门特别行政区居民和台湾地区居民，凭有效身份证件在本市献血，本人及其配偶、父母、子女、兄弟姐妹和配偶父母在本市医疗机构临床用血的，参照本条例享受优待。
-/

/- 列举身份者凭有效证件在本市献血，本人及列举亲属在本市临床用血时参照优待。。列举身份者凭有效证件在本市献血，本人及列举亲属在本市临床用血时参照优待。 -/
def analogousPreference (listedIdentity validDocument localDonation listedBeneficiary localClinicalUse : Bool) : Bool := listedIdentity && validDocument && localDonation && listedBeneficiary && localClinicalUse
theorem analogousPreference_criteria (listedIdentity validDocument localDonation listedBeneficiary localClinicalUse : Bool) : analogousPreference listedIdentity validDocument localDonation listedBeneficiary localClinicalUse = (listedIdentity && validDocument && localDonation && listedBeneficiary && localClinicalUse) := rfl
example : analogousPreference true true true true true = true := by decide
example : analogousPreference true false true true true = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市献血条例».Extra2
