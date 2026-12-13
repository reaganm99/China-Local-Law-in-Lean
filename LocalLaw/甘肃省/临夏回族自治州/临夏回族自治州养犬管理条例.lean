import Std

/- 《临夏回族自治州养犬管理条例》
临夏回族自治州人民代表大会常务委员会 · 索引公布日 2021-01-19，施行日 2021-01-19
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
-/

namespace LocalLaw.«甘肃省».«临夏回族自治州».«临夏回族自治州养犬管理条例»

/- 原文
第二十条　公安部门收到单位、个人养犬申请，经审查符合条件的应当在两个工作日内予以办理。需要进一步核实或者有其他特殊情况的，可以延长至五个工作日内办理登记手续，并向养犬人说明理由。
公安部门应当准予登记的，发放养犬登记证；对不予登记的，书面说明理由，并告知申请人十日内将犬只依法自行处置或者送到犬只收容留检场所。申请人应当在十日内，将处置结果反馈至公安部门。
-/

/- 公安部门审查符合条件的养犬申请。通常两个工作日内办理，需核实或其他特殊情况可延至五个工作日并说明理由 -/
def timelyProcessing
    (workingDays : Nat) (needsVerification specialCase explanationGiven : Bool) : Bool :=
  decide (workingDays ≤ 2) ||
    ((needsVerification || specialCase) && explanationGiven && decide (workingDays ≤ 5))

theorem explainedExtensionAllowsFifthDay (specialCase : Bool) :
    timelyProcessing 5 true specialCase true = true := by cases specialCase <;> decide

example : timelyProcessing 2 false false false = true := by decide
example : timelyProcessing 5 true false false = false := by decide
example : timelyProcessing 6 true false true = false := by decide

/- 原文
第四十五条　对违反本条例规定，被处罚三次以上仍不改正的，收容犬只。
-/

/- 违反条例且已受处罚的养犬人。受处罚三次以上仍不改正的收容犬只 -/
def shelterRequired (penalties : Nat) (corrected : Bool) : Bool :=
  decide (3 ≤ penalties) && !corrected

theorem thirdPenaltyTriggersShelter : shelterRequired 3 false = true := by decide

example : shelterRequired 3 false = true := by decide
example : shelterRequired 2 false = false := by decide
example : shelterRequired 4 true = false := by decide

end LocalLaw.«甘肃省».«临夏回族自治州».«临夏回族自治州养犬管理条例»


/- 《临夏回族自治州养犬管理条例》
临夏回族自治州人民代表大会常务委员会 · 索引公布日 2021-01-19，施行日 2021-01-19
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
-/

namespace LocalLaw.«甘肃省».«临夏回族自治州».«临夏回族自治州养犬管理条例».Extra8

/- 原文
第八条　农业农村部门应当履行下列职责:
（一）负责合理设置犬只免疫点，定期对犬只实施免疫，建立犬只免疫档案，对实施免疫的犬只核发《动物免疫证》。对出售或者运输的犬只，养犬人应当提前向当地动物卫生监督机构申报检疫，动物卫生监督机构接到检疫申报后，应当及时指派兽医对犬只实施现场检疫，经检疫合格的犬只，出具动物检疫合格证明；
（二）负责犬只电子标识（电子芯片）的植入，协助公安部门建立养犬管理服务电子信息系统；
（三）建立犬只疫情监测网络，对狂犬病等人畜共患病进行预防和控制；
（四）监督管理犬只集中养殖、诊疗等活动；
（五）其他依法应当履行的职责。
-/

/- 出售运输申报职责。出售或运输犬只前，养犬人应向当地动物卫生监督机构申报检疫 -/
def dogTradeQuarantineDeclaration (keeper selling transporting : Bool) : Bool :=
  keeper && (selling || transporting)

theorem dogTradeQuarantineDeclarationBoundary :
    dogTradeQuarantineDeclaration true true false = true ∧ dogTradeQuarantineDeclaration true false false = false := by decide

example : dogTradeQuarantineDeclaration true true false = true := by decide
example : dogTradeQuarantineDeclaration true false false = false := by decide

/- 原文
第十五条　严格管理区内饲养普通犬只的，每户限养一只。导盲犬和肢体重度残疾人扶助犬除外。
-/

/- 严格管理区普通犬户数上限。每户普通犬限一只，导盲犬和肢体重残扶助犬不计入所建模的普通犬数 -/
def strictAreaDogLimitBroken (strictArea : Bool) (ordinaryDogs : Nat) : Bool :=
  strictArea && decide (1 < ordinaryDogs)

