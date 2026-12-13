import Std

/- 《唐山市献血用血条例》
唐山市人民代表大会常务委员会 · 索引公布日 2010-10-08，施行日 2010-10-08
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b5a18379d
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市献血用血条例»

/- 原文
第十九条　本市实行公民储血制度。公民在本市献血后，享受以下待遇：
（一）献血不足一千毫升的，本人临床用血时按献血量的三倍免费，其配偶、直系亲属临床用血时按献血量等量免费；
（二）献血达到一千毫升的，本人临床用血终生免费，其配偶和直系亲属临床用血时按献血量等量免费。
-/

/- 本市献血后的费用待遇。本人未达到一千毫升时免费额度为捐献量三倍，达到一千毫升时终身免费；配偶和直系亲属均按捐献量等量免费 -/
inductive BenefitClaimant where
  | donor | spouse | directRelative | other

inductive FeeBenefit where
  | none | volume (amount : Nat) | lifetime
  deriving DecidableEq

def donationFeeBenefit (donatedInCity : Bool) (donated : Nat) :
    BenefitClaimant → FeeBenefit
  | claimant =>
    if donatedInCity then
      match claimant with
      | .donor => if 1000 ≤ donated then .lifetime else .volume (3 * donated)
      | .spouse | .directRelative => .volume donated
      | .other => .none
    else .none

theorem familyBenefitEqualsDonation (donated : Nat) :
    donationFeeBenefit true donated .spouse = .volume donated ∧
    donationFeeBenefit true donated .directRelative = .volume donated := by
  constructor <;> rfl

example : donationFeeBenefit true 1000 .donor = .lifetime := by decide
example : donationFeeBenefit true 999 .donor ≠ .lifetime := by decide
example : donationFeeBenefit true 999 .donor = .volume 2997 := by decide

/- 原文
第二十二条　采供血机构与医疗机构建立结算关系的，献血者临床用血可以凭本人身份证、无偿献血证直接享受免费待遇；采供血机构与医疗机构没有建立结算关系的，献血者用血后，凭本人身份证、无偿献血证和医疗机构出具的相关证明，到采供血机构报销临床用血费用。
献血者的配偶、直系亲属临床用血的，按前款规定办理，并出具关于双方婚姻关系或者直系亲属关系的有效证件，或者由当地派出所出具关于双方婚姻关系或者直系亲属关系的证明。
-/

/- 免费待遇结算及费用报销凭证。有结算关系时可凭身份证和无偿献血证直接享受待遇；无结算关系时另凭医疗机构相关证明事后报销；配偶及直系亲属须另具有效关系证件或当地派出所关系证明 -/
def benefitDocumentsAccepted (hasSettlement identityCard donationCertificate
    institutionProof familyClaim validRelationshipDocument localPoliceProof : Bool) : Bool :=
  identityCard && donationCertificate && (hasSettlement || institutionProof) &&
    (!familyClaim || validRelationshipDocument || localPoliceProof)

theorem reimbursementRequiresInstitutionalProof
    (identityCard donationCertificate familyClaim relationship police : Bool)
    (accepted : benefitDocumentsAccepted false identityCard donationCertificate false
      familyClaim relationship police = true) : False := by
  simp [benefitDocumentsAccepted] at accepted

example : benefitDocumentsAccepted true true true false true false true = true := by decide
example : benefitDocumentsAccepted false true true false true true false = false := by decide
example : benefitDocumentsAccepted false true true true true false false = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市献血用血条例»


/- 《唐山市献血用血条例》
唐山市人民代表大会常务委员会 · 索引公布日 2010-10-08，施行日 2010-10-08
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b5a18379d
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市献血用血条例».Extra3

/- 原文
第三条　凡在本市行政区域内从事献血、采供血和用血活动的单位和个人均应遵守本条例。
现役军人献血的动员和组织按照国家有关规定执行。
-/

/- 本市条例适用范围。在本市开展献血、采供血或用血活动的单位与个人均应遵守条例 -/
def localOrdinanceApplies (inCity coveredActivity unit individual : Bool) : Bool :=
  inCity && coveredActivity && (unit || individual)

theorem localIndividualCovered : localOrdinanceApplies true true false true = true := by decide

example : localOrdinanceApplies true true false true = true := by decide
example : localOrdinanceApplies false true true false = false := by decide

/- 原文
第八条　禁止单位或者个人从事下列活动：
（一）非法组织他人出卖血液；
（二）雇用他人冒名顶替献血；
（三）伪造、涂改、出租、买卖、转借无偿献血证；
（四）法律法规禁止的其他活动。
-/

/- 活动禁令。非法组织卖血、雇人冒名献血、违法处理无偿献血证以及其他法定禁止活动均禁止 -/
def donationFraudProhibited (organizedSale hiredImpersonation certificateMisuse otherwiseProhibited : Bool) : Bool :=
  organizedSale || hiredImpersonation || certificateMisuse || otherwiseProhibited

theorem hiredImpersonationProhibited : donationFraudProhibited false true false false = true := by decide

example : donationFraudProhibited false true false false = true := by decide
example : donationFraudProhibited false false false false = false := by decide

/- 原文
第十条　采供血机构应当在规定的范围从事采供血活动，可以根据需要设立布局合理的采血点或者流动采血车。
各有关行政部门应当为依法设置的采供血机构采集血液提供便利。
-/

/- 行政部门提供便利。有关行政部门应为依法设置的采供血机构提供行政便利 -/
def facilitationRequired (relevantDepartment lawfullyEstablished : Bool) : Bool :=
  relevantDepartment && lawfullyEstablished

theorem lawfulInstitutionReceivesFacilitation : facilitationRequired true true = true := by decide

example : facilitationRequired true true = true := by decide
example : facilitationRequired true false = false := by decide

