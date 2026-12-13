import Std

/- 《朔州市养犬管理条例》
朔州市人民代表大会常务委员会 · 索引公布日 2021-04-09，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市养犬管理条例»

/- 原文
第二十一条　在重点管理区域内养犬，每户限养一只，导盲犬和肢体重残人扶助犬除外。
重点管理区域内犬只生育幼犬的，养犬人应当在幼犬出生后三个月内，将超过限养数量的犬只转让他人饲养或者送交犬只救助站。
-/

/- 重点管理区域每户限养规则。每户限养一只，导盲犬及肢体重残人扶助犬不计入限制 -/
inductive DogKind where
  | guide | severePhysicalDisabilityAssistance | counted

def countedDogs (dogs : List DogKind) : Nat :=
  match dogs with
  | [] => 0
  | .guide :: rest | .severePhysicalDisabilityAssistance :: rest => countedDogs rest
  | .counted :: rest => countedDogs rest + 1

def meetsHouseholdLimit (dogs : List DogKind) : Bool :=
  decide (countedDogs dogs ≤ 1)

theorem secondCountedDogExceedsLimit (dogs : List DogKind) (h : countedDogs dogs = 1) :
    meetsHouseholdLimit (.counted :: dogs) = false := by
  simp [meetsHouseholdLimit, countedDogs, h]

example : meetsHouseholdLimit [.guide, .counted, .severePhysicalDisabilityAssistance] = true := by decide
example : meetsHouseholdLimit [.guide, .counted, .counted] = false := by decide

/- 原文
第二十二条　携带犬只出户应当遵守下列规定：
（一）由完全民事行为能力人携带;
（二）为犬只束牵引带，牵引带长度不得超过1.2米;
（三）主动避让行人，尤其是老年人、残疾人、孕妇和儿童;
（四）即时清除犬只排泄的粪便;
（五）制止犬只吠叫和攻击行为;
（六）携带犬只乘坐电梯的，应当避开乘坐电梯的高峰期;
（七）法律法规规定的其他情形。
-/

/- 犬只出户的携带人及牵引带条件。须由完全民事行为能力人携带并为犬只束牵引带，长度至多1.2米 -/
def meetsCarrierAndLeashConditions (carrierHasFullCapacity leashAttached : Bool)
    (leashLengthCm : Rat) : Bool :=
  carrierHasFullCapacity && leashAttached && decide (leashLengthCm ≤ 120)

theorem overlongLeashFails (leashLengthCm : Rat) (h : 120 < leashLengthCm) :
    meetsCarrierAndLeashConditions true true leashLengthCm = false := by
  simp [meetsCarrierAndLeashConditions, Rat.not_le.mpr h]

example : meetsCarrierAndLeashConditions true true 120 = true := by decide
example : meetsCarrierAndLeashConditions true true 121 = false := by decide

end LocalLaw.«山西省».«朔州市».«朔州市养犬管理条例»


/- 《朔州市养犬管理条例》
朔州市人民代表大会常务委员会 · 索引公布日 2021-04-09，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市养犬管理条例».Extra8

/- 原文
第八条　本市实行犬只免疫、登记、年审制度，犬只的免疫费用由养犬人自行负担。
-/

/- 养犬管理制度与费用。实行免疫、登记和年审制度，养犬人自负免疫费用 -/
inductive DogManagementItem where
  | immunization | registration | annualReview | salePermit
def municipalDogManagementApplies : DogManagementItem → Bool
  | .immunization | .registration | .annualReview => true
  | .salePermit => false
def ownerImmunizationCost (amount : Nat) (isOwner : Bool) : Nat :=
  if isOwner then amount else 0
theorem dogManagementAndCost (amount : Nat) :
    municipalDogManagementApplies .immunization = true ∧
    municipalDogManagementApplies .registration = true ∧
    municipalDogManagementApplies .annualReview = true ∧
    ownerImmunizationCost amount true = amount := by
  simp [municipalDogManagementApplies, ownerImmunizationCost]
example : ownerImmunizationCost 80 true = 80 := by decide
example : ownerImmunizationCost 80 false = 0 := by decide

/- 原文
第九条　养犬人应当在犬只出生满三个月或者免疫间隔期满时，将犬只送至依法设立的动物诊疗机构接受狂犬病等免疫接种，取得犬只免疫证明。
免疫有效期满前三十日内，养犬人应当送犬只再次进行免疫。
-/

/- 机构资格与证明。养犬人应前往依法设立的动物诊疗机构并取得免疫证明 -/
def meetsCertificateRequirements (lawfullyEstablished hasCertificate : Bool) : Bool :=
  lawfullyEstablished && hasCertificate
theorem dogCertificateRequirements (lawfullyEstablished hasCertificate : Bool) :
    meetsCertificateRequirements lawfullyEstablished hasCertificate = true ↔
      lawfullyEstablished = true ∧ hasCertificate = true := by
  simp [meetsCertificateRequirements]
