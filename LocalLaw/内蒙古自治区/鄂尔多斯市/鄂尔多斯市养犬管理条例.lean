import Std

/- 《鄂尔多斯市养犬管理条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2023-06-13，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市养犬管理条例»

/- 原文
第十八条　公安机关应当建立养犬登记电子档案，记载下列内容：
（一）养犬人姓名或者名称、地址、联系方式；
（二）犬只的品种、出生时间、主要体貌特征和照片；
（三）养犬登记证号、发放时间，犬牌的换发、补发等情况；
（四）养犬登记、年检、变更、注销等情况；
（五）犬只免疫接种情况；
（六）养犬人因违反养犬管理规定受到的行政处罚记录；
（七）其他相关内容。
-/

/- 养犬登记电子档案的非防疫必载事项。公安机关建立的电子档案须记载犬主识别和联络信息、犬只识别信息、证牌信息、登记历程和行政处罚记录。 -/
structure AdministrativeRecord where
  ownerIdentityAddressContact : Bool
  dogIdentityAndPhoto : Bool
  certificateAndTagDetails : Bool
  registrationHistory : Bool
  administrativePenaltyHistory : Bool

def recordsAdministrativeFields (record : AdministrativeRecord) : Bool :=
  record.ownerIdentityAddressContact && record.dogIdentityAndPhoto &&
    record.certificateAndTagDetails && record.registrationHistory &&
    record.administrativePenaltyHistory

theorem missingRegistrationHistoryFails (record : AdministrativeRecord)
    (missing : record.registrationHistory = false) :
    recordsAdministrativeFields record = false := by
  simp [recordsAdministrativeFields, missing]

example : recordsAdministrativeFields ⟨true, true, true, true, true⟩ = true := by decide
example : recordsAdministrativeFields ⟨true, true, false, true, true⟩ = false := by decide

/- 原文
第十九条　养犬登记证实行一犬一证，每年年检一次。养犬人应当在养犬登记期限届满前三十日内，凭犬只免疫接种证明向公安机关申请办理年检。
-/

/- 登记证数量、年检频次及申请日期。登记证一犬一证，每年年检一次，申请窗口为届满前三十日。模型只检查单犬证数、年度年检次数与申请日期。 -/
def annualReviewWithinAdministrativeLimits
    (certificates reviews filingDay expiryDay : Nat) : Bool :=
  (certificates == 1) && (reviews == 1) &&
    decide (filingDay < expiryDay ∧ expiryDay ≤ filingDay + 30)

theorem annualReviewImpliesFilingWindow (certificates reviews filingDay expiryDay : Nat)
    (valid : annualReviewWithinAdministrativeLimits certificates reviews filingDay expiryDay = true) :
    filingDay < expiryDay ∧ expiryDay ≤ filingDay + 30 := by
  simp [annualReviewWithinAdministrativeLimits] at valid
  exact valid.2

example : annualReviewWithinAdministrativeLimits 1 1 70 100 = true := by decide
example : annualReviewWithinAdministrativeLimits 1 1 69 100 = false := by decide
example : annualReviewWithinAdministrativeLimits 2 1 70 100 = false := by decide
example : annualReviewWithinAdministrativeLimits 1 1 100 100 = false := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市养犬管理条例»


/- 《鄂尔多斯市养犬管理条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2023-06-13，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市养犬管理条例».Extra13

/- 原文
第十三条　本市养犬实行狂犬病免疫制度。单位和个人饲养犬只，应当按照规定定期免疫接种狂犬病疫苗。
未经免疫或者免疫有效期届满的犬只，不得饲养。
外地养犬人携带犬只进入本市的，应当持有犬只免疫证明或者动物检疫合格证明。
-/

/- 第二、三款行政合规。外地养犬人携犬入市须持犬只免疫证明或动物检疫合格证明。 -/
def incomingDogDocuments13 (nonlocalKeeper entersCity dog validImmunizationProof quarantineProof : Bool) : Bool := nonlocalKeeper && entersCity && dog && (validImmunizationProof || quarantineProof)
theorem incomingDogDocuments13Positive : incomingDogDocuments13 true true true false true = true := rfl
example : incomingDogDocuments13 true true true false true = true := rfl
example : incomingDogDocuments13 true true true false false = false := rfl
def dogMayBeKept13 (immunized immunizationExpired : Bool) : Bool := immunized && !immunizationExpired
example : dogMayBeKept13 true false = true := rfl
example : dogMayBeKept13 true true = false := rfl

/- 原文
第二十八条　犬只死亡的，养犬人、犬只收容场所、动物诊疗机构、犬只经营机构等应当按照动物防疫相关规定，将犬只尸体送至指定的无害化处理场所进行处理。
-/

/- 送交义务。所列责任主体应依法将死亡犬只送交指定无害化处理场所。 -/
def dogRemainsDelivery28 (coveredCustodian dogDied designatedFacility : Bool) : Bool := coveredCustodian && dogDied && designatedFacility
theorem dogRemainsDelivery28Positive : dogRemainsDelivery28 true true true = true := rfl
example : dogRemainsDelivery28 true true true = true := rfl
example : dogRemainsDelivery28 true true false = false := rfl

/- 原文
第三十四条　违反本条例规定的行为，《中华人民共和国动物防疫法》《中华人民共和国治安管理处罚法》等有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 全文。有关法律法规已有具体处罚规定时依其规定。 -/
def existingPenaltyControls34 (ordinanceViolation otherLawOrRegulation specificPenalty : Bool) : Bool := ordinanceViolation && otherLawOrRegulation && specificPenalty
theorem existingPenaltyControls34Positive : existingPenaltyControls34 true true true = true := rfl
example : existingPenaltyControls34 true true true = true := rfl
example : existingPenaltyControls34 true true false = false := rfl

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市养犬管理条例».Extra13