/- 原文
第十六条　献血者所献血液应当用于临床，不得买卖，采供血机构或者医疗机构不得将无偿捐献的血液出售给单采血浆站或者血液制品生产单位。
-/

/- 无偿捐献血液交易禁令。捐献的血液不得买卖，此处仅处理交易禁令 -/
def bloodTradeProhibited (donated traded : Bool) : Bool :=
  donated && traded

theorem donatedBloodSaleProhibited : bloodTradeProhibited true true = true := by decide

example : bloodTradeProhibited true true = true := by decide
example : bloodTradeProhibited true false = false := by decide

/- 原文
第十七条　在采供血机构无法及时提供血液且患者生命安全受到严重威胁的紧急情况下，实施救治的医疗机构可以临时采集血液，并按照《河北省实施\<中华人民共和国献血法\>办法》的规定在十日内逐级报省卫生行政主管部门备案。
医疗机构临时采集血液应当遵守采血操作规程和制度。
-/

/- 逐级备案期限。发生该条所指情形时须在十日内逐级报省卫生行政主管部门备案，此处只校验备案期限与路径 -/
def emergencyFilingMeetsConditions (elapsedDays : Nat) (throughLevels toProvincialAuthority : Bool) : Bool :=
  decide (elapsedDays ≤ 10) && throughLevels && toProvincialAuthority

theorem tenthDayFilingTimely : emergencyFilingMeetsConditions 10 true true = true := by decide

example : emergencyFilingMeetsConditions 10 true true = true := by decide
example : emergencyFilingMeetsConditions 11 true true = false := by decide

/- 原文
第十八条　医疗机构应当制定临床用血计划，遵循科学、合理的用血原则，积极推行成分输血和自身输血,不得浪费、滥用血液。
-/

/- 计划制定及资源管理。医疗机构须制定用血计划且不得浪费或滥用，此处仅处理计划及管理义务 -/
def useManagementMeetsConditions (hasPlan wastes misuses : Bool) : Bool :=
  hasPlan && !wastes && !misuses

theorem planAndNoWasteMeetsConditions : useManagementMeetsConditions true false false = true := by decide

example : useManagementMeetsConditions true false false = true := by decide
example : useManagementMeetsConditions true true false = false := by decide

/- 原文
第二十条　公民一次捐献一个机采单位血小板或者一次捐献一百单位骨髓干细胞，按献八百毫升全血计算，享受第十九条规定待遇。
-/

/- 待遇折算。符合本条列明的两类一次性捐献条件之一时，按八百毫升全血口径计算第十九条待遇，此数仅是待遇折算 -/
def donationBenefitCredit (qualifyingPlateletDonation qualifyingMarrowDonation : Bool) : Option Nat :=
  if qualifyingPlateletDonation || qualifyingMarrowDonation then some 800 else none

theorem qualifyingDonationGetsCredit : donationBenefitCredit false true = some 800 := by decide

example : donationBenefitCredit false true = some 800 := by decide
example : donationBenefitCredit false false = none := by decide

/- 原文
第二十四条　医疗机构应当使用依法设立的采供血机构供应的血液，但符合第十七条规定情况临时采集血液的除外。
-/

/- 机构供给来源规则。医疗机构一般须使用依法设立机构提供的血液，符合第十七条的情形适用该条例外，此处仅处理来源规则 -/
def bloodSourceAllowed (lawfulSupplier statutoryException : Bool) : Bool :=
  lawfulSupplier || statutoryException

theorem lawfulSourceAccepted : bloodSourceAllowed true false = true := by decide

example : bloodSourceAllowed true false = true := by decide
example : bloodSourceAllowed false false = false := by decide

/- 原文
第三十三条　医疗机构违反本条例第二十六条规定，超出规定标准收取血液费用的，由价格行政主管部门按照有关法律、法规规定给予处罚。
-/

/- 超标准收费与主管机关。医疗机构违反第二十六条超出规定标准收费的，由价格行政主管部门依法处罚 -/
def priceAuthoritySanctionTriggered (medicalInstitution exceedsStandard : Bool) : Bool :=
  medicalInstitution && exceedsStandard

theorem excessChargeTriggersPriceAuthority : priceAuthoritySanctionTriggered true true = true := by decide

example : priceAuthoritySanctionTriggered true true = true := by decide
example : priceAuthoritySanctionTriggered true false = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市献血用血条例».Extra3


/- 《唐山市献血用血条例》
唐山市人民代表大会常务委员会 · 索引公布日 2010-10-08，施行日 2010-10-08
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b5a18379d
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市献血用血条例».Extra13

/- 原文
第十三条　采供血机构对献血者每次采集全血的数量为二百毫升至四百毫升，两次采集全血的间隔不得少于六个月。
机采血小板（一个单位）的，每次间隔不少于一个月。机采血小板后再献全血的，间隔应当不少于一个月。
禁止对献血者超量或者在间隔期内采集血液。
-/

/- 第三款。采供血机构不得对献血者超量或者在法定间隔期内采集血液。 -/
def bloodCollectionProhibited13
    (bloodCollectionInstitution collectsFromDonor exceedsLegalQuantity withinLegalInterval : Bool) : Bool :=
  bloodCollectionInstitution && collectsFromDonor && (exceedsLegalQuantity || withinLegalInterval)

theorem intervalAloneTriggersCollectionBan13 :
    bloodCollectionProhibited13 true true false true = true := rfl
example : bloodCollectionProhibited13 true true true false = true := rfl
example : bloodCollectionProhibited13 true true false false = false := rfl
example : bloodCollectionProhibited13 true false true true = false := rfl

end LocalLaw.«河北省».«唐山市».«唐山市献血用血条例».Extra13
