import Std

/- 《银川市养犬管理条例》
银川市人民代表大会常务委员会 · 索引公布日 2019-10-09，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市养犬管理条例»

/- 原文
第十七条　养犬实行强制免疫。
养犬人应当按照动物防疫的有关规定，将其饲养的犬只送动物防疫机构注射狂犬病疫苗，取得犬只免疫证明。
-/

/- 犬只免疫证明。养犬实行强制免疫，养犬人应当取得犬只免疫证明。 -/
def dogCertificateOutstanding (keepsDog hasCertificate : Bool) : Bool :=
  keepsDog && !hasCertificate

theorem keeperWithoutCertificateHasOutstandingDuty :
    dogCertificateOutstanding true false = true := by decide

example : dogCertificateOutstanding true true = false := by decide
example : dogCertificateOutstanding false false = false := by decide

/- 原文
第十九条　发生狂犬病疫情的，市、县（市）区人民政府农业农村部门应当根据疫情划定疫点、疫区，并依法采取紧急防治措施，养犬人应当予以配合。
-/

/- 养犬人配合义务。发生条文所指疫情并依法采取紧急防治措施时，养犬人应当配合。 -/
def dogKeeperCooperationRequired (outbreak lawfulMeasures keepsDog : Bool) : Bool :=
  outbreak && lawfulMeasures && keepsDog

theorem keeperMustCooperateWithLawfulMeasures :
    dogKeeperCooperationRequired true true true = true := by decide

example : dogKeeperCooperationRequired false true true = false := by decide
example : dogKeeperCooperationRequired true false true = false := by decide

/- 原文
第二十三条　养犬人不得擅自携带限养区外饲养的烈性犬或者其他禁养犬进入限养区，但因免疫、诊疗等正当事由除外。
因免疫、诊疗等正当事由携带烈性犬或者其他禁养犬出户的，携犬人应当将犬只装入犬笼或者为犬只戴嘴套、束牵引绳等。
-/

/- 限制入区及正当事由例外。在限养区外饲养的烈性犬或者其他禁养犬，无正当事由不得擅自带入限养区。 -/
def prohibitedDogEntry
    (keptOutside coveredDog entersRestrictedZone unauthorized justified : Bool) : Bool :=
  keptOutside && coveredDog && entersRestrictedZone && unauthorized && !justified

theorem unauthorizedEntryWithoutJustificationIsProhibited :
    prohibitedDogEntry true true true true false = true := by decide

example : prohibitedDogEntry true true true true true = false := by decide
example : prohibitedDogEntry true false true true false = false := by decide

/- 原文
第三十八条　违反本条例第二十八条、第三十条、第三十一条第一款规定的，按照动物防疫、兽药管理、工商管理等有关法律、法规的规定予以处罚。
-/

/- 处罚转致范围。第二十八条、第三十条或第三十一条第一款的违反行为，按有关法律、法规处罚。 -/
def dogRegulationPenaltyReferral (violated28 violated30 violated31First : Bool) : Bool :=
  violated28 || violated30 || violated31First

theorem anyListedViolationTriggersReferral :
    dogRegulationPenaltyReferral false false true = true := by decide

example : dogRegulationPenaltyReferral false true false = true := by decide
example : dogRegulationPenaltyReferral false false false = false := by decide

end LocalLaw.«宁夏回族自治区».«银川市».«银川市养犬管理条例»