theorem strictAreaDogLimitBrokenBoundary :
    strictAreaDogLimitBroken true 2 = true ∧ strictAreaDogLimitBroken true 1 = false := by decide

example : strictAreaDogLimitBroken true 2 = true := by decide
example : strictAreaDogLimitBroken true 1 = false := by decide

/- 原文
第十六条　养犬人应当在犬只出生后携带犬只到农业农村部门指定地点接受狂犬病等免疫接种，取得《动物免疫证》、植入电子标识。
犬只免疫费用由养犬人承担。
-/

/- 免疫费用承担。犬只免疫费用由养犬人承担 -/
def dogImmunityCostsLiability (keeper dogImmunityExpense : Bool) : Bool :=
  keeper && dogImmunityExpense

theorem dogImmunityCostsLiabilityBoundary :
    dogImmunityCostsLiability true true = true ∧ dogImmunityCostsLiability false true = false := by decide

example : dogImmunityCostsLiability true true = true := by decide
example : dogImmunityCostsLiability false true = false := by decide

/- 原文
第十七条　严格管理区内未登记的犬只，自取得《动物免疫证》之日起十五日内，养犬人应当携带犬只到犬只登记部门办理养犬登记。
-/

/- 凭证后办理登记期限。严格管理区未登记犬只取得免疫证之日起十五日内办理登记 -/
def strictAreaDogRegistrationTimely (strictArea unregistered hasCertificate : Bool) (days : Nat) : Bool :=
  strictArea && unregistered && hasCertificate && decide (days ≤ 15)

theorem strictAreaDogRegistrationTimelyBoundary :
    strictAreaDogRegistrationTimely true true true 15 = true ∧ strictAreaDogRegistrationTimely true true true 16 = false := by decide

example : strictAreaDogRegistrationTimely true true true 15 = true := by decide
example : strictAreaDogRegistrationTimely true true true 16 = false := by decide

/- 原文
第二十四条　一般管理区的养犬人携带犬只进入严格管理区，养犬人应当持有《动物免疫证》；未持有或者未办理《动物免疫证》的，滞留九十天以上应当到相关部门进行登记和接种。
-/

/- 未持证进入严格区的滞留期限。一般管理区养犬人携犬进入严格区且未持有效证明，滞留九十天以上应到相关部门登记 -/
def dogStayRegistrationRequired (generalToStrict hasCertificate : Bool) (days : Nat) : Bool :=
  generalToStrict && !hasCertificate && decide (90 ≤ days)

theorem dogStayRegistrationRequiredBoundary :
    dogStayRegistrationRequired true false 90 = true ∧ dogStayRegistrationRequired true false 89 = false := by decide

example : dogStayRegistrationRequired true false 90 = true := by decide
example : dogStayRegistrationRequired true false 89 = false := by decide

/- 原文
第三十五条　犬只死亡的，养犬人或者犬只诊疗机构应当将犬只尸体送往犬只收容留检场所，由犬只收容留检场所进行无害化处理。
-/

/- 死亡犬只送交责任。犬只死亡时养犬人或诊疗机构应送犬只收容留检场所 -/
def deadDogDeliveryRequired (dead keeper veterinaryInstitution : Bool) : Bool :=
  dead && (keeper || veterinaryInstitution)

theorem deadDogDeliveryRequiredBoundary :
    deadDogDeliveryRequired true false true = true ∧ deadDogDeliveryRequired false false true = false := by decide

example : deadDogDeliveryRequired true false true = true := by decide
example : deadDogDeliveryRequired false false true = false := by decide

/- 原文
第四十一条　进入市场交易的犬只，应当具备有效的犬只免疫、检疫合格证明。
-/

/- 交易所需有效凭证。进入市场交易的犬只须备有效免疫和检疫合格证明 -/
def dogMarketDocumentation (marketTrade immunizationCertificate quarantineCertificate : Bool) : Bool :=
  marketTrade && immunizationCertificate && quarantineCertificate

theorem dogMarketDocumentationBoundary :
    dogMarketDocumentation true true true = true ∧ dogMarketDocumentation true true false = false := by decide

example : dogMarketDocumentation true true true = true := by decide
example : dogMarketDocumentation true true false = false := by decide

end LocalLaw.«甘肃省».«临夏回族自治州».«临夏回族自治州养犬管理条例».Extra8