example : meetsCertificateRequirements true true = true := by decide
example : meetsCertificateRequirements false true = false := by decide

/- 原文
第三十四条　犬只救助站统一饲养救助犬只，按照“一犬一档”的原则，对犬只拍照并且登记犬只的毛色、种类、有无疾病等信息。
-/

/- 救助犬只档案。救助站统一饲养并对每只犬逐一建档，归档照片及列举的信息 -/
def completeRescueFile (individual photo coat breed illnessRecorded : Bool) : Bool :=
  individual && photo && coat && breed && illnessRecorded
theorem individualDogFile (individual photo coat breed illnessRecorded : Bool)
    (complete : completeRescueFile individual photo coat breed illnessRecorded = true) :
    individual = true ∧ photo = true ∧ coat = true ∧ breed = true ∧ illnessRecorded = true := by
  simpa [completeRescueFile, Bool.and_eq_true, and_assoc] using complete
example : completeRescueFile true true true true true = true := by decide
example : completeRescueFile true false true true true = false := by decide

/- 原文
第三十五条　犬只救助站应当对救助的犬只集中隔离15天，并且进行隔离检疫。犬只健康的，根据体型大小、公母等分类饲养、消毒、免疫、接种；犬只患病的，送到隔离区单独饲养，并且由专业兽医指导进行隔离治疗。
-/

/- 救助站饲养分类职责。在饲养安排上，健康犬只按体型大小、公母等分类 -/
inductive HousingCriterion where
  | bodySize | sex
  deriving DecidableEq
def listedHousingCriteria (healthy : Bool) : List HousingCriterion :=
  if healthy then [.bodySize, .sex] else []
theorem healthyDogHousingClasses :
    HousingCriterion.bodySize ∈ listedHousingCriteria true ∧
    HousingCriterion.sex ∈ listedHousingCriteria true := by decide
example : HousingCriterion.sex ∈ listedHousingCriteria true := by decide
example : HousingCriterion.sex ∉ listedHousingCriteria false := by decide

/- 原文
第三十七条　犬只救助站的专业兽医人员负责日常防疫管理工作，发现犬只有异常死亡的，应当立即报告当地农业农村部门，依法防止犬只传染病和人畜共患病的发生。
-/

/- 异常死亡的报告责任。救助站专业兽医人员发现犬只异常死亡时，应立即向当地农业农村部门报告 -/
def immediateAgricultureReport (stationVeterinarian abnormalDeath : Bool) : Bool :=
  stationVeterinarian && abnormalDeath
theorem abnormalDeathReporting (stationVeterinarian abnormalDeath : Bool) :
    immediateAgricultureReport stationVeterinarian abnormalDeath = true ↔
      stationVeterinarian = true ∧ abnormalDeath = true := by
  simp [immediateAgricultureReport]
example : immediateAgricultureReport true true = true := by decide
example : immediateAgricultureReport true false = false := by decide

/- 原文
第三十八条　救助犬只在饲养过程中因患病等原因出现死亡的，由救助站出具犬只死亡证明，并且负责将犬只尸体送至无害化处理场所进行处理。
-/

/- 救助站证明与移送责任。对饲养期间死亡的救助犬只，救助站出具死亡证明并负责送至无害化处理场所 -/
def rescueDeathDuties (rescueDog diesDuringCare : Bool) : List String :=
  if rescueDog && diesDuringCare then ["issue death certificate", "transfer to designated treatment site"]
  else []
theorem rescueDeathResponsibilities :
    "issue death certificate" ∈ rescueDeathDuties true true ∧
    "transfer to designated treatment site" ∈ rescueDeathDuties true true := by decide
example : "issue death certificate" ∈ rescueDeathDuties true true := by decide
example : "transfer to designated treatment site" ∉ rescueDeathDuties true false := by decide

/- 原文
第五十二条　违反本条例规定，进入市场交易的犬只未取得动物检疫合格证明的，由农业农村部门依据有关法律、法规的规定予以处罚。
-/

/- 市场交易的证照执法。犬只进入市场交易而无动物检疫合格证明时，由农业农村部门依有关规定处罚 -/
def article52AgricultureEnforcement (marketTrade hasCertificate : Bool) : Bool :=
  marketTrade && !hasCertificate
theorem uncertifiedDogSaleEnforcement (marketTrade hasCertificate : Bool) :
    article52AgricultureEnforcement marketTrade hasCertificate = true ↔
      marketTrade = true ∧ hasCertificate = false := by
  cases marketTrade <;> cases hasCertificate <;> decide
example : article52AgricultureEnforcement true false = true := by decide
example : article52AgricultureEnforcement true true = false := by decide

end LocalLaw.«山西省».«朔州市».«朔州市养犬管理条例».Extra8
