import Std

/- 《唐山市养犬管理条例》
唐山市人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-07-30
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市养犬管理条例»

/- 原文
第四条　本市养犬实行分区管理。市、县（市、区）、建制镇人民政府所在地的城区以及实行城市化管理的区域为重点管理区，其他区域为一般管理区。一般管理区内人口聚集的特殊区域可以按照重点管理区进行管理。
实行养犬重点管理的具体区域范围，由县级公安机关、镇（乡）人民政府向社会公布。
-/

/- 养犬分区管理。政府所在地的城区或实行城市化管理的区域属于重点管理区；一般管理区内人口聚集的特殊区域可以按重点管理区管理 -/
def isKeyDogManagementArea (urbanSeat urbanizedManagement : Bool) : Bool :=
  urbanSeat || urbanizedManagement

def mayApplyKeyDogManagement (urbanSeat urbanizedManagement crowdedSpecialArea : Bool) : Bool :=
  isKeyDogManagementArea urbanSeat urbanizedManagement || crowdedSpecialArea

theorem crowdedSpecialAreaAllowsKeyManagement :
    isKeyDogManagementArea false false = false ∧
      mayApplyKeyDogManagement false false true = true := by decide

example : isKeyDogManagementArea false true = true := by decide
example : mayApplyKeyDogManagement false false true = true := by decide
example : mayApplyKeyDogManagement false false false = false := by decide

/- 原文
第三十四条　因养犬干扰他人正常生活发生纠纷的，当事人可以自行协商解决或者向基层调解组织申请调解，也可以依法向人民法院提起民事诉讼，请求停止侵害、排除妨碍、消除影响或者赔偿损失。
-/

/- 养犬纠纷的处理途径。因养犬干扰他人正常生活发生纠纷的，当事人可自行协商、向基层调解组织申请调解或依法起诉 -/
inductive DogDisputeRoute where
  | negotiation
  | grassrootsMediation
  | lawfulCivilSuit

def mayUseDogDisputeRoute (dogDisturbance causedDispute : Bool) :
    DogDisputeRoute → Bool
  | .negotiation | .grassrootsMediation | .lawfulCivilSuit =>
    dogDisturbance && causedDispute

theorem civilSuitDoesNotRequireMediation (dogDisturbance causedDispute : Bool) :
    mayUseDogDisputeRoute dogDisturbance causedDispute .lawfulCivilSuit =
      (dogDisturbance && causedDispute) := rfl

example : mayUseDogDisputeRoute true true .grassrootsMediation = true := by decide
example : mayUseDogDisputeRoute true false .lawfulCivilSuit = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市养犬管理条例»


/- 《唐山市养犬管理条例》
唐山市人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-07-30
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市养犬管理条例».Extra33

/- 原文
第三十三条　外埠来本市举办犬类销售、展览、演出等活动的，所携犬只应当具有合法有效的动物检疫合格证明。
-/

/- 外埠犬类活动检疫证明。外埠到本市举办犬类活动者携带犬只须具有合法有效的检疫合格证明。 -/
def visitingDogEventCompliance (fromOutsideCity holdsCoveredEvent dogAccompaniesEvent validLawfulQuarantineCertificate : Bool) : Bool :=
  !(fromOutsideCity && holdsCoveredEvent && dogAccompaniesEvent) || (validLawfulQuarantineCertificate)
theorem visitingDogEventComplianceRequired (validLawfulQuarantineCertificate : Bool) :
    visitingDogEventCompliance true true true validLawfulQuarantineCertificate = true ↔ validLawfulQuarantineCertificate = true := by
  simp [visitingDogEventCompliance]
example : visitingDogEventCompliance true true true true = true := by decide
example : visitingDogEventCompliance true true true false = false := by decide

/- 原文
第三十七条　养犬人违反本条例第八条、第十八条第一款、第二十条、第二十三条、第二十四条、第二十五条第四项、第五项、第三十三条等规定，涉及动物免疫、检疫等行为的，由农业农村部门依据《中华人民共和国动物防疫法》予以处罚；从事犬只养殖、动物诊疗未建立登记档案或者不如实记录信息的，由农业农村部门依据《中华人民共和国动物防疫法》《中华人民共和国畜牧法》的相关规定进行处罚。
-/

/- 养犬违法处罚依据。动物免疫、检疫等所列违法由农业农村部门依防疫法处罚；未建档或不实记录依防疫法与畜牧法相关规定。 -/
def dogRecordPenaltyBasis (breedingOrVeterinaryWork missingArchive inaccurateRecord : Bool) : Bool :=
  breedingOrVeterinaryWork && (missingArchive || inaccurateRecord)
def dogQuarantinePenaltyBasis (listedViolation concernsImmunizationOrQuarantine : Bool) : Bool :=
  listedViolation && concernsImmunizationOrQuarantine
theorem dogRecordkeepingEnforcement (missingArchive inaccurateRecord : Bool) :
    dogRecordPenaltyBasis true missingArchive inaccurateRecord = true ↔
    missingArchive = true ∨ inaccurateRecord = true := by
  simp [dogRecordPenaltyBasis, Bool.or_eq_true]
example : dogRecordPenaltyBasis true false true = true := by decide
example : dogRecordPenaltyBasis true false false = false := by decide
example : dogQuarantinePenaltyBasis true false = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市养犬管理条例».Extra33
